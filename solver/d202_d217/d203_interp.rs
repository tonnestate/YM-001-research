// D207: |g''(0)| <= 4E/h^2 + H h^2/12, E = sup_{|s|<=h0}|g|, H = sup_{|s|<=h0}|g''''|, h <= h0.
// Testfunktionen g(s) = sum a_k sin(w_k s + p_k) (+ Polynome), Suprema auf feinem Gitter.
fn main() {
    let mut seed: u64 = 7; let mut rnd = || { seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); (seed >> 11) as f64 / (1u64 << 53) as f64 };
    let (mut viol, mut worst, mut n) = (0, 0.0f64, 0);
    for _ in 0..3000 {
        let k = 1 + (rnd() * 5.0) as usize;
        let terms: Vec<(f64, f64, f64)> = (0..k).map(|_| (rnd() * 2.0 - 1.0, rnd() * 20.0, rnd() * 6.3)).collect();
        let c2 = rnd() * 2.0 - 1.0; let c4 = rnd() * 2.0 - 1.0;
        let g = |s: f64| terms.iter().map(|&(a, w, p)| a * (w * s + p).sin()).sum::<f64>() + c2 * s * s + c4 * s.powi(4);
        let g2 = |s: f64| terms.iter().map(|&(a, w, p)| -a * w * w * (w * s + p).sin()).sum::<f64>() + 2.0 * c2 + 12.0 * c4 * s * s;
        let g4 = |s: f64| terms.iter().map(|&(a, w, p)| a * w.powi(4) * (w * s + p).sin()).sum::<f64>() + 24.0 * c4;
        let h0 = 0.05 + rnd();
        let (mut e, mut hh) = (0.0f64, 0.0f64);
        for i in 0..=4000 { let s = -h0 + 2.0 * h0 * i as f64 / 4000.0; e = e.max(g(s).abs()); hh = hh.max(g4(s).abs()); }
        for j in 1..=20 { let h = h0 * j as f64 / 20.0; let b = 4.0 * e / (h * h) + hh * h * h / 12.0; let r = g2(0.0).abs() / b; n += 1; worst = worst.max(r); if r > 1.0 + 1e-6 { viol += 1; } }
    }
    println!("Interpolation: Faelle {n}, Verletzungen {viol}, max |g''(0)|/Schranke = {worst:.4}");
    // Ratenwahl h = h0 e^{-kn/4}: 4C e^{-kn}/h^2 + 2eps h^2/12 = (4C/h0^2 + eps h0^2/6) e^{-kn/2}
    let (c, eps, h0) = (3.0f64, 0.7f64, 0.3f64); let mut maxd = 0.0f64;
    for &kn in &[1.0f64, 10.0, 100.0] { let h = h0 * (-kn / 4.0).exp(); let lhs = 4.0 * c * (-kn as f64).exp() / (h * h) + 2.0 * eps * h * h / 12.0; let rhs = (4.0 * c / (h0 * h0) + eps * h0 * h0 / 6.0) * (-kn / 2.0).exp(); maxd = maxd.max((lhs / rhs - 1.0).abs()); }
    println!("Ratenformel: max relative Abweichung {maxd:.2e}");
}
