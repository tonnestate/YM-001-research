// D119: exact certificate that the Dirichlet eigenvalues of -u''+r u on (0,inf) satisfy
// lambda_1 >= b1, lambda_2 >= b2 (b1=2.3381074104, b2=4.0879494440).
// Method: integer Taylor recurrence for u_b (u''=(r-b)u, u(0)=0,u'(0)=1), exact rational
// Horner evaluation + geometric tail bounds, grid + derivative bounds on [0,b] for the zero
// count, forbidden-region lemma on [b,R], Pruefer quadrant at R (Neumann bracketing at R).
use std::cmp::Ordering;
#[derive(Clone,Debug)] struct Z{neg:bool,m:Vec<u32>}
fn trim(v:&mut Vec<u32>){while v.last()==Some(&0){v.pop();}}
fn cmpm(a:&[u32],b:&[u32])->Ordering{if a.len()!=b.len(){return a.len().cmp(&b.len());}for i in (0..a.len()).rev(){if a[i]!=b[i]{return a[i].cmp(&b[i]);}}Ordering::Equal}
fn addm(a:&[u32],b:&[u32])->Vec<u32>{let mut r=Vec::with_capacity(a.len().max(b.len())+1);let mut c=0u64;for i in 0..a.len().max(b.len()){let s=c+*a.get(i).unwrap_or(&0) as u64+*b.get(i).unwrap_or(&0) as u64;r.push(s as u32);c=s>>32;}if c>0{r.push(c as u32);}r}
fn subm(a:&[u32],b:&[u32])->Vec<u32>{let mut r=Vec::with_capacity(a.len());let mut br=0i64;for i in 0..a.len(){let mut s=a[i] as i64-br-*b.get(i).unwrap_or(&0) as i64;if s<0{s+=1<<32;br=1}else{br=0}r.push(s as u32);}trim(&mut r);r}
fn mulm(a:&[u32],b:&[u32])->Vec<u32>{if a.is_empty()||b.is_empty(){return vec![];}let mut r=vec![0u32;a.len()+b.len()];for i in 0..a.len(){let mut c=0u64;let ai=a[i] as u64;for j in 0..b.len(){let t=ai*b[j] as u64+r[i+j] as u64+c;r[i+j]=t as u32;c=t>>32;}let mut k=i+b.len();while c>0{let t=r[k] as u64+c;r[k]=t as u32;c=t>>32;k+=1;}}trim(&mut r);r}
impl Z{
 fn from(x:i128)->Z{let neg=x<0;let mut u=x.unsigned_abs();let mut m=vec![];while u>0{m.push(u as u32);u>>=32;}Z{neg,m}}
 fn zero(&self)->bool{self.m.is_empty()}
 fn add(&self,o:&Z)->Z{if self.neg==o.neg{return Z{neg:self.neg,m:addm(&self.m,&o.m)};}
  match cmpm(&self.m,&o.m){Ordering::Less=>Z{neg:o.neg,m:subm(&o.m,&self.m)},_=>{let m=subm(&self.m,&o.m);Z{neg:self.neg&&!m.is_empty(),m}}}}
 fn neg(&self)->Z{Z{neg:!self.neg&&!self.zero(),m:self.m.clone()}}
 fn sub(&self,o:&Z)->Z{self.add(&o.neg())}
 fn mul(&self,o:&Z)->Z{let m=mulm(&self.m,&o.m);Z{neg:(self.neg!=o.neg)&&!m.is_empty(),m}}
 fn abs(&self)->Z{Z{neg:false,m:self.m.clone()}}
 fn cmp(&self,o:&Z)->Ordering{match(self.neg,o.neg){(false,true)=>Ordering::Greater,(true,false)=>Ordering::Less,(false,false)=>cmpm(&self.m,&o.m),(true,true)=>cmpm(&o.m,&self.m)}}
 fn sign(&self)->i32{if self.zero(){0}else if self.neg{-1}else{1}}
}
#[derive(Clone,Debug)] struct Q{n:Z,d:Z} // d>0
impl Q{fn new(n:i128,d:i128)->Q{Q{n:Z::from(n),d:Z::from(d)}}
 fn add(&self,o:&Q)->Q{Q{n:self.n.mul(&o.d).add(&o.n.mul(&self.d)),d:self.d.mul(&o.d)}}
 fn sub(&self,o:&Q)->Q{self.add(&o.neg())} fn neg(&self)->Q{Q{n:self.n.neg(),d:self.d.clone()}}
 fn mul(&self,o:&Q)->Q{Q{n:self.n.mul(&o.n),d:self.d.mul(&o.d)}}
 fn div(&self,o:&Q)->Q{let s=if o.n.neg{-1}else{1};let q=Q{n:self.n.mul(&o.d),d:self.d.mul(&o.n.abs())};if s<0{q.neg()}else{q}}
 fn cmp(&self,o:&Q)->Ordering{self.n.mul(&o.d).cmp(&o.n.mul(&self.d))}
 fn sign(&self)->i32{self.n.sign()} fn f(&self)->f64{let s=format!("{:?}",0);let _=s;approx(self)}}
