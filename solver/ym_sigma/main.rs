// D35: complex interface tension of 3D Z2 gauge theory from the transfer matrix (dual Ising, slice nx x ny, complex t).
// sigma(t) = -(1/ny) * log( lambda0^{(hx=1)} / lambda0^{(untwisted)} ), principal log; flip-even block, largest |lambda|
// over all momentum sectors (random flip-symmetric start; momentum-0 only with YM_P0=1).
// Factorized application T = V^{1/2} K V^{1/2}, never forming T. Power iteration with bilinear Rayleigh quotient.
// Usage: sigma nx ny |t| arg [iters]
#[derive(Clone, Copy)] struct C(f64, f64);
impl C { fn a(self, o: C) -> C { C(self.0 + o.0, self.1 + o.1) } fn m(self, o: C) -> C { C(self.0 * o.0 - self.1 * o.1, self.0 * o.1 + self.1 * o.0) }
  fn n2(self) -> f64 { self.0 * self.0 + self.1 * self.1 } fn sc(self, r: f64) -> C { C(self.0 * r, self.1 * r) }
  fn d(self, o: C) -> C { let q = o.n2(); C((self.0 * o.0 + self.1 * o.1) / q, (self.1 * o.0 - self.0 * o.1) / q) }
  fn ln(self) -> C { C(0.5 * self.n2().ln(), self.1.atan2(self.0)) } }
fn top(nx: usize, ny: usize, r: f64, th: f64, hx: usize, iters: usize) -> (C, f64) { top_p(nx, ny, r, th, hx, iters, false) }
// odd=true: flip-odd, translation-invariant start vector v(s) = popcount(s) - nb/2 (magnetic flux m_z sector)
fn top_p(nx: usize, ny: usize, r: f64, th: f64, hx: usize, iters: usize, odd: bool) -> (C, f64) {
  let nb = nx * ny; let ns = 1usize << nb; let t = C(r * th.cos(), r * th.sin());
  let hv: Vec<C> = (0..ns).map(|s| { let mut c = 0; for y in 0..ny { for x in 0..nx { let i = x + nx * y; let bi = (s >> i) & 1;
      let tx = if hx == 1 && x == nx - 1 { 1 } else { 0 };
      if bi ^ ((s >> ((x + 1) % nx + nx * y)) & 1) ^ tx == 1 { c += 1 } if bi ^ ((s >> (x + nx * ((y + 1) % ny))) & 1) == 1 { c += 1 } } }
      let h = c as f64 / 2.0; C(r.powf(h) * (h * th).cos(), r.powf(h) * (h * th).sin()) }).collect();
  let apply = |v: &mut Vec<C>| { for s in 0..ns { v[s] = v[s].m(hv[s]); }
    for b in 0..nb { let m = 1usize << b; for s in 0..ns { if s & m == 0 { let (p, q) = (v[s], v[s | m]); v[s] = p.a(q.m(t)); v[s | m] = q.a(p.m(t)); } } }
    for s in 0..ns { v[s] = v[s].m(hv[s]); } };
  // refuter D35 corr. 15: sigma must use the largest twisted eigenvalue over ALL momentum sectors -> random flip-symmetric
  // (even, or odd for YM_MAG) start vector; uniform (momentum-0) start only with YM_P0=1.
  let full = ns - 1; let sgn = if odd { -1.0 } else { 1.0 }; let mut seed = 0x2545F4914F6CDD1Du64 ^ (hx as u64 + 7);
  let mut v: Vec<C> = vec![C(0.0, 0.0); ns];
  if std::env::var("YM_P0").is_ok() { for s in 0..ns { v[s] = if odd { C(s.count_ones() as f64 - nb as f64 / 2.0, 0.0) } else { C(1.0, 0.0) }; } }
  else { for s in 0..ns { if s & 1 == 0 { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; let x = (seed % 20001) as f64 / 10000.0 - 1.0; v[s] = C(x, 0.0); v[s ^ full] = C(sgn * x, 0.0); } } } let mut lam = C(0.0, 0.0); let mut delta = 1.0;
  for _ in 0..iters { let mut w = v.clone(); apply(&mut w);
    let (num, den) = (0..ns).fold((C(0., 0.), C(0., 0.)), |(a, b), s| (a.a(v[s].m(w[s])), b.a(v[s].m(v[s]))));
    let l = num.d(den); delta = ((l.0 - lam.0).powi(2) + (l.1 - lam.1).powi(2)).sqrt() / l.n2().sqrt(); lam = l;
    let nn = w.iter().map(|z| z.n2()).sum::<f64>().sqrt(); v = w.iter().map(|z| z.sc(1.0 / nn)).collect(); if delta < 1e-14 { break } }
  (lam, delta) }
