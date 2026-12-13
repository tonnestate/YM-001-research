// D40.5/D41.2 check: large-beta asymptotics of zeta and w(AuB) for SU(2), via stable ratios r_k = I_k/I_1
// (Miller backward recurrence rho_m = I_{m+1}/I_m = 1/(2m/x + rho_{m+1})), plus 2D quadrature of the fusion constant.
fn ratios(x: f64, kmax: usize) -> Vec<f64> { let m0 = kmax + 200 + (4.0 * x.sqrt()) as usize; let mut rho = vec![0.0; m0 + 2];
  for m in (1..=m0).rev() { rho[m] = 1.0 / (2.0 * (m + 1) as f64 / x + rho[m + 1]); }
  let mut r = vec![0.0; kmax + 1]; r[1] = 1.0; for k in 2..=kmax { r[k] = r[k - 1] * rho[k - 1]; } r }
fn main() {
  let pi = std::f64::consts::PI; let c_z = pi.sqrt() / 4.0 / 3f64.powf(1.5); let c_w = pi / (2.0 * 35f64.powf(1.5));
  // quadrature of (1/2) int int x y e^{-3(x^2+y^2)} (e^{xy} - e^{-xy})
  let (n, l) = (2000, 6.0); let h = l / n as f64; let mut q = 0.0;
  for i in 0..n { for j in 0..n { let (x, y) = ((i as f64 + 0.5) * h, (j as f64 + 0.5) * h); q += x * y * (-3.0 * (x * x + y * y)).exp() * 2.0 * (x * y).sinh(); } }
  q *= 0.5 * h * h; println!("fusion integral: quadrature {:.9}  claimed pi/(2*35^1.5) = {:.9}", q, c_w);
  println!("beta      zeta/beta^1.5 (lim {:.6})   w/beta^3 (lim {:.7})   w/zeta^2 (lim {:.6})   box/zeta", c_z, c_w, 216.0 / 35f64.powf(1.5));
  for &b in &[10.0f64, 30.0, 100.0, 300.0, 1000.0, 3000.0] {
    let kmax = (12.0 * b.sqrt()) as usize + 20; let r = ratios(b, kmax);
    let zeta: f64 = (2..=kmax).map(|k| (k * k) as f64 * r[k].powi(6)).sum();
    let bx: f64 = (2..=kmax).map(|k| (k * k) as f64 * r[k].powi(10)).sum();
    let mut w = 0.0; for d1 in 2..=kmax { let a = d1 as f64 * r[d1].powi(5); if a < 1e-300 { continue }
      for d2 in 2..=kmax { let bb = d2 as f64 * r[d2].powi(5); if bb < 1e-300 { continue }
        let lo = if d1 > d2 { d1 - d2 + 1 } else { d2 - d1 + 1 }; let hi = d1 + d2 - 1; let mut d3 = lo.max(2); if (d3 + lo) % 2 == 1 { d3 += 1 }
        while d3 <= hi.min(kmax) { w += a * bb * d3 as f64 * r[d3]; d3 += 2; } } }
    println!("{:6.0}   {:.6}   {:.7}   {:.6}   {:.4}", b, zeta / b.powf(1.5), w / b.powi(3), w / (zeta * zeta), bx / zeta); } }
