// D262: collective colour decoherence — exact twirl lemma, SU(2) one-link factor,
// analysis of published lattice data (static sources, Coulomb gauge; EXTERN numbers).
// Build: rustc -O --edition 2021 dec.rs -o /tmp/dec && /tmp/dec
use std::f64::consts::PI;

#[derive(Clone, Copy)]
struct C { r: f64, i: f64 }
fn c(r: f64, i: f64) -> C { C { r, i } }
fn add(a: C, b: C) -> C { c(a.r + b.r, a.i + b.i) }
fn mul(a: C, b: C) -> C { c(a.r * b.r - a.i * b.i, a.r * b.i + a.i * b.r) }
fn conj(a: C) -> C { c(a.r, -a.i) }

struct Rng(u64);
impl Rng {
    fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; (self.0 >> 11) as f64 / (1u64 << 53) as f64 }
    fn g(&mut self) -> f64 { let (a, b) = (self.u().max(1e-300), self.u()); (-2.0 * a.ln()).sqrt() * (2.0 * PI * b).cos() }
}
// Haar SU(2) from unit quaternion
fn su2(r: &mut Rng) -> [[C; 2]; 2] {
    let q: Vec<f64> = (0..4).map(|_| r.g()).collect();
    let n = q.iter().map(|x| x * x).sum::<f64>().sqrt();
    let (a, b, cc, d) = (q[0] / n, q[1] / n, q[2] / n, q[3] / n);
    [[c(a, d), c(cc, b)], [c(-cc, b), c(a, -d)]]
}
// Kronecker U ⊗ conj(U), 4x4
fn kron(u: &[[C; 2]; 2]) -> [[C; 4]; 4] {
    let mut k = [[c(0.0, 0.0); 4]; 4];
    for i in 0..2 { for j in 0..2 { for a in 0..2 { for b in 0..2 {
        k[2 * i + a][2 * j + b] = mul(u[i][j], conj(u[a][b]));
    }}}}
    k
}
fn mm(a: &[[C; 4]; 4], b: &[[C; 4]; 4]) -> [[C; 4]; 4] {
    let mut o = [[c(0.0, 0.0); 4]; 4];
    for i in 0..4 { for j in 0..4 { let mut s = c(0.0, 0.0); for k in 0..4 { s = add(s, mul(a[i][k], b[k][j])); } o[i][j] = s; } }
    o
}
fn dag(a: &[[C; 4]; 4]) -> [[C; 4]; 4] { let mut o = *a; for i in 0..4 { for j in 0..4 { o[i][j] = conj(a[j][i]); } } o }

// modified Bessel I_n by series
fn bi(n: i32, t: f64) -> f64 {
    let mut term = (t / 2.0).powi(n) / (1..=n).map(|k| k as f64).product::<f64>();
    let mut s = term;
    for k in 1..400 { term *= (t / 2.0).powi(2) / (k as f64 * (k + n) as f64); s += term; if term < 1e-18 * s { break; } }
    s
}
// SU(2) one-link law density e^{t cos th} sin^2 th: <sin^2 th> by Simpson
fn sin2_quad(t: f64) -> f64 {
    let m = 20000; let h = PI / m as f64; let (mut num, mut den) = (0.0, 0.0);
    for k in 0..=m { let th = k as f64 * h; let w = if k == 0 || k == m { 1.0 } else if k % 2 == 1 { 4.0 } else { 2.0 };
        let base = (t * (th.cos() - 1.0)).exp() * th.sin().powi(2); num += w * base * th.sin().powi(2); den += w * base; }
    num / den
}

