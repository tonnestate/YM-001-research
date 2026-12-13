//! T151 control: exact vacuum-relative heat trace of free lattice Maxwell (non-compact U(1)) on the torus
//! of side ℓ=1 with M sites (a=1/M), 2 transverse polarizations per k≠0 (zero modes excluded; see T151).
//! ln(1+R_exc(t)) = -2 Σ_{k≠0} ln(1-e^{-t ω_k}),  ω_k = (2/a) sqrt(Σ sin²(π n_i/M)).
//! Checks the owner's split R_exc(ℓ) <= Σ_{ΔE<=E*} e^{-ℓΔE} + e^{-(ℓ-t0)E*} R_exc(t0) exactly.
fn omegas(m: usize) -> Vec<f64> {
    let a = 1.0 / m as f64; let mut w = Vec::new();
    for x in 0..m { for y in 0..m { for z in 0..m {
        if x + y + z == 0 { continue; }
        let s: f64 = [x, y, z].iter().map(|&n| (std::f64::consts::PI * n as f64 / m as f64).sin().powi(2)).sum();
        let o = 2.0 / a * s.sqrt(); w.push(o); w.push(o); // 2 polarizations
    }}}
    w.sort_by(|a, b| a.partial_cmp(b).unwrap()); w
}
fn ln1r(w: &[f64], t: f64) -> f64 { -w.iter().map(|o| (-(t * o)).exp_m1().neg().ln()).sum::<f64>() }
trait Neg { fn neg(self) -> f64; } impl Neg for f64 { fn neg(self) -> f64 { -self } }
// exact low-energy sum Σ_{0<ΔE<=E*} e^{-ℓΔE} over Fock states (multisets of modes), and their count
fn low(w: &[f64], estar: f64, l: f64) -> (f64, u64) {
    fn rec(w: &[f64], start: usize, e: f64, estar: f64, l: f64, acc: &mut (f64, u64)) {
        for i in start..w.len() { let e2 = e + w[i]; if e2 > estar { break; } acc.0 += (-l * e2).exp(); acc.1 += 1; rec(w, i, e2, estar, l, acc); }
    }
    let mut acc = (0.0, 0u64); rec(w, 0, 0.0, estar, l, &mut acc); acc
}
fn main() {
    let two_pi = 2.0 * std::f64::consts::PI;
    println!("(A) a-uniformity of ln(1+R_exc(t)) at fixed PHYSICAL t (ℓ=1):");
    println!("{:>4} {:>12} {:>12} {:>12} {:>14}", "M", "t=1", "t=0.5", "t=0.25", "t=2a (lattice)");
    let mut prev = 0.0;
    for &m in &[4usize, 8, 16, 32, 64] {
        let w = omegas(m); let a = 1.0 / m as f64;
        let v = [ln1r(&w, 1.0), ln1r(&w, 0.5), ln1r(&w, 0.25), ln1r(&w, 2.0 * a)];
        println!("{:>4} {:>12.6} {:>12.6} {:>12.4} {:>14.2}", m, v[0], v[1], v[2], v[3]);
        if m >= 32 { assert!((v[0] - prev).abs() < 1e-3); } prev = v[0];
    }
    println!("    continuum Stefan-Boltzmann scale for t=0.25: (π²/45)/t³ = {:.2}", std::f64::consts::PI.powi(2) / 45.0 / 0.25f64.powi(3));
    println!("(B) owner split at ℓ=1, t0, E*  (M=32):");
    let w = omegas(32); let exact = ln1r(&w, 1.0).exp_m1();
    for &(t0, ks) in &[(0.5, 1.5f64), (0.5, 2.5), (0.25, 2.5), (0.5, 3.5)] {
        let estar = ks * two_pi; let (lo, n) = low(&w, estar, 1.0);
        let tail = (-(1.0 - t0) * estar).exp() * ln1r(&w, t0).exp_m1();
        println!("  t0={t0} E*={ks}·2π: N(E*)={n:>8}  low={lo:.4e}  tail bound={tail:.4e}  sum={:.4e}  exact R_exc={exact:.4e}", lo + tail);
        assert!(lo + tail >= exact * (1.0 - 1e-12) && lo <= exact);
    }
    println!("(C) Satz 61: ln(1+R_exc(t0)) <= f(t0) = -ln P(T^t0) and N(E) <= e^(t0 E)(e^f(t0) - 1)  (M=32):");
    for &t0 in &[0.25f64, 0.5, 1.0] {
        let f = 2.0 * ln1r(&w, t0) - ln1r(&w, 2.0 * t0);
        let r = ln1r(&w, t0);
        let e = 2.5 * two_pi; let (_, n) = low(&w, e, 1.0);
        let nb = (t0 * e).exp() * f.exp_m1();
        println!("  t0={t0}: ln(1+R)={r:.4}  f={f:.4}  2f={:.4}   N(2.5·2π)={n} <= {nb:.3e}", 2.0 * f);
        assert!(r <= f + 1e-12 && f <= 2.0 * r + 1e-12 && (n as f64) <= nb);
    }
}
