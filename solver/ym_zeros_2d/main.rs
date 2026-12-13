// D28.6: zeros of S_m(beta) = sum_r I_r(beta)^{m^2} (2D U(1) torus, area A=m^2) in complex beta, |beta|<=R.
// I_0 by power series (|beta|<=20 keeps f64 cancellation error < 1e-7 relative to 1/sqrt|beta|), ratios I_k/I_{k-1} by backward recurrence.
#[derive(Clone, Copy, Debug)] struct C(f64, f64);
impl C { fn add(self, o: C) -> C { C(self.0 + o.0, self.1 + o.1) } fn mul(self, o: C) -> C { C(self.0*o.0 - self.1*o.1, self.0*o.1 + self.1*o.0) }
  fn div(self, o: C) -> C { let d = o.0*o.0 + o.1*o.1; C((self.0*o.0 + self.1*o.1)/d, (self.1*o.0 - self.0*o.1)/d) } fn abs(self) -> f64 { self.0.hypot(self.1) }
  fn ln(self) -> C { C(self.abs().ln(), self.1.atan2(self.0)) } fn exp(self) -> C { let e = self.0.exp(); C(e * self.1.cos(), e * self.1.sin()) } fn sc(self, s: f64) -> C { C(self.0*s, self.1*s) } }
fn i0(b: C) -> C { let q = b.mul(b).sc(0.25); let (mut t, mut s) = (C(1.,0.), C(1.,0.)); for k in 1..400 { t = t.mul(q).sc(1.0 / (k as f64 * k as f64)); s = s.add(t); if t.abs() < 1e-18 * s.abs().max(1e-300) && k > 10 { break } } s }
// log S_m(beta) - A log I_0 = log sum_r rho_r^A, rho_r = I_r/I_0 ; returns log|S_m| (with A log|I_0| added)
fn log_s(b: C, a: f64) -> f64 { lc(b, a).0 }
fn lc(b: C, a: f64) -> C { let kmax = (b.abs() as usize) + 80; let mut r = C(0., 0.); let mut rat = vec![C(0.,0.); kmax + 2];
  for k in (1..=kmax).rev() { r = C(1., 0.).div(C(2.0 * k as f64, 0.).div(b).add(r)); rat[k] = r; }
  // log rho_r = sum_{k<=r} log rat[k]; sum over r in Z: 1 + 2 sum_{r>=1} rho_r^A  (I_{-r}=I_r)
  let mut lr = C(0., 0.); let mut terms = vec![C(0., 0.)]; for k in 1..=kmax { lr = lr.add(rat[k].ln()); terms.push(lr.sc(a)); }
  let mx = terms.iter().map(|t| t.0).fold(f64::MIN, f64::max); let mut s = C(0., 0.);
  let even = std::env::var("YM_EVEN").is_ok();
  for (k, t) in terms.iter().enumerate() { if even && k % 2 == 1 { continue } let w = C(t.0 - mx, t.1).exp(); s = s.add(if k == 0 { w } else { w.sc(2.0) }); }
  let l0 = i0(b).ln(); C(s.abs().ln() + mx + a * l0.0, s.1.atan2(s.0) + a * l0.1) }
// winding number of S around circle radius rho centred at z (phase of S = arg(sum) + A arg I0, unwrapped stepwise)
fn wind(z: C, rho: f64, a: f64) -> f64 { let n = 720; let mut tot = 0.0; let mut prev = lc(z.add(C(rho, 0.)), a).1;
  for k in 1..=n { let t = 2.0 * std::f64::consts::PI * k as f64 / n as f64; let p = lc(z.add(C(rho * t.cos(), rho * t.sin())), a).1;
    let mut d = p - prev; while d > std::f64::consts::PI { d -= 2.0 * std::f64::consts::PI } while d < -std::f64::consts::PI { d += 2.0 * std::f64::consts::PI } tot += d; prev = p; } tot / (2.0 * std::f64::consts::PI) }
// zero count in sector {r0<=|b|<=r1, 0<=arg<=th} by the argument principle along its boundary
fn count(a: f64, r0: f64, r1: f64, th: f64) -> f64 { let n = 40000; let mut pts = vec![];
  for k in 0..n { pts.push(C(r0 + (r1 - r0) * k as f64 / n as f64, 0.)); }
  for k in 0..n { let t = th * k as f64 / n as f64; pts.push(C(r1 * t.cos(), r1 * t.sin())); }
  for k in 0..n { let r = r1 - (r1 - r0) * k as f64 / n as f64; pts.push(C(r * th.cos(), r * th.sin())); }
  for k in 0..=n { let t = th - th * k as f64 / n as f64; pts.push(C(r0 * t.cos(), r0 * t.sin())); }
  let mut tot = 0.0; let mut prev = lc(pts[0], a).1; let tp = 2.0 * std::f64::consts::PI;
  for p in &pts[1..] { let q = lc(*p, a).1; let mut d = q - prev; while d > std::f64::consts::PI { d -= tp } while d < -std::f64::consts::PI { d += tp } tot += d; prev = q; } tot / tp }
