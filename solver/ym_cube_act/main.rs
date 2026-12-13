// D40/D41: exact elementary-cube activity zeta_beta = sum_{lambda!=0} d^2 r^6 and the overlapping two-cube
// activities (box: sum d^2 r^10; shared-face complex: sum_{j1,j2,j3>0} N(j1,j2,j3) d1 d2 d3 r1^5 r2^5 r3), SU(2) and U(1),
// with a Monte-Carlo check by direct Haar integration on the 2-complex (no character expansion used in the MC).
// usage: cube_act table | cube_act mc BETA NSAMPLES SEED
fn bessel_i(n: usize, x: f64) -> f64 { let h = x / 2.0; let mut t = 1.0; for m in 1..=n { t *= h / m as f64; }
  let mut s = t; for k in 1..200 { t *= h * h / (k as f64 * (k + n) as f64); s += t; if t < 1e-18 * s { break } } s }
fn r_su2(n: usize, b: f64) -> f64 { bessel_i(n, b) / bessel_i(1, b) } // n = 2j+1 = d
fn r_u1(n: usize, b: f64) -> f64 { bessel_i(n, b) / bessel_i(0, b) }
fn zeta_su2(b: f64, f: i32) -> f64 { (2..400).map(|d| { let r = r_su2(d, b); (d * d) as f64 * r.powi(f) }).sum() }
fn zeta_u1(b: f64, f: i32) -> f64 { 2.0 * (1..400).map(|n| r_u1(n, b).powi(f)).sum::<f64>() }
fn shared_su2(b: f64) -> f64 { // dims d1,d2,d3 >= 2, triangle + even sum of (d-1)
  let dm = 80; let r: Vec<f64> = (0..=dm).map(|d| if d == 0 { 0.0 } else { r_su2(d, b) }).collect(); let mut s = 0.0;
  for d1 in 2..=dm { for d2 in 2..=dm { for d3 in 2..=dm { let (j1, j2, j3) = (d1 - 1, d2 - 1, d3 - 1); // twice spins
    if (j1 + j2 + j3) % 2 == 1 || j3 > j1 + j2 || j1 > j2 + j3 || j2 > j1 + j3 { continue }
    s += (d1 * d2 * d3) as f64 * r[d1].powi(5) * r[d2].powi(5) * r[d3]; } } } s }
// ---- MC: SU(2) as unit quaternions (a,b,c,d); tr U = 2a
type Q = [f64; 4];
fn qm(p: Q, q: Q) -> Q { [p[0]*q[0]-p[1]*q[1]-p[2]*q[2]-p[3]*q[3], p[0]*q[1]+p[1]*q[0]+p[2]*q[3]-p[3]*q[2],
  p[0]*q[2]-p[1]*q[3]+p[2]*q[0]+p[3]*q[1], p[0]*q[3]+p[1]*q[2]-p[2]*q[1]+p[3]*q[0]] }
fn qi(p: Q) -> Q { [p[0], -p[1], -p[2], -p[3]] }
struct Rng(u64); impl Rng { fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; (self.0 >> 11) as f64 / (1u64 << 53) as f64 }
  fn g(&mut self) -> f64 { (-2.0 * self.u().max(1e-300).ln()).sqrt() * (2.0 * std::f64::consts::PI * self.u()).cos() }
  fn su2(&mut self) -> Q { let q = [self.g(), self.g(), self.g(), self.g()]; let n = (q.iter().map(|x| x * x).sum::<f64>()).sqrt(); [q[0]/n, q[1]/n, q[2]/n, q[3]/n] } }
