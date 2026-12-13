//! Certified seed Q(n0) = Z(2n0)^4-torus / Z(n0)^4-torus^16 >= 449/450 for 4D SU(2) Wilson (S = (beta/2) sum Re tr U_p).
//! (T) tangent certificate (T144 Satz 30/32): log Q >= -beta*N_b*w, |w| <= I2(6b)/I1(6b) <= 1.5 b, N_b = 96(2n^3-n^2).
//! (C) cluster certificate (Satz 33, BEDINGT on Kotecky-Preiss): |log Q| <= 192 n^4 a e^{-b n}
//!     if r^6/(1-r) <= a/21, r = e*D*eps*e^{a+b}, D = 20, eps <= y e^y + e^y - 1, y = beta/2.
//! Outward safety: every bound multiplied by (1+1e-12) in the unfavourable direction.
const S:f64=1.0+1e-12;
fn eps(beta:f64)->f64{ let y=beta/2.0; (y*y.exp()+y.exp_m1())*S }
fn cluster(beta:f64,n:f64)->f64{ // best bound on |log Q| over a grid of (a,b)
  let e1=std::f64::consts::E*20.0*eps(beta); let mut best=f64::INFINITY;
  for ia in 1..400{ let a=ia as f64*0.0025; for ib in 0..400{ let b=ib as f64*0.025; let r=e1*(a+b).exp()*S; if r>=1.0{break;}
    if r.powi(6)/(1.0-r)*S<=a/21.0 { let v=192.0*n.powi(4)*a*(-b*kmin(n)).exp()*S; if v<best{best=v;} } } }
  best }
fn main(){ let thr=(450.0f64/449.0).ln(); // need -log Q <= thr
  println!("need |log Q| <= log(450/449) = {thr:.6e}; gap bound m >= ln(1/(62 u0))/n0 (Satz 27), u0 = 1-Q <= 1-exp(-bound)");
  // tangent certificate: largest beta for each n0
  for n0 in [2.0f64,4.0,6.0,8.0]{ let nb=96.0*(2.0*n0.powi(3)-n0*n0); let bstar=(thr/(1.5*nb*S)).sqrt();
    let b=bstar*0.5; let u=-(-(1.5*b*b*nb*S)).exp_m1(); println!("(T) n0={n0}: N_b={nb}, seed holds for beta <= {bstar:.4e}; e.g. beta={b:.3e}: u0<={u:.3e}, m >= {:.3}",(1.0/(62.0*u)).ln()/n0); }
  // cluster certificate: for each beta the smallest even n0 that works
  for &beta in &[0.001,0.002,0.003,0.004,0.005,0.006,0.0063]{ let mut done=false;
    for k in 1..200{ let n0=2.0*k as f64; let c=cluster(beta,n0); if c<=thr { let u=-(-c).exp_m1(); println!("(C) beta={beta}: eps<={:.4e}, seed n0={n0}: |logQ|<={c:.3e}, m >= {:.4} (lattice units)",eps(beta),(1.0/(62.0*u)).ln()/n0); done=true; break; } }
    if !done { println!("(C) beta={beta}: eps<={:.4e}: KP not satisfied / no n0<=400",eps(beta)); } }
}
/// minimal size of a non-cancelling cluster: crude n, or 4n (closed-polymer slice argument, n>=3) with env SHARP=1
fn kmin(n:f64)->f64{ if std::env::var("SHARP").is_ok() && n>=3.0 { 4.0*n } else { n } }
