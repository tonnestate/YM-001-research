// T172: commutator contraction Γ=1-E[χ_R(UVU⁻¹V⁻¹)]/d vs disorder δ=1-E[χ_R(U)]/d,
// U,V iid heat-kernel (Brownian motion: M steps exp(√(2dt) Σ z_a T_a), T_a Frobenius-orthonormal).
// SU(2) fund via 2x2 complex = quaternions; G2 in 7-dim rep ⊂ so(7) (complement of φ-maps).
struct Rng(u64);
impl Rng {
    fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; ((self.0 >> 11) as f64 + 0.5) / (1u64 << 53) as f64 }
    fn n(&mut self) -> f64 { (-2.0 * self.u().ln()).sqrt() * (2.0 * std::f64::consts::PI * self.u()).cos() }
}
// ---- SU(2) as unit quaternions; T_a = iσ_a/√2 ↔ quaternion units /√2
type Q = [f64; 4];
fn qm(a: &Q, b: &Q) -> Q { [a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3], a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2],
    a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1], a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]] }
fn qi(a: &Q) -> Q { [a[0], -a[1], -a[2], -a[3]] }
fn qexp(v: [f64; 3]) -> Q { let t = (v[0]*v[0]+v[1]*v[1]+v[2]*v[2]).sqrt(); if t < 1e-300 { return [1.0,0.,0.,0.] }
    let s = t.sin() / t; [t.cos(), v[0]*s, v[1]*s, v[2]*s] }
fn su2_bm(r: &mut Rng, s: f64, m: usize) -> Q { let e = (2.0 * s / m as f64).sqrt() / 2f64.sqrt(); let mut u = [1.0,0.,0.,0.];
    for _ in 0..m { u = qm(&u, &qexp([e*r.n(), e*r.n(), e*r.n()])); } u }
// ---- 7x7 real matrices
type M7 = [[f64; 7]; 7];
fn mm(a: &M7, b: &M7) -> M7 { let mut c = [[0.0; 7]; 7]; for i in 0..7 { for k in 0..7 { let x = a[i][k]; if x != 0.0 { for j in 0..7 { c[i][j] += x * b[k][j]; } } } } c }
fn tr(a: &M7) -> f64 { (0..7).map(|i| a[i][i]).sum() }
fn tp(a: &M7) -> M7 { let mut c = [[0.0; 7]; 7]; for i in 0..7 { for j in 0..7 { c[i][j] = a[j][i]; } } c }
fn dot(a: &M7, b: &M7) -> f64 { let mut s = 0.0; for i in 0..7 { for j in 0..7 { s += a[i][j]*b[i][j]; } } s }
fn mexp(a: &M7) -> M7 { // scaling & squaring + Taylor
    let nrm = a.iter().flatten().fold(0.0f64, |m, x| m.max(x.abs())); let mut k = 0; let mut sc = 1.0;
    while nrm * sc > 0.1 { sc *= 0.5; k += 1; }
    let mut x = *a; for r in x.iter_mut() { for v in r.iter_mut() { *v *= sc; } }
    let mut res = [[0.0; 7]; 7]; for i in 0..7 { res[i][i] = 1.0; } let mut t = res;
    for n in 1..=12 { t = mm(&t, &x); for r in t.iter_mut() { for v in r.iter_mut() { *v /= n as f64; } }
        for i in 0..7 { for j in 0..7 { res[i][j] += t[i][j]; } } }
    for _ in 0..k { res = mm(&res, &res); } res }
fn phi() -> [[[f64; 7]; 7]; 7] { let tri = [(0,1,2),(0,3,4),(0,6,5),(1,3,5),(1,4,6),(2,3,6),(2,5,4)];
    let mut p = [[[0.0; 7]; 7]; 7];
    for &(a,b,c) in &tri { for &(i,j,k,s) in &[(a,b,c,1.),(b,c,a,1.),(c,a,b,1.),(b,a,c,-1.),(a,c,b,-1.),(c,b,a,-1.)] { p[i][j][k] = s; } } p }
fn phi_res(a: &M7, p: &[[[f64; 7]; 7]; 7]) -> f64 { (0..7).map(|i| { let mut s = 0.0; for j in 0..7 { for k in 0..7 { s += p[i][j][k]*a[j][k]; } } s.abs() }).sum() }
fn g2_basis() -> Vec<M7> {
    let p = phi(); let mut cons: Vec<M7> = (0..7).map(|i| { let mut m = [[0.0; 7]; 7]; for j in 0..7 { for k in 0..7 { m[j][k] = p[i][j][k]; } } m }).collect();
    for c in cons.iter_mut() { let n = dot(c, c).sqrt(); for r in c.iter_mut() { for v in r.iter_mut() { *v /= n; } } }
    let mut basis: Vec<M7> = vec![];
    for i in 0..7 { for j in i+1..7 { let mut e = [[0.0; 7]; 7]; e[i][j] = 1.0; e[j][i] = -1.0;
        for b in cons.iter().chain(basis.iter()) { let pr = dot(b, &e); for x in 0..7 { for y in 0..7 { e[x][y] -= pr * b[x][y]; } } }
        let n = dot(&e, &e).sqrt(); if n > 1e-9 { for r in e.iter_mut() { for v in r.iter_mut() { *v /= n; } } basis.push(e); } } }
    assert_eq!(basis.len(), 14);
    for a in &basis { assert!(phi_res(a, &p) < 1e-12); for b in &basis { let c = { let x = mm(a, b); let y = mm(b, a); let mut z = x; for i in 0..7 { for j in 0..7 { z[i][j] -= y[i][j]; } } z };
        assert!(phi_res(&c, &p) < 1e-10, "g2 not closed"); } }
    basis }
