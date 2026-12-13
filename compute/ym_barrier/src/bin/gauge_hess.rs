//! T157: gauge-constrained Hessian on G^E (no orbit-space coordinates, no pseudo-inverse in the certificate).
//! Right trivialisation: tangent ω_e ↦ ω_e U_e, metric ⟨X,Y⟩ = −½ Re tr(XY), gauge U_e ↦ g_s U_e g_t⁻¹.
//! Checks, for invariant f = Σ_p c_p φ(Re tr U_p / n):
//!   (I)  (Hess f) A = B,  (Aξ)_e = ξ_s − Ad_{U_e} ξ_t,  B_e(ξ) = −½[ω_e, ξ_s + Ad_{U_e} ξ_t]   (ω = ∇f)
//!   (II) ‖B‖_F² = 2 Ric(∇f,∇f),  Ric(ω,ω) = ¼ Σ_e ‖ad_{ω_e}‖_F²            (no self-edges)
//!   (III) ‖Hess f‖² ≥ 𝒱 ≥ ‖B‖²/λ_max(AᵀA) ≥ Ric(∇f,∇f)/d_max                  (𝒱 = vertical O'Neill part)
//! Groups: SU(2), SU(3), SO(5), G₂ ⊂ SO(7) (computed as stabiliser of the octonion 3-form), U(1) control.
type C = (f64, f64);
#[derive(Clone)]
struct M { n: usize, a: Vec<C> }
impl M {
    fn z(n: usize) -> M { M { n, a: vec![(0.0, 0.0); n * n] } }
    fn id(n: usize) -> M { let mut m = M::z(n); for i in 0..n { m.a[i * n + i] = (1.0, 0.0) } m }
    fn mul(&self, o: &M) -> M { let n = self.n; let mut r = M::z(n);
        for i in 0..n { for k in 0..n { let x = self.a[i * n + k]; if x == (0.0, 0.0) { continue }
            for j in 0..n { let y = o.a[k * n + j]; let t = &mut r.a[i * n + j]; t.0 += x.0 * y.0 - x.1 * y.1; t.1 += x.0 * y.1 + x.1 * y.0; } } } r }
    fn add(&self, o: &M, s: f64) -> M { M { n: self.n, a: self.a.iter().zip(&o.a).map(|(x, y)| (x.0 + s * y.0, x.1 + s * y.1)).collect() } }
    fn sc(&self, s: f64) -> M { M { n: self.n, a: self.a.iter().map(|x| (s * x.0, s * x.1)).collect() } }
    fn dag(&self) -> M { let n = self.n; let mut r = M::z(n); for i in 0..n { for j in 0..n { let x = self.a[j * n + i]; r.a[i * n + j] = (x.0, -x.1) } } r }
    fn retr(&self) -> f64 { (0..self.n).map(|i| self.a[i * self.n + i].0).sum() }
    fn exp(&self) -> M { // scaling and squaring + Taylor
        let nrm = self.a.iter().map(|x| x.0.abs() + x.1.abs()).sum::<f64>();
        let mut s = 0; let mut x = self.clone(); while nrm / (1u64 << s) as f64 > 0.25 { s += 1 } x = x.sc(1.0 / (1u64 << s) as f64);
        let mut r = M::id(self.n); let mut t = M::id(self.n);
        for k in 1..20 { t = t.mul(&x).sc(1.0 / k as f64); r = r.add(&t, 1.0); }
        for _ in 0..s { r = r.mul(&r) } r }
}
fn ip(x: &M, y: &M) -> f64 { -0.5 * x.mul(y).retr() } // −½ Re tr(XY)
fn br(x: &M, y: &M) -> M { x.mul(y).add(&y.mul(x), -1.0) }
fn gram_schmidt(v: Vec<M>) -> Vec<M> {
    let mut out: Vec<M> = vec![];
    for mut x in v { for o in &out { let c = ip(o, &x); x = x.add(o, -c) } let nn = ip(&x, &x); if nn > 1e-12 { out.push(x.sc(1.0 / nn.sqrt())) } }
    out
}
fn real_antisym(n: usize) -> Vec<M> { let mut v = vec![]; for i in 0..n { for j in i + 1..n { let mut m = M::z(n); m.a[i * n + j] = (1.0, 0.0); m.a[j * n + i] = (-1.0, 0.0); v.push(m) } } v }
fn su(n: usize) -> Vec<M> {
    let mut v = real_antisym(n);
    for i in 0..n { for j in i + 1..n { let mut m = M::z(n); m.a[i * n + j] = (0.0, 1.0); m.a[j * n + i] = (0.0, 1.0); v.push(m) } }
    for k in 1..n { let mut m = M::z(n); m.a[0] = (0.0, 1.0); m.a[k * n + k] = (0.0, -1.0); v.push(m) }
    gram_schmidt(v)
}
fn g2() -> Vec<M> {
    // φ = e123 + e145 + e167 + e246 − e257 − e347 − e356 (0-based below); g2 = {X ∈ so(7): X·φ = 0}
    let tr: [(usize, usize, usize, f64); 7] = [(0,1,2,1.),(0,3,4,1.),(0,5,6,1.),(1,3,5,1.),(1,4,6,-1.),(2,3,6,-1.),(2,4,5,-1.)];
    let mut phi = vec![0.0; 343];
    for &(i, j, k, s) in &tr { for &(a, b, c, sg) in &[(i,j,k,1.),(j,k,i,1.),(k,i,j,1.),(j,i,k,-1.),(i,k,j,-1.),(k,j,i,-1.)] { phi[a * 49 + b * 7 + c] = s * sg } }
    let basis = real_antisym(7); // 21
    // rows: (a<b<c), entry: (X·φ)(a,b,c) = −Σ_m [X_ma φ(m,b,c) + X_mb φ(a,m,c) + X_mc φ(a,b,m)]
    let mut rows: Vec<Vec<f64>> = vec![];
    for a in 0..7 { for b in a + 1..7 { for c in b + 1..7 {
        rows.push(basis.iter().map(|x| { let xe = |p: usize, q: usize| x.a[p * 7 + q].0;
            -(0..7).map(|m| xe(m, a) * phi[m * 49 + b * 7 + c] + xe(m, b) * phi[a * 49 + m * 7 + c] + xe(m, c) * phi[a * 49 + b * 7 + m]).sum::<f64>() }).collect()) } } }
    // nullspace by reduced row echelon
    let (nr, nc) = (rows.len(), 21); let mut piv = vec![]; let mut r = 0;
    for c in 0..nc { if r == nr { break } let p = (r..nr).max_by(|&i, &j| rows[i][c].abs().partial_cmp(&rows[j][c].abs()).unwrap()).unwrap();
        if rows[p][c].abs() < 1e-10 { continue } rows.swap(r, p); let pv = rows[r][c]; for x in rows[r].iter_mut() { *x /= pv }
        for i in 0..nr { if i != r { let f = rows[i][c]; if f != 0.0 { for j in 0..nc { rows[i][j] -= f * rows[r][j] } } } } piv.push(c); r += 1; }
    let free: Vec<usize> = (0..nc).filter(|c| !piv.contains(c)).collect();
    assert_eq!(free.len(), 14, "g2 must be 14-dimensional");
    let v: Vec<M> = free.iter().map(|&f| { let mut x = basis[f].clone(); for (ri, &pc) in piv.iter().enumerate() { x = x.add(&basis[pc], -rows[ri][f]) } x }).collect();
    let v = gram_schmidt(v);
    // closure check
    for x in &v { for y in &v { let b = br(x, y); let mut res = b.clone(); for z in &v { res = res.add(z, -ip(z, &b)) } assert!(ip(&res, &res) < 1e-18, "g2 not closed") } }
    v
}
struct Rng(u64);
impl Rng { fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; (self.0 >> 11) as f64 / (1u64 << 53) as f64 } fn n(&mut self) -> f64 { 2.0 * self.u() - 1.0 } }
struct Lat { nv: usize, edges: Vec<(usize, usize)>, plaq: Vec<Vec<(usize, bool)>>, dmax: usize }
fn torus(l: usize, d: usize) -> Lat {
    let nv = l.pow(d as u32); let idx = |x: &Vec<usize>| x.iter().rev().fold(0, |a, &c| a * l + c);
    let coord = |mut i: usize| { let mut x = vec![0; d]; for k in 0..d { x[k] = i % l; i /= l } x };
    let mut edges = vec![]; for v in 0..nv { for mu in 0..d { let mut y = coord(v); y[mu] = (y[mu] + 1) % l; edges.push((v, idx(&y))) } }
    let eid = |v: usize, mu: usize| v * d + mu;
    let mut plaq = vec![];
    if d == 1 { plaq.push((0..nv).map(|v| (eid(v, 0), true)).collect()) }
    for v in 0..nv { for mu in 0..d { for nu in mu + 1..d {
        let mut xm = coord(v); xm[mu] = (xm[mu] + 1) % l; let mut xn = coord(v); xn[nu] = (xn[nu] + 1) % l;
        plaq.push(vec![(eid(v, mu), true), (eid(idx(&xm), nu), true), (eid(idx(&xn), mu), false), (eid(v, nu), false)]) } } }
    Lat { nv, edges, plaq, dmax: 2 * d }
}
fn loop2() -> Lat { Lat { nv: 2, edges: vec![(0, 1), (0, 1)], plaq: vec![vec![(0, true), (1, false)]], dmax: 2 } }
fn main() {
    if std::env::args().nth(1).as_deref() == Some("rho") { return rho_scan() }
    let mut rng = Rng(0x2545F4914F6CDD1D);
    let mut u1 = vec![M { n: 1, a: vec![(0.0, 1.0)] }]; u1 = gram_schmidt(u1);
    let groups: Vec<(&str, Vec<M>)> = vec![("SU(2)", su(2)), ("SU(3)", su(3)), ("SO(5)", gram_schmidt(real_antisym(5))), ("G2", g2()), ("U(1)", u1)];
    let lats: Vec<(&str, Lat)> = vec![("loop2", loop2()), ("ring4", torus(4, 1)), ("2D L3", torus(3, 2)), ("3D L3", torus(3, 3))];
    println!("group lattice  cfg     | c_adj  | max|HA−B|  ‖B‖²/2Ric−1 | min 𝒱/(Ric/d)  min (‖B‖²/λ)/(Ric/d)  min ‖S‖²/(Ric/d) | λmax(AᵀA)/2d");
    let mut xchk: f64 = 0.0;
    for (gname, t) in &groups {
        let dg = t.len(); let n = t[0].n;
        // c_adj from a random ω: ‖ad_ω‖² / |ω|²
        let w = t.iter().fold(M::z(n), |a, x| a.add(x, rng.n()));
        let c_adj = t.iter().map(|x| { let b = br(&w, x); ip(&b, &b) }).sum::<f64>() / ip(&w, &w);
        for (lname, lat) in &lats {
            if lname == &"3D L3" && dg > 3 { continue } // ponytail: 3D only for SU(2)/U(1) (FD Hessian O(dim²)); others on 1D/2D
            let ne = lat.edges.len(); let dim = ne * dg;
            let mut lp: Vec<Vec<usize>> = vec![vec![]; ne]; for (pi, p) in lat.plaq.iter().enumerate() { for &(e, _) in p { if !lp[e].contains(&pi) { lp[e].push(pi) } } }
            let cp: Vec<f64> = (0..lat.plaq.len()).map(|_| 0.5 + rng.u()).collect();
            for cfg in ["random", "small", "reducible"] {
                let amp = match cfg { "random" => 2.5, "small" => 0.3, _ => 2.0 };
                let h0 = t[0].clone(); let h1 = t[dg - 1].clone();
                let us: Vec<M> = (0..ne).map(|_| match cfg {
                    "reducible" => h0.sc(amp * rng.n()).exp(), // all links in one 1-parameter subgroup (stabiliser ⊇ U(1))
                    _ => t.iter().fold(M::z(n), |a, x| a.add(x, amp * rng.n())).exp() }).collect();
                let _ = h1;
                let fp = |p: usize, us: &Vec<M>| -> f64 { let mut h = M::id(n);
                    for &(e, fw) in &lat.plaq[p] { h = h.mul(&if fw { us[e].clone() } else { us[e].dag() }) } let x = h.retr() / n as f64; cp[p] * (x + 0.4 * x * x) };
                // Q(v) along geodesic exp(tv)U with v supported on ≤ 2 links (coordinates)
                let hstep = 2e-4;
                let q2 = |v: &[(usize, usize, f64)]| -> f64 {
                    let mut aff: Vec<usize> = vec![]; for &(e, _, _) in v { for &p in &lp[e] { if !aff.contains(&p) { aff.push(p) } } }
                    let shift = |s: f64| { let mut u2 = us.clone();
                        let mut gen: Vec<(usize, M)> = vec![]; for &(e, a, c) in v { if let Some(g) = gen.iter_mut().find(|g| g.0 == e) { g.1 = g.1.add(&t[a], c) } else { gen.push((e, t[a].sc(c))) } }
                        for (e, g) in gen { u2[e] = g.sc(s).exp().mul(&us[e]) } aff.iter().map(|&p| fp(p, &u2)).sum::<f64>() };
                    (shift(hstep) - 2.0 * shift(0.0) + shift(-hstep)) / (hstep * hstep) };
                let d1 = |e: usize, a: usize| -> f64 { let sh = |s: f64| { let mut u2 = us.clone(); u2[e] = t[a].sc(s).exp().mul(&us[e]); lp[e].iter().map(|&p| fp(p, &u2)).sum::<f64>() };
                    (sh(hstep) - sh(-hstep)) / (2.0 * hstep) };
                let grad: Vec<f64> = (0..dim).map(|i| d1(i / dg, i % dg)).collect();
                // Hessian (polarisation); entries between links sharing no plaquette vanish
                let mut hs = vec![0.0; dim * dim];
                for i in 0..dim { let (ei, ai) = (i / dg, i % dg);
                    for j in i..dim { let (ej, aj) = (j / dg, j % dg);
                        if ei != ej && !lp[ei].iter().any(|p| lp[ej].contains(p)) { continue }
                        let v = if i == j { q2(&[(ei, ai, 1.0)]) } else { (q2(&[(ei, ai, 1.0), (ej, aj, 1.0)]) - q2(&[(ei, ai, 1.0), (ej, aj, -1.0)])) / 4.0 };
                        hs[i * dim + j] = v; hs[j * dim + i] = v; } }
                let om: Vec<M> = (0..ne).map(|e| (0..dg).fold(M::z(n), |a, k| a.add(&t[k], grad[e * dg + k]))).collect();
                let coords = |x: &M| -> Vec<f64> { t.iter().map(|b| ip(b, x)).collect() };
                // A, B columns over ONB (v,b) of 𝔤^V
                let nc = lat.nv * dg; let mut am = vec![0.0; dim * nc]; let mut bm = vec![0.0; dim * nc];
                for (e, &(s, tt)) in lat.edges.iter().enumerate() { for b in 0..dg {
                    let adt = us[e].mul(&t[b]).mul(&us[e].dag());
                    let (ca, cbs) = (coords(&t[b]), coords(&br(&om[e], &t[b]).sc(-0.5)));
                    let (cat, cbt) = (coords(&adt.sc(-1.0)), coords(&br(&om[e], &adt).sc(-0.5)));
                    for k in 0..dg { am[(e * dg + k) * nc + s * dg + b] += ca[k]; bm[(e * dg + k) * nc + s * dg + b] += cbs[k];
                        am[(e * dg + k) * nc + tt * dg + b] += cat[k]; bm[(e * dg + k) * nc + tt * dg + b] += cbt[k]; } } }
                // (I) H A = B
                let mut err: f64 = 0.0; let mut bmax: f64 = 1e-300;
                for i in 0..dim { for c in 0..nc { let s: f64 = (0..dim).map(|k| hs[i * dim + k] * am[k * nc + c]).sum(); err = err.max((s - bm[i * nc + c]).abs()); bmax = bmax.max(bm[i * nc + c].abs()) } }
                // (II)
                let bn: f64 = bm.iter().map(|x| x * x).sum();
                let ric: f64 = 0.25 * om.iter().map(|w| t.iter().map(|x| { let b = br(w, x); ip(&b, &b) }).sum::<f64>()).sum::<f64>();
                // vertical projector: orthonormalise columns of A (rank-deficient allowed: reducible)
                let mut qv: Vec<Vec<f64>> = vec![];
                for c in 0..nc { let mut x: Vec<f64> = (0..dim).map(|i| am[i * nc + c]).collect();
                    for _ in 0..2 { for q in &qv { let d: f64 = q.iter().zip(&x).map(|(a, b)| a * b).sum(); for i in 0..dim { x[i] -= d * q[i] } } }
                    let nn = x.iter().map(|y| y * y).sum::<f64>().sqrt(); if nn > 1e-8 { qv.push(x.iter().map(|y| y / nn).collect()) } }
                let ph = |x: &mut Vec<f64>| for q in &qv { let d: f64 = q.iter().zip(x.iter()).map(|(a, b)| a * b).sum(); for i in 0..dim { x[i] -= d * q[i] } };
                // ‖P_h S P_h‖²: S P_h column-wise, then P_h on rows
                let s2: f64 = hs.iter().map(|x| x * x).sum();
                let mut sph = vec![0.0; dim * dim];
                for i in 0..dim { let mut row: Vec<f64> = hs[i * dim..(i + 1) * dim].to_vec(); ph(&mut row); sph[i * dim..(i + 1) * dim].copy_from_slice(&row) }
                let mut hh = 0.0; for j in 0..dim { let mut col: Vec<f64> = (0..dim).map(|i| sph[i * dim + j]).collect(); ph(&mut col); hh += col.iter().map(|x| x * x).sum::<f64>() }
                let vv = s2 - hh;
                // λ_max(AᵀA) by power iteration
                let mut x = vec![1.0; nc]; let mut lam = 0.0;
                for _ in 0..300 { let y: Vec<f64> = (0..dim).map(|i| (0..nc).map(|c| am[i * nc + c] * x[c]).sum()).collect();
                    let z: Vec<f64> = (0..nc).map(|c| (0..dim).map(|i| am[i * nc + c] * y[i]).sum()).collect();
                    lam = z.iter().map(|v| v * v).sum::<f64>().sqrt() / x.iter().map(|v| v * v).sum::<f64>().sqrt(); let nz = z.iter().map(|v| v * v).sum::<f64>().sqrt(); x = z.iter().map(|v| v / nz).collect(); }
                let lb = ric / lat.dmax as f64;
                if dg > 1 && dim <= 300 { let (_, _, w) = rho_geo_w(t, lat, &us); // cross-check: elimination 𝒱(∇f) vs Hessian 𝒱
                    let ve: f64 = (0..dim).map(|i| (0..dim).map(|j| grad[i] * w[i * dim + j] * grad[j]).sum::<f64>()).sum();
                    assert!((ve - vv).abs() < 1e-5 * (1.0 + vv.abs()), "elimination 𝒱 {ve} != Hessian 𝒱 {vv}"); xchk = xchk.max((ve - vv).abs() / (1.0 + vv.abs())); }
                let (r_v, r_b, r_s) = if lb > 1e-12 { (vv / lb, bn / lam / lb, s2 / lb) } else { (f64::NAN, f64::NAN, f64::NAN) };
                println!("{gname:<5} {lname:<6} {cfg:<9}| {c_adj:6.3} | {:.1e}     {:+.1e}   | {r_v:8.3}  {r_b:8.3}  {r_s:8.3} | {:.3}",
                    if bmax > 1e-9 { err / bmax } else { err }, if ric > 1e-14 { bn / (2.0 * ric) - 1.0 } else { bn }, lam / (2 * lat.dmax) as f64);
                assert!(err < 1e-4 * bmax.max(1.0), "(I) HA≠B");
                assert!((bn - 2.0 * ric).abs() < 1e-8 * (1.0 + ric), "(II)");
                assert!(s2 >= vv - 1e-6 && vv >= bn / lam - 1e-5 * (1.0 + vv) && bn / lam >= lb * (1.0 - 1e-9) - 1e-12, "(III) chain violated");
                if *gname == "U(1)" { assert!(vv.abs() < 1e-5 * (1.0 + s2) && ric == 0.0, "U(1): 𝒱 must vanish") }
            }
        }
    }
    println!("cross-check elimination-𝒱 vs Hessian-𝒱: max rel dev {xchk:.1e}");
    println!("OK: (I) HA=B, (II) ‖B‖²=2Ric, (III) ‖S‖² ≥ 𝒱 ≥ ‖B‖²/λmax ≥ Ric/d_max on all groups/lattices/configs; U(1): 𝒱=0");
}

