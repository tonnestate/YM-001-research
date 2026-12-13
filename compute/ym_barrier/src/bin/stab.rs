//! H17 test: conditional 1-form fluctuation operator with block constraint in a constant SU(2) background (2D slice mu=0,1,
//! which carries the Satz-11 negative mode). Per coarse momentum kc, on aliases q_n = kc + 2 pi n (n in Z_M^2):
//!   E(a) = sum_n a_n^dag H(q_n) a_n + k |sum_n Q(q_n) a_n|^2,
//!   H(q) = sum_mu X_mu^dag X_mu (x) 1_2 + 2 s adF,  X_mu = M(R_mu e^{i q_mu/M} - 1),  adF_{01} = [K_0, K_1],
//!   Q = S_0 S_1 (centred covariant block mean) on each Lorentz component.
//! lam_min via Lanczos with full reorthogonalisation; threshold a_c(k) by bisection.
use std::f64::consts::PI;
#[derive(Clone,Copy)] struct C(f64,f64);
impl C{fn add(self,o:C)->C{C(self.0+o.0,self.1+o.1)}fn sub(self,o:C)->C{C(self.0-o.0,self.1-o.1)}fn mul(self,o:C)->C{C(self.0*o.0-self.1*o.1,self.0*o.1+self.1*o.0)}fn conj(self)->C{C(self.0,-self.1)}fn sc(self,s:f64)->C{C(self.0*s,self.1*s)}}
const Z:C=C(0.0,0.0);
type M3=[[C;3];3];
fn id3()->M3{let mut m=[[Z;3];3];for i in 0..3{m[i][i]=C(1.0,0.0);}m}
fn mm(a:&M3,b:&M3)->M3{let mut r=[[Z;3];3];for i in 0..3{for j in 0..3{let mut s=Z;for k in 0..3{s=s.add(a[i][k].mul(b[k][j]));}r[i][j]=s;}}r}
fn dag(a:&M3)->M3{let mut r=[[Z;3];3];for i in 0..3{for j in 0..3{r[i][j]=a[j][i].conj();}}r}
fn cross(v:[f64;3])->[[f64;3];3]{[[0.0,-v[2],v[1]],[v[2],0.0,-v[0]],[-v[1],v[0],0.0]]}
fn rot(v:[f64;3])->M3{let t=(v[0]*v[0]+v[1]*v[1]+v[2]*v[2]).sqrt();let mut r=id3();if t==0.0{return r;}
  let n=[v[0]/t,v[1]/t,v[2]/t];let k=cross(n);for i in 0..3{for j in 0..3{let mut k2=0.0;for l in 0..3{k2+=k[i][l]*k[l][j];}r[i][j]=C(r[i][j].0+t.sin()*k[i][j]+(1.0-t.cos())*k2,0.0);}}r}
struct Op{n:usize,h:Vec<[[C;6];6]>,q:Vec<[[C;6];6]>,k:f64}
fn build(m:usize,kc:[f64;2],a:&[[f64;3];2],kpen:f64,s:f64)->Op{
  let mf=m as f64; let r=[rot([a[0][0]/mf,a[0][1]/mf,a[0][2]/mf]),rot([a[1][0]/mf,a[1][1]/mf,a[1][2]/mf])];
  let k0=cross(a[0]);let k1=cross(a[1]); let mut f=[[0.0;3];3]; for i in 0..3{for j in 0..3{for l in 0..3{f[i][j]+=k0[i][l]*k1[l][j]-k1[i][l]*k0[l][j];}}}
  let hh=(m as i64-1)/2;
  let axis=|mu:usize,n:usize|->(M3,M3){ let q=kc[mu]+2.0*PI*n as f64; let z=C((q/mf).cos(),(q/mf).sin());
    let mut b=r[mu]; for i in 0..3{for j in 0..3{b[i][j]=b[i][j].mul(z);}}
    let bi=dag(&b); let mut p=id3(); for _ in 0..hh{p=mm(&p,&bi);} let mut sm=[[Z;3];3]; for _ in 0..m{for i in 0..3{for j in 0..3{sm[i][j]=sm[i][j].add(p[i][j]);}} p=mm(&p,&b);}
    for i in 0..3{for j in 0..3{sm[i][j]=sm[i][j].sc(1.0/mf);}}
    let mut x=b; for i in 0..3{x[i][i]=x[i][i].sub(C(1.0,0.0));} for i in 0..3{for j in 0..3{x[i][j]=x[i][j].sc(mf);}}
    (sm,mm(&dag(&x),&x)) };
  let t0:Vec<(M3,M3)>=(0..m).map(|n|axis(0,n)).collect(); let t1:Vec<(M3,M3)>=(0..m).map(|n|axis(1,n)).collect();
  let mut h=vec![];let mut q=vec![];
  for n0 in 0..m{for n1 in 0..m{ let (s0,x0)=t0[n0]; let (s1,x1)=t1[n1]; let qq=mm(&s0,&s1);
    let mut hm=[[Z;6];6]; let mut qm=[[Z;6];6];
    for l in 0..2{for i in 0..3{for j in 0..3{ hm[3*l+i][3*l+j]=x0[i][j].add(x1[i][j]); qm[3*l+i][3*l+j]=qq[i][j]; }}}
    for i in 0..3{for j in 0..3{ hm[i][3+j]=hm[i][3+j].add(C(2.0*s*f[i][j],0.0)); hm[3+i][j]=hm[3+i][j].add(C(-2.0*s*f[i][j],0.0)); }}
    h.push(hm); q.push(qm); }}
  Op{n:6*m*m,h,q,k:kpen} }