fn complex(ncube: usize, mid: bool) -> (Vec<[i32; 3]>, Vec<(usize, usize)>, Vec<[usize; 4]>) {
  let mut v = vec![]; for x in 0..=ncube as i32 { for y in 0..=1 { for z in 0..=1 { v.push([x, y, z]); } } }
  let id = |p: [i32; 3], v: &Vec<[i32; 3]>| v.iter().position(|q| *q == p).unwrap();
  let mut faces: Vec<[usize; 4]> = vec![];
  let mut add = |a: [i32; 3], e1: [i32; 3], e2: [i32; 3], faces: &mut Vec<[usize; 4]>| { let ad = |p: [i32; 3], q: [i32; 3]| [p[0]+q[0], p[1]+q[1], p[2]+q[2]];
    faces.push([id(a, &v), id(ad(a, e1), &v), id(ad(ad(a, e1), e2), &v), id(ad(a, e2), &v)]); };
  let (ex, ey, ez) = ([1, 0, 0], [0, 1, 0], [0, 0, 1]);
  for x in 0..=ncube as i32 { if x == 0 || x == ncube as i32 || mid { add([x, 0, 0], ey, ez, &mut faces); } }
  for x in 0..ncube as i32 { add([x, 0, 0], ex, ez, &mut faces); add([x, 1, 0], ex, ez, &mut faces); add([x, 0, 0], ex, ey, &mut faces); add([x, 0, 1], ex, ey, &mut faces); }
  let mut links = vec![]; for f in &faces { for k in 0..4 { let (a, b) = (f[k].min(f[(k + 1) % 4]), f[k].max(f[(k + 1) % 4])); if !links.contains(&(a, b)) { links.push((a, b)); } } }
  (v, links, faces) }
fn main() {
  let a: Vec<String> = std::env::args().skip(1).collect();
  if a[0] == "table" { println!("beta  zeta_SU2(cube)  box_SU2(10)  shared_SU2(11)  zeta_U1(cube)  zeta_SU2/(beta/3)^1.5");
    for &b in &[0.5, 1.0, 2.0, 2.5, 3.0, 4.0, 5.0, 6.0, 6.5, 7.0, 8.0, 10.0, 15.0, 20.0, 40.0, 80.0] {
      println!("{:5.1} {:.6e} {:.6e} {:.6e} {:.6e} {:.4}", b, zeta_su2(b, 6), zeta_su2(b, 10), if b <= 10.0 { shared_su2(b) } else { f64::NAN }, zeta_u1(b, 6), zeta_su2(b, 6) / (b / 3.0f64).powf(1.5)); }
    let (mut lo, mut hi) = (1.0, 20.0); for _ in 0..60 { let m = 0.5 * (lo + hi); if zeta_su2(m, 6) < 1.0 { lo = m } else { hi = m } } println!("SU(2): zeta = 1 at beta_1 = {:.6}", lo);
    let (mut lo, mut hi) = (1.0, 40.0); for _ in 0..60 { let m = 0.5 * (lo + hi); if zeta_u1(m, 6) < 1.0 { lo = m } else { hi = m } } println!("U(1):  zeta = 1 at beta_1 = {:.6}", lo); return }
  let b: f64 = a[1].parse().unwrap(); let ns: usize = a[2].parse().unwrap(); let mut rng = Rng(a[3].parse::<u64>().unwrap() | 1);
  let c0 = 2.0 * bessel_i(1, b) / b; let f = |q: Q| (b * q[0]).exp() / c0 - 1.0;
  for (name, nc, mid, exact) in [("cube", 1usize, false, zeta_su2(b, 6)), ("box", 2, false, zeta_su2(b, 10)), ("shared", 2, true, shared_su2(b))] {
    let (_v, links, faces) = complex(nc, mid); let (mut s, mut s2) = (0.0, 0.0);
    for _ in 0..ns { let u: Vec<Q> = links.iter().map(|_| rng.su2()).collect();
      let lu = |p: usize, q: usize| -> Q { let k = links.iter().position(|l| *l == (p.min(q), p.max(q))).unwrap(); if p < q { u[k] } else { qi(u[k]) } };
      let mut w = 1.0; for fc in &faces { let h = qm(qm(lu(fc[0], fc[1]), lu(fc[1], fc[2])), qm(lu(fc[2], fc[3]), lu(fc[3], fc[0]))); w *= f(h); }
      s += w; s2 += w * w; }
    let m = s / ns as f64; let sd = ((s2 / ns as f64 - m * m) / ns as f64).sqrt();
    println!("beta {b} {name:6} faces {:2} links {:2}: MC {:.6e} +- {:.1e}   exact {:.6e}   z = {:.2}", faces.len(), links.len(), m, sd, exact, (m - exact) / sd); } }
