// Satz 42 check: 1D hard-core interval gas, w_k = z e^{-b k} (k=1..K), exact.
// Z_line(n)=Z_line(n-1)+sum_k w_k Z_line(n-k); Z_ring(N)=Z_line(N)+sum_{k>=2}(k-1)w_k Z_line(N-k).
// (a) |logZ(2N)-2logZ(N)| <= |Λ(2N)| 2κ0 e^{-κ N/2}; (b) per-site |f(z')-f(z)| <= 4η.
fn zring(n: usize, w: &[f64]) -> f64 {
    let kmax = w.len();
    let mut zl = vec![1.0f64; n + 1];
    for m in 1..=n { let mut s = zl[m - 1]; for k in 1..=kmax.min(m) { s += w[k - 1] * zl[m - k]; } zl[m] = s; }
    let mut r = zl[n];
    for k in 2..=kmax.min(n) { r += (k - 1) as f64 * w[k - 1] * zl[n - k]; }
    r
}
fn norm(w: &[f64], c: f64) -> f64 { w.iter().enumerate().map(|(i, x)| (i + 1) as f64 * x.abs() * (c * (i + 1) as f64).exp()).sum() }
fn main() {
    let (z, b, kmax) = (0.02f64, 2.0f64, 40usize);
    let w: Vec<f64> = (1..=kmax).map(|k| z * (-b * k as f64).exp()).collect();
    let k0 = 0.1;
    // largest κ with ‖w‖_{κ0+κ} <= κ0/2 (bisection)
    let (mut lo, mut hi) = (0.0, b);
    for _ in 0..60 { let m = 0.5 * (lo + hi); if norm(&w, k0 + m) <= k0 / 2.0 { lo = m } else { hi = m } }
    let kap = lo;
    println!("kappa0={k0} kappa={kap:.4} ||w||={:.4e}", norm(&w, k0 + kap));
    println!("(a) wrap:");
    for &n in &[8usize, 16, 24, 32, 48, 64] {
        let d = (zring(2 * n, &w).ln() - 2.0 * zring(n, &w).ln()).abs();
        let bound = (2 * n) as f64 * 2.0 * k0 * (-kap * n as f64 / 2.0).exp();
        println!("  N={n:3} |d|={d:.3e} bound={bound:.3e} ok={}", d <= bound);
    }
    println!("(b) Lipschitz (per site, N=400):");
    for &e in &[1e-1f64, 1e-2, 1e-3] {
        let w2: Vec<f64> = w.iter().map(|x| x * (1.0 + e)).collect();
        let eta = norm(&w2.iter().zip(&w).map(|(a, c)| a - c).collect::<Vec<_>>(), k0 + kap);
        let n = 400;
        let df = ((zring(n, &w2).ln() - zring(n, &w).ln()) / n as f64).abs();
        println!("  eps={e:.0e} eta={eta:.3e} |df|={df:.3e} 4eta={:.3e} ok={} (eta<=k0/4: {})", 4.0 * eta, df <= 4.0 * eta, eta <= k0 / 4.0);
    }
}
