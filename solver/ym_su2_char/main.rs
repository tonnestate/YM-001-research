// D37: certified SU(2) character data for the 4D Wilson action at complex beta.
// exp(beta/2 tr U) = c0(beta) [1 + sum_{j>=1/2} d_j a_j(beta) chi_j(U)],  a_j = I_{2j+1}(beta)/I_1(beta), d_j = 2j+1.
// Polymer activity bound (link-connected plaquette sets, link-disjoint compatibility, |chi_j| <= d_j):
//   |w(X)| <= prod_p eps(beta),  eps(beta) = sum_{k>=1} (k+1)^2 |I_{k+1}(beta)/I_1(beta)|  (k = 2j).
// Kotecky-Preiss with a(X) = a|X|: 4D plaquette has 20 link-neighbours, a link lies in 6 plaquettes, a plaquette has 4 links:
//   KP: 24 x/(1-20 e x) <= a, x = eps e^a  <=>  eps <= eps*(a) = a/(e^a (24+20 e a)); decay weight b|X| replaces x by eps e^{a+b}.
// Outward-rounded interval arithmetic (next_up/next_down) for every step that enters eps; series tails bounded explicitly.
// Usage: su2char map NTHETA   |   su2char series   (exact rational Taylor coefficients of a_{1/2} = I_2/I_1)
#[derive(Clone, Copy, Debug)] struct I { l: f64, h: f64 }
fn dn(x: f64) -> f64 { x.next_down() } fn up(x: f64) -> f64 { x.next_up() }
impl I { fn p(x: f64) -> I { I { l: x, h: x } }
  fn add(self, o: I) -> I { I { l: dn(self.l + o.l), h: up(self.h + o.h) } }
  fn sub(self, o: I) -> I { I { l: dn(self.l - o.h), h: up(self.h - o.l) } }
  fn mul(self, o: I) -> I { let c = [self.l * o.l, self.l * o.h, self.h * o.l, self.h * o.h];
    I { l: dn(c.iter().cloned().fold(f64::INFINITY, f64::min)), h: up(c.iter().cloned().fold(f64::NEG_INFINITY, f64::max)) } }
  fn scale_div(self, d: f64) -> I { let a = self.l / d; let b = self.h / d; I { l: dn(a.min(b)), h: up(a.max(b)) } } }
#[derive(Clone, Copy, Debug)] struct Z { re: I, im: I }
impl Z { fn add(self, o: Z) -> Z { Z { re: self.re.add(o.re), im: self.im.add(o.im) } }
  fn mul(self, o: Z) -> Z { Z { re: self.re.mul(o.re).sub(self.im.mul(o.im)), im: self.re.mul(o.im).add(self.im.mul(o.re)) } }
  fn sdiv(self, d: f64) -> Z { Z { re: self.re.scale_div(d), im: self.im.scale_div(d) } }
  fn absmax(self) -> f64 { let a = self.re.l.abs().max(self.re.h.abs()); let b = self.im.l.abs().max(self.im.h.abs()); up(up(up(a * a) + up(b * b)).sqrt()) }
  fn absmin(self) -> f64 { let a = if self.re.l > 0.0 { self.re.l } else if self.re.h < 0.0 { -self.re.h } else { 0.0 };
    let b = if self.im.l > 0.0 { self.im.l } else if self.im.h < 0.0 { -self.im.h } else { 0.0 }; dn(dn(dn(a * a) + dn(b * b)).sqrt()) } }
