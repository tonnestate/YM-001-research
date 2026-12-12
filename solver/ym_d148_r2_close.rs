// D148: explicit cutoff-uniform scalar defect E and overlap check for R2.
// r_m = mismatch class of the reset (supports nonwrapping on L_q=2L_p, wrapping on L_p; q_f=0 on wrapping):
//   |r_m| <= (eps_pre/t^2) e^{-(sigma+3) R_m} <= beta_m^{-1/10}/64 * e^{-3 R_m}   (sigma>=0, (13.14),(13.11), Z.15015)
// R_m >= X_m/(20 B_m), X_m = L_p D_m, wrapping <=> 10 dist >= X_m, dist <= 2 B cov.
// beta_m = betabar + kappa ln D_m (s_m = ln D_m), B_m = ceil(ln(beta_m)^2), D_m >= 3^m D_0,
// X_0 = L_p D_0 >= 100(B_0+1) (Table 3). psi(X) = X/(20 B(X)) is increasing in X, so D_m=3^m D_0 is worst case.
fn bm(beta: f64) -> f64 { (beta.ln().powi(2)).ceil() }
fn main() {
    let betabar = 2f64.powi(224);
    for kappa in [11.0 / (12.0 * std::f64::consts::PI.powi(2)), 10.0] {
        let b0 = bm(betabar);
        let x0 = 100.0 * (b0 + 1.0); // minimal admissible L_p D_0
        let mut e = 0.0f64;
        let mut rmin = f64::INFINITY;
        for m in 0..60 {
            let lnd = (m as f64) * 3f64.ln() + x0.ln() * 0.0; // D_0 >= 1 => ln D_m >= m ln 3 (worst case)
            let beta = betabar + kappa * lnd;
            let x = x0 * 3f64.powi(m);
            let r = x / (10.0 * (2.0 * bm(beta) + 1.0)); // dist <= (2B+1) cov (Z.3552)
            rmin = rmin.min(r);
            e += beta.powf(-0.1) / 64.0 * (-3.0 * r).exp();
        }
        let s = 9.47e-7; // D143/D146 (=Owner S)
        let u = 4.0 / 3.0 * e; // F = 0 (D147-Nachtrag)
        let bmin = betabar.powf(31.0 / 32.0);
        let w = bmin / 96.0;
        println!("kappa={:.3}: B0={} R_min={:.2} E<={:.3e} U<={:.3e} bmin/48={:.3e} |s_q|<={:.3e} S={}",
                 kappa, b0, rmin, e, u, bmin / 48.0, u / w, s);
        assert!(u < bmin / 48.0);
        assert!(rmin >= 4.9);
    }
    // control: without the exponential factor the scalar defect bound grows with N (non-uniform)
    let mut crude = 0.0; for m in 0..1_000_000u64 { crude += (betabar + 0.1 * m as f64).powf(-0.1) / 64.0; }
    println!("control (no wrap factor, N=1e6): {:.3e} -- grows ~N", crude);
    println!("ok");
}
