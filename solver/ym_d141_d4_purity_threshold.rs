// D141 (2026-12-12): D4 as a purity functional; model threshold in l*sqrt(sigma). No simulation.
// Exact (lattice): Q4 = P1^8 P2^4 P3^2 P4, P_k = Tr T_k^{2m} / (Tr T_k^m)^2, invariant under T_k -> c T_k
// (all scalar normalizations, vacuum and Casimir energies cancel). Hence D4 = -log Q4 depends only on the
// normalized spectra {E_i - E_0} of four spatial boxes: (x,x,x), (2x,x,x), (2x,2x,x), (2x,2x,2x), time x and 2x.
// Model spectrum (units sqrt(sigma)=1; INPUTS EMPIRICAL/EXTERN, not proven):
//   centre/electric-flux sectors e in Z2^3\{0}: E = sum_{d: e_d=1} E_NG(L_d), E_NG(L) = sqrt(L^2 - pi/3);
//   trivial sector: 0++ (M0) at rest and with lowest momenta, 2++ (M2, mult 5).
fn purity(l: [f64; 3], t: f64, m0: f64, m2: f64) -> f64 {
    let pi = std::f64::consts::PI; let mut lev: Vec<(f64, f64)> = vec![(0.0, 1.0)];
    for e in 1..8u32 { let mut en = 0.0; for d in 0..3 { if e >> d & 1 == 1 { en += (l[d]*l[d] - pi/3.0).max(0.0).sqrt(); } } lev.push((en, 1.0)); }
    lev.push((m0, 1.0)); lev.push((m2, 5.0));
    for d in 0..3 { let p = 2.0*pi/l[d]; lev.push(((m0*m0 + p*p).sqrt(), 2.0)); }
    let z = |s: f64| lev.iter().map(|(e, g)| g * (-s*e).exp()).sum::<f64>();
    z(2.0*t) / (z(t)*z(t))
}
fn d4(x: f64, m0: f64, m2: f64) -> f64 {
    let shapes = [[x, x, x], [2.0*x, x, x], [2.0*x, 2.0*x, x], [2.0*x, 2.0*x, 2.0*x]]; let w = [8.0, 4.0, 2.0, 1.0];
    (0..4).map(|k| -w[k] * purity(shapes[k], x, m0, m2).ln()).sum()
}
fn main() {
    let thr = (450.0f64/449.0).ln();
    // control: two-level identity -log P = log(1+e^{-e})^2/(1+e^{-2e}) at e -> 0 gives ln 2
    let p0 = { let e = 1e-9f64; (1.0 + (-2.0*e).exp()) / (1.0 + (-e).exp()).powi(2) }; assert!((-p0.ln() - 2f64.ln()).abs() < 1e-6);
    println!("threshold ln(450/449) = {thr:.6e}; control -log P(degenerate 2-level) = {:.6} (ln2)", -p0.ln());
    for (m0, m2) in [(3.7, 5.5), (3.5, 5.2), (4.0, 6.0)] {
        let mut x = 1.2; while d4(x, m0, m2) > thr { x += 0.001; }
        print!("M0/sqrt(s)={m0}, M2={m2}: x* = l*sqrt(sigma) = {x:.3};  D4 at x=2,3,4,5:");
        for xx in [2.0, 3.0, 4.0, 5.0] { print!(" {:.3e}", d4(xx, m0, m2)); } println!();
    }
}
