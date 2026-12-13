// D205: (1) W_m <= 33/32 W_{m+1} + d_m, W_N=0, d_i = C e^{-x sqrt(D_i)}, D_i=3^i: W_m <= 2C e^{-x sqrt(D_m)} falls x(sqrt3-1) >= ln(33/16)
// (2) Linienabschaetzung: sum_k |c_k| R^k <= M, t <= R  =>  sum_k |c_k| t^k <= M t / R  (auch hoehere Koeffizienten)
fn main() {
    let x0 = (33.0f64 / 16.0).ln() / (3f64.sqrt() - 1.0);
    let mut worst = 0.0f64; let mut viol = 0;
    for &fx in &[1.0f64, 1.5, 4.0, 20.0] { let x = fx * x0; for &n in &[5usize, 10, 20] {
        // skaliert: S_m = W_m e^{x sqrt D_m}
        let sd: Vec<f64> = (0..=n).map(|i| 3f64.powf(i as f64 / 2.0)).collect();
        let mut s = 0.0f64; // S_N = 0
        for m in (0..n).rev() { s = 33.0 / 32.0 * s * (-x * (sd[m + 1] - sd[m])).exp() + 1.0; let r = s / 2.0; worst = worst.max(r); if r > 1.0 + 1e-12 { viol += 1; } }
    }}
    println!("(1) x_min = {x0:.6}; Verletzungen W_m <= 2C e^(-x sqrt D_m): {viol}, max W/(2C e^..) = {worst:.4}");
    // (2) zufaellige nichtnegative Koeffizienten (LCG), Normierung sum |c_k| R^k = M = 1
    let mut seed: u64 = 12345; let mut rnd = || { seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); (seed >> 11) as f64 / (1u64 << 53) as f64 };
    let mut v2 = 0; let mut w2 = 0.0f64;
    for _ in 0..2000 { let r = 1.0 + 10.0 * rnd(); let c: Vec<f64> = (1..=30).map(|k| rnd() / r.powi(k)).collect();
        let m: f64 = c.iter().enumerate().map(|(i, ck)| ck * r.powi(i as i32 + 1)).sum();
        for j in 0..20 { let t = r * j as f64 / 19.0; let lhs: f64 = c.iter().enumerate().map(|(i, ck)| ck * t.powi(i as i32 + 1)).sum(); let rat = lhs / (m * t / r).max(1e-300); if t > 0.0 { w2 = w2.max(rat); if rat > 1.0 + 1e-12 { v2 += 1; } } } }
    println!("(2) Linienabschaetzung: Verletzungen {v2}, max Verhaeltnis {w2:.4}");
}
