// D33: full complex spectrum of the symmetric transfer matrix T = V^{1/2} K V^{1/2} of 3D Z2 gauge theory
// (dual Ising, untwisted sector), slice a x b, complex t. Non-normality diagnostics:
//   - Lidskii control: sum_k lambda_k^m vs Tr T^m (direct),
//   - Petermann factors K_k = (psi^dag psi)^2 / |psi^T psi|^2 (complex symmetric: left eigvec = right^T),
//   - complex gap |lambda_1/lambda_0|, and S_n = sum_k |lambda_k/lambda_0|^n (OBL-UB-spec (ii)).
// Dense (2^{ab} <= 4096), Householder-Hessenberg + Wilkinson-shifted complex QR, inverse iteration for eigvecs.
// Usage: spec a b |t| arg [n_list...]
#[derive(Clone, Copy, Debug)] struct C(f64, f64);
impl C {
  fn a(self, o: C) -> C { C(self.0 + o.0, self.1 + o.1) } fn s(self, o: C) -> C { C(self.0 - o.0, self.1 - o.1) }
  fn m(self, o: C) -> C { C(self.0 * o.0 - self.1 * o.1, self.0 * o.1 + self.1 * o.0) }
  fn cj(self) -> C { C(self.0, -self.1) } fn n2(self) -> f64 { self.0 * self.0 + self.1 * self.1 } fn ab(self) -> f64 { self.n2().sqrt() }
  fn sc(self, r: f64) -> C { C(self.0 * r, self.1 * r) }
  fn d(self, o: C) -> C { let q = o.n2(); C((self.0 * o.0 + self.1 * o.1) / q, (self.1 * o.0 - self.0 * o.1) / q) }
  fn sqrt(self) -> C { let r = self.ab(); let re = ((r + self.0) / 2.0).max(0.0).sqrt(); let im = ((r - self.0) / 2.0).max(0.0).sqrt(); C(re, if self.1 < 0.0 { -im } else { im }) }
  fn ln(self) -> C { C(self.ab().ln(), self.1.atan2(self.0)) } fn pw(self, k: f64) -> C { let l = self.ln(); let r = (l.0 * k).exp(); C(r * (l.1 * k).cos(), r * (l.1 * k).sin()) }
}
const Z: C = C(0.0, 0.0);
fn build(nx: usize, ny: usize, t: C) -> Vec<Vec<C>> {
  // optional YM_TW="hx hy p": twisted slice (dual antiperiodic in x/y) and flip-parity block p (0 even, 1 odd, 2 full)
  let tw: Vec<usize> = std::env::var("YM_TW").map(|v| v.split_whitespace().map(|x| x.parse().unwrap()).collect()).unwrap_or(vec![0, 0, 2]);
  build_tw(nx, ny, t, tw[0], tw[1], tw[2]) }
fn build_tw(nx: usize, ny: usize, t: C, hx: usize, hy: usize, par: usize) -> Vec<Vec<C>> {
  let nb = nx * ny; let ns = 1usize << nb;
  let intra: Vec<usize> = (0..ns).map(|s| { let mut c = 0; for y in 0..ny { for x in 0..nx { let i = x + nx * y; let bi = (s >> i) & 1;
      let tx = if hx == 1 && x == nx - 1 { 1 } else { 0 }; let ty = if hy == 1 && y == ny - 1 { 1 } else { 0 };
      if bi ^ ((s >> ((x + 1) % nx + nx * y)) & 1) ^ tx == 1 { c += 1 } if bi ^ ((s >> (x + nx * ((y + 1) % ny))) & 1) ^ ty == 1 { c += 1 } } } c }).collect();
  let hv: Vec<C> = intra.iter().map(|&c| t.pw(c as f64 / 2.0)).collect();
  let tp: Vec<C> = (0..=nb).map(|k| t.pw(k as f64)).collect();
  let el = |x: usize, y: usize| hv[x].m(tp[(x ^ y).count_ones() as usize]).m(hv[y]);
  if par == 2 { let mut m = vec![vec![Z; ns]; ns]; for x in 0..ns { for y in 0..ns { m[x][y] = el(x, y); } } return m }
  let full = ns - 1; let reps: Vec<usize> = (0..ns).filter(|s| s & 1 == 0).collect(); let sg = if par == 0 { 1.0 } else { -1.0 };
  reps.iter().map(|&x| reps.iter().map(|&y| el(x, y).a(el(x, y ^ full).sc(sg))).collect()).collect() }
