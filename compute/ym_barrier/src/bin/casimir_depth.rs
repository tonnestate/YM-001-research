//! alpha_G = inf_{lambda != 0} C(lambda)/d(lambda)^2, d = fundamental-tensor depth (graph distance from trivial under (x) F, F-bar).
//! Needed for the generalised truncation bound ||Q_{d>=n}P|| <= J/(kappa alpha_G n^2 - delta) ||Q_{d>=n-1}P||.
//! SU(3): exact BFS with 3 (x) (p,q) = (p+1,q)+(p-1,q+1)+(p,q-1) and the conjugate rule. G2: d <= a+2b (Cartan component of 7^{(x)(a+2b)}),
//! and d >= ceil of weight-length bound is not needed (we only need an upper bound on d for a lower bound on C/d^2). U(1): C=n^2, d=|n|.
use std::collections::{HashMap,VecDeque};
fn main(){
  let m=60i64; let c3=|p:i64,q:i64|((p*p+q*q+p*q+3*p+3*q) as f64)/3.0; // C(3)=4/3
  let mut d:HashMap<(i64,i64),i64>=HashMap::new(); let mut qu=VecDeque::new(); d.insert((0,0),0); qu.push_back((0,0));
  while let Some((p,q))=qu.pop_front(){ let dd=d[&(p,q)]; if dd>=m{continue;}
    for (a,b) in [(p+1,q),(p-1,q+1),(p,q-1),(p,q+1),(p+1,q-1),(p-1,q)]{ if a<0||b<0{continue;} if !d.contains_key(&(a,b)){d.insert((a,b),dd+1); qu.push_back((a,b));} } }
  let mut a3=f64::INFINITY; let mut arg=(0,0); let mut maxdev=0i64;
  for (&(p,q),&dd) in &d{ if dd==0||dd>=m/2{continue;} maxdev=maxdev.max((dd-(p+q)).abs()); let r=c3(p,q)/((dd*dd) as f64); if r<a3{a3=r;arg=(p,q);} }
  println!("SU(3): alpha=inf C/d^2 over d<{} = {a3:.6} at {:?}; C(fund)=4/3 -> alpha/C(F)={:.6}; max|d-(p+q)|={maxdev} (d=p+q exactly)",m/2,arg,a3/(4.0/3.0));
  let cg=|a:i64,b:i64|(2*a*a+6*a*b+6*b*b+10*a+18*b) as f64; // <l,l+2rho>, metric <w1,w1>=2,<w1,w2>=3,<w2,w2>=6; C(7)=12, C(14)=24
  let mut ag=f64::INFINITY; for a in 0..200{for b in 0..200{ if a+b==0{continue;} let du=(a+2*b) as f64; ag=ag.min(cg(a,b)/(du*du)); }}
  println!("G2: inf C/(a+2b)^2 = {ag:.6} (C(7)=12, C(14)=24 ratio check {}) -> alpha/C(F) >= {:.6}; limit 3/2 along b->inf",cg(0,1)/cg(1,0),ag/12.0);
  println!("SU(2): C=n(n+2)/4, alpha=1/4 (inf, n->inf), alpha/C(F)=1/3.  U(1): C=n^2, alpha=1, alpha/C(F)=1");
}