fn approx(q:&Q)->f64{ // rough float for printing only
 fn zf(z:&Z)->(f64,i64){let l=z.m.len();if l==0{return(0.0,0);}let k=l.min(3);let mut v=0f64;for i in (l-k..l).rev(){v=v*4294967296.0+z.m[i] as f64;}(if z.neg{-v}else{v},32*(l-k) as i64)}
 let(a,ea)=zf(&q.n);let(b,eb)=zf(&q.d);a/b*2f64.powi((ea-eb) as i32)}
const DD:i128=10_000_000_000;
// e_n integers: c_n = e_n/(n! D^n)
fn coeffs(bn:i128,n:usize)->Vec<Z>{let d3=Z::from(DD*DD).mul(&Z::from(DD));let bd=Z::from(bn*DD);
 let mut e=vec![Z::from(0),Z::from(DD),Z::from(0)];for k in 1..n-1{ let t=Z::from(k as i128).mul(&d3).mul(&e[k-1]).sub(&bd.mul(&e[k]));e.push(t);}e.truncate(n+1);e}
// sum_{n<=N} a_n x^n/(n! D^n), x=p/q (p,q>0)
fn horner(a:&[Z],p:i128,q:i128)->Q{let n=a.len()-1;let mut aa=a[n].clone();let mut bb=Z::from(1);let pz=Z::from(p);
 for k in (0..n).rev(){let f=Z::from(q*DD*(k as i128+1));aa=a[k].mul(&bb).mul(&f).add(&aa.mul(&pz));bb=bb.mul(&f);}Q{n:aa,d:bb}}
fn fact(n:usize)->Z{let mut r=Z::from(1);for k in 2..=n{r=r.mul(&Z::from(k as i128));}r}
fn powz(b:i128,e:usize)->Z{let mut r=Z::from(1);for _ in 0..e{r=r.mul(&Z::from(b));}r}
// term t_n=|c_n| X^n
fn term(e:&[Z],n:usize,p:i128,q:i128)->Q{Q{n:e[n].abs().mul(&powz(p,n)),d:fact(n).mul(&powz(DD,n)).mul(&powz(q,n))}}
fn qmax(a:Q,b:Q)->Q{if a.cmp(&b)==Ordering::Less{b}else{a}}
// tail bounds for u and u' at |x|<=X=p/q, b=bn/D
fn tails(e:&[Z],bn:i128,p:i128,q:i128)->(Q,Q){let n=e.len()-1;let x=Q::new(p,q);let b=Q::new(bn,DD);
 let m=qmax(qmax(term(e,n-2,p,q),term(e,n-1,p,q)),term(e,n,p,q));
 let x2=x.mul(&x);let rho=x2.mul(&x).add(&b.mul(&x2)).div(&Q::new((n*(n+1)) as i128,1));
 assert!(rho.cmp(&Q::new(1,2))==Ordering::Less,"rho too large");
 let one=Q::new(1,1);let om=one.sub(&rho);let three=Q::new(3,1);
 let tu=three.mul(&m).mul(&rho).div(&om);
 let tp=three.mul(&m).div(&x).mul(&Q::new(n as i128,1).mul(&rho).div(&om).add(&three.mul(&rho).div(&om.mul(&om))));
 (tu,tp)}
struct Ev{u:Q,up:Q,tu:Q,tp:Q}
fn eval(e:&[Z],bn:i128,p:i128,q:i128)->Ev{let ab:Vec<Z>=e.to_vec();let sh:Vec<Z>=e[1..].to_vec();
 let u=horner(&ab,p,q);let up=horner(&sh,p,q).div(&Q::new(DD,1));let (tu,tp)=tails(e,bn,p,q);Ev{u,up,tu,tp}}
