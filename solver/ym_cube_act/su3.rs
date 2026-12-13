// D40.4: zeta for SU(3), Wilson action (beta/3) Re tr U. r_(p,q) = E_beta[conj chi_(p,q)]/d_(p,q) by Weyl-torus quadrature
// (trapezoid on [0,2pi)^2, spectrally accurate for smooth periodic integrands). zeta = sum_{(p,q)!=0} d^2 r^6. EMPIRISCH (double precision).
use std::f64::consts::PI;
#[derive(Clone, Copy)] struct C(f64, f64);
impl C { fn mul(self, o: C) -> C { C(self.0 * o.0 - self.1 * o.1, self.0 * o.1 + self.1 * o.0) } fn sub(self, o: C) -> C { C(self.0 - o.0, self.1 - o.1) } fn add(self, o: C) -> C { C(self.0 + o.0, self.1 + o.1) }
  fn div(self, o: C) -> C { let n = o.0 * o.0 + o.1 * o.1; C((self.0 * o.0 + self.1 * o.1) / n, (self.1 * o.0 - self.0 * o.1) / n) } }
fn e(t: f64) -> C { C(t.cos(), t.sin()) }
fn det3(m: [[C; 3]; 3]) -> C { m[0][0].mul(m[1][1].mul(m[2][2]).sub(m[1][2].mul(m[2][1]))).sub(m[0][1].mul(m[1][0].mul(m[2][2]).sub(m[1][2].mul(m[2][0])))).add(m[0][2].mul(m[1][0].mul(m[2][1]).sub(m[1][1].mul(m[2][0])))) }
fn main() {
  let pmax = 24; let g = 160; let betas = [1.0, 3.0, 4.0, 5.0, 5.5, 5.7, 6.0, 6.5, 8.0, 10.0, 15.0, 20.0];
  // precompute characters on the grid: chi_(p,q) = det(z_j^{l_i+3-i}) / det(z_j^{3-i}), partition (p+q, q, 0)
  let mut pts = vec![]; for i in 0..g { for j in 0..g { let (a, b) = (2.0 * PI * (i as f64 + 0.37) / g as f64, 2.0 * PI * (j as f64 + 0.61) / g as f64); pts.push((a, b, -a - b)); } }
  let mut acc = vec![vec![vec![0.0f64; pmax + 1]; pmax + 1]; betas.len()]; let mut norm = vec![0.0f64; betas.len()];
  for &(a, b, c) in &pts { let z = [a, b, c]; let vd = det3([[e(2.0 * a), e(2.0 * b), e(2.0 * c)], [e(a), e(b), e(c)], [C(1.0, 0.0); 3]]);
    let w = vd.0 * vd.0 + vd.1 * vd.1; let s = (a.cos() + b.cos() + c.cos()) / 3.0;
    let ws: Vec<f64> = betas.iter().map(|bt| w * (bt * s).exp()).collect();
    for (k, x) in ws.iter().enumerate() { norm[k] += x; }
    for p in 0..=pmax { for q in 0..=pmax - p { if p + q == 0 { continue } let l = [p + q + 2, q + 1, 0];
      let m = [[e(l[0] as f64 * z[0]), e(l[0] as f64 * z[1]), e(l[0] as f64 * z[2])], [e(l[1] as f64 * z[0]), e(l[1] as f64 * z[1]), e(l[1] as f64 * z[2])], [C(1.0, 0.0); 3]];
      let ch = det3(m).div(vd).0; // real part (E[chi] is real for real beta)
      for (k, x) in ws.iter().enumerate() { acc[k][p][q] += x * ch; } } } }
  println!("beta  r_fund  zeta_SU3   (action beta/3 Re tr U; pmax={pmax}, grid {g}^2)");
  for (k, bt) in betas.iter().enumerate() { let mut z = 0.0; let mut rf = 0.0;
    for p in 0..=pmax { for q in 0..=pmax - p { if p + q == 0 { continue } let d = ((p + 1) * (q + 1) * (p + q + 2) / 2) as f64; let r = acc[k][p][q] / norm[k] / d; if (p, q) == (1, 0) { rf = r } z += d * d * r.powi(6); } }
    println!("{:5.1} {:.6} {:.6e}", bt, rf, z); } }
