// V12/V13 check: vMF(S^3) moment matrix, exact Cov=VarX-VarY, sign threshold over all staple environments.
struct R(u64);impl R{fn n(&mut self)->f64{self.0^=self.0<<13;self.0^=self.0>>7;self.0^=self.0<<17;(self.0>>11) as f64/(1u64<<53) as f64}
 fn g(&mut self)->f64{let(a,b)=(self.n().max(1e-300),self.n());(-2.0*a.ln()).sqrt()*(2.0*std::f64::consts::PI*b).cos()}
 fn q(&mut self)->[f64;4]{let v=[self.g(),self.g(),self.g(),self.g()];let n=v.iter().map(|x|x*x).sum::<f64>().sqrt();[v[0]/n,v[1]/n,v[2]/n,v[3]/n]}
 // Wood's vMF sampler, p=4
 fn vmf(&mut self,a:&[f64;4],h:f64)->[f64;4]{ if h<1e-12{return self.q();}
  let p=4.0;let b=(-2.0*h+(4.0*h*h+(p-1.0)*(p-1.0)).sqrt())/(p-1.0);let x0=(1.0-b)/(1.0+b);let c=h*x0+(p-1.0)*(1.0-x0*x0).ln();
  let w=loop{let z=(1.0+self.q()[0])/2.0;let w=(1.0-(1.0+b)*z)/(1.0-(1.0-b)*z);if h*w+(p-1.0)*(1.0-x0*w).ln()-c>=self.n().max(1e-300).ln(){break w}};
  let mut d=[self.g(),self.g(),self.g(),self.g()];let s:f64=(0..4).map(|i|d[i]*a[i]).sum();for i in 0..4{d[i]-=s*a[i];}
  let n=d.iter().map(|x|x*x).sum::<f64>().sqrt();let r=(1.0-w*w).max(0.0).sqrt();let mut u=[0.0;4];for i in 0..4{u[i]=w*a[i]+r*d[i]/n;}u}}
fn bes(nu:f64,h:f64)->f64{let mut t=(h/2.0).powf(nu)/gamma(nu+1.0);let mut s=t;for k in 1..400{t*=(h/2.0)*(h/2.0)/((k as f64)*(k as f64+nu));s+=t;if t<1e-18*s{break}}s}
fn gamma(x:f64)->f64{ if (x-1.0).abs()<1e-12||(x-2.0).abs()<1e-12{1.0}else if (x-3.0).abs()<1e-12{2.0}else{panic!()}}
fn m(h:f64)->f64{ if h<1e-9{h/4.0}else{bes(2.0,h)/bes(1.0,h)}}
fn mom(a:&[f64;4],h:f64)->([f64;4],[[f64;4];4]){let mm=m(h);let r=if h<1e-9{0.25}else{mm/h};let mut mu=[0.0;4];let mut mt=[[0.0;4];4];
 for i in 0..4{mu[i]=mm*a[i];for j in 0..4{mt[i][j]=(1.0-4.0*r)*a[i]*a[j]+if i==j{r}else{0.0};}}(mu,mt)}
fn cov(a:&[f64;4],h:f64,b:&[f64;4],k:f64)->f64{let(mu,mu2)=mom(a,h);let(mv,mv2)=mom(b,k);
 let vx=mu2[0][0]*mv2[0][0]-(mu[0]*mv[0]).powi(2);let mut ey2=0.0;let mut ey=0.0;for i in 1..4{ey+=mu[i]*mv[i];for j in 1..4{ey2+=mu2[i][j]*mv2[i][j];}}vx-(ey2-ey*ey)}
fn dir(t:f64,p:f64)->[f64;4]{[t.cos(),t.sin()*p.cos(),t.sin()*p.sin(),0.0]}
fn maxcov(beta:f64)->(f64,f64,f64,f64,f64){let mut best=(-9.0,0.0,0.0,0.0,0.0);let n=24;let pi=std::f64::consts::PI;
 for ih in 0..=n{for ik in 0..=n{let h=6.0*beta*ih as f64/n as f64;let k=6.0*beta*ik as f64/n as f64;
  for it in 0..=n{for ip in 0..=n{for ips in 0..=8{let a=dir(pi*it as f64/n as f64,0.0);let b=dir(pi*ip as f64/n as f64,pi*ips as f64/8.0);
   let c=cov(&a,h,&b,k);if c>best.0{best=(c,h,k,pi*it as f64/n as f64,pi*ip as f64/n as f64);}}}}}}best}
fn main(){let mut r=R(0x9E3779B97F4A7C15);
 // (a) moment matrix + (b) exact Cov vs MC
 for &(h,k) in &[(0.7,2.3),(4.0,9.0),(12.0,3.0)]{let a=r.q();let b=r.q();let(_,m2)=mom(&a,h);let n=2_000_000;
  let mut em=[[0.0;4];4];let(mut sx,mut sx2,mut sy,mut sy2)=(0.0,0.0,0.0,0.0);
  for _ in 0..n{let u=r.vmf(&a,h);let v=r.vmf(&b,k);for i in 0..4{for j in 0..4{em[i][j]+=u[i]*u[j];}}
   let x=u[0]*v[0];let y=u[1]*v[1]+u[2]*v[2]+u[3]*v[3];sx+=x;sx2+=x*x;sy+=y;sy2+=y*y;}
  let mut dm:f64=0.0;for i in 0..4{for j in 0..4{dm=dm.max((em[i][j]/n as f64-m2[i][j]).abs());}}
  let nf=n as f64;let mc=(sx2/nf-(sx/nf).powi(2))-(sy2/nf-(sy/nf).powi(2));
  println!("h={h} k={k}: max|M_MC-M_formula|={dm:.2e}  Cov MC={mc:.5} exact={:.5}",cov(&a,h,&b,k));}
 // (c) sign threshold: max over environments with h,k<=6beta
 for &beta in &[0.3,0.5,0.6,0.65,0.7,1.0,2.0]{let b=maxcov(beta);println!("beta={beta}: max Cov={:.5} at h={:.3} k={:.3} th={:.3} ph={:.3}",b.0,b.1,b.2,b.3,b.4);}
 let(mut lo,mut hi)=(0.5,0.8);for _ in 0..50{let mid=0.5*(lo+hi);let e=[1.0,0.0,0.0,0.0];if cov(&e,6.0*mid,&e,6.0*mid)>0.0{hi=mid}else{lo=mid}}
 let(mut l2,mut h2)=(0.5,0.8);for _ in 0..50{let mid=0.5*(l2+h2);let e=[1.0,0.0,0.0,0.0];if cov(&e,0.0,&e,6.0*mid)>0.0{h2=mid}else{l2=mid}}println!("one-sided (other link Haar) threshold beta0={:.5} (k0={:.4})",h2,6.0*h2);
 println!("aligned threshold beta0={:.5} (h0={:.4})",hi,6.0*hi);
 // (d) where V12 bounds become non-trivial
 let c0=1.0+8f64.ln()+(2.0/3.0)*(3.0*std::f64::consts::PI.powi(3)/8.0).ln();println!("C0={c0:.4}");
 let mut b:f64=2.0;while 2.0*(b.ln()+c0)/b>=1.0{b+=0.01;}println!("P-bound<1 for beta>{b:.2}");
 let mut b:f64=2.0;while 4.0*(b.ln()+c0)/b>=0.125{b+=0.1;}println!("E|Cov|-bound<1/8 for beta>{b:.1}");}
