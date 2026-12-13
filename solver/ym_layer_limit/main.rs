// D26 test 3: beta->infinity limit of the anisotropic SU(2) model: V_x in SU(2) on L^4,
// S = t * sum over mixed plaquettes (mu in{0,1}, nu in{2,3}) of 1/2 tr(V_{b+mu} V_{b+mu+nu}^+ V_{b+nu} V_b^+).
// Metropolis; hot vs cold start scan in t; prints <w> per mixed plaquette.
#[derive(Clone, Copy)] struct Q([f64; 4]);
fn mul(a: Q, b: Q) -> Q { let (x, y) = (a.0, b.0); Q([x[0]*y[0]-x[1]*y[1]-x[2]*y[2]-x[3]*y[3],
  x[0]*y[1]+x[1]*y[0]+x[2]*y[3]-x[3]*y[2], x[0]*y[2]-x[1]*y[3]+x[2]*y[0]+x[3]*y[1], x[0]*y[3]+x[1]*y[2]-x[2]*y[1]+x[3]*y[0]]) }
fn dag(a: Q) -> Q { Q([a.0[0], -a.0[1], -a.0[2], -a.0[3]]) }
struct R(u64); impl R { fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; (self.0 >> 11) as f64 / (1u64 << 53) as f64 }
  fn g(&mut self) -> f64 { (-2.0 * self.u().max(1e-300).ln()).sqrt() * (6.283185307179586 * self.u()).cos() }
  fn haar(&mut self) -> Q { let v = [self.g(), self.g(), self.g(), self.g()]; let n = v.iter().map(|x| x*x).sum::<f64>().sqrt(); Q(v.map(|x| x / n)) }
  fn near(&mut self, eps: f64) -> Q { let v = [1.0, eps*self.g(), eps*self.g(), eps*self.g()]; let n = v.iter().map(|x| x*x).sum::<f64>().sqrt(); Q(v.map(|x| x / n)) } }
struct Lat { l: usize, v: Vec<Q> }
impl Lat {
  fn idx(&self, x: [usize; 4]) -> usize { ((x[0] * self.l + x[1]) * self.l + x[2]) * self.l + x[3] }
  fn sh(&self, x: [usize; 4], d: usize, s: isize) -> [usize; 4] { let mut y = x; y[d] = ((y[d] as isize + s).rem_euclid(self.l as isize)) as usize; y }
  fn plaq(&self, b: [usize; 4], mu: usize, nu: usize) -> f64 { let bm = self.sh(b, mu, 1); let bn = self.sh(b, nu, 1); let bmn = self.sh(bm, nu, 1);
    mul(mul(self.v[self.idx(bm)], dag(self.v[self.idx(bmn)])), mul(self.v[self.idx(bn)], dag(self.v[self.idx(b)]))).0[0] }
  fn local(&self, x: [usize; 4]) -> f64 { let mut s = 0.0; for mu in 0..2 { for nu in 2..4 { for dm in 0..2 { for dn in 0..2 {
    let b = self.sh(self.sh(x, mu, -(dm as isize)), nu, -(dn as isize)); s += self.plaq(b, mu, nu); } } } } s }
  fn energy(&self) -> f64 { let l = self.l; let mut s = 0.0; for i in 0..l.pow(4) { let x = [i / l.pow(3), (i / l / l) % l, (i / l) % l, i % l];
    for mu in 0..2 { for nu in 2..4 { s += self.plaq(x, mu, nu); } } } s / (4 * l.pow(4)) as f64 }
}
fn sweep(lat: &mut Lat, t: f64, r: &mut R, eps: f64) -> f64 { let l = lat.l; let (mut acc, mut tot) = (0, 0);
  for i in 0..l.pow(4) { let x = [i / l.pow(3), (i / l / l) % l, (i / l) % l, i % l]; let k = lat.idx(x);
    for _ in 0..3 { let old = lat.v[k]; let s0 = lat.local(x); lat.v[k] = mul(r.near(eps), old); let s1 = lat.local(x); tot += 1;
      if r.u() < (t * (s1 - s0)).exp() { acc += 1 } else { lat.v[k] = old } } } acc as f64 / tot as f64 }
fn main() {
  let args: Vec<String> = std::env::args().collect(); let l: usize = args[1].parse().unwrap();
  if args.len() > 3 && args[2] == "ts" { // time series at one t from hot and cold starts: ./layer L ts t nmeas
    let t: f64 = args[3].parse().unwrap(); let nm: usize = args[4].parse().unwrap(); let mut r = R(0xD1B54A32D192ED03 ^ l as u64);
    for hot in [true, false] { let mut lat = Lat { l, v: vec![Q([1.,0.,0.,0.]); l.pow(4)] }; if hot { for q in lat.v.iter_mut() { *q = r.haar() } }
      let mut eps = 0.5; for _ in 0..300 { let a = sweep(&mut lat, t, &mut r, eps); eps = (eps * if a > 0.5 { 1.05 } else { 0.95 }).clamp(0.01, 3.0); }
      let mut h = [0usize; 20]; for i in 0..nm { sweep(&mut lat, t, &mut r, eps); let e = lat.energy(); h[((e.clamp(0.0, 0.9999)) * 20.0) as usize] += 1;
        if i % 50 == 0 { println!("L={l} t={t} start={} sweep={i} w={e:.4}", if hot {"hot"} else {"cold"}); } }
      println!("L={l} t={t} start={} histogram(bins of 0.05): {:?}", if hot {"hot"} else {"cold"}, h); }
    return; }
  let (t0, t1, k): (f64, f64, usize) = if args.len() > 4 { (args[2].parse().unwrap(), args[3].parse().unwrap(), args[4].parse().unwrap()) } else { (0.0, 12.0, 24) }; let ts: Vec<f64> = (0..=k).map(|i| t0 + (t1 - t0) * i as f64 / k as f64).collect(); let mut r = R(0x2545F4914F6CDD1D ^ l as u64);
  for (name, order) in [("up(hot)", ts.clone()), ("down(cold)", ts.iter().rev().cloned().collect::<Vec<_>>())] {
    let mut lat = Lat { l, v: vec![Q([1.,0.,0.,0.]); l.pow(4)] }; if name.starts_with("up") { for q in lat.v.iter_mut() { *q = r.haar() } }
    let mut eps = 0.5;
    for &t in &order { for _ in 0..200 { let a = sweep(&mut lat, t, &mut r, eps); eps = (eps * if a > 0.5 { 1.05 } else { 0.95 }).clamp(0.01, 3.0); }
      let (mut m, mut m2, nm) = (0.0, 0.0, 40); for _ in 0..nm { for _ in 0..5 { sweep(&mut lat, t, &mut r, eps); } let e = lat.energy(); m += e; m2 += e*e; }
      m /= nm as f64; println!("L={l} {name} t={t:5.2} <w>={m:.5} sd={:.5}", (m2 / nm as f64 - m * m).max(0.0).sqrt()); }
  }
}
