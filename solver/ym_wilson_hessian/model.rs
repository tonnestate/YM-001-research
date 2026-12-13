// T204 continuum-structured operator with charged momentum shift θ0 (same background as T205), slab.
use std::f64::consts::PI;
fn main() {
    for l in std::env::args().skip(1).map(|a| a.parse::<usize>().unwrap()) {
        let t = l; let n = t - 1; let th0 = PI / l as f64;
        let xs: Vec<f64> = (1..t).map(|i| i as f64 / t as f64).collect();
        let (mut tot) = 0.0f64;
        for a in 0..l { for b in 0..l { for c in 0..l {
            let p: Vec<f64> = [a, b, c].iter().map(|&m| 2.0 * PI * m as f64 / l as f64 + th0).collect();
            let s: f64 = p.iter().map(|x| 2.0 - 2.0 * x.cos()).sum();
            let sig: f64 = p.iter().map(|x| 2.0 * x.sin()).sum(); let cc: f64 = p.iter().map(|x| 2.0 * x.cos()).sum();
            // Green of tridiag(−1, 2+s, −1), Dirichlet, size n
            let d = 2.0 + s; let mut dp = vec![0.0; n]; dp[0] = d; for i in 1..n { dp[i] = d - 1.0 / dp[i - 1]; }
            let mut g = vec![vec![0.0; n]; n];
            for col in 0..n { let mut y = vec![0.0; n]; for i in 0..n { y[i] = (if i == col { 1.0 } else { 0.0 }) + if i > 0 { y[i - 1] / dp[i - 1] } else { 0.0 }; }
                let mut x = vec![0.0; n]; for i in (0..n).rev() { x[i] = (y[i] + if i + 1 < n { x[i + 1] } else { 0.0 }) / dp[i]; } for i in 0..n { g[i][col] = x[i]; } }
            let (mut pv, mut qv, mut t2) = (0.0, 0.0, 0.0);
            for i in 0..n { pv += g[i][i] * xs[i] * xs[i]; for j in 0..n { qv += g[i][j] * g[i][j] * xs[i] * xs[j]; t2 += g[i][j] * g[j][i]; } }
            // F1'' contribution of this charge-(+1) mode; charge −1 equals charge +1 at −p, covered by the "2" below as in T204
            tot += 2.0 * (cc * pv - sig * sig * qv) - (24.0 / (t * t) as f64) * t2;
        }}}
        // real colour pair (σ1,σ2) = one complex charge-1 field: T204 counted the complex W once; here sum over p already includes ±p
        let c = 0.75 * (l * l * l) as f64 / t as f64;
        println!("l={l:3} R_model={:.8}", tot / c);
    }
}
