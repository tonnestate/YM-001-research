// D214: Spektrum von A_0, A_Y in [nu,S]; Delta = A_Y - A_0 nur in Zeile/Spalte 0 (N=1).
// Frage: kann |log det A_Y - log det A_0| > N log(S/nu) sein (Schur-Behauptung ohne Faktor 2)?  Schranke rank*log(S/nu) mit rank<=2N.
fn jacobi(mut a: Vec<Vec<f64>>) -> Vec<f64> { let n = a.len(); for _ in 0..100 { let mut off = 0.0; for p in 0..n { for q in (p+1)..n { off += a[p][q]*a[p][q]; } } if off < 1e-24 { break; }
    for p in 0..n { for q in (p+1)..n { if a[p][q].abs() < 1e-300 { continue; } let th = 0.5 * (2.0*a[p][q]).atan2(a[q][q]-a[p][p]); let (c, s) = (th.cos(), th.sin());
        for k in 0..n { let (akp, akq) = (a[k][p], a[k][q]); a[k][p] = c*akp - s*akq; a[k][q] = s*akp + c*akq; } for k in 0..n { let (apk, aqk) = (a[p][k], a[q][k]); a[p][k] = c*apk - s*aqk; a[q][k] = s*apk + c*aqk; } } } }
    (0..n).map(|i| a[i][i]).collect() }
fn main() {
    let mut seed: u64 = 77; let mut rnd = || { seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); (seed >> 11) as f64 / (1u64 << 53) as f64 };
    let (nu, s) = (1.0f64, 10.0f64); let lg = (s / nu).ln(); let mut best = 0.0f64; let mut ok2 = true;
    for t in 0..200000 { let n = 2 + t % 4;
        // A_0 = diag mit Eintraegen in [nu,S] (Basis egal fuer Rangfrage), dann zufaellige Aenderung in Zeile/Spalte 0
        let d0: Vec<f64> = (0..n).map(|_| if rnd() < 0.5 { nu } else { s }).collect();
        let mut a0 = vec![vec![0.0; n]; n]; for i in 0..n { a0[i][i] = d0[i]; }
        let mut ay = a0.clone(); ay[0][0] = nu + (s - nu) * rnd(); for j in 1..n { let x = (rnd() * 2.0 - 1.0) * (s - nu); ay[0][j] = x; ay[j][0] = x; }
        let ev = jacobi(ay.clone()); if ev.iter().any(|&e| e < nu - 1e-12 || e > s + 1e-12) { continue; }
        let ld = |e: Vec<f64>| e.iter().map(|x| x.ln()).sum::<f64>();
        let r = (ld(ev) - ld(d0.clone())).abs() / lg; best = best.max(r); if r > 2.0 + 1e-9 { ok2 = false; } }
    println!("max |dlogdet| / log(S/nu) bei Zeilen/Spalten-Traeger N=1: {best:.4}  (>1 widerlegt Schranke ohne Faktor 2; <=2 gilt: {ok2})");
}
