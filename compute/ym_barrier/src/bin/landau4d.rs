//! Charged gluon (Cartan charge 1) in a covariantly constant SU(2) background on the 4D lattice torus N^4:
//! flux n1 in plane (0,1), n2 in plane (2,3): f_i = 2 pi n_i / N^2 (exact U(1) Landau gauge with torus transition).
//! H = -D^2 (x) 1_4 + 2 i F (Lorentz 4x4, F_01 = f1, F_23 = f2): background-gauge fluctuation operator of the charged sector.
//! lam_min by Lanczos with full reorthogonalisation. Prediction: lam_min = -| |f1| - |f2| | + O(f^2).
use std::f64::consts::PI;
#[derive(Clone,Copy)] struct C(f64,f64);
impl C{fn add(self,o:C)->C{C(self.0+o.0,self.1+o.1)}fn sub(self,o:C)->C{C(self.0-o.0,self.1-o.1)}fn mul(self,o:C)->C{C(self.0*o.0-self.1*o.1,self.0*o.1+self.1*o.0)}fn conj(self)->C{C(self.0,-self.1)}fn sc(self,s:f64)->C{C(self.0*s,self.1*s)}fn ph(t:f64)->C{C(t.cos(),t.sin())}}
struct Op{n:usize,f:[f64;2],nflux:[i64;2]}
impl Op{
  fn idx(&self,x:[usize;4])->usize{((x[0]*self.n+x[1])*self.n+x[2])*self.n+x[3]}
  /// U(1) link phase U_mu(x): planes (0,1) and (2,3), Landau gauge A_1 = f x_0, transition on the x_0 boundary
  fn link(&self,x:[usize;4],mu:usize)->C{ let n=self.n as i64; let (p,a,b)=if mu<2{(0,0,1)}else{(1,2,3)};
    let nf=self.nflux[p]; let xa=x[a] as i64; let xb=x[b] as i64;
    let t= if mu==b { 2.0*PI*(nf*xa) as f64/(n*n) as f64 } else if xa==n-1 { -2.0*PI*(nf*xb) as f64/n as f64 } else {0.0}; C::ph(t) }
  fn apply(&self,v:&[C])->Vec<C>{ let n=self.n; let mut y=vec![C(0.0,0.0);v.len()];
    for x0 in 0..n{for x1 in 0..n{for x2 in 0..n{for x3 in 0..n{ let x=[x0,x1,x2,x3]; let i=self.idx(x);
      for mu in 0..4{ let mut xp=x; xp[mu]=(x[mu]+1)%n; let mut xm=x; xm[mu]=(x[mu]+n-1)%n;
        let up=self.link(x,mu); let um=self.link(xm,mu).conj(); let (ip,im)=(self.idx(xp),self.idx(xm));
        for c in 0..4{ y[4*i+c]=y[4*i+c].add(v[4*i+c].sc(2.0)).sub(up.mul(v[4*ip+c])).sub(um.mul(v[4*im+c])); } }
      // spin term 2 i F: plane (0,1) with f1, (2,3) with f2  (i F Hermitian)
      for (p,(a,b)) in [(0usize,(0usize,1usize)),(1,(2,3))]{ let s=2.0*self.f[p];
        y[4*i+a]=y[4*i+a].add(C(0.0,s).mul(v[4*i+b])); y[4*i+b]=y[4*i+b].add(C(0.0,-s).mul(v[4*i+a])); } }}}}
    y } }
fn dot(a:&[C],b:&[C])->C{a.iter().zip(b).fold(C(0.0,0.0),|s,(x,y)|s.add(x.conj().mul(*y)))}
fn lanczos_min(op:&Op,steps:usize)->f64{ let dim=4*op.n.pow(4); let mut seed=11u64;
  let mut v:Vec<C>=(0..dim).map(|_|{seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407);C(((seed>>11) as f64)/(1u64<<53) as f64-0.5,((seed>>20) as f64)/(1u64<<44) as f64-0.5)}).collect();
  let nr=dot(&v,&v).0.sqrt(); for x in v.iter_mut(){*x=x.sc(1.0/nr);}
  let mut basis=vec![v]; let mut al=vec![]; let mut be=vec![];
  for j in 0..steps{ let mut w=op.apply(&basis[j]); al.push(dot(&basis[j],&w).0);
    for _ in 0..2{ for b in &basis{ let c=dot(b,&w); for i in 0..dim{w[i]=w[i].sub(b[i].mul(c));} } }
    let bn=dot(&w,&w).0.sqrt(); if j+1==steps||bn<1e-12{break;} be.push(bn); for x in w.iter_mut(){*x=x.sc(1.0/bn);} basis.push(w); }
  let m=al.len(); let cnt=|x:f64|{let mut c=0;let mut d=1.0;for i in 0..m{d=al[i]-x-if i>0{be[i-1]*be[i-1]/d}else{0.0};if d==0.0{d=1e-300;}if d<0.0{c+=1;}}c};
  let (mut lo,mut hi)=(-100.0,100.0); for _ in 0..200{let mid=0.5*(lo+hi); if cnt(mid)>=1{hi=mid}else{lo=mid}} hi }
fn main(){ let n=8usize; let nn=(n*n) as f64;
  println!("N={n}: f = 2 pi n_flux / N^2 = {:.4} per quantum", 2.0*PI/nn);
  for (n1,n2) in [(0i64,0i64),(1,0),(2,0),(1,1),(2,2),(2,1),(3,1),(1,-1),(2,-2)]{
    let f=[2.0*PI*n1 as f64/nn,2.0*PI*n2 as f64/nn]; let op=Op{n,f,nflux:[n1,n2]};
    let l=lanczos_min(&op,160); let pred=-((f[0].abs()-f[1].abs()).abs());
    println!("n=({n1},{n2}) f=({:.4},{:.4}): lam_min = {l:.5}, continuum prediction -||f1|-|f2|| = {pred:.5}, diff = {:.2e}",f[0],f[1],l-pred); }
}
