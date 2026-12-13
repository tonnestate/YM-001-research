// D211: (1) z ~ N(m, Sigma), ||Sigma|| <= M0: ||1+|z|^2||_{L4} <= 1 + M0(d+6) (m=0); mit Mittelwert: + |m|^2 (Minkowski-Variante).
// (2) e^{Hp}-e^{Hq} = (Hp-Hq) int_0^1 e^{(1-s)Hq+sHp} ds (skalar).
fn main() {
    let mut seed: u64 = 11; let mut u = || { seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); ((seed >> 11) as f64 + 0.5) / (1u64 << 53) as f64 };
    let mut gauss = || { let (a, b) = (u(), u()); (-2.0 * a.ln()).sqrt() * (6.283185307179586 * b).cos() };
    let mut worst = 0.0f64; let mut worst_m = 0.0f64;
    for &d in &[1usize, 4, 16, 64] { for &m0 in &[0.1f64, 1.0, 3.0] {
        // Diagonalkovarianz mit Eintraegen in (0, m0], Mittel m_i = 0.3 m0^{1/2}
        let sig: Vec<f64> = (0..d).map(|i| m0 * (0.2 + 0.8 * ((i * 7919) % 97) as f64 / 97.0)).collect();
        let ns = 200000; let (mut s0, mut s1) = (0.0f64, 0.0f64); let mean = 0.3 * m0.sqrt(); let mn2 = mean * mean * d as f64;
        for _ in 0..ns { let mut r0 = 0.0; let mut r1 = 0.0; for i in 0..d { let g = gauss() * sig[i].sqrt(); r0 += g * g; r1 += (g + mean) * (g + mean); } s0 += (1.0 + r0).powi(4); s1 += (1.0 + r1).powi(4); }
        let l4 = (s0 / ns as f64).powf(0.25); let l4m = (s1 / ns as f64).powf(0.25);
        worst = worst.max(l4 / (1.0 + m0 * (d as f64 + 6.0)));
        worst_m = worst_m.max(l4m / (1.0 + 2.0 * mn2 + 2.0 * m0 * (d as f64 + 6.0)));
    }}
    println!("(1) max ||1+|z|^2||_4 / (1+M0(d+6)) = {worst:.4} (zentriert); mit Mittel / (1+2|m|^2+2M0(d+6)) = {worst_m:.4}");
    let mut e2 = 0.0f64; for i in 0..200 { let hp = (i as f64 * 0.37).sin() * 3.0; let hq = (i as f64 * 0.11).cos() * 3.0;
        let n = 20000; let integ: f64 = (0..n).map(|k| { let s = (k as f64 + 0.5) / n as f64; ((1.0 - s) * hq + s * hp).exp() }).sum::<f64>() / n as f64;
        e2 = e2.max(((hp.exp() - hq.exp()) - (hp - hq) * integ).abs() / hp.exp().max(hq.exp())); }
    println!("(2) Exponentialidentitaet: max rel. Fehler {e2:.2e}");
}
