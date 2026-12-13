// D117 exact check: E[psi] for psi=(1-eps P(x/sqrt t)) e^{-|x|^2/(4t)} on H=-1/2 Lap + 1/2 W, exact rationals.
use std::collections::HashMap;
fn gcd(a:i128,b:i128)->i128{if b==0{a.abs()}else{gcd(b,a%b)}}
#[derive(Clone,Copy,Debug)] struct R(i128,i128);
impl R{fn n(a:i128,b:i128)->R{let g=gcd(a,b).max(1);let s=if b<0{-1}else{1};R(s*a/g,s*b/g)}
 fn add(self,o:R)->R{R::n(self.0*o.1+o.0*self.1,self.1*o.1)} fn mul(self,o:R)->R{R::n(self.0*o.0,self.1*o.1)}
 fn div(self,o:R)->R{R::n(self.0*o.1,self.1*o.0)} fn f(self)->f64{self.0 as f64/self.1 as f64}}
type P=HashMap<[u8;9],R>;
fn addm(p:&mut P,e:[u8;9],c:R){let v=p.entry(e).or_insert(R(0,1));*v=v.add(c);}
fn mul(a:&P,b:&P)->P{let mut r=P::new();for(ea,ca) in a{for(eb,cb) in b{let mut e=[0u8;9];for k in 0..9{e[k]=ea[k]+eb[k];}addm(&mut r,e,ca.mul(*cb));}}r}
fn add(a:&P,b:&P,s:R)->P{let mut r=a.clone();for(e,c) in b{addm(&mut r,*e,c.mul(s));}r}
fn d(a:&P,k:usize)->P{let mut r=P::new();for(e,c) in a{if e[k]>0{let mut f=*e;f[k]-=1;addm(&mut r,f,c.mul(R(e[k] as i128,1)));}}r}
fn mono(k:usize)->P{let mut e=[0u8;9];e[k]=1;let mut p=P::new();p.insert(e,R(1,1));p}
fn cst(c:R)->P{let mut p=P::new();p.insert([0;9],c);p}
fn dfact(n:u8)->i128{let mut r=1i128;let mut k=n as i128-1;while k>1{r*=k;k-=2;}r}
fn ex(a:&P)->R{let mut s=R(0,1);for(e,c) in a{if e.iter().all(|&x|x%2==0){let m:i128=e.iter().map(|&x|dfact(x)).product();s=s.add(c.mul(R(m,1)));}}s}
fn x(i:usize,a:usize)->P{mono(3*i+a)}

fn hop(phi:&P,w:&P,r2:&P,t:R)->P{ // h with H(phi g)=g h
 let one=R(1,1);let mut lap=P::new();let mut ydg=P::new();
 for k in 0..9{lap=add(&lap,&d(&d(phi,k),k),one);ydg=add(&ydg,&mul(&mono(k),&d(phi,k)),one);}
 let q=add(&mul(r2,&cst(R(1,4))),&cst(R(-9,2)),one);
 let inner=add(&add(&lap,&ydg,R(-1,1)),&mul(phi,&q),one);
 add(&mul(&inner,&cst(R(-t.1,2*t.0))),&mul(&mul(w,phi),&cst(t.mul(t).mul(R(1,2)))),one)}
fn main(){
 let one=R(1,1);let mut w=P::new();
 for i in 0..3{for j in i+1..3{let mut ni=P::new();let mut nj=P::new();let mut dt=P::new();
  for a in 0..3{ni=add(&ni,&mul(&x(i,a),&x(i,a)),one);nj=add(&nj,&mul(&x(j,a),&x(j,a)),one);dt=add(&dt,&mul(&x(i,a),&x(j,a)),one);}
  w=add(&w,&mul(&ni,&nj),one);w=add(&w,&mul(&dt,&dt),R(-1,1));}}
 let mut r2=P::new();for k in 0..9{r2=add(&r2,&mul(&mono(k),&mono(k)),one);}
 let p=add(&w,&mul(&r2,&r2),R(-2,11));let t=R(5,12);
 let phi1=add(&cst(one),&p,R(-1,60));
 let qq=add(&add(&mul(&r2,&r2),&r2,R(-22,1)),&cst(R(99,1)),one);
 let h1=hop(&phi1,&w,&r2,t);let h2=hop(&qq,&w,&r2,t);
 let s11=ex(&mul(&phi1,&phi1));let s22=ex(&mul(&qq,&qq));let s12=ex(&mul(&phi1,&qq));
 let a11=ex(&mul(&phi1,&h1));let a22=ex(&mul(&qq,&h2));let a12=ex(&mul(&phi1,&h2));let a21=ex(&mul(&qq,&h1));
 let e=a11.div(s11);println!("E1 = {}/{} = {:.10}",e.0,e.1,e.f());
 let var=ex(&mul(&h1,&h1)).div(s11).add(e.mul(e).mul(R(-1,1)));println!("Var_D117 = {}/{} = {:.10}",var.0,var.1,var.f());
 println!("Temple threshold (E-3.50716)(4.3820821-E) = {:.6}",(e.f()-3.50716)*(4.3820821-e.f()));
 println!("S12={:?} A12={:?} A21={:?}",s12,a12,a21);
 let n12=a12.f()/(s11.f()*s22.f()).sqrt();let h22=a22.div(s22);
 println!("normalized offdiag = {:.10} (owner sqrt(125/2178)={:.10}); H22 = {}/{} = {:.10} (owner {:.10})",n12,(125.0f64/2178.0).sqrt(),h22.0,h22.1,h22.f(),5.1+10275.0/1584.0);
 let (a,b,c)=(e.f(),n12,h22.f());let lo=0.5*(a+c)-((0.5*(a-c)).powi(2)+b*b).sqrt();println!("Ritz lowest = {:.8}",lo);

 // variance of Ritz ground state psi = phi1 + c*qq (unnormalized), c from 2x2 generalized problem
 let (s1,s2)=(s11.f(),s22.f());let (aa,bb,cc)=(a11.f()/s1,a12.f()/(s1*s2).sqrt(),a22.f()/s2);
 let lam=lo;let v2=(lam-aa)/bb; // normalized coefficient ratio
 let c=v2*(s1/s2).sqrt();
 // exact-ish: use f64 combination of exact moments
 let hh11=ex(&mul(&h1,&h1)).f();let hh22=ex(&mul(&h2,&h2)).f();let hh12=ex(&mul(&h1,&h2)).f();
 let nrm=s1+c*c*s2;let hpsi2=(hh11+2.0*c*hh12+c*c*hh22)/nrm;let en=(a11.f()+2.0*c*a12.f()+c*c*a22.f())/nrm;
 println!("Ritz state: E={:.8} Var={:.6} Temple-thr={:.6}",en,hpsi2-en*en,(en-3.50716)*(4.3820821-en));
}
