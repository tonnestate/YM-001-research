// (1) Re(ABA^-1B^-1) = 1-2|a x b|^2 for unit quaternions (random test, LCG)
// (2) sup_{d>=2} |sin(d t)|/(d|sin t|) <= 1 - sin^2(t)/2 on a fine grid, d<=2000
// (3) example: 45deg group angle, perpendicular axes
type Q=[f64;4];
fn mul(p:Q,q:Q)->Q{[p[0]*q[0]-p[1]*q[1]-p[2]*q[2]-p[3]*q[3],
 p[0]*q[1]+p[1]*q[0]+p[2]*q[3]-p[3]*q[2],
 p[0]*q[2]-p[1]*q[3]+p[2]*q[0]+p[3]*q[1],
 p[0]*q[3]+p[1]*q[2]-p[2]*q[1]+p[3]*q[0]]}
fn conj(p:Q)->Q{[p[0],-p[1],-p[2],-p[3]]}
fn main(){
 let mut s:u64=12345; let mut r=||{s=s.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407);((s>>11) as f64)/((1u64<<53) as f64)*2.-1.};
 let mut e1:f64=0.;
 for _ in 0..200000{let mut a=[r(),r(),r(),r()];let mut b=[r(),r(),r(),r()];
  let na=a.iter().map(|x|x*x).sum::<f64>().sqrt();let nb=b.iter().map(|x|x*x).sum::<f64>().sqrt();
  for i in 0..4{a[i]/=na;b[i]/=nb;}
  let c=mul(mul(mul(a,b),conj(a)),conj(b));
  let cr=[a[2]*b[3]-a[3]*b[2],a[3]*b[1]-a[1]*b[3],a[1]*b[2]-a[2]*b[1]];
  let x:f64=cr.iter().map(|v|v*v).sum(); e1=e1.max((c[0]-(1.-2.*x)).abs());}
 println!("(1) max|Re C-(1-2|axb|^2)| over 2e5 random pairs = {e1:.2e}");
 let mut worst=f64::NEG_INFINITY; let mut wt=0.; let mut wd=0;
 let n=20000; for k in 1..n{let t=std::f64::consts::PI*(k as f64)/(n as f64);
  let bound=1.-0.5*t.sin().powi(2);
  for d in 2..=2000{let v=((d as f64)*t).sin().abs()/((d as f64)*t.sin().abs()); if v-bound>worst{worst=v-bound;wt=t;wd=d;}}}
 println!("(2) max over grid of |chi_d|/d - (1-sin^2/2) = {worst:.3e} at t={wt:.5}, d={wd}  (<=0 means bound holds)");
 let h=std::f64::consts::FRAC_1_SQRT_2; let a=[h,h,0.,0.]; let b=[h,0.,h,0.];
 let c=mul(mul(mul(a,b),conj(a)),conj(b)); let w=c[0]; let t=w.acos();
 let mx=(2..=2000).map(|d|((d as f64)*t).sin().abs()/((d as f64)*t.sin())).fold(0.,f64::max);
 println!("(3) X=1/4: W={w:.6}, I=1-W^2={:.6}, theta={:.4} deg, sup_d |chi_d|/d={mx:.6}",1.-w*w,t.to_degrees());}
