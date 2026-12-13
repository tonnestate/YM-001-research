// V9 control: Cov(A,B) for Haar SU(2) (expect -1/8) and U(1) analog (expect 0). xorshift RNG.
struct R(u64);impl R{fn n(&mut self)->f64{self.0^=self.0<<13;self.0^=self.0>>7;self.0^=self.0<<17;(self.0>>11) as f64/(1u64<<53) as f64}
 fn g(&mut self)->f64{let(a,b)=(self.n().max(1e-300),self.n());(-2.0*a.ln()).sqrt()*(2.0*std::f64::consts::PI*b).cos()}
 fn q(&mut self)->[f64;4]{let v=[self.g(),self.g(),self.g(),self.g()];let n=v.iter().map(|x|x*x).sum::<f64>().sqrt();[v[0]/n,v[1]/n,v[2]/n,v[3]/n]}}
fn main(){let mut r=R(0x9E3779B97F4A7C15);let n=20_000_000;let(mut sa,mut sb,mut sab,mut ua,mut ub,mut uab)=(0.0,0.0,0.0,0.0,0.0,0.0);
 for _ in 0..n{let u=r.q();let v=r.q();let d=u[1]*v[1]+u[2]*v[2]+u[3]*v[3];let a=u[0]*v[0]-d;let b=u[0]*v[0]+d;sa+=a;sb+=b;sab+=a*b;
  let(t1,t2)=(2.0*std::f64::consts::PI*r.n(),2.0*std::f64::consts::PI*r.n());let(x,y)=((t1+t2).cos(),(t1-t2).cos());ua+=x;ub+=y;uab+=x*y;}
 let nf=n as f64;println!("SU2 Cov={:.5} (pred -0.125)  U1 Cov={:.5} (pred 0)",sab/nf-sa/nf*sb/nf,uab/nf-ua/nf*ub/nf);
 for be in [0.005f64,0.01,0.012997,0.013]{let d=(24.0*be).exp()-1.0;println!("beta={be}: bound={:.5}",-0.125+d/4.0+d*d/4.0);}}
