// D212: (1) e^{u^2 Q}-1 <= u(e^{uQ}-1), u in [0,1], Q>=0.
// (2) z~N(0,G), ||G||<=M0, D=diag(lam), lam_i<=1/(8 M0): (E e^{2 z^T D z})^{1/2} = det(I-4 G D)^{-1/4} <= exp(2 M0 sum lam_i).
fn det(mut a: Vec<Vec<f64>>) -> f64 { let n = a.len(); let mut d = 1.0; for c in 0..n { let p = (c..n).max_by(|&i, &j| a[i][c].abs().partial_cmp(&a[j][c].abs()).unwrap()).unwrap(); if p != c { a.swap(p, c); d = -d; } let piv = a[c][c]; d *= piv; for r in (c + 1)..n { let f = a[r][c] / piv; for k in c..n { a[r][k] -= f * a[c][k]; } } } d }
fn main() {
    let mut v1 = 0; for i in 0..=100 { let u = i as f64 / 100.0; for j in 0..400 { let q = j as f64 * 0.1; if (u * u * q).exp() - 1.0 > u * ((u * q).exp() - 1.0) * (1.0 + 1e-12) + 1e-300 { v1 += 1; } } }
    println!("(1) Konvexitaet: Verletzungen {v1}");
    let mut seed: u64 = 5; let mut rnd = || { seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); (seed >> 11) as f64 / (1u64 << 53) as f64 * 2.0 - 1.0 };
    let (mut v2, mut worst) = (0, 0.0f64);
    for t in 0..400 { let n = 2 + t % 12; let m0 = [0.1f64, 1.0, 5.0][t % 3];
        let r: Vec<Vec<f64>> = (0..n).map(|_| (0..n).map(|_| rnd()).collect()).collect();
        let mut s = vec![vec![0.0; n]; n]; for i in 0..n { for j in 0..n { for k in 0..n { s[i][j] += r[i][k] * r[j][k]; } } }
        let mut x = vec![1.0; n]; let mut nrm = 0.0; for _ in 0..500 { let y: Vec<f64> = (0..n).map(|i| (0..n).map(|j| s[i][j] * x[j]).sum()).collect(); nrm = y.iter().map(|v| v * v).sum::<f64>().sqrt(); x = y.iter().map(|v| v / nrm).collect(); }
        let g: Vec<Vec<f64>> = s.iter().map(|row| row.iter().map(|v| v * m0 / (nrm * 1.0000001)).collect()).collect();
        let lam: Vec<f64> = (0..n).map(|_| (rnd() * 0.5 + 0.5) / (8.0 * m0)).collect();
        let a: Vec<Vec<f64>> = (0..n).map(|i| (0..n).map(|j| (if i == j { 1.0 } else { 0.0 }) - 4.0 * g[i][j] * lam[j]).collect()).collect();
        let lhs = det(a).powf(-0.25); let rhs = (2.0 * m0 * lam.iter().sum::<f64>()).exp();
        let rr = lhs.ln() / rhs.ln(); worst = worst.max(rr); if lhs > rhs * (1.0 + 1e-12) { v2 += 1; } }
    println!("(2) Gauss-Exponentialmoment: Verletzungen {v2}, max log(LHS)/log(RHS) = {worst:.4}");
}