impl Op{ fn apply(&self,x:&[C])->Vec<C>{ let mut y=vec![Z;self.n]; let mut v=[Z;6];
  for (b,(h,q)) in self.h.iter().zip(&self.q).enumerate(){ for i in 0..6{ let mut s=Z; let mut t=Z; for j in 0..6{ s=s.add(h[i][j].mul(x[6*b+j])); t=t.add(q[i][j].mul(x[6*b+j])); } y[6*b+i]=s; v[i]=v[i].add(t);} }
  for (b,q) in self.q.iter().enumerate(){ for j in 0..6{ let mut s=Z; for i in 0..6{ s=s.add(q[i][j].conj().mul(v[i])); } y[6*b+j]=y[6*b+j].add(s.sc(self.k)); } }
  y } }
fn dot(a:&[C],b:&[C])->C{a.iter().zip(b).fold(Z,|s,(x,y)|s.add(x.conj().mul(*y)))}
fn lanczos_min(op:&Op,steps:usize)->f64{
  let n=op.n; let st=steps.min(n); let mut seed=7u64; let mut v:Vec<C>=(0..n).map(|_|{seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1);C(((seed>>11) as f64)/9e15-0.5,((seed>>13) as f64)/2e15-0.5)}).collect();
  let nr=dot(&v,&v).0.sqrt(); for x in v.iter_mut(){*x=x.sc(1.0/nr);}
  let mut basis:Vec<Vec<C>>=vec![v]; let mut al=vec![]; let mut be=vec![];
  for j in 0..st{ let mut w=op.apply(&basis[j]); let a=dot(&basis[j],&w).0; al.push(a);
    for _ in 0..2{ for b in &basis{ let c=dot(b,&w); for i in 0..n{w[i]=w[i].sub(b[i].mul(c));} } }
    let bnorm=dot(&w,&w).0.sqrt(); if j+1==st||bnorm<1e-12{break;} be.push(bnorm); for x in w.iter_mut(){*x=x.sc(1.0/bnorm);} basis.push(w); }
  // smallest eigenvalue of tridiagonal by bisection (Sturm)
  let m=al.len(); let cnt=|x:f64|{let mut c=0;let mut d=1.0;for i in 0..m{ d=al[i]-x-if i>0{be[i-1]*be[i-1]/d}else{0.0}; if d==0.0{d=1e-300;} if d<0.0{c+=1;}} c};
  let (mut lo,mut hi)=(-1e6,1e6); for _ in 0..200{let mid=0.5*(lo+hi); if cnt(mid)>=1{hi=mid}else{lo=mid}} hi }
fn lam(m:usize,a:f64,k:f64)->f64{ let bg=[[a,0.0,0.0],[0.0,a,0.0]];
  let kcs=[[0.0,0.0],[PI/2.0,0.0],[PI,0.0],[PI,PI],[1.0,0.5]];
  kcs.iter().map(|&kc|{ let o=build(m,kc,&bg,k,1.0); let o2=build(m,kc,&bg,k,-1.0); lanczos_min(&o,120).min(lanczos_min(&o2,120)) }).fold(f64::INFINITY,f64::min) }
fn main(){
  let ms:Vec<usize>=std::env::args().skip(1).map(|x|x.parse().unwrap()).collect(); let ms=if ms.is_empty(){vec![9]}else{ms};
  for &m in &ms{ println!("M={m}: lam_min(a) at k=0: a=0.5 -> {:.5}, a=1 -> {:.5}", lam(m,0.5,0.0), lam(m,1.0,0.0));
    for k in [0.25,1.0,4.0,16.0,64.0,1e4]{ let (mut lo,mut hi)=(0.0,12.0);
      if lam(m,hi,k)>=0.0{println!("M={m} k={k}: stable up to a=12");continue;}
      for _ in 0..30{let mid=0.5*(lo+hi); if lam(m,mid,k)<0.0{hi=mid}else{lo=mid}}
      println!("M={m} k={k}: a_c = {:.4}, |F|_c = a_c^2 = {:.4}, |F|_c/k = {:.4}",lo,lo*lo,lo*lo/k); } }
}
#[test] fn free_positive(){ assert!(lam(3,0.0,1.0)> -1e-9); }
#[test] fn satz11_negative_without_constraint(){ assert!(lam(3,1.0,0.0) < -0.5); }
