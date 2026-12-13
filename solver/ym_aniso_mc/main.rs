// D26 test 4: anisotropic SU(2) Wilson MC on L^4: coupling beta on (01),(23) plaquettes, t on mixed ones.
// S = sum_p c_p * 1/2 tr U_p ; link Metropolis with staples. Prints <w_mixed> and <w_layer>, hot and cold scans.
#[derive(Clone, Copy)] struct Q([f64; 4]);
fn mul(a: Q, b: Q) -> Q { let (x, y) = (a.0, b.0); Q([x[0]*y[0]-x[1]*y[1]-x[2]*y[2]-x[3]*y[3],
  x[0]*y[1]+x[1]*y[0]+x[2]*y[3]-x[3]*y[2], x[0]*y[2]-x[1]*y[3]+x[2]*y[0]+x[3]*y[1], x[0]*y[3]+x[1]*y[2]-x[2]*y[1]+x[3]*y[0]]) }
fn dag(a: Q) -> Q { Q([a.0[0], -a.0[1], -a.0[2], -a.0[3]]) }
fn add(a: Q, b: Q, c: f64) -> Q { Q([a.0[0]+c*b.0[0], a.0[1]+c*b.0[1], a.0[2]+c*b.0[2], a.0[3]+c*b.0[3]]) }
fn rtr(a: Q, b: Q) -> f64 { mul(a, b).0[0] } // 1/2 tr(ab), works for sums of SU(2) (quaternion algebra)
struct R(u64); impl R { fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; (self.0 >> 11) as f64 / (1u64 << 53) as f64 }
  fn g(&mut self) -> f64 { (-2.0 * self.u().max(1e-300).ln()).sqrt() * (6.283185307179586 * self.u()).cos() }
  fn haar(&mut self) -> Q { let v = [self.g(), self.g(), self.g(), self.g()]; let n = v.iter().map(|x| x*x).sum::<f64>().sqrt(); Q(v.map(|x| x / n)) }
  fn near(&mut self, e: f64) -> Q { let v = [1.0, e*self.g(), e*self.g(), e*self.g()]; let n = v.iter().map(|x| x*x).sum::<f64>().sqrt(); Q(v.map(|x| x / n)) } }
fn mixed(m: usize, n: usize) -> bool { (m < 2) != (n < 2) }
struct Lat { l: usize, u: Vec<Q> }
impl Lat {
  fn s(&self, i: usize, d: usize, k: isize) -> usize { let l = self.l; let st = l.pow(3 - d as u32); let c = (i / st) % l; i - c * st + (((c as isize + k).rem_euclid(l as isize)) as usize) * st }
  fn link(&self, i: usize, m: usize) -> Q { self.u[4 * i + m] }
  fn staple(&self, i: usize, m: usize, beta: f64, t: f64) -> Q { let mut a = Q([0.; 4]);
    for n in 0..4 { if n == m { continue } let c = if mixed(m, n) { t } else { beta }; let im = self.s(i, m, 1);
      let up = mul(mul(self.link(im, n), dag(self.link(self.s(i, n, 1), m))), dag(self.link(i, n)));
      let j = self.s(i, n, -1); let dn = mul(mul(dag(self.link(self.s(im, n, -1), n)), dag(self.link(j, m))), self.link(j, n));
      a = add(add(a, up, c), dn, c); } a }
  fn meas(&self) -> (f64, f64) { let (mut wm, mut wl) = (0.0, 0.0); let v = self.l.pow(4);
    for i in 0..v { for m in 0..4 { for n in m+1..4 { let p = mul(mul(self.link(i, m), self.link(self.s(i, m, 1), n)), mul(dag(self.link(self.s(i, n, 1), m)), dag(self.link(i, n)))).0[0];
      if mixed(m, n) { wm += p } else { wl += p } } } } (wm / (4 * v) as f64, wl / (2 * v) as f64) }
}
fn sweep(lat: &mut Lat, beta: f64, t: f64, r: &mut R, e: f64) -> f64 { let (mut acc, mut tot) = (0, 0);
  for i in 0..lat.l.pow(4) { for m in 0..4 { let a = lat.staple(i, m, beta, t);
    for _ in 0..3 { let old = lat.u[4*i+m]; let new = mul(r.near(e), old); let ds = rtr(new, a) - rtr(old, a); tot += 1;
      if r.u() < ds.exp() { lat.u[4*i+m] = new; acc += 1 } } } } acc as f64 / tot as f64 }
fn main() { let a: Vec<String> = std::env::args().collect(); let l: usize = a[1].parse().unwrap(); let beta: f64 = a[2].parse().unwrap();
  if a[3] == "ts" { let t: f64 = a[4].parse().unwrap(); let nm: usize = a[5].parse().unwrap(); let mut r = R(0xA0761D6478BD642F ^ (l as u64));
    for hot in [true, false] { let mut lat = Lat { l, u: vec![Q([1.,0.,0.,0.]); 4 * l.pow(4)] }; if hot { for q in lat.u.iter_mut() { *q = r.haar() } }
      let mut e = 0.3; for _ in 0..300 { let ac = sweep(&mut lat, beta, t, &mut r, e); e = (e * if ac > 0.5 { 1.05 } else { 0.95 }).clamp(0.01, 3.0); }
      let mut h = [0usize; 40]; let mut ser = vec![];
      for i in 0..nm { sweep(&mut lat, beta, t, &mut r, e); let (x, _) = lat.meas(); h[((x.clamp(0.0, 0.9999)) * 40.0) as usize] += 1; if i % 25 == 0 { ser.push(format!("{x:.3}")) } }
      println!("L={l} beta={beta} t={t} start={} series(every 25): {}", if hot {"hot"} else {"cold"}, ser.join(" "));
      println!("L={l} beta={beta} t={t} start={} hist(bins 0.025): {:?}", if hot {"hot"} else {"cold"}, &h[8..28]); }
    return; }
  let (t0, t1, k): (f64, f64, usize) = (a[3].parse().unwrap(), a[4].parse().unwrap(), a[5].parse().unwrap());
  let ts: Vec<f64> = (0..=k).map(|i| t0 + (t1 - t0) * i as f64 / k as f64).collect(); let mut r = R(0x9E3779B97F4A7C15 ^ (l as u64) ^ (beta.to_bits()));
  for (name, order) in [("hot", ts.clone()), ("cold", ts.iter().rev().cloned().collect::<Vec<_>>())] {
    let mut lat = Lat { l, u: vec![Q([1.,0.,0.,0.]); 4 * l.pow(4)] }; if name == "hot" { for q in lat.u.iter_mut() { *q = r.haar() } }
    let mut e = 0.3;
    for &t in &order { for _ in 0..200 { let ac = sweep(&mut lat, beta, t, &mut r, e); e = (e * if ac > 0.5 { 1.05 } else { 0.95 }).clamp(0.01, 3.0); }
      let (mut m, mut m2, mut ml, nm) = (0.0, 0.0, 0.0, 40); for _ in 0..nm { for _ in 0..5 { sweep(&mut lat, beta, t, &mut r, e); } let (x, y) = lat.meas(); m += x; m2 += x*x; ml += y; }
      m /= nm as f64; let sd = (m2 / nm as f64 - m*m).max(0.0).sqrt(); println!("L={l} beta={beta} {name} t={t:5.3} <w_mix>={m:.5} sd={sd:.5} chi=4V*var={:.4} <w_layer>={:.5}", 4.0 * (l.pow(4) as f64) * sd * sd, ml / nm as f64); }
    if a.len() > 6 && a[6] == "hotonly" { break } } }
