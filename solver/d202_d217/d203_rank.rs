// D213: A_ref, A_Y = A_ref + Delta, beide >= nu I, ||.|| <= S, Delta != 0 nur in Zeilen ODER Spalten aus I (|I| = N):
// |log det A_Y - log det A_ref| <= ||Delta||_1 / nu <= 2N * 2S / nu  (Rang <= 2N). Zusaetzlich: Block I x I => Rang <= N.
fn chol_logdet(a: &Vec<Vec<f64>>) -> Option<f64> { let n = a.len(); let mut l = vec![vec![0.0; n]; n]; let mut ld = 0.0;
    for i in 0..n { for j in 0..=i { let mut s = a[i][j]; for k in 0..j { s -= l[i][k] * l[j][k]; } if i == j { if s <= 0.0 { return None; } l[i][i] = s.sqrt(); ld += 2.0 * l[i][i].ln(); } else { l[i][j] = s / l[j][j]; } } } Some(ld) }
fn main() {
    let mut seed: u64 = 21; let mut rnd = || { seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); (seed >> 11) as f64 / (1u64 << 53) as f64 * 2.0 - 1.0 };
    let (mut viol, mut worst, mut tested) = (0, 0.0f64, 0);
    for t in 0..3000 { let n = 30; let nn = 1 + t % 6; let nu = 0.5; let block = t % 2 == 0;
        let mut a = vec![vec![0.0; n]; n]; for i in 0..n { for j in 0..i { if (i - j) <= 2 { let x = 0.2 * rnd(); a[i][j] = x; a[j][i] = x; } } }
        for i in 0..n { let off: f64 = (0..n).filter(|&j| j != i).map(|j| a[i][j].abs()).sum(); a[i][i] = nu + off + 0.5 + 0.5 * rnd().abs(); }
        let mut b = a.clone(); for i in 0..n { for j in 0..=i { let inside = if block { i < nn && j < nn } else { i < nn || j < nn }; if inside { let x = 0.6 * rnd(); b[i][j] += x; if i != j { b[j][i] += x; } } } }
        // Koerzivitaet und S per Gershgorin pruefen, sonst verwerfen
        let gl = |m: &Vec<Vec<f64>>| (0..n).map(|i| m[i][i] - (0..n).filter(|&j| j != i).map(|j| m[i][j].abs()).sum::<f64>()).fold(f64::MAX, f64::min);
        let gu = |m: &Vec<Vec<f64>>| (0..n).map(|i| m[i][i] + (0..n).filter(|&j| j != i).map(|j| m[i][j].abs()).sum::<f64>()).fold(0.0, f64::max);
        if gl(&a) < nu || gl(&b) < nu { continue; } let s = gu(&a).max(gu(&b)); tested += 1;
        let d = (chol_logdet(&b).unwrap() - chol_logdet(&a).unwrap()).abs();
        let rank = if block { nn } else { 2 * nn } as f64; let bound = rank * 2.0 * s / nu;
        let r = d / bound; worst = worst.max(r); if r > 1.0 + 1e-12 { viol += 1; } }
    println!("Rangschranke: Faelle {tested}, Verletzungen {viol}, max |dlogdet|/(Rang*2S/nu) = {worst:.4}");
    let mut v2 = 0; for i in 0..2000 { let x = i as f64 * 0.001; let lhs = x.exp() - 1.0; if lhs > x * x.exp() * (1.0 + 1e-15) { v2 += 1; } if x <= 2f64.ln() && lhs > 2.0 * x * (1.0 + 1e-15) { v2 += 1; } }
    println!("e^x-1 <= x e^x und <= 2x (x<=ln2): Verletzungen {v2}");
}
