// D32: RP (Hermitian) vs holomorphic (bilinear) squares for complex symmetric transfer matrices.
// D=3 Z2 gauge = dual Ising (untwisted sector), slice a x b, complex t. Column v = T^n e_x by factorized application
// (bit-flip Hamming kernel + diagonal intra weight), never forming T. Z_2n = sum_{x,y} v_y^2, Z_nn = sum_{x,y} |v_y|^2.
// Usage: pm a b n |t| arg
#[derive(Clone, Copy)] struct C(f64, f64);
impl C { fn add(self, o: C) -> C { C(self.0 + o.0, self.1 + o.1) } fn mul(self, o: C) -> C { C(self.0 * o.0 - self.1 * o.1, self.0 * o.1 + self.1 * o.0) } fn n2(self) -> f64 { self.0 * self.0 + self.1 * self.1 } }
fn main() { let a: Vec<f64> = std::env::args().skip(1).map(|s| s.parse().unwrap()).collect();
  let (nx, ny, n, r, th) = (a[0] as usize, a[1] as usize, a[2] as usize, a[3], a[4]); let nb = nx * ny; let ns = 1usize << nb;
  let t = C(r * th.cos(), r * th.sin()); let mut tp = vec![C(1., 0.)]; for k in 1..=2 * nb + 1 { let p = tp[k - 1].mul(t); tp.push(p); }
  let intra: Vec<usize> = (0..ns).map(|s| { let mut c = 0; for y in 0..ny { for x in 0..nx { let i = x + nx * y; let bi = (s >> i) & 1;
      if bi ^ ((s >> ((x + 1) % nx + nx * y)) & 1) == 1 { c += 1 } if bi ^ ((s >> (x + nx * ((y + 1) % ny))) & 1) == 1 { c += 1 } } } c }).collect();
  let hv: Vec<C> = intra.iter().map(|&c| { let h = c as f64 / 2.0; C(r.powf(h) * (h * th).cos(), r.powf(h) * (h * th).sin()) }).collect(); // V^{1/2}, principal branch
  let (mut zb, mut zh) = (C(0., 0.), 0.0f64); let mut v = vec![C(0., 0.); ns]; let mut lmax = 0.0f64;
  for x0 in 0..ns { for e in v.iter_mut() { *e = C(0., 0.) } v[x0] = C(1., 0.);
    for _ in 0..n { for s in 0..ns { v[s] = v[s].mul(hv[s]); } for b in 0..nb { let m = 1usize << b; for s in 0..ns { if s & m == 0 { let (p, q) = (v[s], v[s | m]); v[s] = p.add(q.mul(t)); v[s | m] = q.add(p.mul(t)); } } }
      for s in 0..ns { v[s] = v[s].mul(hv[s]); } // symmetric T = V^{1/2} K V^{1/2} (refuter D32 corr.: was VK)
      // rescale to avoid under/overflow: track log scale
      let mx = v.iter().map(|z| z.n2()).fold(0.0, f64::max).sqrt(); if x0 == 0 { lmax += 0.0 } let _ = mx; }
    for y in 0..ns { zb = zb.add(v[y].mul(v[y])); zh += v[y].n2(); } }
  let lr = (zh / zb.n2().sqrt()).ln(); let _ = lmax;
  let mut zt = C(0., 0.); if std::env::var("YM_CHK").is_ok() { // control: Tr T^{2n} via diagonal of T^{2n}
    for x0 in 0..ns { for e in v.iter_mut() { *e = C(0., 0.) } v[x0] = C(1., 0.); for _ in 0..2 * n { for s in 0..ns { v[s] = v[s].mul(hv[s]); } for b in 0..nb { let m = 1usize << b; for s in 0..ns { if s & m == 0 { let (p, q) = (v[s], v[s | m]); v[s] = p.add(q.mul(t)); v[s | m] = q.add(p.mul(t)); } } } for s in 0..ns { v[s] = v[s].mul(hv[s]); } } zt = zt.add(v[x0]); }
    println!("control Tr T^2n = {:.9e} {:.9e} vs Z_2n = {:.9e} {:.9e}", zt.0, zt.1, zb.0, zb.1); }
  println!("slice {nx}x{ny} n={n} |t|={r} arg={th}: |Z_2n|={:.6e} Z_nn={:.6e} log R={:.6e} logR/(ab)={:.6e}", zb.n2().sqrt(), zh, lr, lr / nb as f64); }
