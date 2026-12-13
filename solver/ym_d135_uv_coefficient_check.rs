// D135: deltaE_Lambda = 1/2 sum_{0<|k|<=Lambda} (w1+w2-2|k|), k in Z^3 (L=2pi, V=(2pi)^3), m=1.
fn main(){let m2=1.0f64;let v=(2.0*std::f64::consts::PI).powi(3);
 for lam in [20i64,40,80]{let (mut de,mut lead,mut rb)=(0f64,0f64,0f64);
  for a in -lam..=lam{for b in -lam..=lam{for c in -lam..=lam{let k2=(a*a+b*b+c*c) as f64;if k2==0.0||k2>(lam*lam) as f64{continue;}let k=k2.sqrt();
   let w1=(k2+m2).sqrt();let w2=(k2+m2*(c*c) as f64/k2).sqrt();de+=0.5*(w1+w2-2.0*k);lead+=m2/3.0/k;rb+=m2*m2/8.0/(k*k2);}}}
  let r=lead-de;println!("Lambda={lam}: dE/(V L^2)={:.6e} target m^2/(12pi^2)={:.6e}; R={:.4e} in [0,{:.4e}]: {}",de/(v*(lam*lam) as f64),m2/(12.0*std::f64::consts::PI.powi(2)),r,rb,r>=0.0&&r<=rb);}}