// normalised Bessel J_nu(z) := I_nu(z)/(z/2)^nu = sum_k (z^2/4)^k / (k! (k+nu)!)  (entire, ~1/nu! near 0): K terms + geometric tail
fn bessel_n(nu: usize, z: Z, zabs: f64) -> (Z, f64) {
  let h = z.sdiv(2.0); let h2 = h.mul(h); let mut term = Z { re: I::p(1.0), im: I::p(0.0) };
  for m in 1..=nu { term = term.sdiv(m as f64); }
  let mut sum = term; let kmax = 40;
  for k in 1..=kmax { term = term.mul(h2).sdiv((k * (k + nu)) as f64); sum = sum.add(term); }
  let q = up(up(zabs * zabs / 4.0) / (((kmax + 1) * (kmax + 1 + nu)) as f64)); assert!(q < 0.5);
  let tail = up(up(term.absmax() * q) / dn(1.0 - q)); (sum, tail) }
fn eps_upper(z: Z, zabs: f64) -> f64 { // certified upper bound of eps(beta) = sum_k (k+1)^2 |z/2|^k |J_{k+1}/J_1|
  let (j1, t1) = bessel_n(1, z, zabs); let den = dn(j1.absmin() - t1); assert!(den > 0.0);
  let h = up(zabs / 2.0); let mut e = 0.0f64; let kcut = 30; let mut hk = 1.0f64;
  for k in 1..=kcut { hk = up(hk * h); let (jk, tk) = bessel_n(k + 1, z, zabs);
    e = up(e + up(up(up(((k + 1) * (k + 1)) as f64 * hk) * up(jk.absmax() + tk)) / den)); }
  // tail k > kcut: |J_{k+1}| <= e^{|z|^2/4}/(k+1)!, sum_{k>kcut} (k+1)^2 h^k/(k+1)! <= 2 x first term for |z| <= 2
  let mut f = 1.0f64; for m in 1..=(kcut + 2) { f = up(f / (m as f64)); } for _ in 0..(kcut + 1) { f = up(f * h); }
  e = up(e + up(up(2.0 * ((kcut + 2) * (kcut + 2)) as f64 * f * up((zabs * zabs / 4.0).exp() * 1.0000001)) / den)); e }

// D37.2: Finner's generalised Hoelder inequality (EXTERN, Finner 1992): each link lies in <= 6 plaquettes of X, U_p is Haar
// distributed, hence |w(X)| <= prod_p ||f||_{L^6(SU(2))}.  ||f||_6^6 = (2/pi) int_0^pi |e^{beta cos t}/c0 - 1|^6 sin^2 t dt.
fn cos_enc(l: f64, h: f64) -> I { // cos on [l,h] subset [-1.5,1.5]
  let s = 4.0 * f64::EPSILON; let (al, ah) = if l <= 0.0 && h >= 0.0 { (0.0, l.abs().max(h)) } else { (l.abs().min(h.abs()), l.abs().max(h.abs())) };
  I { l: ah.cos() - s, h: (al.cos() + s).min(1.0) } }
fn sin_enc(l: f64, h: f64) -> I { let s = 4.0 * f64::EPSILON; I { l: l.sin() - s, h: h.sin() + s } }
fn eps6_upper(z: Z, zabs: f64) -> f64 {
  let (j1, t1) = bessel_n(1, z, zabs); // c0 = J_1 (normalised), enclosure j1 +- t1
  let c0 = Z { re: I { l: dn(j1.re.l - t1), h: up(j1.re.h + t1) }, im: I { l: dn(j1.im.l - t1), h: up(j1.im.h + t1) } };
  let m2 = c0.re.mul(c0.re).add(c0.im.mul(c0.im)); assert!(m2.l > 0.0);
  let inv = I { l: dn(1.0 / m2.h), h: up(1.0 / m2.l) };
  let ic0 = Z { re: c0.re.mul(inv), im: I { l: -c0.im.h, h: -c0.im.l }.mul(inv) };
  let n = 4000; let pi = std::f64::consts::PI; let mut acc = 0.0f64;
  for i in 0..n { let (t0, t1) = (pi * i as f64 / n as f64, pi * (i + 1) as f64 / n as f64);
    let c = I { l: t1.cos() - 4.0 * f64::EPSILON, h: t0.cos() + 4.0 * f64::EPSILON }; // cos decreasing on [0,pi]
    let sn = (if t0 <= pi / 2.0 && t1 >= pi / 2.0 { 1.0 } else { t0.sin().max(t1.sin()) }) + 4.0 * f64::EPSILON;
    let xr = z.re.mul(c); let yi = z.im.mul(c);
    let ex = I { l: dn(xr.l.exp() * (1.0 - 4.0 * f64::EPSILON)), h: up(xr.h.exp() * (1.0 + 4.0 * f64::EPSILON)) };
    let e = Z { re: ex.mul(cos_enc(yi.l, yi.h)), im: ex.mul(sin_enc(yi.l, yi.h)) };
    let f = e.mul(ic0).add(Z { re: I::p(-1.0), im: I::p(0.0) });
    let a = f.absmax(); let a6 = up(up(up(a * a) * up(a * a)) * up(a * a));
    acc = up(acc + up(up(a6 * up(sn * sn)) * up((t1 - t0) * 1.0000001))); }
  acc = up(acc * up(2.0 / pi * 1.0000001)); up(acc.powf(1.0 / 6.0) * 1.000001) }

