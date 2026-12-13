// Satz 39 check: per-site [log(1+S)]_xx on rings N=l vs 2l for a
// non-translation-invariant S_xy = c g(x)g(y) e^{-b d(x,y)}; bound uses weight a<b.
fn d(x: usize, y: usize, n: usize) -> f64 { let t = if x > y { x - y } else { y - x }; t.min(n - t) as f64 }
fn build(n: usize, c: f64, b: f64, p: f64) -> Vec<f64> {
    let g = |x: usize| 1.0 + 0.3 * (2.0 * std::f64::consts::PI * x as f64 / p).cos();
    let mut s = vec![0.0; n * n];
    for x in 0..n { for y in 0..n { s[x * n + y] = c * g(x) * g(y) * (-b * d(x, y, n)).exp(); } }
    s
}
fn wnorm(s: &[f64], n: usize, a: f64) -> f64 {
    (0..n).map(|x| (0..n).map(|y| s[x * n + y].abs() * (a * d(x, y, n)).exp()).sum::<f64>()).fold(0.0, f64::max)
}
fn logdiag(s: &[f64], n: usize, x: usize, q: f64) -> f64 {
    let mut v = vec![0.0; n]; v[x] = 1.0;
    let (mut acc, mut k) = (0.0, 1usize);
    loop {
        let w: Vec<f64> = (0..n).map(|i| (0..n).map(|j| s[i * n + j] * v[j]).sum()).collect();
        v = w;
        let sign = if k % 2 == 1 { 1.0 } else { -1.0 };
        acc += sign * v[x] / k as f64;
        if q.powi(k as i32) < 1e-18 || k > 4000 { break; }
        k += 1;
    }
    acc
}
fn main() {
    let (c, b, a) = (0.08, 1.0, 0.5);
    for &p in &[4.0f64, 5.0] {
        println!("g period {p} ({})", if p == 4.0 { "lifts: eta=0" } else { "control: does not lift" });
        for &l in &[8usize, 12, 16, 24, 32, 48] {
            let (s1, s2) = (build(l, c, b, p), build(2 * l, c, b, p));
            let q = wnorm(&s1, l, a).max(wnorm(&s2, 2 * l, a));
            let delta = (logdiag(&s2, 2 * l, 0, q) - logdiag(&s1, l, 0, q)).abs();
            let bound = 2.0 * (-a * l as f64 / 2.0).exp() * (-(1.0 - q).ln());
            println!("  l={l:3} q={q:.3} |delta|={delta:.3e} bound(eta=0)={bound:.3e} ok={}", delta <= bound);
        }
    }
}
