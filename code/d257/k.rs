// D257 check: kappa(W3,W4) = lambda_min(sum_i (I-R_i)^T(I-R_i)) <= sqrt2*||[W3,W4]||_F for SU(2)
fn rot(a:f64,n:[f64;3])->[[f64;3];3]{ // Ad of exp(i a n.sigma) = rotation by 2a about n
 let (c,s)=((2.0*a).cos(),(2.0*a).sin()); let mut r=[[0.0;3];3];
 for i in 0..3{for j in 0..3{ r[i][j]=c*((i==j) as i32 as f64)+(1.0-c)*n[i]*n[j]; }}
 r[0][1]-=s*n[2]; r[0][2]+=s*n[1]; r[1][0]+=s*n[2]; r[1][2]-=s*n[0]; r[2][0]-=s*n[1]; r[2][1]+=s*n[0]; r}
fn lmin(m:[[f64;3];3])->f64{ // symmetric 3x3 smallest eigenvalue (trig method)
 let p1=m[0][1].powi(2)+m[0][2].powi(2)+m[1][2].powi(2); let q=(m[0][0]+m[1][1]+m[2][2])/3.0;
 if p1<1e-300 {return m[0][0].min(m[1][1]).min(m[2][2]);}
 let p2=(m[0][0]-q).powi(2)+(m[1][1]-q).powi(2)+(m[2][2]-q).powi(2)+2.0*p1; let p=(p2/6.0).sqrt();
 let mut b=[[0.0;3];3]; for i in 0..3{for j in 0..3{b[i][j]=(m[i][j]-if i==j{q}else{0.0})/p;}}
 let det=b[0][0]*(b[1][1]*b[2][2]-b[1][2]*b[2][1])-b[0][1]*(b[1][0]*b[2][2]-b[1][2]*b[2][0])+b[0][2]*(b[1][0]*b[2][1]-b[1][1]*b[2][0]);
 let r=(det/2.0).max(-1.0).min(1.0); let phi=r.acos()/3.0; q+2.0*p*(phi+2.0*std::f64::consts::PI/3.0).cos()}
fn main(){ let mut s:u64=0x9E3779B97F4A7C15; let mut rnd=||{s^=s<<13;s^=s>>7;s^=s<<17;(s>>11) as f64/(1u64<<53) as f64};
 let mut worst:f64=0.0; let n=2_000_000;
 for _ in 0..n{ let mut v=||{let z=2.0*rnd()-1.0; let t=6.283185307*rnd(); let r=(1.0-z*z).sqrt(); [r*t.cos(),r*t.sin(),z]};
  let (nn,mm)=(v(),v()); let (a,b)=(3.14159265*rnd(),3.14159265*rnd());
  let (r1,r2)=(rot(a,nn),rot(b,mm)); let mut k=[[0.0;3];3];
  for r in [r1,r2]{ for i in 0..3{for j in 0..3{ let mut acc=0.0; for l in 0..3{ let d1=(if l==i{1.0}else{0.0})-r[l][i]; let d2=(if l==j{1.0}else{0.0})-r[l][j]; acc+=d1*d2;} k[i][j]+=acc; }}}
  let kap=lmin(k); let cr=[nn[1]*mm[2]-nn[2]*mm[1],nn[2]*mm[0]-nn[0]*mm[2],nn[0]*mm[1]-nn[1]*mm[0]];
  let cf=2.0*2f64.sqrt()*a.sin()*b.sin()*(cr[0]*cr[0]+cr[1]*cr[1]+cr[2]*cr[2]).sqrt();
  if cf>1e-12 { worst=worst.max(kap/(2f64.sqrt()*cf)); } }
 // twist-eater: a=b=pi/2, n=e1, m=e3
 let (r1,r2)=(rot(1.5707963267948966,[1.,0.,0.]),rot(1.5707963267948966,[0.,0.,1.])); let mut k=[[0.0;3];3];
 for r in [r1,r2]{ for i in 0..3{for j in 0..3{ let mut acc=0.0; for l in 0..3{ acc+=((l==i) as i32 as f64-r[l][i])*((l==j) as i32 as f64-r[l][j]);} k[i][j]+=acc; }}}
 println!("samples={} max kappa/(sqrt2*||[W3,W4]||_F) = {:.6}  (must be <=1)", n, worst);
 println!("twist-eater kappa = {:.6} (expect 4)", lmin(k)); }
