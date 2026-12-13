//! Interacting (background-field) kernel: adjoint field in a constant SU(2) background, gauge-covariant block average.
//! Fine operator (spacing 1/M): L(q) = M^2 sum_mu (2 - B_mu - B_mu^dag),  B_mu = R_mu e^{i q_mu/M},  R_mu = exp(ad A_mu / M).
//! Covariant block mean with axial transport T(y) = R_1^{y1} R_2^{y2} R_3^{y3} R_4^{y4}:
//!   C_M(k) = sum_{n in Z_M^4} Q(q) L(q)^{-1} Q(q)^dag,  Q = S_1 S_2 S_3 S_4,  S_mu = (1/M) sum_{x<M} B_mu^x,  q = k + 2 pi n.
//! H_M = C_M^{-1}. R = 1 reproduces free_rate.rs (test). [A_mu, A_nu] != 0  <=>  genuine nonabelian field strength.
use std::f64::consts::PI;
#[derive(Clone, Copy, Debug)] struct C(f64, f64);
impl C { fn add(self,o:C)->C{C(self.0+o.0,self.1+o.1)} fn sub(self,o:C)->C{C(self.0-o.0,self.1-o.1)}
  fn mul(self,o:C)->C{C(self.0*o.0-self.1*o.1,self.0*o.1+self.1*o.0)} fn conj(self)->C{C(self.0,-self.1)}
  fn sc(self,s:f64)->C{C(self.0*s,self.1*s)} fn inv(self)->C{let d=self.0*self.0+self.1*self.1;C(self.0/d,-self.1/d)} }
type M3 = [[C; 3]; 3];
const Z: C = C(0.0, 0.0);
fn id() -> M3 { let mut m=[[Z;3];3]; for i in 0..3 { m[i][i]=C(1.0,0.0);} m }
fn mm(a:&M3,b:&M3)->M3{let mut r=[[Z;3];3];for i in 0..3{for j in 0..3{let mut s=Z;for k in 0..3{s=s.add(a[i][k].mul(b[k][j]));}r[i][j]=s;}}r}
fn madd(a:&M3,b:&M3)->M3{let mut r=*a;for i in 0..3{for j in 0..3{r[i][j]=r[i][j].add(b[i][j]);}}r}
fn msub(a:&M3,b:&M3)->M3{let mut r=*a;for i in 0..3{for j in 0..3{r[i][j]=r[i][j].sub(b[i][j]);}}r}
fn msc(a:&M3,s:f64)->M3{let mut r=*a;for i in 0..3{for j in 0..3{r[i][j]=r[i][j].sc(s);}}r}
fn dag(a:&M3)->M3{let mut r=[[Z;3];3];for i in 0..3{for j in 0..3{r[i][j]=a[j][i].conj();}}r}
fn minv(a:&M3)->M3{
  let c=|i:usize,j:usize|{let (i1,i2)=((i+1)%3,(i+2)%3);let (j1,j2)=((j+1)%3,(j+2)%3);a[i1][j1].mul(a[i2][j2]).sub(a[i1][j2].mul(a[i2][j1]))};
  let det=a[0][0].mul(c(0,0)).add(a[0][1].mul(c(0,1))).add(a[0][2].mul(c(0,2))).inv();
  let mut r=[[Z;3];3]; for i in 0..3{for j in 0..3{r[j][i]=c(i,j).mul(det);}} r }
fn fro(a:&M3)->f64{a.iter().flatten().map(|z|z.0*z.0+z.1*z.1).sum::<f64>().sqrt()}
/// exp of the cross-product matrix of v (adjoint rep of su(2) ~ so(3)), Rodrigues.
fn rot(v:[f64;3])->M3{let t=(v[0]*v[0]+v[1]*v[1]+v[2]*v[2]).sqrt(); let mut r=id(); if t==0.0{return r;}
  let n=[v[0]/t,v[1]/t,v[2]/t]; let k=[[0.0,-n[2],n[1]],[n[2],0.0,-n[0]],[-n[1],n[0],0.0]];
  for i in 0..3{for j in 0..3{let mut k2=0.0;for l in 0..3{k2+=k[i][l]*k[l][j];} r[i][j]=C(r[i][j].0+t.sin()*k[i][j]+(1.0-t.cos())*k2,0.0);}} r }
