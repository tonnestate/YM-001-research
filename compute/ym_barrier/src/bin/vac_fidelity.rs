// T147 Satz 49 check: free scalar on periodic n^3 lattice, fixed physical m*l = 4 (m a = 4/n).
// Fidelity F = |<prod Gaussian width c | vacuum>|^2 = prod_k 2 sqrt(c w_k)/(c+w_k), maximized over c.
// Satz 49: R(v) >= (1-F)(1-mu)/(F+mu(1-F)); target R <= 7.415e-5 needs F >= 1 - O(1e-4).
fn main() {
    let ml = 4.0f64;
    for &n in &[2usize, 4, 8, 16, 32, 64] {
        let m = ml / n as f64;
        let mut w = Vec::with_capacity(n * n * n);
        for a in 0..n { for b in 0..n { for c in 0..n {
            let s: f64 = [a, b, c].iter().map(|&j| { let t = (std::f64::consts::PI * j as f64 / n as f64).sin(); 4.0 * t * t }).sum();
            w.push((m * m + s).sqrt());
        }}}
        let logf = |c: f64| w.iter().map(|&x| (2.0 * (c * x).sqrt() / (c + x)).ln()).sum::<f64>();
        // golden-section on log c
        let (mut lo, mut hi) = ((m).ln() - 1.0, (13.0f64).sqrt().ln() + 1.0);
        for _ in 0..200 { let m1 = lo + (hi - lo) * 0.382; let m2 = lo + (hi - lo) * 0.618; if logf(m1.exp()) < logf(m2.exp()) { lo = m1 } else { hi = m2 } }
        let lf = logf(lo.exp());
        let f = lf.exp();
        // mu = e^{-l*m} (gap in units of 1/l: l*E1 = m l = 4)
        let mu = (-ml).exp();
        let rmin = (1.0 - f) * (1.0 - mu) / (f + mu * (1.0 - f));
        println!("n={n:3} sites={:7} best logF={lf:.4e} (per site {:.4e})  R(v)>= {rmin:.3e}", n * n * n, lf / (n * n * n) as f64);
    }
}