// certified sign: +1/-1 if |val|>tail, else 0
fn csign(v:&Q,t:&Q)->i32{if v.cmp(t)==Ordering::Greater{1}else if v.neg().cmp(t)==Ordering::Greater{-1}else{0}}
fn certify(name:&str,bn:i128,kgrid:i128,rr:i128,nterms:usize,expect_zeros:usize)->bool{
 let e=coeffs(bn,nterms);let b=Q::new(bn,DD);
 // local Gronwall bounds: on [r_k,r_k+h], |u|+|u'| <= S_k/(1-L h), L=max(1,b), S_k=|u(r_k)|+|u'(r_k)|+tails
 let h=Q::new(bn,DD*kgrid);let lq=if b.cmp(&Q::new(1,1))==Ordering::Greater{b.clone()}else{Q::new(1,1)};
 let gr=Q::new(1,1).div(&Q::new(1,1).sub(&lq.mul(&h)));assert!(gr.sign()>0);
 let absq=|x:&Q|->Q{if x.sign()<0{x.neg()}else{x.clone()}};
 // near 0: S_0=1 exactly; u' >= 1 - b*gr*h > 0
 let ok0=Q::new(1,1).sub(&b.mul(&gr).mul(&h)).sign()>0; println!("{name}: [0,h] u'>0 certified: {ok0}"); if !ok0{return false;}
 let mut state=0;let mut zeros=0usize;let mut ok=true;
 for k in 1..kgrid{let ev=eval(&e,bn,bn*k,DD*kgrid);
  let mk=absq(&ev.u).add(&absq(&ev.up)).add(&ev.tu).add(&ev.tp).mul(&gr);
  let pos= ev.u.sub(&ev.tu).cmp(&mk.mul(&h))==Ordering::Greater;
  let neg= ev.u.neg().sub(&ev.tu).cmp(&mk.mul(&h))==Ordering::Greater;
  let inc= ev.u.sub(&ev.tu).sign()>0 && ev.up.sub(&ev.tp).sub(&b.mul(&mk).mul(&h)).sign()>0;
  let pos=pos||inc;
  let dec= ev.up.add(&ev.tp).add(&b.mul(&mk).mul(&h)).sign()<0;
  match state{0=>{if pos{}else if dec{state=1;}else{ok=false;println!("  k={k}: cannot certify (pos phase)");break;}}
   1=>{if neg{state=2;zeros+=1;}else if dec{}else{ok=false;println!("  k={k}: cannot certify (crossing)");break;}}
   _=>{if !neg{ok=false;println!("  k={k}: cannot certify (neg phase)");break;}}}}
 if state==1{ok=false;}
 // value at b
 let evb=eval(&e,bn,bn,DD);let sb=csign(&evb.u,&evb.tu);
 let evr=eval(&e,bn,rr,1);let sr=csign(&evr.u,&evr.tu);let spr=csign(&evr.up,&evr.tp);
 println!("  zeros in (0,b): {zeros}; sign u(b)={sb}; sign u(R={rr})={sr}; sign u'(R)={spr}; u(R)~{:.3e} tail~{:.1e}",approx(&evr.u),approx(&evr.tu));
 let want=if expect_zeros%2==0{1}else{-1};
 let cert= ok && zeros==expect_zeros && sb==want && sr==want && spr==want && b.cmp(&Q::new(rr,1))==Ordering::Less;
 println!("  => {}: lambda_{} >= b certified: {cert}",name,expect_zeros+1);cert}

// Owner's simplified certificate: six signs u(b), u(R), u'(R) for b1,b2 at R=16; zero count on (0,b]
// from Sturm comparison (zero spacing >= pi/sqrt(b)) + sign of u(b); none on [b,R] by the forbidden-region lemma.
fn sturm6(name:&str,bn:i128,rr:i128,n:usize,s:i32)->bool{let e=coeffs(bn,n);
 let evb=eval(&e,bn,bn,DD);let evr=eval(&e,bn,rr,1);
 let (sb,sr,spr)=(csign(&evb.u,&evb.tu),csign(&evr.u,&evr.tu),csign(&evr.up,&evr.tp));
 println!("{name}: sign u(b)={sb} u(R={rr})={sr} u'(R)={spr}  (u(R)~{:.3e}, tail_u(R)~{:.1e})",approx(&evr.u),approx(&evr.tu));
 sb==s&&sr==s&&spr==s}
fn main(){
 let s1=sturm6("b1",23381074104,16,260,1);let s2=sturm6("b2",40879494440,16,260,-1);
 let n1=sturm6("b1+2e-10",23381074106,16,260,1);let n2=sturm6("b2+2e-10",40879494442,16,260,-1);
 println!("SIX SIGNS: {} ; negative controls rejected: {}",s1&&s2,!n1&&!n2);
 let b1=23381074104i128;let b2=40879494440i128;
 let c1=certify("b1",b1,200,12,220,0);let c2=certify("b2",b2,400,12,220,1);
 // final arithmetic
 let e1=Q::new(b1,DD).add(&Q::new(b2,2*DD));let e0=Q::new(1477163,356400);
 let gap=e1.sub(&e0);println!("E1>= {:?}/{:?}",approx(&e1),0);println!("gap >= {:.10}",approx(&gap));
 println!("gap > 0.2374048 : {}",gap.cmp(&Q::new(2374048,10000000))==Ordering::Greater);
 // rotational: (81/8)^{1/3} > 21633/10000 ; E_rot >= b1/2 + 3/2*21633/10000 > E_rad
 let c=Q::new(21633,10000);let ok3=c.mul(&c).mul(&c).cmp(&Q::new(81,8))==Ordering::Less;
 let erot=Q::new(b1,2*DD).add(&Q::new(3,2).mul(&c));
 println!("(2.1633)^3<81/8: {ok3}; E_rot>= {:.6} > E_rad: {}",approx(&erot),erot.cmp(&e1)==Ordering::Greater);
 println!("ALL CERTIFIED: {}",c1&&c2&&ok3&&erot.cmp(&e1)==Ordering::Greater);
}