fn hess_qr(mut h: Vec<Vec<C>>) -> Vec<C> {
  let n = h.len();
  for k in 0..n.saturating_sub(2) { // Householder on column k below diagonal
    let alpha: f64 = (k + 1..n).map(|i| h[i][k].n2()).sum::<f64>().sqrt(); if alpha < 1e-300 { continue }
    let x0 = h[k + 1][k]; let ph = if x0.ab() > 0.0 { x0.sc(1.0 / x0.ab()) } else { C(1.0, 0.0) };
    let mut v: Vec<C> = (k + 1..n).map(|i| h[i][k]).collect(); v[0] = v[0].a(ph.sc(alpha));
    let vn: f64 = v.iter().map(|z| z.n2()).sum(); if vn < 1e-300 { continue }
    for j in 0..n { let mut s = Z; for (i, vi) in v.iter().enumerate() { s = s.a(vi.cj().m(h[k + 1 + i][j])); } let f = s.sc(2.0 / vn);
      for (i, vi) in v.iter().enumerate() { h[k + 1 + i][j] = h[k + 1 + i][j].s(vi.m(f)); } }
    for i in 0..n { let mut s = Z; for (j, vj) in v.iter().enumerate() { s = s.a(h[i][k + 1 + j].m(*vj)); } let f = s.sc(2.0 / vn);
      for (j, vj) in v.iter().enumerate() { h[i][k + 1 + j] = h[i][k + 1 + j].s(f.m(vj.cj())); } }
    for i in k + 2..n { h[i][k] = Z; } }
  let hn: f64 = h.iter().map(|r| r.iter().map(|z| z.n2()).sum::<f64>()).sum::<f64>().sqrt();
  let mut ev = Vec::with_capacity(n); let mut hi = n; let mut iter = 0;
  while hi > 0 {
    if hi == 1 { ev.push(h[0][0]); break }
    let mut l = hi - 1; while l > 0 { if h[l][l - 1].ab() <= 1e-14 * (h[l][l].ab() + h[l - 1][l - 1].ab()) || h[l][l - 1].ab() <= 1e-15 * hn { h[l][l - 1] = Z; break } l -= 1; }
    if l == hi - 1 { ev.push(h[hi - 1][hi - 1]); hi -= 1; iter = 0; continue }
    iter += 1; assert!(iter < 10000, "QR no convergence");
    // Wilkinson shift from trailing 2x2
    let (a, b, c, d) = (h[hi - 2][hi - 2], h[hi - 2][hi - 1], h[hi - 1][hi - 2], h[hi - 1][hi - 1]);
    let tr = a.a(d); let det = a.m(d).s(b.m(c)); let disc = tr.m(tr).s(det.sc(4.0)).sqrt();
    let (e1, e2) = (tr.a(disc).sc(0.5), tr.s(disc).sc(0.5)); let mut mu = if e1.s(d).ab() < e2.s(d).ab() { e1 } else { e2 };
    if iter % 11 == 10 { mu = mu.a(C(h[hi - 1][hi - 2].ab(), 0.0)); } // exceptional shift
    for i in l..hi { h[i][i] = h[i][i].s(mu); }
    let mut rots = Vec::new();
    for k in l..hi - 1 { let (x, y) = (h[k][k], h[k + 1][k]); let r = (x.n2() + y.n2()).sqrt(); let (cs, sn) = if r < 1e-300 { (C(1.0, 0.0), Z) } else { (x.sc(1.0 / r), y.sc(1.0 / r)) };
      for j in k..n { let (p, q) = (h[k][j], h[k + 1][j]); h[k][j] = cs.cj().m(p).a(sn.cj().m(q)); h[k + 1][j] = cs.m(q).s(sn.m(p)); } rots.push((k, cs, sn)); }
    for &(k, cs, sn) in &rots { for i in 0..(k + 2).min(hi) { let (p, q) = (h[i][k], h[i][k + 1]); h[i][k] = p.m(cs).a(q.m(sn)); h[i][k + 1] = q.m(cs.cj()).s(p.m(sn.cj())); } }
    for i in l..hi { h[i][i] = h[i][i].a(mu); } }
  ev }
