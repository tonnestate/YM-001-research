// D240: absolute walk expansion test for A = D^T D, D = linearized plaquettes (flat field),
// 4D periodic N^4, global maximal axial tree removed. Reports avg diag, avg offsum,
// rho(|I - A/lam|) (power iteration) minimized over lam, and lam_max(A).
use std::collections::HashMap;
fn main() {
    let n: usize = std::env::args().nth(1).map(|s| s.parse().unwrap()).unwrap_or(6);
    let vol = n * n * n * n;
    let idx = |x: [usize; 4]| ((x[0] * n + x[1]) * n + x[2]) * n + x[3];
    let sh = |mut x: [usize; 4], m: usize| { x[m] = (x[m] + 1) % n; x };
    let tree = |x: [usize; 4], m: usize| -> bool {
        (0..m).all(|k| x[k] == 0) && x[m] != n - 1
    };
    // column numbering for free links
    let mut col = vec![usize::MAX; vol * 4];
    let mut nf = 0;
    for v in 0..vol { let x = [v / (n*n*n), (v / (n*n)) % n, (v / n) % n, v % n];
        for m in 0..4 { if !tree(x, m) { col[v * 4 + m] = nf; nf += 1; } } }
    let mut a: Vec<HashMap<usize, f64>> = vec![HashMap::new(); nf];
    for v in 0..vol { let x = [v / (n*n*n), (v / (n*n)) % n, (v / n) % n, v % n];
        for m in 0..4 { for nu in (m + 1)..4 {
            let terms = [(idx(x) * 4 + m, 1.0), (idx(sh(x, m)) * 4 + nu, 1.0),
                         (idx(sh(x, nu)) * 4 + m, -1.0), (idx(x) * 4 + nu, -1.0)];
            let f: Vec<(usize, f64)> = terms.iter().filter(|t| col[t.0] != usize::MAX).map(|t| (col[t.0], t.1)).collect();
            for &(i, ci) in &f { for &(j, cj) in &f { *a[i].entry(j).or_insert(0.0) += ci * cj; } }
        } } }
    let (mut sd, mut so) = (0.0, 0.0);
    for i in 0..nf { for (&j, &v) in &a[i] { if i == j { sd += v } else { so += v.abs() } } }
    println!("N={} free={} (vol*4={}) avg diag={:.4} avg offsum={:.4}", n, nf, vol * 4, sd / nf as f64, so / nf as f64);
    // lam_max(A) by power iteration
    let mul = |a: &Vec<HashMap<usize, f64>>, u: &Vec<f64>, f: &dyn Fn(usize, usize, f64) -> f64| -> Vec<f64> {
        (0..u.len()).map(|i| a[i].iter().map(|(&j, &v)| f(i, j, v) * u[j]).sum()).collect() };
    let power = |g: &dyn Fn(&Vec<f64>) -> Vec<f64>| -> f64 {
        let mut u = vec![1.0; nf]; let mut r = 0.0;
        for k in 0..400 { let w = g(&u); let nw = w.iter().map(|t| t * t).sum::<f64>().sqrt();
            let nu = u.iter().map(|t| t * t).sum::<f64>().sqrt(); if k > 300 { r = nw / nu; } u = w.iter().map(|t| t / nw).collect(); } r };
    let lmax = power(&|u| mul(&a, u, &|_, _, v| v));
    println!("lam_max(A) ~ {:.4}", lmax);
    let mut best = (f64::MAX, 0.0);
    for s in 1..=24 { let lam = lmax * s as f64 / 12.0;
        let rho = power(&|u| { let mut w = mul(&a, u, &|i, j, v| if i == j { (1.0 - v / lam).abs() } else { (v / lam).abs() });
            for i in 0..nf { if !a[i].contains_key(&i) { w[i] += u[i]; } } w });
        if rho < best.0 { best = (rho, lam); }
        println!("lam={:.3} rho(|I-A/lam|)={:.5}", lam, rho); }
    println!("MIN rho={:.5} at lam={:.3}", best.0, best.1);
}
