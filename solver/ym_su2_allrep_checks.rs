// D102 checks: (a) 1 - sin(d t)/(d sin t) >= sin^2 t /3, d>=2; (b) owner IBP identity E x^2 = E(6+kx)x^2 z^2;
// (c) inf over 2-planes E, field angle phi of 4(6+k) E_h[|P_E q|^2 |P_E^perp q|^2] >= 1 ?
fn lnI0s(a:f64)->f64{ // ln(e^{-a} I0(a)) via series in log space (a>=0)
  if a<1e-12 {return 0.0;}
  let mut terms=Vec::new(); let mut k=0.0f64; let mut lf=0.0f64;
  loop{ let t=2.0*k*(a/2.0).ln()-2.0*lf-a; terms.push(t); k+=1.0; lf+=k.ln(); if k>a+60.0 && t< -700.0 {break;} if k>20000.0{break;} }
  let m=terms.iter().cloned().fold(f64::NEG_INFINITY,f64::max); m+terms.iter().map(|t|(t-m).exp()).sum::<f64>().ln() }
fn main(){
  // (a)
  let mut worst=f64::INFINITY; let mut wd=0; let mut wt=0.0;
  for d in 2..=300{ for i in 1..20000{ let t=std::f64::consts::PI*i as f64/20000.0; let s2=t.sin().powi(2);
    let v=(1.0-(d as f64*t).sin()/(d as f64*t.sin()))/s2; if v<worst{worst=v;wd=d;wt=t;} } }
  println!("(a) min (1-chi/d)/sin^2 = {worst:.6} at d={wd}, theta={wt:.4}  (claim >= 1/3)");
  // (b) 1D marginal density of x: e^{kx}(1-x^2)^{1/2}; E[z^2|x]=(1-x^2)/3
  for &k in &[0.0,1.0,5.0,20.0,100.0]{ let n=200000; let h=std::f64::consts::PI/n as f64; let (mut z0,mut l,mut r,mut p)=(0.,0.,0.,0.);
    for i in 0..=n{ let t=i as f64*h; let w=if i==0||i==n{1.}else if i%2==1{4.}else{2.}; let x=t.cos(); let d=w*(k*(x-1.0)).exp()*t.sin().powi(2);
      z0+=d; l+=d*x*x; r+=d*(6.0+k*x)*x*x*(1.0-x*x)/3.0; p+=d*x*x*(1.0-x*x)/3.0; }
    println!("(b) k={k:6.1}  E x^2={:.6}  E(6+kx)x^2z^2={:.6}  4(6+k)E x^2z^2={:.4}",l/z0,r/z0,4.0*(6.0+k)*p/z0); }
  // (c) Hopf coords: weight sin(eta)cos(eta) I0(k cphi cos eta) I0(k sphi sin eta)
  let mut worstc=f64::INFINITY; let mut wk=0.0; let mut wp=0.0;
  for &k in &[0.0,0.5,1.0,2.0,4.0,8.0,14.4,30.0,60.0,150.0,600.0]{ for j in 0..=40{ let ph=std::f64::consts::FRAC_PI_2*j as f64/40.0;
    let n=4000; let h=std::f64::consts::FRAC_PI_2/n as f64; let (mut z0,mut m)=(0.0,0.0);
    // log-weights, normalise by max
    let mut lw=vec![0.0;n+1];
    for i in 0..=n{ let e=i as f64*h; let (c,s)=(e.cos(),e.sin()); let a1=k*ph.cos()*c; let a2=k*ph.sin()*s;
      lw[i]=(s*c).max(1e-300).ln()+lnI0s(a1)+a1+lnI0s(a2)+a2; }
    let mx=lw.iter().cloned().fold(f64::NEG_INFINITY,f64::max);
    for i in 0..=n{ let e=i as f64*h; let w=if i==0||i==n{1.}else if i%2==1{4.}else{2.}; let d=w*(lw[i]-mx).exp(); z0+=d; m+=d*(e.cos()*e.sin()).powi(2); }
    let v=4.0*(6.0+k)*m/z0; if v<worstc{worstc=v;wk=k;wp=ph;} } }
  println!("(c) inf 4(6+k) E|P_E q|^2|P_Eperp q|^2 = {worstc:.4} at k={wk}, phi={wp:.3}  (claim >= 1)");
}