fn ratio_tail(b: C) -> C { let kmax = (b.abs() as usize) + 80; let mut r = C(0.,0.); for k in (2..=kmax).rev() { r = C(1.,0.).div(C(2.0 * k as f64,0.).div(b).add(r)); } r }
// D30.4b: common zeros across scales? Newton-refine zeros of S_m (even projection if YM_EVEN) and evaluate the
// normalised |S_{2m}/I0^{4A}| there (exact common zero <=> value 0).
fn sval(b: C, a: f64) -> C { let l = lc(b, a); let i0l = i0(b).ln(); C(l.0 - a * i0l.0, l.1 - a * i0l.1).exp() } // S/I0^A as complex
fn newton(mut z: C, a: f64) -> C { for _ in 0..60 { let f = sval(z, a); let h = 1e-6; let fp = sval(z.add(C(h, 0.)), a); let d = C((fp.0 - f.0) / h, (fp.1 - f.1) / h);
    let step = f.div(d); z = C(z.0 - step.0, z.1 - step.1); if step.abs() < 1e-13 { break } } z }
fn main() { if std::env::args().nth(1).as_deref() == Some("common") { let ng = 300;
    for m in [3usize, 4, 5, 6] { let a = (m * m) as f64; let mut zs: Vec<C> = vec![];
      for i in 1..ng { for j in 1..ng { let rr = 0.5 + 19.5 * i as f64 / ng as f64; let ph = std::f64::consts::FRAC_PI_2 * 1.1 * j as f64 / ng as f64;
        let z0 = C(rr * ph.cos(), rr * ph.sin()); if sval(z0, a).abs() < 0.05 { let z = newton(z0, a); if sval(z, a).abs() < 1e-9 && z.abs() <= 20.0 && z.1 > 0.0 && !zs.iter().any(|w| C(w.0 - z.0, w.1 - z.1).abs() < 1e-6) { zs.push(z); } } } }
      let mut mind = f64::MAX; for z in &zs { let v = sval(*z, 4.0 * a).abs(); if v < mind { mind = v } }
      println!("m={m}: {} zeros of S_m refined (|b|<=20, first quadrant); min over them of |S_2m/I0^(4A)| = {mind:.3e}", zs.len()); } return; }
  if std::env::args().nth(1).as_deref() == Some("curve") { // boundary of D_inf: smallest arg with |I1/I0| = 1
    for rr in [0.5, 1.0, 1.5, 2.0, 2.5, 3.0, 4.0, 6.0, 10.0, 20.0] { let mut hit = f64::NAN;
      for j in 0..=20000 { let ph = std::f64::consts::PI * j as f64 / 20000.0; let b = C(rr * ph.cos(), rr * ph.sin());
        if C(1.,0.).div(C(2.0,0.).div(b).add(ratio_tail(b))).abs() >= 1.0 { hit = ph / std::f64::consts::FRAC_PI_2; break } }
      println!("|b|={rr}: first arg/(pi/2) with |rho1|>=1: {hit:.4}"); } return; }
  if std::env::args().nth(1).as_deref() == Some("count") {
    for m in [2usize, 4, 6, 8, 10, 12, 16] { let a = (m * m) as f64; let mut line = format!("m={m:2}");
      for f in [0.3, 0.5, 0.6, 0.7, 0.8, 0.9, 0.95] { let c1 = count(a, 0.5, 6.0, f * std::f64::consts::FRAC_PI_2); let c2 = count(a, 6.0, 20.0, f * std::f64::consts::FRAC_PI_2);
        line += &format!(" | th={f}: N[.5,6]={c1:.2} N[6,20]={c2:.2}"); } println!("{line}"); } return; } let r_max = 20.0; let ng = 400;
  for m in [2usize, 3, 4, 6, 8, 10] { let a = (m * m) as f64; let mut found = vec![];
    // grid over first quadrant in polar coords; local minima of log|S| that are deep (< neighbours - 3) are zero candidates
    let g = |i: usize, j: usize| -> f64 { let rr = 1.0 + (r_max - 1.0) * i as f64 / ng as f64; let ph = std::f64::consts::FRAC_PI_2 * 1.2 * j as f64 / ng as f64; log_s(C(rr * ph.cos(), rr * ph.sin()), a) };
    let vals: Vec<Vec<f64>> = (0..=ng).map(|i| (0..=ng).map(|j| g(i, j)).collect()).collect();
    for i in 1..ng { for j in 1..ng { let v = vals[i][j]; let nb = [vals[i-1][j], vals[i+1][j], vals[i][j-1], vals[i][j+1]];
      if nb.iter().all(|&x| v < x) && nb.iter().cloned().fold(f64::MAX, f64::min) - v > 1.0 {
        let rr = 1.0 + (r_max - 1.0) * i as f64 / ng as f64; let ph = 1.2 * j as f64 / ng as f64; found.push((rr, ph)); } } }
    found.sort_by(|x, y| x.1.partial_cmp(&y.1).unwrap());
    let s: Vec<String> = found.iter().take(8).map(|(r, p)| { let ph = p * std::f64::consts::FRAC_PI_2; let w = wind(C(r * ph.cos(), r * ph.sin()), 0.08, a);
      let b = C(r * ph.cos(), r * ph.sin()); let rho1 = C(1.,0.).div(C(2.0,0.).div(b).add(ratio_tail(b))); // I1/I0
      let ra = rho1.ln().sc(a); // A log rho1: expect |.|-> -ln2 and phase ~ pi mod 2pi at a zero of 1+2rho1^A
      format!("(|b|={r:.2}, arg/(pi/2)={p:.3}, wind={w:.2}, |rho1|^A={:.3}, phase/pi={:.2})", ra.0.exp(), (ra.1 / std::f64::consts::PI).rem_euclid(2.0)) }).collect();
    println!("m={m} A={a}: {} zero candidates; smallest arg: {}", found.len(), s.join(" ")); } }