fn centered()->bool{std::env::var("CENTERED").is_ok()}
pub fn h_m(m:usize,k:[f64;4],a:&[[f64;3];4])->M3{
  let mf=m as f64;
  let tabs:Vec<Vec<(M3,M3)>>=(0..4).map(|mu|{let r=rot([a[mu][0]/mf,a[mu][1]/mf,a[mu][2]/mf]);
    (0..m).map(|n|{let q=k[mu]+2.0*PI*n as f64; let z=C((q/mf).cos(),(q/mf).sin()); let b=msc(&r,1.0);
      let b={let mut b2=b;for i in 0..3{for j in 0..3{b2[i][j]=b[i][j].mul(z);}}b2};
      let mut s=[[Z;3];3]; let h=if centered(){(m as i64-1)/2}else{0};
      let bi=dag(&b); let mut p=id(); for _ in 0..h{p=mm(&p,&bi);} for _ in 0..m{ s=madd(&s,&p); p=mm(&p,&b);} 
      let l=msc(&msub(&msub(&msc(&id(),2.0),&b),&dag(&b)),mf*mf); (msc(&s,1.0/mf),l)}).collect()}).collect();
  let p34:Vec<(M3,M3)>=(0..m*m).map(|i|{let (s3,l3)=tabs[2][i/m];let (s4,l4)=tabs[3][i%m];(mm(&s3,&s4),madd(&l3,&l4))}).collect();
  let c=std::thread::scope(|sc|{let hs:Vec<_>=(0..m).map(|n1|{let (tabs,p34)=(&tabs,&p34);sc.spawn(move||{
      let mut acc=[[Z;3];3]; let (s1,l1)=tabs[0][n1];
      for &(s2,l2) in &tabs[1]{ let p12=mm(&s1,&s2); let l12=madd(&l1,&l2);
        for (q34,l34) in p34{ let q=mm(&p12,q34); let g=minv(&madd(&l12,l34)); acc=madd(&acc,&mm(&mm(&q,&g),&dag(&q))); } }
      acc})}).collect(); hs.into_iter().fold([[Z;3];3],|a,h|madd(&a,&h.join().unwrap()))});
  minv(&c) }
fn lam_min(h:&M3)->f64{ // smallest eigenvalue of Hermitian PD H = 1/largest of H^{-1}, power iteration
  let c=minv(h); let mut v=[C(1.0,0.0),C(0.37,0.1),C(-0.21,0.05)];
  let mut l=0.0; for _ in 0..2000{ let mut w=[Z;3]; for i in 0..3{for k in 0..3{w[i]=w[i].add(c[i][k].mul(v[k]));}}
    let n=w.iter().map(|z|z.0*z.0+z.1*z.1).sum::<f64>().sqrt(); l=n; for i in 0..3{v[i]=w[i].sc(1.0/n);} } 1.0/l }
fn rnd(seed:&mut u64)->f64{*seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407);((*seed>>11) as f64)/((1u64<<53) as f64)*2.0-1.0}
fn main(){
  let ms:Vec<usize>=std::env::args().skip(1).map(|x|x.parse().unwrap()).collect();
  let ms=if ms.is_empty(){vec![3,9,27,81]}else{ms};
  let mut cases:Vec<(String,[[f64;3];4])>=vec![];
  for a in [0.5,1.0]{ cases.push((format!("F=0 (commuting) a={a}"),[[0.0,0.0,a],[0.0,0.0,a],[0.0,0.0,0.5*a],[0.0,0.0,0.3*a]])); }
  for a in [0.5,1.0,2.0,4.0]{ cases.push((format!("NA a={a}"),[[a,0.0,0.0],[0.0,a,0.0],[0.0,0.0,0.5*a],[0.3*a,0.0,0.3*a]])); }
  let mut seed=12345u64;
  for r in 0..3{ let mut a=[[0.0;3];4]; for mu in 0..4{for c in 0..3{a[mu][c]=1.5*rnd(&mut seed);}} cases.push((format!("random#{r}"),a)); }
  let ks:[(&str,[f64;4]);3]=[("k=0",[0.0;4]),("k=0.4*d1",[0.4,0.28,0.16,0.08]),("k=0.6*d2",[-0.3,0.6,0.15,-0.45])];
  println!("case | k | lam_min(H_M) M=first..last | M^2*|D(M)| | ratios D(3M)/D(M) (pred 1/9=0.11111)");
  for (name,a) in &cases{ for (kn,k) in &ks{
    let h:Vec<M3>=ms.iter().map(|&m|h_m(m,*k,a)).collect();
    let d:Vec<f64>=(0..ms.len()-1).map(|i|fro(&msub(&h[i],&h[i+1]))).collect();
    let r:Vec<String>=(0..d.len()-1).map(|i|format!("{:.5}",d[i+1]/d[i])).collect();
    let c2:Vec<String>=(0..d.len()).map(|i|format!("{:.4e}",d[i]*(ms[i]*ms[i]) as f64)).collect();
    println!("{name} | {kn} | {:.5e}..{:.5e} | {} | {}",lam_min(&h[0]),lam_min(&h[h.len()-1]),c2.join(" "),r.join(" "));
  }}
}
#[test] fn free_limit_matches_scalar(){ // R = 1: H = h_scalar * Id
  let k=[0.4,0.28,0.16,0.08]; let h=h_m(3,k,&[[0.0;3];4]);
  assert!((h[0][0].0-2.755144710e-1).abs()<1e-8 && h[0][1].0.abs()<1e-12, "{:?}",h[0][0]); }
#[test] fn gauge_covariance(){ // global rotation g: A -> g A, H -> g H g^T: Frobenius norm invariant
  let a=[[1.0,0.0,0.0],[0.0,1.0,0.0],[0.0,0.0,0.5],[0.3,0.0,0.3]]; let g=rot([0.3,-0.7,0.2]);
  let mut b=[[0.0;3];4]; for mu in 0..4{for i in 0..3{for j in 0..3{b[mu][i]+=g[i][j].0*a[mu][j];}}}
  std::env::set_var("CENTERED","1"); let k=[0.4,0.28,0.16,0.08];
  let (h1,h2)=(h_m(3,k,&a),h_m(3,k,&b)); let h1r=mm(&mm(&g,&h1),&dag(&g));
  assert!(fro(&msub(&h1r,&h2))<1e-9*fro(&h2), "{}",fro(&msub(&h1r,&h2))); }
