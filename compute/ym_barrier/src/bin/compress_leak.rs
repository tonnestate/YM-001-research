// T148 dichotomy demo (exactly solvable): N independent UV modes, per time step T_k = diag(1, q) (q = e^{-a w}),
// n = l/a time steps. Isometry W keeps per mode the unit vector u=(sqrt F, sqrt(1-F)) (vacuum fidelity F).
// Exact:  -log P(A)   = sum_k [2 log(1+q^n) - log(1+q^{2n})]           (UV modes barely hurt purity)
// Bound:  R = Tr A/Tr B - 1 = prod (1+q^n)/(F+(1-F)q)^n - 1         (extensive vacuum mismatch)
// Ratio route (exact cancellation): log P(A) - log P(B) = psi(2n) - 2 psi(n), linear part cancels.
fn main() {
    let (q, n) = ((-1.0f64).exp(), 32.0f64);
    println!("q=e^-1, n=32 (l/a); target -log Q <= 2.22e-3");
    for &infid in &[1e-3f64, 1e-6, 1e-9] {
        let f = 1.0 - infid;
        for &nm in &[1e2f64, 1e4, 1e6] {
            let neglogp = nm * (2.0 * (1.0 + q.powf(n)).ln() - (1.0 + q.powf(2.0 * n)).ln());
            let log1pr = nm * ((1.0 + q.powf(n)).ln() - n * (f + (1.0 - f) * q).ln());
            println!("  1-F={infid:.0e} N={nm:.0e}: exact -logP(A)={neglogp:.3e}   certificate 2log(1+R)={:.3e}", 2.0 * log1pr);
        }
    }
}
