//! Classical Schur complement vs exact quantum curvature (identity D^2 S_eff = E[D^2 S] - Cov(DS,DS)) on the constrained 2D SU(2) lattice.
//! H18: constrained minimiser of the 2D SU(2) Wilson action with block constraint on coarse links, Hessian at the minimiser.
//! Fine N x N periodic lattice (N = M*Nc), links unit quaternions. Coarse link (X,mu) = product of fine links along the straight
//! path from block centre c = M X + (M-1)/2 to the next centre. Energy (coarse spacing 1):
//!   E = 2 M^2 sum_p 2(1 - w(U_p))  +  k sum_b 4(1 - w(V_b(U) Vg_b^dag)).
//! Gauge transformations at non-centre sites are exact zero modes: expected 3(N^2 - Nc^2).
type Q=[f64;4];
fn qm(a:Q,b:Q)->Q{[a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3],a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2],a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1],a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]]}
fn qc(a:Q)->Q{[a[0],-a[1],-a[2],-a[3]]}
fn qexp(v:[f64;3])->Q{let t=(v[0]*v[0]+v[1]*v[1]+v[2]*v[2]).sqrt(); if t<1e-300{return [1.0,0.0,0.0,0.0];} let s=(t/2.0).sin()/t; [(t/2.0).cos(),v[0]*s,v[1]*s,v[2]*s]}
fn norm(a:Q)->Q{let n=(a.iter().map(|x|x*x).sum::<f64>()).sqrt();[a[0]/n,a[1]/n,a[2]/n,a[3]/n]}
struct L{m:usize,nc:usize,n:usize,k:f64,vg:Vec<Q>}
impl L{ fn with_a(&self,a:f64)->L{ let vg=vgs(self.m,self.nc,a); L{m:self.m,nc:self.nc,n:self.n,k:self.k,vg} } }
fn vgs(m:usize,nc:usize,a:f64)->Vec<Q>{ let fine=[qexp([a/m as f64,0.0,0.0]),qexp([0.0,a/m as f64,0.0])]; (0..2*nc*nc).map(|i|{let mu=i%2; let mut v=[1.0,0.0,0.0,0.0]; for _ in 0..m{v=qm(v,fine[mu]);} v}).collect() }
impl L{ fn id(&self,x:usize,y:usize,mu:usize)->usize{((x%self.n)*self.n+(y%self.n))*2+mu}
  fn energy(&self,u:&[Q])->f64{ let n=self.n; let mut s=0.0;
    for x in 0..n{for y in 0..n{ let p=qm(qm(u[self.id(x,y,0)],u[self.id(x+1,y,1)]),qm(qc(u[self.id(x,y+1,0)]),qc(u[self.id(x,y,1)]))); s+=2.0*(1.0-p[0]); }}
    let mut pen=0.0; let h=(self.m-1)/2;
    for bx in 0..self.nc{for by in 0..self.nc{for mu in 0..2{ let (cx,cy)=(self.m*bx+h,self.m*by+h); let mut v=[1.0,0.0,0.0,0.0];
      for j in 0..self.m{ let (x,y)=if mu==0{(cx+j,cy)}else{(cx,cy+j)}; v=qm(v,u[self.id(x,y,mu)]); }
      let d=qm(v,qc(self.vg[(bx*self.nc+by)*2+mu])); pen+=4.0*(1.0-d[0]); }}}
    2.0*(self.m*self.m) as f64*s + self.k*pen }
  fn pert(&self,u:&mut [Q],var:usize,e:f64){ let (l,c)=(var/3,var%3); let mut v=[0.0;3]; v[c]=e; u[l]=norm(qm(qexp(v),u[l])); } }
fn grad(lat:&L,u:&[Q])->Vec<f64>{ let h=1e-6; let mut w=u.to_vec(); (0..3*u.len()).map(|i|{ let s=w[i/3];
  lat.pert(&mut w,i,h); let ep=lat.energy(&w); w[i/3]=s; lat.pert(&mut w,i,-h); let em=lat.energy(&w); w[i/3]=s; (ep-em)/(2.0*h)}).collect() }
fn minimize(lat:&L,u:&mut Vec<Q>)->(f64,f64,usize){ let mut eta=1e-3; let mut it=0; let mut e=lat.energy(u); let mut gn=0.0;
  while it<40000{ let g=grad(lat,u); gn=g.iter().map(|x|x*x).sum::<f64>().sqrt(); if gn<1e-7{break;}
    loop{ let mut t=u.clone(); for l in 0..t.len(){ t[l]=norm(qm(qexp([-eta*g[3*l],-eta*g[3*l+1],-eta*g[3*l+2]]),t[l])); }
      let et=lat.energy(&t); if et<e-1e-4*eta*gn*gn{ *u=t; e=et; eta*=1.2; break;} eta*=0.5; if eta<1e-14{return (e,gn,it);} }
    it+=1; } (e,gn,it) }