fn solve(m: &Vec<Vec<C>>, lam: C, b: &Vec<C>) -> Vec<C> { // Gaussian elimination with partial pivoting on (m - lam I)
  let n = m.len(); let mut a: Vec<Vec<C>> = m.clone(); for i in 0..n { a[i][i] = a[i][i].s(lam); } let mut x = b.clone();
  for k in 0..n { let p = (k..n).max_by(|&i, &j| a[i][k].ab().partial_cmp(&a[j][k].ab()).unwrap()).unwrap(); a.swap(k, p); x.swap(k, p);
    if a[k][k].ab() < 1e-300 { a[k][k] = C(1e-300, 0.0); } let piv = a[k][k];
    for i in k + 1..n { let f = a[i][k].d(piv); if f.ab() == 0.0 { continue } for j in k..n { a[i][j] = a[i][j].s(f.m(a[k][j])); } x[i] = x[i].s(f.m(x[k])); } }
  for k in (0..n).rev() { let mut s = x[k]; for j in k + 1..n { s = s.s(a[k][j].m(x[j])); } x[k] = s.d(a[k][k]); } x }
fn bkw(nx: usize, ny: usize, nr: usize, na: usize, rmax: f64) {
  // W(a,b,n) = sum_{hx,hy} Tr(T_h^n P_even): slab n -> infinity, BKW: zeros accumulate where the two largest |lambda| over the
  // union of the 4 even blocks tie. Prints r, arg, |l2|/|l1|, block ids of the top two (hx+2hy), and multiplicity of top modulus.
  println!("# BKW slab scan slice {nx}x{ny}: r arg ratio21 blk1 blk2 ntie(1e-9)");
  for ir in 1..=nr { let r = rmax * ir as f64 / nr as f64; for ia in 0..=na { let th = std::f64::consts::FRAC_PI_2 * ia as f64 / na as f64;
    let t = C(r * th.cos(), r * th.sin()); let mut allc: Vec<(C, usize)> = Vec::new();
    for h in 0..4 { let ev = hess_qr(build_tw(nx, ny, t, h & 1, h >> 1, 0)); for z in ev { allc.push((z, h)); } }
    allc.sort_by(|x, y| y.0.ab().partial_cmp(&x.0.ab()).unwrap());
    // merge exactly equal complex eigenvalues (symmetry degeneracies, e.g. x<->y twists): BKW counts distinct values
    let mut all: Vec<(f64, usize)> = Vec::new(); let mut vals: Vec<C> = Vec::new();
    for (z, h) in allc { if vals.iter().any(|v| v.s(z).ab() <= 1e-9 * z.ab().max(1e-300)) { continue } vals.push(z); all.push((z.ab(), h)); } let ntie = all.iter().take_while(|x| (x.0 - all[0].0).abs() <= 1e-9 * all[0].0).count();
    println!("{r:.4} {th:.4} {:.6e} {} {} {}", all[1].0 / all[0].0, all[0].1, all[1].1, ntie); } } }
