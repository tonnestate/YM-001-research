// YM-RECON-001: factor-M rectangular blocking recursion (generalises Satz 219, M=2).
// Q(x) = M (e^{x/(M-1)} - 1)^M  (squaring_M lemma); x_m <= M^{m-1} D + sum_{i<m} M^{m-1-i} a_i ; a_m <= Q(x_m)
// D_M(Mb) <= sum_m M^{4-m} a_m.  Upper bounds are monotone power series in D with nonneg coefficients.
fn q(m: f64, x: f64) -> f64 { m * ((x / (m - 1.0)).exp_m1()).powf(m) }
fn bound(m: f64, d: f64) -> (f64, f64) {
    let mut a: Vec<f64> = vec![]; let mut xmax: f64 = 0.0;
    for k in 1..=4 {
        let mut x = m.powi(k - 1) * d;
        for (i, ai) in a.iter().enumerate() { x += m.powi(k - 2 - i as i32) * ai; }
        xmax = xmax.max(x); a.push(q(m, x));
    }
    ((1..=4).map(|k| m.powi(4 - k) * a[k as usize - 1]).sum(), xmax)
}
fn main() {
    let (b2, _) = bound(2.0, 1.0 / 512.0);
    println!("M=2 control: D(2b)/D^2 at D=1/512 = {:.4} (Satz 219: <=256, float 250.06)", b2 * 512.0 * 512.0);
    println!("M  delta_M(bound<=delta/2)  K_M=bound/delta^M  x4max  D_M(Mb)/D at delta  analytic K_M~M^(3M+1)/(M-1)^M");
    for mi in [2u32, 3, 5, 7, 9, 11, 13, 15] {
        let m = mi as f64;
        let (mut lo, mut hi) = (1e-12f64, 1.0f64);
        for _ in 0..200 { let mid = (lo * hi).sqrt(); if bound(m, mid).0 <= mid / 2.0 { lo = mid } else { hi = mid } }
        let d = lo * (1.0 - 1e-9); let (b, xm) = bound(m, d);
        println!("{mi:2}  {d:.6e}  {:.6e}  {xm:.4e}  {:.6}  {:.6e}", b / d.powf(m), b / d, m.powf(3.0 * m + 1.0) / (m - 1.0).powf(m));
    }
}
