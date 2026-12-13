//! Continuum one-form fluctuation operator in a constant SU(2) background (background Feynman gauge, Weitzenboeck form):
//!   H(p) = [ sum_mu X_mu^dag X_mu ] (x) 1_4  + s * 2 ad F,   X_mu = i p_mu + K_mu,  K_mu = ad A_mu,  ad F_{mu nu} = [K_mu, K_nu].
//! 12x12 Hermitian (Lorentz x colour). Scale covariance: A -> aA, p -> a p gives H -> a^2 H, so sign(lam_min) is scale-free.
//! Also certifies L,H of FREE_KERNELS `meter` (min/max of |e^{iz}-1|/|z| on |z| <= 3pi/2) by boundary sampling + Lipschitz bound.
type R12 = [[f64; 24]; 24];
fn cross(v:[f64;3])->[[f64;3];3]{[[0.0,-v[2],v[1]],[v[2],0.0,-v[0]],[-v[1],v[0],0.0]]}
fn m3(a:&[[f64;3];3],b:&[[f64;3];3])->[[f64;3];3]{let mut r=[[0.0;3];3];for i in 0..3{for j in 0..3{for k in 0..3{r[i][j]+=a[i][k]*b[k][j];}}}r}
fn jacobi_min(mut a:R12)->f64{ let n=24; let nrm:f64=a.iter().flatten().map(|x|x*x).sum::<f64>()+1e-300; for _ in 0..40{ let mut off=0.0; for i in 0..n{for j in 0..n{ if i!=j{off+=a[i][j]*a[i][j];}}} if off<1e-26*nrm{break;}
  for p in 0..n{for q in p+1..n{ if a[p][q].abs()<1e-15*nrm.sqrt(){continue;} let th=(a[q][q]-a[p][p])/(2.0*a[p][q]);
    let t=th.signum()/(th.abs()+(th*th+1.0).sqrt()); let t=if th==0.0{1.0}else{t}; let c=1.0/(t*t+1.0).sqrt(); let s=t*c;
    for k in 0..n{let (akp,akq)=(a[k][p],a[k][q]); a[k][p]=c*akp-s*akq; a[k][q]=s*akp+c*akq;}
    for k in 0..n{let (apk,aqk)=(a[p][k],a[q][k]); a[p][k]=c*apk-s*aqk; a[q][k]=s*apk+c*aqk;} }}}
  (0..n).map(|i|a[i][i]).fold(f64::INFINITY,f64::min) }
/// returns lam_min of H(p) (spin sign s)
fn lam(p:[f64;4],k:&[[[f64;3];3];4],s:f64)->f64{
  // colour part: sum_mu (i p - K)(i p + K)... X^dag X with X = i p + K (K real antisym): X^dag X = p^2 + i p (K - K^T)?? compute explicitly
  let mut re=[[0.0;12];12]; let mut im=[[0.0;12];12];
  for mu in 0..4{ let kk=m3(&k[mu],&k[mu]); for a in 0..3{for b in 0..3{
    // X^dag X = (-i p + K^T)(i p + K) = p^2 + K^T K + i p (K^T ... ) : K^T=-K  => p^2 - K K - 2 i p K
    let r= if a==b {p[mu]*p[mu]} else {0.0} - kk[a][b]; let i_= -2.0*p[mu]*k[mu][a][b];
    for l in 0..4{ re[3*l+a][3*l+b]+=r; im[3*l+a][3*l+b]+=i_; } }}}
  for mu in 0..4{for nu in 0..4{ if mu==nu{continue;} let f={let x=m3(&k[mu],&k[nu]);let y=m3(&k[nu],&k[mu]);let mut z=[[0.0;3];3];for i in 0..3{for j in 0..3{z[i][j]=x[i][j]-y[i][j];}}z};
    for a in 0..3{for b in 0..3{ re[3*mu+a][3*nu+b]+=2.0*s*f[a][b]; }}}}
  let mut big=[[0.0;24];24]; for i in 0..12{for j in 0..12{ big[i][j]=re[i][j]; big[i+12][j+12]=re[i][j]; big[i][j+12]=-im[i][j]; big[i+12][j]=im[i][j]; }}
  jacobi_min(big) }
fn minimize(k:&[[[f64;3];3];4],s:f64)->(f64,[f64;4]){
  let g:Vec<f64>=(0..7).map(|i|-1.5+0.5*i as f64).collect(); let mut best=(f64::INFINITY,[0.0;4]);
  for &a in &g{for &b in &g{for &c in &g{for &d in &g{ let p=[a,b,c,d]; let v=lam(p,k,s); if v<best.0{best=(v,p);} }}}}
  let mut h=0.25; while h>1e-6{ let mut imp=false; for i in 0..4{ for sg in [-1.0,1.0]{ let mut p=best.1; p[i]+=sg*h; let v=lam(p,k,s); if v<best.0{best=(v,p);imp=true;} }} if !imp{h/=2.0;} }
  best }
fn meter()->(f64,f64){ // g(z)=(e^{iz}-1)/z entire, zero-free on |z|<=3pi/2 (zeros at 2 pi n, n!=0) => min/max modulus on the circle
  let r=1.5*std::f64::consts::PI; let n=200_000; let (mut lo,mut hi)=(f64::INFINITY,0.0f64);
  for j in 0..n{ let t=2.0*std::f64::consts::PI*j as f64/n as f64; let (x,y)=(r*t.cos(),r*t.sin());
    let (ex,ey)=((-y).exp()*x.cos()-1.0,(-y).exp()*x.sin()); let v=(ex*ex+ey*ey).sqrt()/r; lo=lo.min(v); hi=hi.max(v); }
  // |d/dt |g(r e^{it})|| <= r*max|g'| <= r*(e^r (1+r))/r^... crude bound: |g'(z)| <= (e^r r + e^r + 1)/r^2 on |z|=r
  let lip=r*((r).exp()*r+(r).exp()+1.0)/(r*r); let err=lip*std::f64::consts::PI/n as f64;
  (lo-err,hi+err) }
fn main(){
  let (l,h)=meter(); println!("meter certified: L >= {l:.6}, H <= {h:.6}  (valid witnesses for Chip.lean trackable)");
  let bg:[(&str,[[f64;3];4]);4]=[("abelian",[[0.0,0.0,1.0],[0.0,0.0,1.0],[0.0,0.0,0.5],[0.0,0.0,0.42]]),
    ("NA(xy)",[[1.0,0.0,0.0],[0.0,1.0,0.0],[0.0,0.0,0.0],[0.0,0.0,0.0]]),
    ("NA(T136)",[[1.0,0.0,0.0],[0.0,1.0,0.0],[0.0,0.0,0.5],[0.3,0.0,0.3]]),
    ("NA(rand)",[[0.62,-0.31,0.9],[-0.4,0.75,0.1],[0.2,0.33,-0.81],[0.55,0.05,0.27]])];
  for (n,a) in bg{ let k=[cross(a[0]),cross(a[1]),cross(a[2]),cross(a[3])];
    let (s0,p0)=minimize(&k,0.0); let (s1,p1)=minimize(&k,1.0); let (s2,_)=minimize(&k,-1.0);
    println!("{n}: lam_min(-D^2) = {s0:.6} at {p0:.3?} | with +2adF: {s1:.6} at {p1:.3?} | with -2adF: {s2:.6}"); }
}
#[test] fn free_is_p2(){ let k=[[[0.0;3];3];4]; assert!((lam([0.3,0.4,0.0,0.0],&k,1.0)-0.25).abs()<1e-10); }