fn main() { let a: Vec<f64> = std::env::args().skip(1).map(|s| s.parse().unwrap()).collect();
  let (nx, ny, r, th) = (a[0] as usize, a[1] as usize, a[2], a[3]); let it = if a.len() > 4 { a[4] as usize } else { 400 };
  if std::env::var("YM_GAP").is_ok() { // complex mass gap in the untwisted flip-even block: deflated power iteration
    let nb = nx * ny; let ns = 1usize << nb; let t = C(r * th.cos(), r * th.sin());
    let hv: Vec<C> = (0..ns).map(|s| { let mut c = 0; for y in 0..ny { for x in 0..nx { let i = x + nx * y; let bi = (s >> i) & 1;
        if bi ^ ((s >> ((x + 1) % nx + nx * y)) & 1) == 1 { c += 1 } if bi ^ ((s >> (x + nx * ((y + 1) % ny))) & 1) == 1 { c += 1 } } }
        let h = c as f64 / 2.0; C(r.powf(h) * (h * th).cos(), r.powf(h) * (h * th).sin()) }).collect();
    let apply = |v: &mut Vec<C>| { for s in 0..ns { v[s] = v[s].m(hv[s]); }
      for b in 0..nb { let m = 1usize << b; for s in 0..ns { if s & m == 0 { let (p, q) = (v[s], v[s | m]); v[s] = p.a(q.m(t)); v[s | m] = q.a(p.m(t)); } } }
      for s in 0..ns { v[s] = v[s].m(hv[s]); } };
    let full = ns - 1; let bil = |u: &Vec<C>, w: &Vec<C>| (0..ns).fold(C(0., 0.), |a, s| a.a(u[s].m(w[s])));
    let mut psi = vec![C(1.0, 0.0); ns]; let mut l0 = C(0., 0.);
    for _ in 0..it { let mut w = psi.clone(); apply(&mut w); let l = bil(&psi, &w).d(bil(&psi, &psi)); let nn = w.iter().map(|z| z.n2()).sum::<f64>().sqrt();
      psi = w.iter().map(|z| z.sc(1.0 / nn)).collect(); if (l.0 - l0.0).abs() + (l.1 - l0.1).abs() < 1e-15 * l.n2().sqrt() { l0 = l; break } l0 = l; }
    let pp = bil(&psi, &psi);
    // flip-even random start, deflate psi bilinearly each step
    let mut seed = 12345u64; let mut v: Vec<C> = vec![C(0., 0.); ns];
    for s in 0..ns { if s & 1 == 0 { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; let x = C((seed % 2001) as f64 / 1000.0 - 1.0, 0.0); v[s] = x; v[s ^ full] = x; } }
    let defl = |v: &mut Vec<C>| { let c = bil(&psi, v).d(pp); for s in 0..ns { v[s] = v[s].a(psi[s].m(c).sc(-1.0)); } };
    defl(&mut v); let mut l1 = C(0., 0.); let mut del = 1.0;
    for _ in 0..it { let mut w = v.clone(); apply(&mut w); defl(&mut w); let l = bil(&v, &w).d(bil(&v, &v));
      del = ((l.0 - l1.0).abs() + (l.1 - l1.1).abs()) / l.n2().sqrt(); l1 = l; let nn = w.iter().map(|z| z.n2()).sum::<f64>().sqrt(); v = w.iter().map(|z| z.sc(1.0 / nn)).collect(); if del < 1e-12 { break } }
    let q = l1.d(l0); println!("slice {nx}x{ny} |t|={r} arg={th}: gap |l1/l0| = {:.8e}  m = {:.6e}  (conv {:.1e})", q.n2().sqrt(), -0.5 * q.n2().ln(), del); return }
  if std::env::var("YM_MAG").is_ok() { let (le, de) = top(nx, ny, r, th, 0, it); let (lo, dn) = top_p(nx, ny, r, th, 0, it, true); let mu = lo.d(le); let f = mu.ln().sc(-1.0);
    println!("slice {nx}x{ny} |t|={r} arg={th}: f_m = -ln(l_odd/l_even) = {:.10e} {:+.10e}i  |mu| = {:.12e} (conv {:.1e} {:.1e})", f.0, f.1, mu.n2().sqrt(), de, dn); return }
  let (l0, d0) = top(nx, ny, r, th, 0, it); let (l1, d1) = top(nx, ny, r, th, 1, it); let sg = l1.d(l0).ln().sc(-1.0 / ny as f64);
  println!("slice {nx}x{ny} |t|={r} arg={th}: sigma = {:.10e} {:+.10e}i   (conv {:.1e} {:.1e})", sg.0, sg.1, d0, d1); }
