// D210: sup_i sum_j |(T^h)_ij| <= p(2 ceil(v h)+1)^d q^h + C' 2^{-h}, v = 2 log(2 C_th)/th, d=1.
// T = I - A/S, A symmetrisch, gebaendert (Breite 3), Gershgorin: Spektrum in [lam, S] => ||T|| <= q = 1 - lam/S.
fn main() {
    let n = 400usize; let mut seed: u64 = 3;
    let mut rnd = || { seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); (seed >> 11) as f64 / (1u64 << 53) as f64 };
    let (mut viol, mut worst, mut hcrit_max) = (0, 0.0f64, 0usize);
    for _ in 0..20 {
        let w = 3usize; let mut a = vec![vec![0.0f64; n]; n];
        for i in 0..n { for k in 1..=w { if i + k < n { let x = (rnd() - 0.5) * 0.6 / k as f64; a[i][i + k] = x; a[i + k][i] = x; } } }
        for i in 0..n { let off: f64 = (0..n).filter(|&j| j != i).map(|j| a[i][j].abs()).sum(); a[i][i] = off + 0.2 + rnd(); }
        let lam = (0..n).map(|i| a[i][i] - (0..n).filter(|&j| j != i).map(|j| a[i][j].abs()).sum::<f64>()).fold(f64::MAX, f64::min);
        let s = (0..n).map(|i| a[i][i] + (0..n).filter(|&j| j != i).map(|j| a[i][j].abs()).sum::<f64>()).fold(0.0, f64::max);
        let q = 1.0 - lam / s;
        let t: Vec<Vec<f64>> = (0..n).map(|i| (0..n).map(|j| (if i == j { 1.0 } else { 0.0 }) - a[i][j] / s).collect()).collect();
        let th = 1.0f64;
        let cth = (0..n).map(|i| (0..n).map(|j| t[i][j].abs() * (th * (i as f64 - j as f64).abs()).exp()).sum::<f64>()).fold(0.0, f64::max);
        let v = 2.0 * (2.0 * cth).ln() / th;
        let mut p = t.clone(); let mut hc = 0usize;
        for h in 1..=60usize {
            if h > 1 { let mut np = vec![vec![0.0; n]; n]; for i in 0..n { for k in i.saturating_sub(w * h)..(i + w * h + 1).min(n) { if p[i][k] == 0.0 { continue; } for j in k.saturating_sub(w)..(k + w + 1).min(n) { np[i][j] += p[i][k] * t[k][j]; } } } p = np; }
            let lhs = (0..n).map(|i| p[i].iter().map(|x| x.abs()).sum::<f64>()).fold(0.0, f64::max);
            let cprime = 2.0 / (1.0 - (-th).exp());
            let bound = (2.0 * (v * h as f64).ceil() + 1.0) * q.powi(h as i32) + cprime * 0.5f64.powi(h as i32);
            let r = lhs / bound; worst = worst.max(r); if r > 1.0 + 1e-9 { viol += 1; }
            if hc == 0 && bound <= 0.25 { hc = h; }
        }
        hcrit_max = hcrit_max.max(hc);
    }
    println!("Gruppierte Schranke: Verletzungen {viol}, max LHS/Schranke {worst:.4}; groesstes h mit Schranke <= 1/4: {hcrit_max} (0 = nicht erreicht bis 60)");
}
