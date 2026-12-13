// Explicit elementary lower bound for P_t(1/2<=sqrt(1+t)θ<=1), SU(2):
// num ≥ e^{-t/(2(1+t))} (5/6)^2 ∫_a^{2a} θ² = e^{-t/(2(1+t))}(25/36)(7/3)a³, a = 1/(2√(1+t))   [1-cosθ≤θ²/2, sinθ≥5θ/6 on θ≤1]
// den ≤ min(π³/3, (√π/4)(π²/(2t))^{3/2})                                                      [sin²θ≤θ², 1-cosθ≥2θ²/π²]
use std::f64::consts::PI;
fn main(){ let mut mn=(1.0,0.0);
 for k in 0..=2_000_000 { let t = if k==0 {0.0} else {10f64.powf(-6.0+13.0*k as f64/2e6)};
  let a=0.5/(1.0+t).sqrt(); let num=(-t/(2.0*(1.0+t))).exp()*(1.0-4.0*a*a/6.0).powi(2)*(7.0/3.0)*a.powi(3); // sinθ ≥ θ(1-θ²/6) on [0,2a]
  let den= if t==0.0 {PI.powi(3)/3.0} else {(PI.powi(3)/3.0).min(PI.sqrt()/4.0*(PI*PI/(2.0*t)).powf(1.5))};
  let b=num/den; if b<mn.0 {mn=(b,t);} }
 println!("min explicit lower bound = {:.6} at t = {:.4}; t->inf limit = {:.6}", mn.0, mn.1, (-0.5f64).exp()*(7.0/24.0)*4.0/PI.sqrt()*(2.0/(PI*PI)).powf(1.5)); }
