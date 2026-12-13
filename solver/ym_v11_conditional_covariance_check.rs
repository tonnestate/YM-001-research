// V11 control: U ~ e^{h u0} on S^3 (rejection), V Haar; Cov(A,B) vs (2E u0^2-1)/4 and bound 1/4-3/(2h); IBP identity.
struct R(u64);impl R{fn n(&mut self)->f64{self.0^=self.0<<13;self.0^=self.0>>7;self.0^=self.0<<17;(self.0>>11) as f64/(1u64<<53) as f64}
 fn g(&mut self)->f64{let(a,b)=(self.n().max(1e-300),self.n());(-2.0*a.ln()).sqrt()*(2.0*std::f64::consts::PI*b).cos()}
 fn q(&mut self)->[f64;4]{let v=[self.g(),self.g(),self.g(),self.g()];let n=v.iter().map(|x|x*x).sum::<f64>().sqrt();[v[0]/n,v[1]/n,v[2]/n,v[3]/n]}}
fn main(){let mut r=R(0x2545F4914F6CDD1D);
 for beta in [0.5f64,1.0,2.0,5.0]{let h=6.0*beta;let n=4_000_000;let(mut sa,mut sb,mut sab,mut s0,mut s00)=(0.0,0.0,0.0,0.0,0.0);let mut k=0;
  while k<n{let u=r.q();if r.n()>(h*(u[0]-1.0)).exp(){continue;}k+=1;let v=r.q();let d=u[1]*v[1]+u[2]*v[2]+u[3]*v[3];let a=u[0]*v[0]-d;let b=u[0]*v[0]+d;sa+=a;sb+=b;sab+=a*b;s0+=u[0];s00+=u[0]*u[0];}
  let nf=n as f64;let(e0,e00)=(s0/nf,s00/nf);println!("beta={beta} h={h}: Cov={:.5} formula={:.5} bound={:.5} IBP h(1-Eu0^2)={:.4} 3Eu0={:.4}",sab/nf-sa/nf*sb/nf,(2.0*e00-1.0)/4.0,0.25-1.5/h,h*(1.0-e00),3.0*e0);}}