fn rnd(s:&mut u64)->f64{*s=s.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407);((*s>>11) as f64)/((1u64<<53) as f64)}
fn start(m:usize,n:usize,a:f64)->Vec<Q>{ let fine=[qexp([a/m as f64,0.0,0.0]),qexp([0.0,a/m as f64,0.0])]; let mut u=vec![[1.0,0.0,0.0,0.0];2*n*n]; for x in 0..n{for y in 0..n{for mu in 0..2{u[(x*n+y)*2+mu]=fine[mu];}}} u }
/// classical: min energy over symmetric start and kicked start
fn emin(lat:&L,a:f64)->f64{ let mut u=start(lat.m,lat.n,a); let (e1,_,_)=minimize(lat,&mut u); let mut s=5u64;
  let mut w=u.clone(); for l in 0..w.len(){ let v=[0.05*(rnd(&mut s)-0.5),0.05*(rnd(&mut s)-0.5),0.05*(rnd(&mut s)-0.5)]; w[l]=norm(qm(qexp(v),w[l])); }
  let (e2,_,_)=minimize(lat,&mut w); e1.min(e2) }
fn main(){
  let args:Vec<f64>=std::env::args().skip(1).map(|x|x.parse().unwrap()).collect();
  let (k,beta)=(args[0],args[1]); let alist=&args[2..];
  let (m,nc)=(3usize,3usize); let n=m*nc; let h=0.02;
  for &a in alist{
    let base=L{m,nc,n,k,vg:vgs(m,nc,a)}; let (lp,lm)=(base.with_a(a+h),base.with_a(a-h));
    let ecl=(emin(&lp,a+h)-2.0*emin(&base,a)+emin(&lm,a-h))/(h*h);
    // Metropolis at weight exp(-beta E(U;a)), start from the minimiser
    let mut u=start(m,n,a); minimize(&base,&mut u); let mut e=base.energy(&u); let mut s=17u64; let mut eps=0.5/beta.sqrt(); let (mut acc,mut tot)=(0usize,0usize);
    let nb=40; let sweeps_per=400; let therm=400; let mut bm1=vec![]; let mut bm2=vec![]; let mut bv=vec![];
    let mut s1=0.0; let mut s2=0.0; let mut sq=0.0; let mut cnt=0.0;
    for sw in 0..(therm+nb*sweeps_per){
      for l in 0..u.len(){ let old=u[l]; let v=[eps*(rnd(&mut s)-0.5),eps*(rnd(&mut s)-0.5),eps*(rnd(&mut s)-0.5)]; u[l]=norm(qm(qexp(v),old));
        let en=base.energy(&u); tot+=1; if rnd(&mut s) < (-beta*(en-e)).exp(){ e=en; acc+=1; } else { u[l]=old; } }
      if sw<therm { if sw%20==19{ let r=acc as f64/tot as f64; eps*= if r>0.5{1.2}else{0.85}; acc=0; tot=0; } continue; }
      let ep=lp.energy(&u); let em=lm.energy(&u); let ea=(ep-em)/(2.0*h); let eaa=(ep-2.0*e+em)/(h*h);
      s1+=eaa; s2+=ea; sq+=ea*ea; cnt+=1.0;
      if (sw-therm)%sweeps_per==sweeps_per-1 { bm1.push(s1/cnt); bm2.push(s2/cnt); bv.push(sq/cnt-(s2/cnt)*(s2/cnt)); s1=0.0;s2=0.0;sq=0.0;cnt=0.0; } }
    let est:Vec<f64>=(0..nb).map(|i|bm1[i]-beta*bv[i]).collect();
    let mean=est.iter().sum::<f64>()/nb as f64; let sd=(est.iter().map(|x|(x-mean).powi(2)).sum::<f64>()/((nb*(nb-1)) as f64)).sqrt();
    let me=bm1.iter().sum::<f64>()/nb as f64; let mv=bv.iter().sum::<f64>()/nb as f64;
    println!("k={k} beta={beta} a={a} |F|={:.3}: classical E_min''={ecl:.4} | quantum S_eff''/beta = E[E_aa] - beta Var(E_a) = {me:.4} - {:.4} = {mean:.4} +- {sd:.4}", a*a, beta*mv);
  }
}
