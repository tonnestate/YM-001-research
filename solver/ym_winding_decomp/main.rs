// T199 check: E0(L) = L^3 φ − L^2 σ_A(L) − L σ_B(L) − σ_C(L) for the Euclidean-lattice Gaussian scalar.
// ω(k) = 2 asinh(½ sqrt(M² + Σ 4 sin²(k_i/2))); E0(L) = ½ Σ_{k ∈ (2π/L)Z_L^3} ω (extensive const omitted);
// σ_X = −Σ_discrete ∫_continuous log(1 − e^{−Lω}) (normalised measures dk/2π). Trapezoid, N points (periodic ⇒ spectral accuracy).
use std::f64::consts::PI;
fn om(m: f64, k: [f64; 3]) -> f64 {
    let q: f64 = k.iter().map(|x| 4.0 * (x / 2.0).sin().powi(2)).sum();
    2.0 * (0.5 * (m * m + q).sqrt()).asinh()
}
fn grid(n: usize) -> Vec<f64> { (0..n).map(|j| 2.0 * PI * j as f64 / n as f64).collect() }
fn main() {
    let nq = 128usize;
    let g = grid(nq);
    for &m in &[0.5f64, 0.2] {
        let mut phi = 0.0; // ½∫ω
        for a in &g { for b in &g { for c in &g { phi += 0.5 * om(m, [*a, *b, *c]); } } }
        phi /= (nq * nq * nq) as f64;
        for &l in &[2usize, 4, 8, 16] {
            let lf = l as f64;
            let d = grid(l);
            let f = |w: f64| -(-(-lf * w).exp()).ln_1p();
            let mut e0 = 0.0;
            for a in &d { for b in &d { for c in &d { e0 += 0.5 * om(m, [*a, *b, *c]); } } }
            let mut sa = 0.0;
            for a in &g { for b in &g { for c in &g { sa += f(om(m, [*a, *b, *c])); } } }
            sa /= (nq * nq * nq) as f64;
            let mut sb = 0.0;
            for a in &d { for b in &g { for c in &g { sb += f(om(m, [*a, *b, *c])); } } }
            sb /= (nq * nq) as f64;
            let mut sc = 0.0;
            for a in &d { for b in &d { for c in &g { sc += f(om(m, [*a, *b, *c])); } } }
            sc /= nq as f64;
            let rhs = lf.powi(3) * phi - lf * lf * sa - lf * sb - sc;
            println!("M={m} L={l} E0={e0:.12} rhs={rhs:.12} resid={:.2e} sA={sa:.4e} sB={sb:.4e} sC={sc:.4e} bound8={:.4e}",
                     e0 - rhs, 8.0 * (lf * lf * sa + lf * sb + sc));
        }
    }
}
