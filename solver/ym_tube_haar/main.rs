// D26 check: for FIXED 2/3-links, average over 4 independent Haar 0-links of prod of w_p (4 tube plaquettes)
// equals tr(L_x) tr(L_{x+e0}) / 256 (L = (23)-plaquette end caps). Also E[w^4]=1/8 for Haar w=cos θ.
#[derive(Clone, Copy)] struct Q([f64; 4]); // a0 + i a.sigma ; SU(2) quaternion, tr = 2 a0
fn mul(a: Q, b: Q) -> Q { let (x, y) = (a.0, b.0); Q([x[0]*y[0]-x[1]*y[1]-x[2]*y[2]-x[3]*y[3],
  x[0]*y[1]+x[1]*y[0]+x[2]*y[3]-x[3]*y[2], x[0]*y[2]-x[1]*y[3]+x[2]*y[0]+x[3]*y[1], x[0]*y[3]+x[1]*y[2]-x[2]*y[1]+x[3]*y[0]]) }
fn dag(a: Q) -> Q { Q([a.0[0], -a.0[1], -a.0[2], -a.0[3]]) }
struct R(u64); impl R { fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; (self.0 >> 11) as f64 / (1u64 << 53) as f64 }
  fn g(&mut self) -> f64 { (-2.0 * self.u().max(1e-300).ln()).sqrt() * (6.283185307179586 * self.u()).cos() }
  fn haar(&mut self) -> Q { let v = [self.g(), self.g(), self.g(), self.g()]; let n = v.iter().map(|x| x*x).sum::<f64>().sqrt(); Q(v.map(|x| x / n)) } }
fn w(a: Q) -> f64 { a.0[0] } // ½ tr
fn main() {
  let mut r = R(0x9E3779B97F4A7C15);
  // site coords in (0,2,3) cube; 2-links B[x0][x3] at (x0, x2=0, x3), B2 at x2=1 ... label: u2(x0,x3) from (x0,0,x3)->(x0,1,x3); u3(x0,x2) from (x0,x2,0)->(x0,x2,1)
  for trial in 0..3 {
    let mut u2 = [[Q([1.,0.,0.,0.]); 2]; 2]; let mut u3 = u2; for a in 0..2 { for b in 0..2 { u2[a][b] = r.haar(); u3[a][b] = r.haar(); } }
    let cap = |x0: usize| w(mul(mul(u2[x0][0], u3[x0][1]), mul(dag(u2[x0][1]), dag(u3[x0][0])))); // (23)-plaquette at x0, ½tr
    let pred = cap(0) * cap(1) / 64.0; // tr L tr L /256 = 4 cap0 cap1 /256 = cap0 cap1 /64 (first run used /16: coding slip, see log)
    let (mut s, mut s2, n) = (0.0, 0.0, 4_000_000);
    for _ in 0..n { // 0-links u0[x2][x3] from (0,x2,x3)->(1,x2,x3)
      let mut u0 = [[Q([1.,0.,0.,0.]); 2]; 2]; for a in 0..2 { for b in 0..2 { u0[a][b] = r.haar(); } }
      let p02 = |x3: usize| w(mul(mul(u0[0][x3], u2[1][x3]), mul(dag(u0[1][x3]), dag(u2[0][x3]))));
      let p03 = |x2: usize| w(mul(mul(u0[x2][0], u3[1][x2]), mul(dag(u0[x2][1]), dag(u3[0][x2]))));
      let v = p02(0) * p02(1) * p03(0) * p03(1); s += v; s2 += v * v; }
    let m = s / n as f64; let se = ((s2 / n as f64 - m * m) / n as f64).sqrt();
    println!("trial {trial}: MC {m:.6e} ± {se:.1e}   |pred| {:.6e}   z(|.|) = {:.2}", pred, (m.abs() - pred.abs()) / se);
  }
  let (mut m2, mut m4, n) = (0.0, 0.0, 4_000_000); for _ in 0..n { let x = w(r.haar()); m2 += x*x; m4 += x.powi(4); }
  println!("Haar: E w^2 = {:.5} (0.25), E w^4 = {:.5} (0.125)", m2 / n as f64, m4 / n as f64);
}
