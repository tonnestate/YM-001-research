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
fn hessian_eigs(lat:&L,u:&[Q])->Vec<f64>{ let nv=3*u.len(); let h=1e-4; let e0=lat.energy(u);
  let hs:Vec<Vec<f64>>=std::thread::scope(|sc|{ let hd:Vec<_>=(0..nv).map(|i|sc.spawn(move||{ let mut w=u.to_vec(); let mut row=vec![0.0;nv];
      for j in i..nv{ let (si,sj)=(w[i/3],w[j/3]); let f=|w:&mut Vec<Q>,a:f64,b:f64|{lat.pert(w,i,a);lat.pert(w,j,b);let e=lat.energy(w);w[i/3]=si;w[j/3]=sj;e};
        row[j]= if i==j { let mut w2=w.clone(); lat.pert(&mut w2,i,h); let ep=lat.energy(&w2); let mut w3=w.clone(); lat.pert(&mut w3,i,-h); let em=lat.energy(&w3); (ep-2.0*e0+em)/(h*h) }
          else {(f(&mut w,h,h)-f(&mut w,h,-h)-f(&mut w,-h,h)+f(&mut w,-h,-h))/(4.0*h*h)}; }
      row })).collect(); hd.into_iter().map(|x|x.join().unwrap()).collect() });
  let mut a=vec![vec![0.0;nv];nv]; for i in 0..nv{for j in i..nv{a[i][j]=hs[i][j];a[j][i]=hs[i][j];}}
  for _ in 0..30{ let mut off=0.0; for i in 0..nv{for j in 0..nv{if i!=j{off+=a[i][j]*a[i][j];}}} if off<1e-18{break;}
    for p in 0..nv{for q in p+1..nv{ if a[p][q].abs()<1e-12{continue;} let th=(a[q][q]-a[p][p])/(2.0*a[p][q]);
      let t=if th==0.0{1.0}else{th.signum()/(th.abs()+(th*th+1.0).sqrt())}; let c=1.0/(t*t+1.0).sqrt(); let s=t*c;
      for k in 0..nv{let (x,y)=(a[k][p],a[k][q]);a[k][p]=c*x-s*y;a[k][q]=s*x+c*y;} for k in 0..nv{let (x,y)=(a[p][k],a[q][k]);a[p][k]=c*x-s*y;a[q][k]=s*x+c*y;} }}}
  let mut e:Vec<f64>=(0..nv).map(|i|a[i][i]).collect(); e.sort_by(|x,y|x.partial_cmp(y).unwrap()); e }
fn main(){
  let args:Vec<f64>=std::env::args().skip(1).map(|x|x.parse().unwrap()).collect();
  let (m,nc)=(3usize,3usize); let n=m*nc;
  let ks=if args.is_empty(){vec![4.0]}else{vec![args[0]]};
  let alist:Vec<f64>=if args.len()>1{args[1..].to_vec()}else{vec![0.3,0.7,1.0,1.5,2.0,2.5,3.0]};
  for &k in &ks{ for &a in &alist{
    // constant non-commuting continuum background A1 = a e_x, A2 = a e_y (coarse spacing 1): fine link angle a/M
    let fine=[qexp([a/m as f64,0.0,0.0]),qexp([0.0,a/m as f64,0.0])];
    let mut u=vec![[1.0,0.0,0.0,0.0];2*n*n]; for x in 0..n{for y in 0..n{for mu in 0..2{u[(x*n+y)*2+mu]=fine[mu];}}}
    let vg=(0..2*nc*nc).map(|i|{let mu=i%2; let mut v=[1.0,0.0,0.0,0.0]; for _ in 0..m{v=qm(v,fine[mu]);} v}).collect();
    let lat=L{m,nc,n,k,vg};
    let e_off=hessian_eigs(&lat,&u); let (e,gn,it)=minimize(&lat,&mut u); let e_min=hessian_eigs(&lat,&u);
    let tol=1e-4; let cnt=|v:&Vec<f64>|(v.iter().filter(|&&x|x< -tol).count(),v.iter().filter(|&&x|x.abs()<=tol).count());
    let (no,zo)=cnt(&e_off); let (nm,zm)=cnt(&e_min);
    println!("k={k} a={a} |F|=a^2={:.3}: off-shell n_neg={no} n_zero={zo} lam_min={:.4e} | minimiser (E={e:.6e}, |g|={gn:.1e}, it={it}) n_neg={nm} n_zero={zm} lam_min={:.4e} first_pos={:.4e}",
      a*a,e_off[0],e_min[0],e_min.iter().cloned().find(|&x|x>tol).unwrap_or(f64::NAN));
    if nm>0 { let mut seed=3u64; let mut w=u.clone(); for l in 0..w.len(){ let mut v=[0.0;3]; for c in 0..3{ seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); v[c]=0.05*(((seed>>11) as f64)/((1u64<<53) as f64)-0.5);} w[l]=norm(qm(qexp(v),w[l])); }
      let (e2,g2,_)=minimize(&lat,&mut w); let ev=hessian_eigs(&lat,&w); let (n2,z2)=cnt(&ev);
      println!("   kicked: E={e2:.6e} (dE={:.3e}), |g|={g2:.1e}, n_neg={n2} n_zero={z2} first_pos={:.4e}  => symmetric stationary point is a saddle; minimiser not unique (symmetry partners)", e2-e, ev.iter().cloned().find(|&x|x>tol).unwrap_or(f64::NAN)); }
  }}
  println!("expected gauge zero modes 3(N^2-Nc^2) = {}",3*(n*n-nc*nc));
}