fn g2_bm(r: &mut Rng, g: &[M7], s: f64, m: usize) -> M7 { let e = (2.0 * s / m as f64).sqrt(); let mut u = [[0.0; 7]; 7]; for i in 0..7 { u[i][i] = 1.0; }
    for _ in 0..m { let mut x = [[0.0; 7]; 7]; for t in g { let z = e * r.n(); for i in 0..7 { for j in 0..7 { x[i][j] += z * t[i][j]; } } } u = mm(&u, &mexp(&x)); } u }
fn stats(v: &[f64]) -> (f64, f64) { let n = v.len() as f64; let m = v.iter().sum::<f64>() / n; let var = v.iter().map(|x| (x-m)*(x-m)).sum::<f64>() / (n-1.0); (m, (var/n).sqrt()) }
fn main() {
    let mut r = Rng(0x9E3779B97F4A7C15);
    // Casimir check: Σ T_a² = -c I
    let g = g2_basis(); let mut cas = [[0.0; 7]; 7]; for t in &g { let x = mm(t, t); for i in 0..7 { for j in 0..7 { cas[i][j] += x[i][j]; } } }
    let mut fa = 0.0; for a in &g { for b in &g { let x = mm(a,b); let y = mm(b,a); let mut z = x; for i in 0..7 { for j in 0..7 { z[i][j] -= y[i][j]; } } fa += dot(&z,&z); } }
    let ca = fa / 14.0; let c7 = -cas[0][0];
    println!("G2: c_7 = {c7:.6} (offdiag max {:.1e}), C_A = {ca:.6}, kappa_pred = 2 C_A/c_7 = {:.6}", (0..7).flat_map(|i| (0..7).filter(move |&j| j!=i).map(move |j| (i,j))).map(|(i,j)| cas[i][j].abs()).fold(0.0, f64::max), 2.0*ca/c7);
    println!("SU2 fund: c=1.5, C_A=4, kappa_pred = 16/3 = {:.6}", 16.0/3.0);
    println!("group s delta(MC) delta_exact Gamma ± se  Gamma/delta^2");
    for &s in &[0.003f64, 0.01, 0.03, 0.1, 0.3, 1.0, 3.0] {
        let m = ((s / 0.002).ceil() as usize).max(8); let n = 200_000;
        let (mut du, mut gc) = (Vec::with_capacity(n), Vec::with_capacity(n));
        for _ in 0..n { let u = su2_bm(&mut r, s, m); let v = su2_bm(&mut r, s, m); let c = qm(&qm(&u, &v), &qm(&qi(&u), &qi(&v))); du.push(1.0 - u[0]); gc.push(1.0 - c[0]); }
        let (d, _) = stats(&du); let (gm, ge) = stats(&gc); let dx = 1.0 - (-1.5 * s).exp();
        println!("SU2 {s:6} {d:.5} {dx:.5} {gm:.6} ± {ge:.1e}  {:.4}", gm / (dx*dx));
    }
    for &s in &[0.003f64, 0.01, 0.03, 0.1, 0.3, 1.0, 2.5] {
        let m = ((s / 0.01).ceil() as usize).max(4); let n = if s < 0.05 { 10_000 } else { 4_000 };
        let (mut du, mut gc) = (Vec::with_capacity(n), Vec::with_capacity(n));
        for _ in 0..n { let u = g2_bm(&mut r, &g, s, m); let v = g2_bm(&mut r, &g, s, m);
            let c = mm(&mm(&u, &v), &mm(&tp(&u), &tp(&v))); du.push(1.0 - tr(&u)/7.0); gc.push(1.0 - tr(&c)/7.0); }
        let (d, _) = stats(&du); let (gm, ge) = stats(&gc); let dx = 1.0 - (-c7 * s).exp();
        println!("G2  {s:6} {d:.5} {dx:.5} {gm:.6} ± {ge:.1e}  {:.4}", gm / (dx*dx));
    }
    println!("U1: C = UVU^-1V^-1 = 1 identically => Gamma = 0 for all s (abelian).");
}
