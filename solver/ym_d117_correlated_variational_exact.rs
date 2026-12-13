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
fn main(){
 let one=R(1,1);let mut w=P::new();
 for i in 0..3{for j in i+1..3{ // |xi x xj|^2 = |xi|^2|xj|^2-(xi.xj)^2
  let mut ni=P::new();let mut nj=P::new();let mut dt=P::new();
  for a in 0..3{ni=add(&ni,&mul(&x(i,a),&x(i,a)),one);nj=add(&nj,&mul(&x(j,a),&x(j,a)),one);dt=add(&dt,&mul(&x(i,a),&x(j,a)),one);}
  w=add(&w,&mul(&ni,&nj),one);w=add(&w,&mul(&dt,&dt),R(-1,1));}}
 let mut r2=P::new();for k in 0..9{r2=add(&r2,&mul(&mono(k),&mono(k)),one);}
 let p=add(&w,&mul(&r2,&r2),R(-2,11));
 let mut lap=P::new();for k in 0..9{lap=add(&lap,&d(&d(&p,k),k),one);}
 println!("Laplacian of P nonzero terms: {}",lap.values().filter(|c|c.0!=0).count());
 let eval=|eps:R,t:R|->R{
  let phi=add(&cst(one),&p,R(-eps.0,eps.1));
  let mut g2=P::new();let mut ydg=P::new();
  for k in 0..9{let dk=d(&phi,k);g2=add(&g2,&mul(&dk,&dk),one);ydg=add(&ydg,&mul(&mono(k),&dk),one);}
  let phi2=mul(&phi,&phi);
  let kin=ex(&g2).add(ex(&mul(&phi,&ydg)).mul(R(-1,1))).add(ex(&mul(&r2,&phi2)).mul(R(1,4)));
  let num=kin.mul(R(t.1,2*t.0)).add(ex(&mul(&w,&phi2)).mul(t).mul(t).mul(R(1,2)));
  num.div(ex(&phi2))};
 let e=eval(R(1,60),R(5,12));println!("E(eps=1/60,t=5/12) = {}/{} = {:.12}",e.0,e.1,e.f());
 let g=eval(R(0,1),R(1,1));println!("check eps=0,t=1: {:.6} (expect 9/8+9=10.125)",g.f());
 // local scan around claimed parameters
 let mut best=(1e9,0,0);for en in 0..=40{for tn in 30..=60{let v=eval(R(en,1200),R(tn,100)).f();if v<best.0{best=(v,en,tn);}}}
 println!("scan min {:.9} at eps={}/1200 t={}/100",best.0,best.1,best.2);
}
