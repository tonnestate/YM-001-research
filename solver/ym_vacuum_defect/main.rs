// T198 control: vacuum-energy doubling defect V(L) = 8 log λ0(L) − log λ0(2L)
// for the Euclidean-lattice free scalar, log λ0(L) = −½ Σ_k ω(k) (+ extensive const, cancels),
// 2 sinh(ω/2) = sqrt(M² + 4 Σ_i sin²(π k_i / L)). M = 0: zero mode k = 0 excluded.
fn e0(l: usize, m: f64) -> f64 {
    let s: Vec<f64> = (0..l).map(|k| (std::f64::consts::PI * k as f64 / l as f64).sin().powi(2)).collect();
    let mut sum = 0.0f64; // Kahan summation
    let mut c = 0.0f64;
    for a in 0..l { for b in 0..l { for d in 0..l {
        if m == 0.0 && a == 0 && b == 0 && d == 0 { continue; }
        let q = (m * m + 4.0 * (s[a] + s[b] + s[d])).sqrt();
        let w = 2.0 * (q / 2.0).asinh();
        let y = 0.5 * w - c; let t = sum + y; c = (t - sum) - y; sum = t;
    }}}
    sum
}
fn main() {
    for &m in &[0.0f64, 0.001, 0.5] {
        let mut l = 4;
        while l <= 128 {
            let v = -8.0 * e0(l, m) + e0(2 * l, m);
            println!("M={m} L={l} V={v:.10e} L*V={:.8}", l as f64 * v);
            l *= 2;
        }
    }
}