fn main() {
  if let Ok(v) = std::env::var("YM_BKW") { let p: Vec<f64> = v.split_whitespace().map(|x| x.parse().unwrap()).collect(); bkw(p[0] as usize, p[1] as usize, p[2] as usize, p[3] as usize, p[4]); return }
  let a: Vec<f64> = std::env::args().skip(1).map(|s| s.parse().unwrap()).collect();
  let (nx, ny, r, th) = (a[0] as usize, a[1] as usize, a[2], a[3]); let ns_list: Vec<usize> = a[4..].iter().map(|&x| x as usize).collect();
  let t = C(r * th.cos(), r * th.sin()); let m = build(nx, ny, t); let ns = m.len();
  let mut ev = hess_qr(m.clone()); ev.sort_by(|x, y| y.ab().partial_cmp(&x.ab()).unwrap());
  // Lidskii control: sum lambda^2 = sum_{xy} T_xy^2 (= Tr T^2, T symmetric); sum lambda = Tr T
  let tr1 = (0..ns).fold(Z, |s, i| s.a(m[i][i])); let tr2 = (0..ns).fold(Z, |s, i| (0..ns).fold(s, |s2, j| s2.a(m[i][j].m(m[j][i]))));
  let s1 = ev.iter().fold(Z, |s, z| s.a(*z)); let s2 = ev.iter().fold(Z, |s, z| s.a(z.m(*z)));
  println!("slice {nx}x{ny} |t|={r} arg={th}: dim {ns}; Lidskii |sum l - Tr T|/|Tr T| = {:.2e}, |sum l^2 - Tr T^2|/|Tr T^2| = {:.2e}", s1.s(tr1).ab() / tr1.ab(), s2.s(tr2).ab() / tr2.ab());
  let l0 = ev[0];
  println!("  lambda0 = {:.10e} {:+.10e}i  |l1/l0| = {:.6e}  |l2/l0| = {:.6e}  mass gap m = -ln|l1/l0| = {:.6e}", l0.0, l0.1, ev[1].ab() / l0.ab(), ev[2].ab() / l0.ab(), -(ev[1].ab() / l0.ab()).ln());
  for &n in &ns_list { let sn: f64 = ev.iter().map(|z| (z.ab() / l0.ab()).powi(n as i32)).sum(); println!("  S_n = sum|l_k/l0|^n, n={n}: {:.10e}", sn); }
  if std::env::var("YM_SV").is_ok() { // Weyl majorant: sum|l_k|^n <= sum sigma_k^n = Tr |T|^n
    let mh: Vec<Vec<C>> = (0..ns).map(|i| (0..ns).map(|j| (0..ns).fold(Z, |s, k| s.a(m[k][i].cj().m(m[k][j])))).collect()).collect();
    let mut sv: Vec<f64> = hess_qr(mh).iter().map(|z| z.0.max(0.0).sqrt()).collect(); sv.sort_by(|x, y| y.partial_cmp(x).unwrap());
    println!("  sigma0/|l0| = {:.10e}  ln = {:.6e}  ln/(ab) = {:.6e}; sigma1/|l0| = {:.6e}", sv[0] / l0.ab(), (sv[0] / l0.ab()).ln(), (sv[0] / l0.ab()).ln() / (nx * ny) as f64, sv[1] / l0.ab());
    for &n in &ns_list { let w: f64 = sv.iter().map(|x| (x / l0.ab()).powi(n as i32)).sum(); let sn: f64 = ev.iter().map(|z| (z.ab() / l0.ab()).powi(n as i32)).sum();
      println!("  Weyl n={n}: ln(sum sigma^n / sum|l|^n) = {:.6e}  per n = {:.6e}", (w / sn).ln(), (w / sn).ln() / n as f64); } }
  if std::env::var("YM_EVONLY").is_ok() { return }
  // eigenvectors by inverse iteration for the 12 largest; Petermann factors
  let kmax = 12.min(ns); let mut seed = 0x9e3779b97f4a7c15u64;
  for k in 0..kmax { let lam = ev[k]; let pert = lam.a(C(1e-10 * lam.ab(), 1e-10 * lam.ab()));
    let mut b: Vec<C> = (0..ns).map(|_| { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; C((seed % 1000) as f64 / 1000.0 - 0.5, ((seed >> 20) % 1000) as f64 / 1000.0 - 0.5) }).collect();
    for _ in 0..3 { let x = solve(&m, pert, &b); let nn = x.iter().map(|z| z.n2()).sum::<f64>().sqrt(); b = x.iter().map(|z| z.sc(1.0 / nn)).collect(); }
    let herm: f64 = b.iter().map(|z| z.n2()).sum(); let bil = b.iter().fold(Z, |s, z| s.a(z.m(*z)));
    // residual check
    let res: f64 = (0..ns).map(|i| { let mut s = Z; for j in 0..ns { s = s.a(m[i][j].m(b[j])); } s.s(lam.m(b[i])).n2() }).sum::<f64>().sqrt();
    println!("  k={k:2} lambda/l0 = {:+.6e} {:+.6e}i |.|={:.6e}  Petermann K = {:.6e}  ln K = {:.6e}  resid {:.1e}", lam.d(l0).0, lam.d(l0).1, lam.ab() / l0.ab(), herm * herm / bil.n2(), (herm * herm / bil.n2()).ln(), res); }
}
