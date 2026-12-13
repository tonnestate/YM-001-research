// D136-D138 check: lattice holonomy energy vs continuum, Fourier coeff sign/asymptote.
use std::f64::consts::PI;
fn f(p:[f64;3])->f64{2.0*p.iter().map(|x|(x/2.0).sin().powi(2)).sum::<f64>().sqrt()}
fn de_lat(n:usize,th:[f64;3])->f64{ // a=1, L=n: 2*sum[f(p+th/n)-f(p)]
 let mut s=0.0;for i in 0..n{for j in 0..n{for k in 0..n{let p=[2.0*PI*i as f64/n as f64,2.0*PI*j as f64/n as f64,2.0*PI*k as f64/n as f64];
  s+=f([p[0]+th[0]/n as f64,p[1]+th[1]/n as f64,p[2]+th[2]/n as f64])-f(p);}}}2.0*s}
fn cont(th:[f64;3],m:i64)->f64{ // (2/pi^2) sum (1-cos)/|m|^4, ball |m|<=M, tail corr 4pi/M for the "1" part
 let mut s=0.0;let m2=m*m;for a in -m..=m{for b in -m..=m{for c in -m..=m{let r2=a*a+b*b+c*c;if r2==0||r2>m2{continue;}
  let x=a as f64*th[0]+b as f64*th[1]+c as f64*th[2];s+=(1.0-x.cos())/((r2*r2) as f64);}}}(s+4.0*PI/m as f64)*2.0/(PI*PI)}
fn ihat(r:i64,t:f64)->f64{ // e^{-2t} I_r(2t) = (1/pi) int_0^pi e^{2t(cos phi -1)} cos(r phi) dphi, Simpson
 let n=4000;let h=PI/n as f64;let mut s=0.0;for i in 0..=n{let ph=i as f64*h;let w=if i==0||i==n{1.0}else if i%2==1{4.0}else{2.0};
  s+=w*(2.0*t*(ph.cos()-1.0)).exp()*(r as f64*ph).cos();}s*h/3.0/PI}
fn fhat(r:[i64;3])->f64{ // -(1/2sqrt pi) int e^{-6t} t^{-3/2} prod I(2t), substitute t=u^2 -> 2 int u^{-2} prod(...) du
 let (umax,nu)=(40.0f64,8000);let h=umax/nu as f64;let mut s=0.0;
 for i in 1..=nu{let u=i as f64*h;let t=u*u;let w=if i==nu{1.0}else if i%2==1{4.0}else{2.0};
  s+=w*2.0/(u*u)*r.iter().map(|&x|ihat(x.abs(),t)).product::<f64>();}
 -s*h/3.0/(2.0*PI.sqrt())}
fn main(){
 for th in [[0.7,0.3,1.1],[PI,PI,PI],[2.0*PI,0.0,0.0]]{let c=cont(th,250);println!("theta={th:?} continuum L*dE={c:.6}");
  let mut prev=f64::NAN;for n in [8usize,16,32,64,128]{let d=de_lat(n,th)*n as f64;let e=d-c;println!("  n={n:4} L*dE={d:.7} err={e:+.3e} n^2*err={:+.4} ratio={:.3}",e*(n*n) as f64,prev/e);prev=e;}}
 for r in [[1,0,0],[1,1,0],[2,0,0],[2,1,1],[3,0,0],[4,0,0],[3,3,3]]{let v=fhat(r);let r2=(r[0]*r[0]+r[1]*r[1]+r[2]*r[2]) as f64;println!("r={r:?} fhat={v:.6e} |r|^4 fhat={:.5} (-1/pi^2={:.5})",v*r2*r2,-1.0/(PI*PI));}
 // Poisson identity check n=6: direct sum vs n^3 sum_m fhat(nm)(cos-1) truncated |m|_inf<=1
 }