fn main() {
    // ---- P1: twirl lemma, SU(2), Monte Carlo
    let mut r = Rng(0x9E3779B97F4A7C15);
    let v = su2(&mut r);
    let trv = add(v[0][0], v[1][1]);
    // |s> = (|00>+|11>)/sqrt2 in the U⊗Ū basis; X = (V⊗1)|s><s|(V⊗1)^†
    let mut psi = [c(0.0, 0.0); 4];
    for i in 0..2 { for a in 0..2 { psi[2 * i + a] = c(v[i][a].r / 2f64.sqrt(), v[i][a].i / 2f64.sqrt()); } }
    let mut x = [[c(0.0, 0.0); 4]; 4];
    for i in 0..4 { for j in 0..4 { x[i][j] = mul(psi[i], conj(psi[j])); } }
    let n = 400_000; let mut tw = [[c(0.0, 0.0); 4]; 4];
    for _ in 0..n { let k = kron(&su2(&mut r)); let y = mm(&mm(&k, &x), &dag(&k));
        for i in 0..4 { for j in 0..4 { tw[i][j] = add(tw[i][j], c(y[i][j].r / n as f64, y[i][j].i / n as f64)); } } }
    let nn = 2.0f64; let fp = ((trv.r * trv.r + trv.i * trv.i) - 1.0) / (nn * nn - 1.0);
    // predicted isotropic: Fp*P + (1-Fp) I/4, P = |s><s|
    let mut dev: f64 = 0.0;
    for i in 0..4 { for j in 0..4 {
        let si = if i == 0 || i == 3 { 1.0 / 2f64.sqrt() } else { 0.0 }; let sj = if j == 0 || j == 3 { 1.0 / 2f64.sqrt() } else { 0.0 };
        let pred = fp * si * sj + if i == j { (1.0 - fp) / 4.0 } else { 0.0 };
        dev = dev.max(((tw[i][j].r - pred).powi(2) + tw[i][j].i.powi(2)).sqrt());
    }}
    println!("P1 twirl SU(2): |trV|^2={:.6} F'={:.6} max|twirl - isotropic|={:.3e} (n={})", trv.r * trv.r + trv.i * trv.i, fp, dev, n);

    // ---- P2: SU(2) one-link factor c(t) = <chi_adj>/3 = 1 - (4/3)<sin^2 th> = 1 - 4 I2/(t I1)
    println!("P2 SU(2) c(t)=1-4I2(t)/(tI1(t)):   t   closed   quad   |diff|   t(1-c)");
    let mut maxd: f64 = 0.0;
    for &t in &[0.01f64, 0.5, 1.0, 1.19, 2.0, 4.0, 8.0, 12.0, 24.0, 36.0] {
        let cl = 1.0 - 4.0 * bi(2, t) / (t * bi(1, t)); let q = 1.0 - 4.0 / 3.0 * sin2_quad(t);
        maxd = maxd.max((cl - q).abs());
        println!("   {:6.2} {:+.10} {:+.10} {:.1e} {:.4}", t, cl, q, (cl - q).abs(), t * (1.0 - cl));
    }
    println!("P2 max|closed-quad| = {:.2e}; Haar limit c(0)=0 (|s> fully decohered to I/4)", maxd);

    // ---- P3: published data (EXTERN, quenched SU(3), Wilson, Coulomb gauge)
    let (a_fit, a_err, b_fm) = (1.505f64, 0.049f64, 1.347f64); // 1910.00859 eq. (30),(31)
    println!("P3 1910.00859: F(R)=A e^(-BR), A={}({}), B={} fm^-1; independent-link model requires A=1: pull={:.1} sigma", a_fit, a_err, b_fm, (a_fit - 1.0) / a_err);
    for &(beta, a) in &[(5.7f64, 0.18f64), (5.8, 0.14), (6.0, 0.10)] {
        let ba = b_fm * a; println!("   beta={} a={} fm: B*a={:.4} -> effective per-link factor e^(-Ba)={:.4}", beta, a, ba, (-ba).exp());
    }
    // R where F crosses 1 in the fit (fit invalid below): R0 = ln A / B
    println!("   fit form F=1 at R0=lnA/B={:.3} fm  (short-distance regime non-exponential)", a_fit.ln() / b_fm);
    // 2411.13833 Table I, beta=5.8, a=0.14 fm, 32^3 (L=4.5 fm < 5 fm: finite-volume bias upward)
    let ch = [("Sg+", 0.200, 0.005), ("Sg+'", 0.489, 0.021), ("Pu", 0.211, 0.002), ("Pu'", 0.338, 0.005), ("Dg", 0.322, 0.002), ("Dg'", 0.418, 0.001)];
    let b0 = ch[0].1; let bp = ch[2].1;
    for (nm, b, e) in ch.iter() {
        println!("   2411.13833 {:5} B*a={:.3}({:.3}) B={:.3} fm^-1 = {:.0} MeV  B/B(Sg+)={:.2}  (B-B(Sg+))/(B(Pu)-B(Sg+))={:.1}", nm, b, e, b / 0.14, b / 0.14 * 197.327, b / b0, (b - b0) / (bp - b0));
    }

    // ---- P4: commutant dimensions = sum of squared multiplicities
    for (g, mult) in [("SU(2) 2x2=1+3", vec![1, 1]), ("SU(3) 3x3bar=1+8", vec![1, 1]), ("G2 7x7=1+7+14+27", vec![1, 1, 1, 1])] {
        println!("P4 {}: dim commutant = {}; free parameters of twirled state = {}", g, mult.iter().map(|m: &i32| m * m).sum::<i32>(), mult.iter().map(|m: &i32| m * m).sum::<i32>() - 1);
    }
    // dims check 1+7+14+27=49, 1+8=9
    assert_eq!(1 + 7 + 14 + 27, 49); assert_eq!(1 + 8, 9);

    // ---- P5: Casimir ratios C_A/C_F and G2 string-tension data (0807.1390 Tables VI, VII)
    for (g, ca, cf) in [("SU(2)", 2.0f64, 0.75f64), ("SU(3)", 3.0, 4.0 / 3.0), ("G2 (C_7=2 norm.)", 4.0, 2.0)] {
        println!("P5 {} C_A/C_F = {:.4}", g, ca / cf);
    }
    for (b, r1, e1, r2, e2) in [(9.5, 1.883, 0.035, 1.866, 0.034), (9.6, 1.942, 0.040, 1.960, 0.030), (9.7, 1.962, 0.057, 2.015, 0.040)] {
        println!("   G2 beta={} sigma_14/sigma_7: tmin1 {:.3}({:.3}) dev {:+.1}%  tmin2 {:.3}({:.3}) dev {:+.1}%", b, r1, e1, (r1 / 2.0 - 1.0) * 100.0, r2, e2, (r2 / 2.0 - 1.0) * 100.0);
    }
}