// D39: group-general analytic bound. f = e^{beta s}/c0 - 1, s = Re tr U / N, c0 = E e^{beta s}, E s = 0 (N >= 2).
// |e^{beta s} - 1 - beta s| <= delta := r^2 e^r / 2 (|s| <= 1), |c0 - 1| <= delta, so by Minkowski
// ||f||_6 <= (r ||s||_6 + 2 delta) / (1 - delta).  ||s||_6^6 = E[(Re tr U)^6] / N^6, exact rational (Weyl check below).
fn weyl_moment6(n: usize, grid: usize) -> f64 { // E[(Re tr U)^6] by trapezoid on the maximal torus (exact for trig polys of low degree)
  let pi = std::f64::consts::PI; let mut num = 0.0; let mut den = 0.0;
  if n == 2 { for i in 0..grid { let t = 2.0 * pi * i as f64 / grid as f64; let w = (2.0 * (t).sin()).powi(2); let x = 2.0 * t.cos(); num += w * x.powi(6); den += w; } }
  else { for i in 0..grid { for j in 0..grid { let a = 2.0 * pi * i as f64 / grid as f64; let b = 2.0 * pi * j as f64 / grid as f64; let c = -a - b;
    let v = |x: f64, y: f64| 2.0 - 2.0 * (x - y).cos(); let w = v(a, b) * v(b, c) * v(a, c); let x = a.cos() + b.cos() + c.cos(); num += w * x.powi(6); den += w; } } }
  num / den }
fn finner_radius(nn: usize, m6: f64, epsstar: f64) -> f64 { // largest r on 1e-6 grid with certified bound <= epsstar
  let s6 = up(up(m6 / (nn as f64).powi(6)).powf(1.0 / 6.0) * 1.000001); let mut r = 0.0f64;
  loop { let r2 = r + 1e-6; let d = up(up(r2 * r2) * up(r2.exp() * 1.0000001) / 2.0);
    let b = up(up(up(r2 * s6) + up(2.0 * d)) / dn(1.0 - d)); if b > epsstar { return r } r = r2; } }
