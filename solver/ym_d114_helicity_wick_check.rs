// Exact Wick check of D114 Hylleraas coefficient. n modes, Gaussian cov diag v=1/(2w).
const N: usize = 6;
struct R(u64);
impl R { fn f(&mut self)->f64{ self.0^=self.0<<13; self.0^=self.0>>7; self.0^=self.0<<17; (self.0>>11) as f64/(1u64<<53) as f64*2.0-1.0 } }
fn wick(idx:&[usize], v:&[f64])->f64{ // E prod q_idx, recursive pairing
    if idx.is_empty(){return 1.0;} if idx.len()%2==1 {return 0.0;}
    let a=idx[0]; let mut s=0.0;
    for t in 1..idx.len(){ if idx[t]==a { let mut r:Vec<usize>=Vec::new(); for (p,&x) in idx.iter().enumerate(){ if p!=0&&p!=t {r.push(x);} } s+=v[a]*wick(&r,v);} } s }
type C3=Vec<f64>; fn id(i:usize,j:usize,k:usize)->usize{(i*N+j)*N+k}
fn e33(a:&C3,b:&C3,v:&[f64])->f64{ let mut s=0.0; for x in 0..N*N*N{ if a[x]==0.0{continue;} let (i,j,k)=(x/(N*N),(x/N)%N,x%N);
  for y in 0..N*N*N{ if b[y]==0.0{continue;} let (l,m,n)=(y/(N*N),(y/N)%N,y%N); s+=a[x]*b[y]*wick(&[i,j,k,l,m,n],v);} } s }
fn grad2(u:&C3,v:&[f64])->f64{ // E|grad u|^2
  let mut s=0.0; for p in 0..N { let mut g=vec![0.0;N*N]; for j in 0..N{for k in 0..N{ g[j*N+k]=u[id(p,j,k)]+u[id(j,p,k)]+u[id(j,k,p)]; }}
   for x in 0..N*N{ for y in 0..N*N{ if g[x]*g[y]!=0.0 { s+=g[x]*g[y]*wick(&[x/N,x%N,y/N,y%N],v);} } } } s }
fn main(){
  let mut r=R(0x9e3779b97f4a7c15);
  for trial in 0..4 {
  let lam:Vec<f64>=(0..N).map(|_|{let x=r.f(); x.signum()*(0.3+2.0*x.abs())}).collect();
  let w:Vec<f64>=lam.iter().map(|l|l.abs()).collect(); let v:Vec<f64>=w.iter().map(|x|0.5/x).collect();
  let mut t=vec![0.0;N*N*N];
  for i in 0..N{for j in i+1..N{for k in j+1..N{ let x=r.f(); for &(a,b,c) in &[(i,j,k),(i,k,j),(j,i,k),(j,k,i),(k,i,j),(k,j,i)]{t[id(a,b,c)]=x;} }}}
  let mut v3=vec![0.0;N*N*N]; let mut u=vec![0.0;N*N*N];
  let mut formula=0.0;
  for i in 0..N{for j in 0..N{for k in 0..N{ let x=t[id(i,j,k)]; if x==0.0{continue;}
     v3[id(i,j,k)]=lam[i]*x; let ll=lam[i]+lam[j]+lam[k]; let om=w[i]+w[j]+w[k]; u[id(i,j,k)]=x*ll/(3.0*om);
     let op:f64=[i,j,k].iter().filter(|&&a|lam[a]>0.0).map(|&a|w[a]).sum(); let omn=om-op;
     formula+=2.0/3.0*x*x*v[i]*v[j]*v[k]*4.0*op*omn/om; }}}
  // E V4 = 1/2 sum_i E N_i^2
  let mut ev4=0.0; for i in 0..N{ for j in 0..N{for k in 0..N{ for m in 0..N{for n in 0..N{ let c=t[id(i,j,k)]*t[id(i,m,n)]; if c!=0.0 {ev4+=0.5*c*wick(&[j,k,m,n],&v);} }}}}}
  let euv3=e33(&u,&v3,&v); let g=grad2(&u,&v);
  let f=|uu:&C3|->f64{0.5*grad2(uu,&v)-2.0*e33(uu,&v3,&v)+ev4};
  let fu=0.5*g-2.0*euv3+ev4;
  // optimality: random dense cubic direction incl repeated indices + linear part via q_i*q_j*q_j? (dense covers)
  let dir:C3=(0..N*N*N).map(|_|r.f()).collect();
  let eps=1e-3; let up:C3=u.iter().zip(&dir).map(|(a,b)|a+eps*b).collect(); let um:C3=u.iter().zip(&dir).map(|(a,b)|a-eps*b).collect();
  let d1=(f(&up)-f(&um))/(2.0*eps);
  println!("trial {trial}: F(u*)={fu:.12} EV4-EuV3={:.12} formula={formula:.12} relerr={:.2e} dF/deps={d1:.2e} secondvar={:.3e}",ev4-euv3,(fu-formula).abs()/formula.abs(), (f(&up)+f(&um)-2.0*fu)/(eps*eps));
  // same-helicity control: flip all lam positive
  }
}
