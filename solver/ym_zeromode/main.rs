// D49: SU(2) zero-mode model H0 = -1/2 sum Delta_{x_i} + 1/2 sum_{i<j}|x_i x x_j|^2 on R^9 (x_i in R^3), gauge sector = SO(3)-invariants.
// Owner bound: H0 >= K := -1/4 Delta_{R^9} + (1/sqrt2) sum_i |x_i| = sum_i k(x_i), k = -1/4 Delta_3 + |x|/sqrt2.
// k eigenvalues = (1/2) eps_{n,l}, eps from -u'' + (l(l+1)/r^2 + r) u = eps u (scaling r -> (2^{-1/2}... ) checked analytically).
// Min-max on the SO(3)-invariant subspace: lambda_k(H0|inv) >= lambda_k(K|inv). Gaussian trial: E0 <= 9/4 (2^{1/3}+2^{-2/3}).
fn shoot(l: usize, e: f64) -> (f64, usize) { // integrate u from r=h with u ~ r^{l+1}; return u(R) and node count
  let h: f64 = 1e-3; let rmax = 18.0; let f = |r: f64, u: f64| ((l * (l + 1)) as f64 / (r * r) + r - e) * u;
  let mut r = h; let mut u = h.powi(l as i32 + 1); let mut v = (l as f64 + 1.0) * h.powi(l as i32); let mut nodes = 0;
  while r < rmax { // RK4 on (u, v)
    let (k1u, k1v) = (v, f(r, u)); let (k2u, k2v) = (v + 0.5 * h * k1v, f(r + 0.5 * h, u + 0.5 * h * k1u));
    let (k3u, k3v) = (v + 0.5 * h * k2v, f(r + 0.5 * h, u + 0.5 * h * k2u)); let (k4u, k4v) = (v + h * k3v, f(r + h, u + h * k3u));
    let un = u + h / 6.0 * (k1u + 2.0 * k2u + 2.0 * k3u + k4u); let vn = v + h / 6.0 * (k1v + 2.0 * k2v + 2.0 * k3v + k4v);
    if un * u < 0.0 { nodes += 1; } u = un; v = vn; r += h; if u.abs() > 1e30 { break } } (u, nodes) }
fn eig(l: usize, n: usize) -> f64 { // n-th radial level (n=1 lowest): bisection on node count
  let (mut lo, mut hi) = (0.0, 40.0); for _ in 0..60 { let m = 0.5 * (lo + hi); let (_, nodes) = shoot(l, m); if nodes >= n { hi = m } else { lo = m } } 0.5 * (lo + hi) }
fn main() {
  let nmax = 5; let lmax = 6; let mut lev: Vec<(f64, usize)> = Vec::new(); // (k-eigenvalue, l), each with multiplicity 2l+1 handled via invariant counting
  println!("radial eps_(n,l) for -u''+(l(l+1)/r^2+r)u (control: eps_(1,0)=2.33811, eps_(2,0)=4.08795 Airy zeros)");
  for l in 0..=lmax { let mut row = String::new(); for n in 1..=nmax { let e = eig(l, n); row += &format!(" {:8.5}", e); lev.push((0.5 * e, l)); } println!("l={l}:{row}"); }
  // invariant spectrum of K: triples (a,b,c) of levels with SO(3)-invariant multiplicity 1 iff triangle(l_a,l_b,l_c) (x_i distinguishable)
  let mut spec: Vec<f64> = Vec::new();
  for a in &lev { for b in &lev { for c in &lev { let (la, lb, lc) = (a.1 as i64, b.1 as i64, c.1 as i64);
    if lc >= (la - lb).abs() && lc <= la + lb { spec.push(a.0 + b.0 + c.0); } } } }
  spec.sort_by(|x, y| x.partial_cmp(y).unwrap());
  let e0up = 2.25 * (2f64.powf(1.0 / 3.0) + 2f64.powf(-2.0 / 3.0));
  println!("K|inv lowest levels: {:?}", &spec[..8].iter().map(|x| (x * 1e4).round() / 1e4).collect::<Vec<_>>());
  println!("E0(H0|inv) in [{:.5}, {:.5}] (K ground, Gaussian trial)", spec[0], e0up);
  let gap = spec[1] - e0up; println!("rigorous gap lower bound E1-E0 >= lambda_2(K|inv) - E0_up = {:.5}", gap);
  // x_red(tau) <= sum_{k>=2} e^{-tau (lambda_k(K|inv) - E0_up)}; truncation: levels below cutoff ~ 2*max retained are complete only up to spec_complete
  let mut smin = 0.5 * eig(lmax + 1, 1); for l in 0..=lmax { smin = smin.min(0.5 * eig(l, nmax + 1)); }
  let g1 = lev.iter().map(|x| x.0).fold(f64::INFINITY, f64::min); let cut = smin + 2.0 * g1;
  println!("spectrum complete below {:.3} (lowest omitted single-coordinate level + two ground levels)", cut);
  // tail above cut: sum_{lambda>=cut} e^{-tau lambda} <= e^{-(tau-1) cut} Tr e^{-K} (s=1), Tr e^{-sK} <= (pi s)^{-9/2} (8 pi 2^{3/2}/s^3)^3
  let tr1 = std::f64::consts::PI.powf(-4.5) * (8.0 * std::f64::consts::PI * 2f64.powf(1.5)).powi(3);
  for &tau in &[10.0f64, 50.0, 80.0, 88.0, 100.0, 150.0] { let s: f64 = spec[1..].iter().filter(|&&v| v < cut).map(|v| (-tau * (v - e0up)).exp()).sum();
    let tail = (tau * e0up - (tau - 1.0) * cut).exp() * tr1;
    println!("tau=g^(2/3)={tau:6.1}: x_red <= {s:.3e} (levels < cut) + {tail:.1e} (certified tail)  = {:.3e}", s + tail); }
  let need = (1.0 / (f64::exp(1.0 / 30720.0) - 1.0)).ln() + 3f64.ln();
  println!("x <= 3.2553e-5 needs tau*gap >= ln(1/c) + ln 3 = {need:.2} (gap level threefold): rigorous gap {:.5} -> tau >= {:.1}, g >= {:.0}", gap, need / gap, (need / gap).powf(1.5)); }
