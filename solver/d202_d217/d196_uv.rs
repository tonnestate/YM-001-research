// D202: Pruefung der Owner-Summationsformel. Praemisse |Delta_m| <= A L^4 D_m^5 e^{-k L sqrt(D_m)}, D_m = 3^m (Worst Case l_m = 3)
fn main() {
    let c20 = (20.0f64 / std::f64::consts::E).powi(10);
    let mut worst = 0.0f64; let mut viol = 0;
    for &a in &[1e-3f64, 1.0, 1e6] { for &k in &[1e-3f64, 0.1, 1.0, 5.0] { for &l in &[1.0f64, 10.0, 1e3, 1e5] {
        let mut direct = 0.0; for m in 0..200 { let d = 3f64.powi(m); let x = k * l * d.sqrt(); if x > 700.0 { break; }
            direct += a * l.powi(4) * d.powi(5) * (-x).exp(); }
        let al = k * l / 2.0; let bound = a / k.powi(10) * c20 * (-al).exp() / (1.0 - (-al * (3f64.sqrt() - 1.0)).exp());
        if direct > bound * (1.0 + 1e-12) { viol += 1; } if bound > 0.0 && direct > 0.0 { worst = worst.max(direct / bound); } } } }
    println!("Verletzungen der Schranke: {viol}; max direct/bound = {worst:.3e}");
    // Mindestperiode: L_p >= (2/k) max{ln2/(sqrt3-1), ln(2C/eps)}  =>  B_UV <= eps
    let (a, k, eps) = (1e6f64, 0.05f64, 1e-6f64); let c = a / k.powi(10) * c20;
    let lp = 2.0 / k * (2f64.ln() / (3f64.sqrt() - 1.0)).max((2.0 * c / eps).ln());
    let al = k * lp / 2.0; let b = c * (-al).exp() / (1.0 - (-al * (3f64.sqrt() - 1.0)).exp());
    println!("Beispiel A=1e6, k=0.05, eps=1e-6: L_p = {lp:.1}, B_UV-Schranke = {b:.3e} <= eps: {}", b <= eps);
}
