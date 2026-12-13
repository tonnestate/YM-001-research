// T204: one-loop second derivative of the twist free energy for SU(2) in a constant abelian chromo-electric
// background (θ(t) = ε t/T on spatial links, charge-1 adjoint W±), Dirichlet at t = 0, T, periodic space.
// F_1(ε) = Σ_{λ∈{±√3,0,0}} log det(Δ0(ε) + 2λε/T) − 2 log det Δ0(ε)
// ⇒ F_1''(0) = 2 [log det Δ0]''(0) − (24/T²) tr Δ0(0)^{-2}.
// Per spatial momentum p: Δ0 = tridiag_t(−1, 2 + Σ_k (2 − 2cos(p_k + θ(t))), −1) on t = 1..T−1.
// [log det]'' = tr(G Δ'') − tr(G Δ' G Δ'),  Δ' = diag(σ(p) t/T), Δ'' = diag(c(p) (t/T)²),
// σ(p) = Σ_k 2 sin p_k, c(p) = Σ_k 2 cos p_k, G = Δ0(0)^{-1} depends on p only via s(p) = Σ_k (2 − 2cos p_k).
use std::collections::HashMap;
use std::f64::consts::PI;
fn green(s: f64, n: usize) -> Vec<Vec<f64>> {
    // inverse of tridiag(−1, 2+s, −1) of size n (Dirichlet), via explicit formula with sinh-type recursion
    // use Thomas solves for each unit vector (n ≤ 127, fine)
    let d = 2.0 + s;
    let mut g = vec![vec![0.0; n]; n];
    // forward elimination coefficients (same for all RHS)
    let mut cp = vec![0.0; n]; let mut dp = vec![0.0; n];
    dp[0] = d;
    for i in 1..n { cp[i] = -1.0 / dp[i - 1]; dp[i] = d - 1.0 / dp[i - 1]; }
    for col in 0..n {
        let mut y = vec![0.0; n];
        for i in 0..n { let rhs = if i == col { 1.0 } else { 0.0 }; y[i] = rhs - if i > 0 { cp[i] * -1.0 * y[i - 1] * -1.0 } else { 0.0 }; }
        // (L y = e): y_i = e_i − l_i y_{i−1}, l_i = −1/dp_{i−1}
        let mut yy = vec![0.0; n];
        for i in 0..n { let rhs = if i == col { 1.0 } else { 0.0 }; yy[i] = rhs + if i > 0 { yy[i - 1] / dp[i - 1] } else { 0.0 }; }
        let _ = y;
        let mut x = vec![0.0; n];
        for i in (0..n).rev() { x[i] = (yy[i] + if i + 1 < n { x[i + 1] } else { 0.0 }) / dp[i]; }
        for i in 0..n { g[i][col] = x[i]; }
    }
    g
}
fn main() {
    let mut prev: Option<(f64, f64, f64)> = None;
    let ls: Vec<usize> = std::env::args().skip(1).map(|a| a.parse().unwrap()).collect();
    for &l in &ls {
        let t = l; let n = t - 1;
        let xs: Vec<f64> = (1..t).map(|i| i as f64 / t as f64).collect();
        let mut cache: HashMap<[usize; 3], (f64, f64, f64)> = HashMap::new(); // (P, Q, trG²)
        let (mut scal, mut spin, mut epart) = (0.0f64, 0.0f64, 0.0f64);
        for a in 0..l { for b in 0..l { for c in 0..l {
            let m = [a, b, c];
            let mut key = [a.min(l - a), b.min(l - b), c.min(l - c)]; key.sort();
            let p: Vec<f64> = m.iter().map(|&mm| 2.0 * PI * mm as f64 / l as f64).collect();
            let s: f64 = p.iter().map(|x| 2.0 - 2.0 * x.cos()).sum();
            let (pp, qq, tg2) = *cache.entry(key).or_insert_with(|| {
                let g = green(s, n);
                let mut pv = 0.0; let mut qv = 0.0; let mut tr2 = 0.0;
                for i in 0..n {
                    pv += g[i][i] * xs[i] * xs[i];
                    for j in 0..n { qv += g[i][j] * g[i][j] * xs[i] * xs[j]; tr2 += g[i][j] * g[j][i]; }
                }
                (pv, qv, tr2)
            });
            let sig: f64 = p.iter().map(|x| 2.0 * x.sin()).sum();
            let cc: f64 = p.iter().map(|x| 2.0 * x.cos()).sum();
            scal += cc * pp - sig * sig * qq; epart += cc * pp;
            spin += tg2;
        }}}
        let norm = 0.75 * (l * l * l) as f64 / t as f64;
        let r_scal = 2.0 * scal / norm;
        let r_spin = -(24.0 / (t * t) as f64) * spin / norm;
        let r = r_scal + r_spin; let e_n = 2.0 * epart / norm; eprintln!("SPLIT l={l} E={e_n:.9} V={:.9}", e_n - r);
        let d = prev.map(|(a, b, c)| (r - a, r_scal - b, r_spin - c));
        println!("l={l:3} R={r:+.6} (scalar {r_scal:+.6}, spin {r_spin:+.6}) {}",
            d.map(|(x, y, z)| format!("ΔR/ln2={:+.5} [scal {:+.5}, spin {:+.5}]  target −0.37150 [+0.03377, −0.40528]",
                x / 2f64.ln(), y / 2f64.ln(), z / 2f64.ln())).unwrap_or_default());
        prev = Some((r, r_scal, r_spin));
    }
}
