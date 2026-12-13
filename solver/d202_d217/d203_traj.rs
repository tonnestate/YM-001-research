// D204: Trajektorienvergleich. (I) gleiche nackte Kopplung: gewichtete Kontraktion.
// (II) gemeinsamer Endpunkt: grobe Driftdifferenz speist alle feinen Kopplungen.
// Skalierte Groessen M_m = e^{rho L D_m} d_m (kein Underflow).
fn main() {
    let mut worst = 0.0f64; let mut viol = 0; let mut cases = 0;
    for &g8 in &[0.1f64, 0.5, 0.9] { for &cx in &[1e-3f64, 0.1, 1.0] { for &rl in &[0.5f64, 2.0, 10.0] { for &n in &[6usize, 10, 14] {
        let d: Vec<f64> = (0..=n).map(|m| 3f64.powi(m as i32)).collect();
        let phi = |i: usize| 1.0 + (i as f64 + 1.0).ln(); // polylog wachsend
        let iota = 1.0;
        // Kontraktionsparameter theta = max(8g*, 4 cx sup_i phi_i e^{-rl(D_{i+1}-D_m)} * gamma), gamma = 1/(1-e^{-2 rl})
        let gamma = 1.0 / (1.0 - (-2.0 * rl).exp());
        let mut sup_phi = 0.0f64;
        for m in 0..n { for i in m..n { sup_phi = sup_phi.max(phi(i) * (-rl * (d[i + 1] - d[m])).exp()); } }
        let theta = g8.max(4.0 * cx * sup_phi * gamma);
        if theta >= 1.0 { continue; }
        cases += 1;
        let bound = iota * 1f64.max(cx * gamma) / (1.0 - theta);
        // exakte Gleichheitsrekursion abwaerts, M[N] = 0
        let mut mm = vec![0.0f64; n + 1];
        for m in (0..n).rev() {
            let a = g8 * mm[m + 1] * (-rl * (d[m + 1] - d[m])).exp() + iota;
            let mut x = 0.0;
            for i in m..n { x += 4.0 * phi(i) * mm[i + 1] * (-rl * (d[i + 1] - d[m])).exp() + iota * (-rl * (d[i] - d[m])).exp(); }
            x *= cx;
            mm[m] = a.max(x);
        }
        let r = mm.iter().cloned().fold(0.0, f64::max) / bound;
        worst = worst.max(r); if r > 1.0 + 1e-12 { viol += 1; }
    }}}}
    println!("(I) gleiche nackte Kopplung: Faelle={cases}, Verletzungen={viol}, max M/Schranke={worst:.4}");
    // (II) gemeinsamer Endpunkt: delta x_m >= (1/b_m) * e0 fuer alle m (e0 = grobe Driftdifferenz), Stufenbeitrag |Lambda_m| s' delta x_m
    let (lp, e0, s1) = (100.0f64, 1e-30f64, 1.0f64);
    for &n in &[5usize, 10, 15, 20] {
        let mut tot = 0.0;
        for m in 0..n { let dm = 3f64.powi(m as i32); let bm = (1000.0 + 3.0 * (dm.ln())).powf(31.0 / 32.0); tot += (lp * dm).powi(4) * s1 * e0 / bm; }
        println!("(II) N={n}: Summe_m |Lambda_m| s' dx_m = {tot:.3e}");
    }
}