fn main() {
  let a: Vec<String> = std::env::args().skip(1).collect();
  // eps* = max_a a/(e^a (24 + 20 e a)), certified lower bound by evaluating at a grid point (any a is valid)
  let mut best = (0.0f64, 0.0f64);
  for i in 1..=200 { let aa = i as f64 * 0.005; let v = dn(aa / up(up(aa.exp() * 1.0000001) * up(24.0 + up(20.0 * std::f64::consts::E * 1.0000001 * aa)))); if v > best.1 { best = (aa, v); } }
  if std::env::var("YM_CLOSED").is_ok() { // D37.1: Haar kills open polymers -> only closed sets, |X| >= 6
    // condition 24 (20e)^5 x^6 / (1 - 20 e x) <= a, x = eps e^a; certified: evaluate with upward rounding, bisect on eps
    best = (0.0, 0.0); let ee = up(20.0 * up(std::f64::consts::E * 1.0000001));
    for i in 1..=400 { let aa = i as f64 * 0.01; let (mut lo, mut hi) = (0.0f64, 1.0 / ee);
      for _ in 0..100 { let mid = 0.5 * (lo + hi); let x = up(mid * up(aa.exp() * 1.0000001)); let ex = up(ee * x);
        let ok = ex < 1.0 && up(up(24.0 * up(ex.powi(5) * 1.000001) * x) / dn(1.0 - ex)) <= aa; if ok { lo = mid } else { hi = mid } }
      if lo > best.1 { best = (aa, lo); } } }
  println!("KP threshold: a = {:.3}, eps* >= {:.6e}", best.0, best.1);
  if a.first().map(|s| s.as_str()) == Some("map") { // full sector boxes: annular sector [r,r2] x [th0,th1] enclosed in a box
    let l6 = std::env::var("YM_L6").is_ok(); let nth: usize = a[1].parse().unwrap(); let pi = std::f64::consts::PI; let mut rmin = f64::INFINITY;
    for it in 0..nth { let (t0, t1) = (pi * it as f64 / nth as f64, pi * (it + 1) as f64 / nth as f64);
      let mut r = 0.0f64; let dr = 1e-5;
      loop { let r2 = r + dr; let mut xs = vec![]; let mut ys = vec![];
        let mut angs = vec![t0, t1]; for q in [0.0, pi / 2.0, pi] { if q > t0 && q < t1 { angs.push(q) } }
        for &rr in &[r, r2] { for &t in &angs { xs.push(rr * t.cos()); ys.push(rr * t.sin()); } }
        let f = |v: &Vec<f64>, m: bool| v.iter().cloned().fold(if m { f64::INFINITY } else { f64::NEG_INFINITY }, |x, y| if m { x.min(y) } else { x.max(y) });
        let z = Z { re: I { l: dn(dn(f(&xs, true)) - 1e-15), h: up(up(f(&xs, false)) + 1e-15) }, im: I { l: dn(dn(f(&ys, true)) - 1e-15), h: up(up(f(&ys, false)) + 1e-15) } };
        let ev = if l6 { eps6_upper(z, up(r2 * 1.0000001)) } else { eps_upper(z, up(r2 * 1.0000001)) }; if ev > best.1 { break } r = r2; if r > 2.0 { break } }
      rmin = rmin.min(r); println!("sector [{:.4},{:.4}]: certified KP radius r >= {:.5}", t0, t1, r); }
    println!("certified disc (upper half, conj-symmetric): |beta| <= {:.5}", rmin); }
  if a.first().map(|s| s.as_str()) == Some("group") {
    println!("SU(2): E[(tr U)^6] numeric = {:.12} (exact 5)", weyl_moment6(2, 64));
    println!("SU(3): E[(Re tr U)^6] numeric = {:.12} (exact 130/64 = 2.03125)", weyl_moment6(3, 64));
    println!("SU(2) Finner+closed radius (action beta/2 tr U): |beta| < {:.6}", finner_radius(2, 5.0 * 64.0 / 64.0 * 1.0, best.1));
    println!("SU(3) Finner+closed radius (action beta/3 Re tr U): |beta| < {:.6}", finner_radius(3, 130.0 / 64.0, best.1)); }
  if a.first().map(|s| s.as_str()) == Some("eval") { let (re, im): (f64, f64) = (a[1].parse().unwrap(), a[2].parse().unwrap());
    let z = Z { re: I::p(re), im: I::p(im) }; println!("eps({re},{im}) <= {:.6e}; L6 <= {:.6e}", eps_upper(z, up((re * re + im * im).sqrt())), eps6_upper(z, up((re * re + im * im).sqrt()))); }
}