/// Jacobi eigenvalues of a symmetric n×n matrix (row-major); returns sorted eigenvalues.
fn jacobi(mut a: Vec<f64>, n: usize) -> Vec<f64> {
    for _ in 0..60 {
        let off: f64 = (0..n).flat_map(|i| (0..n).filter(move |&j| j != i).map(move |j| (i, j))).map(|(i, j)| a[i * n + j] * a[i * n + j]).sum();
        if off < 1e-22 * (1.0 + (0..n).map(|i| a[i * n + i] * a[i * n + i]).sum::<f64>()) { break }
        for p in 0..n { for q in p + 1..n { let apq = a[p * n + q]; if apq.abs() < 1e-300 { continue }
            let th = (a[q * n + q] - a[p * n + p]) / (2.0 * apq); let t = th.signum() / (th.abs() + (th * th + 1.0).sqrt()); let t = if th == 0.0 { 1.0 } else { t };
            let c = 1.0 / (t * t + 1.0).sqrt(); let s = t * c;
            for k in 0..n { let (akp, akq) = (a[k * n + p], a[k * n + q]); a[k * n + p] = c * akp - s * akq; a[k * n + q] = s * akp + c * akq; }
            for k in 0..n { let (apk, aqk) = (a[p * n + k], a[q * n + k]); a[p * n + k] = c * apk - s * aqk; a[q * n + k] = s * apk + c * aqk; } } }
    }
    let mut e: Vec<f64> = (0..n).map(|i| a[i * n + i]).collect(); e.sort_by(|x, y| x.partial_cmp(y).unwrap()); e
}
/// ρ_geo(U) = inf over horizontal X of 𝒱(X,X)/|X|², 𝒱(X) = 2‖S Q‖² − ‖QᵀSQ‖², SQ = B(X)R (Q = AR orthonormal basis of ran A).
/// Exact elimination (Gram–Schmidt with tracked coefficients); no Hessian, no choice of f.
fn rho_geo(t: &Vec<M>, lat: &Lat, us: &Vec<M>) -> (f64, f64) { let (a, b, _) = rho_geo_w(t, lat, us); (a, b) }
fn rho_geo_w(t: &Vec<M>, lat: &Lat, us: &Vec<M>) -> (f64, f64, Vec<f64>) {
    let dg = t.len(); let ne = lat.edges.len(); let dim = ne * dg; let nc = lat.nv * dg;
    let coords = |x: &M| -> Vec<f64> { t.iter().map(|b| ip(b, x)).collect() };
    let adt: Vec<Vec<M>> = (0..ne).map(|e| (0..dg).map(|b| us[e].mul(&t[b]).mul(&us[e].dag())).collect()).collect();
    let mut am = vec![0.0; dim * nc];
    for (e, &(s, tt)) in lat.edges.iter().enumerate() { for b in 0..dg { let (ca, cat) = (coords(&t[b]), coords(&adt[e][b]));
        for k in 0..dg { am[(e * dg + k) * nc + s * dg + b] += ca[k]; am[(e * dg + k) * nc + tt * dg + b] -= cat[k]; } } }
    // MGS on columns of A, tracking R (nc × r): q_j = Σ_c R[c][j] a_c
    let (mut q, mut rr): (Vec<Vec<f64>>, Vec<Vec<f64>>) = (vec![], vec![]);
    for c in 0..nc { let mut x: Vec<f64> = (0..dim).map(|i| am[i * nc + c]).collect(); let mut co = vec![0.0; nc]; co[c] = 1.0;
        for _ in 0..2 { for (qj, rj) in q.iter().zip(&rr) { let d: f64 = qj.iter().zip(&x).map(|(a, b)| a * b).sum(); for i in 0..dim { x[i] -= d * qj[i] } for k in 0..nc { co[k] -= d * rj[k] } } }
        let nn = x.iter().map(|y| y * y).sum::<f64>().sqrt(); if nn > 1e-8 { q.push(x.iter().map(|y| y / nn).collect()); rr.push(co.iter().map(|y| y / nn).collect()) } }
    let r = q.len();
    // M_i for unit ω = (e,a): dg × r block on rows of link e.  B_e(ξ) = −½[ω, ξ_s + Ad ξ_t]
    let mut mi: Vec<Vec<f64>> = Vec::with_capacity(dim);
    for e in 0..ne { let (s, tt) = lat.edges[e]; for a in 0..dg {
        let mut blk = vec![0.0; dg * r];
        for b in 0..dg { let cs = coords(&br(&t[a], &t[b]).sc(-0.5)); let ct = coords(&br(&t[a], &adt[e][b]).sc(-0.5));
            for k in 0..dg { for j in 0..r { blk[k * r + j] += cs[k] * rr[j][s * dg + b] + ct[k] * rr[j][tt * dg + b] } } }
        mi.push(blk) } }
    // 𝒲_ij = 2 δ_{e_i e_j} ⟨M_i,M_j⟩ − Σ_{k,l} P[(e_i,k),(e_j,l)] ⟨M_i[k],M_j[l]⟩, P = QQᵀ
    let pv = |x: usize, y: usize| -> f64 { q.iter().map(|qj| qj[x] * qj[y]).sum() };
    let mut pblk = vec![0.0; dim * dim]; for x in 0..dim { for y in x..dim { let v = pv(x, y); pblk[x * dim + y] = v; pblk[y * dim + x] = v } }
    let mut w = vec![0.0; dim * dim];
    let dotr = |u: &[f64], v: &[f64]| -> f64 { u.iter().zip(v).map(|(a, b)| a * b).sum() };
    for i in 0..dim { let ei = i / dg; for j in i..dim { let ej = j / dg;
        let mut v = 0.0;
        for k in 0..dg { for l in 0..dg { let pkl = pblk[(ei * dg + k) * dim + ej * dg + l]; let g = dotr(&mi[i][k * r..(k + 1) * r], &mi[j][l * r..(l + 1) * r]);
            if ei == ej && k == l { v += 2.0 * g } v -= pkl * g } }
        w[i * dim + j] = v; w[j * dim + i] = v } }
    // horizontal basis H (orth. complement of Q), 𝒲_h = Hᵀ𝒲H
    let mut hb: Vec<Vec<f64>> = vec![];
    for i in 0..dim { let mut x = vec![0.0; dim]; x[i] = 1.0;
        for _ in 0..2 { for qj in q.iter().chain(hb.iter()) { let d = dotr(qj, &x); for k in 0..dim { x[k] -= d * qj[k] } } }
        let nn = dotr(&x, &x).sqrt(); if nn > 1e-6 { hb.push(x.iter().map(|y| y / nn).collect()) } }
    let nh = hb.len(); assert_eq!(nh + r, dim);
    let wh_cols: Vec<Vec<f64>> = hb.iter().map(|h| (0..dim).map(|x| dotr(&w[x * dim..(x + 1) * dim], h)).collect()).collect();
    let mut wh = vec![0.0; nh * nh]; for a in 0..nh { for b in a..nh { let v = dotr(&hb[a], &wh_cols[b]); wh[a * nh + b] = v; wh[b * nh + a] = v } }
    let ev = jacobi(wh, nh);
    (ev[0], ev[nh / 2], w)
}
fn rho_scan() {
    let mut rng = Rng(0x9E3779B97F4A7C15);
    let groups: Vec<(&str, Vec<M>)> = vec![("SU(2)", su(2)), ("SU(3)", su(3)), ("G2", g2())];
    println!("ρ_geo = inf_hor 𝒱(X,X)/|X|², normalised by Ric/d_max (Owner bound ⇒ ≥ 1); 5 configs each: min / median over configs of (min eig), and median eig");
    for (gname, t) in &groups {
        let n = t[0].n; let dg = t.len();
        let w = t.iter().fold(M::z(n), |a, x| a.add(x, rng.n())); let c_adj = t.iter().map(|x| { let b = br(&w, x); ip(&b, &b) }).sum::<f64>() / ip(&w, &w);
        let ricn = c_adj / 4.0;
        let cases: Vec<(usize, usize)> = if *gname == "SU(2)" { vec![(2, 3), (2, 4), (2, 6), (2, 8), (3, 3), (3, 4)] } else { vec![(2, 3), (2, 4)] };
        for (d, l) in cases {
            let lat = torus(l, d); let ne = lat.edges.len();
            for &amp in &[0.1, 0.5, 2.5] {
                let mut mins = vec![]; let mut meds = vec![];
                for _ in 0..5 { let us: Vec<M> = (0..ne).map(|_| t.iter().fold(M::z(n), |a, x| a.add(x, amp * rng.n())).exp()).collect();
                    let (mn, md) = rho_geo(t, &lat, &us); mins.push(mn / (ricn / lat.dmax as f64)); meds.push(md / (ricn / lat.dmax as f64)); }
                mins.sort_by(|a, b| a.partial_cmp(b).unwrap()); meds.sort_by(|a, b| a.partial_cmp(b).unwrap());
                println!("{gname:<5} {d}D L{l} dim_h={:<4} amp {amp:<4} | ρ·d/Ric min {:.3}  med {:.3} | median-eig·d/Ric {:.3}", ne * dg - lat.nv * dg + 0, mins[0], mins[2], meds[2]);
                assert!(mins[0] >= 1.0 - 1e-6, "Owner bound violated");
            }
        }
    }
}
