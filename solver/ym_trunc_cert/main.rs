// D43: certified SU(2) character truncation (owner derivation) + volume-defect error + K along coupling trajectories.
// eps_K(beta) <= (2/beta) e^{beta(1+cosh s)} sum_{k>K} k^2 e^{-ks}  (real beta>0), optimised over s on a grid.
// Also: measured sup_theta relative error (dense theta grid) to test tightness; U(1) analogue; complex-beta variant.
// D45: compression-gap constant beta - f_up(beta), f_up = (1/6) ln E_Haar e^{6 beta cos} = (1/6) ln(2 I_1(6beta)/(6beta)) (Finner).
fn bes(n: usize, x: f64) -> f64 { let h = x / 2.0; let mut t = 1.0; for m in 1..=n { t *= h / m as f64; } let mut s = t;
  for k in 1..400 { t *= h * h / (k as f64 * (k + n) as f64); s += t; if t < 1e-17 * s { break } } s }
fn tail(k: usize, r: f64) -> f64 { let m = (k + 1) as f64; r.powi(k as i32 + 1) * (m * m / (1.0 - r) + 2.0 * m * r / (1.0 - r).powi(2) + r * (1.0 + r) / (1.0 - r).powi(3)) }
fn eps_bound(b: f64, k: usize) -> f64 { let mut best = f64::INFINITY; for i in 1..4000 { let s = i as f64 * 0.005;
  let v = 2.0 / b * (b * (1.0 + s.cosh())).exp() * tail(k, (-s).exp()); if v < best { best = v } } best }
fn eps_bound_u1(b: f64, k: usize) -> f64 { let mut best = f64::INFINITY; for i in 1..4000 { let s = i as f64 * 0.005; let r = (-s).exp();
  let v = 2.0 * (b * (1.0 + s.cosh())).exp() * r.powi(k as i32 + 1) / (1.0 - r); if v < best { best = v } } best }
// eps_measured: sup over theta of the direct tail sum |w - w_K|/w (summing k = K+1..K+150 avoids roundoff of w - w_K)
fn eps_measured(b: f64, k: usize) -> f64 { let mut m: f64 = 0.0; for i in 0..=2000 { let t = std::f64::consts::PI * i as f64 / 2000.0;
  let w = (b * t.cos()).exp(); let mut wk = 0.0; for kk in (k + 1)..=(k + 150) { let chi = if t.sin().abs() < 1e-12 { if t < 1.0 { kk as f64 } else { (if kk % 2 == 1 { 1.0 } else { -1.0 }) * kk as f64 } } else { (kk as f64 * t).sin() / t.sin() };
    wk += 2.0 / b * kk as f64 * bes(kk, b) * chi; } m = m.max((wk / w).abs()); } m }
fn kneed(b: f64, eps: f64, u1: bool) -> usize { for k in 1..100000 { let e = if u1 { eps_bound_u1(b, k) } else { eps_bound(b, k) }; if e <= eps { return k } } 0 }
fn main() {
  println!("== tightness (SU(2), real beta): K, certified bound, measured sup relative error");
  for &b in &[2.5f64, 6.0] { for &k in &[4usize, 8, 12, 16, 20] { println!("beta {b:4} K {k:3}  bound {:.3e}  measured {:.3e}", eps_bound(b, k), eps_measured(b, k)); } }
  println!("== K needed for |Delta_M - Delta_MK| <= delta = 0.01, M = 2: eps <= min(1/2, delta/(24 (Mn)^4))");
  println!("   n      beta=2.5 fixed   beta(n)=2.5+0.3715 ln n (one-loop SU(2))   U(1) at beta=2.5");
  for &n in &[2.0f64, 8.0, 32.0, 128.0, 1024.0, 1.0e4, 1.0e6, 1.0e9] {
    let eps = (0.01 / (24.0 * (2.0 * n).powi(4))).min(0.5); let bn = 2.5 + 0.3715 * n.ln();
    println!("{:9.0e}   K = {:4}          beta {:6.3}: K = {:4}                     K = {:4}", n, kneed(2.5, eps, false), bn, kneed(bn, eps, false), kneed(2.5, eps, true)); }
  println!("== complex beta: |e^{{beta cos}}| >= e^{{-|Re beta|}}, |I_k(beta)| <= e^{{|beta| cosh s - ks}}: eps_K <= (2/|beta|) e^{{|Re beta| + |beta| cosh s}} tail");
  for &(re, im) in &[(2.5f64, 0.5f64), (2.5, 2.0), (6.0, 1.0)] { let a = (re * re + im * im).sqrt(); let mut best = f64::INFINITY;
    for i in 1..4000 { let s = i as f64 * 0.005; let v = 2.0 / a * (re.abs() + a * s.cosh()).exp() * tail(12, (-s).exp()); if v < best { best = v } }
    println!("beta {re}+{im}i: eps_12 <= {:.3e}  (pointwise; the Z-level bound is relative to Z(Re beta), see D43.3)", best); }
  println!("== D45 compression gap g(beta) = beta - f_up(beta) (SU(2)), f_up = (1/6) ln(2 I_1(6 beta)/(6 beta))");
  for &b in &[1.0f64, 2.0, 2.5, 3.0, 6.0, 10.0, 20.0] { let fu = (2.0 * bes(1, 6.0 * b) / (6.0 * b)).ln() / 6.0;
    let fu1 = bes(0, 6.0 * b).ln() / 6.0; println!("beta {b:5}: SU(2) g >= {:.4}   U(1) g >= {:.4}", b - fu, b - fu1); } }
