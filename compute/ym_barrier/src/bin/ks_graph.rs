//! General SU(2) Kogut-Susskind spin-network engine on any graph, vertices resolved into trivalent caterpillar trees (virtual edges).
//! W_p acts on every edge of the loop path (real and virtual) by +-1/2 with the 6j vertex factor of ks_ladder at each trivalent node.
//! Graphs: "cube" (single 3D cube, 12 links, trivalent) and "torus2" (3-torus L=2, 24 links, 6-valent -> 4 nodes + 3 virtual edges per site).
#[path="ks_ladder.rs"] #[allow(dead_code)] mod kl;
use std::thread;
pub struct Graph{ pub ne:usize, pub real:Vec<bool>, pub nodes:Vec<[usize;3]>, pub plaq:Vec<Vec<(usize,usize,usize)>> /* (in edge, out edge, spectator) per node on path */ }
/// resolve a vertex with legs (in cyclic order) into a caterpillar; returns node list and the tree-path (as node triples) between legs a and b
struct Cat{ legs:Vec<usize>, virt:Vec<usize> } // node k joins (k==0? legs[0]:virt[k-1]), legs[k+1], (k==n-3? legs[n-1] : virt[k])
impl Cat{ fn node(&self,k:usize)->[usize;3]{ let n=self.legs.len(); let a=if k==0{self.legs[0]}else{self.virt[k-1]}; let c=if k==n-3{self.legs[n-1]}else{self.virt[k]}; [a,self.legs[k+1],c] }
  fn nn(&self)->usize{self.legs.len()-2}
  /// position of leg on spine: leg0 and leg1 at node 0, leg i (1<=i<=n-2) at node i-1, last leg at node n-3
  fn pos(&self,leg:usize)->usize{ let n=self.legs.len(); let i=self.legs.iter().position(|&l|l==leg).unwrap(); if i==0{0}else if i==n-1{n-3}else{i-1} }
  /// path from leg a to leg b: list of (in, out, spectator) per node
  fn path(&self,a:usize,b:usize)->Vec<(usize,usize,usize)>{ let (pa,pb)=(self.pos(a),self.pos(b)); let mut out=vec![]; let mut cur=a;
    let step:i64=if pb>=pa{1}else{-1}; let mut k=pa as i64;
    loop{ let nd=self.node(k as usize); let next= if k as usize==pb { b } else if step>0 { nd[2] } else { nd[0] };
      let spect=*nd.iter().find(|&&e|e!=cur&&e!=next).unwrap(); out.push((cur,next,spect)); if k as usize==pb{break;} cur=next; k+=step; }
    out } }
fn build(legs_of:Vec<Vec<usize>>,nreal:usize,loops:Vec<Vec<(usize,usize,usize)>> /* per loop: (vertex, in-leg, out-leg) */)->Graph{
  let mut ne=nreal; let mut cats=vec![]; let mut nodes=vec![];
  for legs in legs_of{ let n=legs.len(); let virt:Vec<usize>=(0..n.saturating_sub(3)).map(|i|ne+i).collect(); ne+=virt.len(); let c=Cat{legs,virt}; for k in 0..c.nn(){nodes.push(c.node(k));} cats.push(c); }
  let plaq=loops.into_iter().map(|lp|lp.into_iter().flat_map(|(v,a,b)|cats[v].path(a,b)).collect()).collect();
  let mut real=vec![false;ne]; for e in 0..nreal{real[e]=true;} Graph{ne,real,nodes,plaq} }
pub fn cube()->Graph{ // vertices 0..8 = bits (x,y,z); edges: along x: 0..4, y: 4..8, z: 8..12
  let v=|x:usize,y:usize,z:usize|x+2*y+4*z; let mut edges=vec![]; for d in 0..3{ for a in 0..2{ for b in 0..2{ let (s,t)=match d{0=>(v(0,a,b),v(1,a,b)),1=>(v(a,0,b),v(a,1,b)),_=>(v(a,b,0),v(a,b,1))}; edges.push((s,t)); } } }
  let mut legs=vec![vec![];8]; for (i,&(s,t)) in edges.iter().enumerate(){ legs[s].push(i); legs[t].push(i); }
  let edge=|s:usize,t:usize|edges.iter().position(|&(a,b)|(a==s&&b==t)||(a==t&&b==s)).unwrap();
  let faces=[[v(0,0,0),v(1,0,0),v(1,1,0),v(0,1,0)],[v(0,0,1),v(1,0,1),v(1,1,1),v(0,1,1)],[v(0,0,0),v(1,0,0),v(1,0,1),v(0,0,1)],
             [v(0,1,0),v(1,1,0),v(1,1,1),v(0,1,1)],[v(0,0,0),v(0,1,0),v(0,1,1),v(0,0,1)],[v(1,0,0),v(1,1,0),v(1,1,1),v(1,0,1)]];
  let loops=faces.iter().map(|f|(0..4).map(|i|{ let (p,c,n)=(f[(i+3)%4],f[i],f[(i+1)%4]); (c,edge(p,c),edge(c,n)) }).collect()).collect();
  build(legs,12,loops) }
/// open box of lx*ly*lz cubes (vertices (lx+1)(ly+1)(lz+1)); plaquettes = all unit squares
pub fn boxg(lx:usize,ly:usize,lz:usize)->Graph{ let (nx,ny,nz)=(lx+1,ly+1,lz+1); let v=|x:usize,y:usize,z:usize|x+nx*(y+ny*z);
  let mut edges:Vec<(usize,usize)>=vec![]; let mut eid=std::collections::HashMap::new();
  for z in 0..nz{for y in 0..ny{for x in 0..nx{ for d in 0..3{ let (x2,y2,z2)=match d{0=>(x+1,y,z),1=>(x,y+1,z),_=>(x,y,z+1)}; if x2<nx&&y2<ny&&z2<nz{ eid.insert((v(x,y,z),v(x2,y2,z2)),edges.len()); eid.insert((v(x2,y2,z2),v(x,y,z)),edges.len()); edges.push((v(x,y,z),v(x2,y2,z2))); } } }}}
  let mut legs=vec![vec![];nx*ny*nz]; for (i,&(a,b)) in edges.iter().enumerate(){ legs[a].push(i); legs[b].push(i); }
  let mut loops=vec![];
  for z in 0..nz{for y in 0..ny{for x in 0..nx{ for (m,n) in [(0,1),(0,2),(1,2)]{ let sh=|p:(usize,usize,usize),d:usize|match d{0=>(p.0+1,p.1,p.2),1=>(p.0,p.1+1,p.2),_=>(p.0,p.1,p.2+1)};
    let c0=(x,y,z); let c1=sh(c0,m); let c2=sh(c1,n); let c3=sh(c0,n); let ok=|p:(usize,usize,usize)|p.0<nx&&p.1<ny&&p.2<nz; if !(ok(c1)&&ok(c2)&&ok(c3)){continue;}
    let f=[v(c0.0,c0.1,c0.2),v(c1.0,c1.1,c1.2),v(c2.0,c2.1,c2.2),v(c3.0,c3.1,c3.2)];
    loops.push((0..4).map(|i|{ let (p,c,nn)=(f[(i+3)%4],f[i],f[(i+1)%4]); (c,eid[&(p,c)],eid[&(c,nn)]) }).collect::<Vec<_>>()); } }}}
  let ne=edges.len(); build(legs,ne,loops) }
pub fn torus2()->Graph{ let idx=|x:usize,y:usize,z:usize|x+2*y+4*z; let sh=|s:usize,d:usize|s^(1<<d); // L=2: s+e_d = s-e_d
  let link=|s:usize,d:usize|3*s+d; // link from s to sh(s,d) in direction d
  let legs:Vec<Vec<usize>>=(0..8).map(|s|vec![link(s,0),link(s,1),link(s,2),link(sh(s,0),0),link(sh(s,1),1),link(sh(s,2),2)]).collect();
  let _=idx; let mut loops=vec![];
  for s in 0..8{ for (m,n) in [(0,1),(0,2),(1,2)]{ // s -> s+m -> s+m+n -> s+n -> s
    let (a,b,c,d)=(link(s,m),link(sh(s,m),n),link(sh(s,n),m),link(s,n));
    loops.push(vec![(sh(s,m),a,b),(sh(sh(s,m),n),b,c),(sh(s,n),c,d),(s,d,a)]); } }
  build(legs,24,loops) }
pub struct Space{ pub g:Graph, pub nmax:i64, pub bits:u32, pub keys:Vec<u128> }
impl Space{
  pub fn new(g:Graph,nmax:i64)->Space{ let vmax=3*nmax.max(1); /* a virtual edge joins at most 3 legs */ let bits=64-(vmax as u64).leading_zeros(); assert!(bits as usize*g.ne<=128,"key too wide");
    // node lists per edge for incremental triangle checks: check a node when its last edge (max index) is assigned
    let mut chk:Vec<Vec<usize>>=vec![vec![];g.ne]; for (k,nd) in g.nodes.iter().enumerate(){ chk[*nd.iter().max().unwrap()].push(k); }
    let mut keys=vec![]; let mut sp=vec![0i64;g.ne];
    fn rec(e:usize,g:&Graph,nmax:i64,vmax:i64,chk:&Vec<Vec<usize>>,sp:&mut Vec<i64>,bits:u32,keys:&mut Vec<u128>){
      if e==g.ne{ let mut k:u128=0; for (i,&x) in sp.iter().enumerate(){ k|=(x as u128)<<(bits as usize*i);} keys.push(k); return; }
      let top=if g.real[e]{nmax}else{vmax}; for x in 0..=top{ sp[e]=x; if chk[e].iter().all(|&k|{let n=g.nodes[k]; kl_tri(sp[n[0]],sp[n[1]],sp[n[2]])}){ rec(e+1,g,nmax,vmax,chk,sp,bits,keys);} } }
    rec(0,&g,nmax,vmax,&chk,&mut sp,bits,&mut keys); keys.sort_unstable(); Space{g,nmax,bits,keys} }
  pub fn get(&self,k:u128,e:usize)->i64{ ((k>>(self.bits as usize*e))&((1u128<<self.bits)-1)) as i64 }
  pub fn set(&self,k:u128,e:usize,x:i64)->u128{ let m=((1u128<<self.bits)-1)<<(self.bits as usize*e); (k&!m)|((x as u128)<<(self.bits as usize*e)) }
  /// W_p |k> = sum amp |k'>
  /// W_p |k> = sum amp |k'>  (depth-first along the loop path with triangle pruning at every node)
  pub fn wp(&self,p:usize,k:u128,out:&mut Vec<(usize,f64)>){ let path=&self.g.plaq[p]; let m=path.len();
    let ok=|e:usize,x:i64|x>=0&&(!self.g.real[e]||x<=self.nmax)&&x<(1<<self.bits);
    // choose new value of path[0].in, then node i chooses new value of path[i].out (= path[i+1].in); last out must equal first in
    for d0 in [-1i64,1]{ let e0=path[0].0; let x0=self.get(k,e0)+d0; if !ok(e0,x0){continue;}
      let mut stack:Vec<(usize,u128,f64,i64)>=vec![(0,self.set(k,e0,x0),1.0,x0)];
      while let Some((i,k2,amp,xin))=stack.pop(){ let (ein,eout,sp)=path[i]; let spv=self.get(k,sp);
        let choices:Vec<i64>= if i==m-1 { vec![x0-self.get(k,eout)] } else { vec![-1,1] };
        for d in choices{ if d!=-1&&d!=1{continue;} let xo=self.get(k,eout)+d; if !ok(eout,xo){continue;} if !kl_tri(xin,xo,spv){continue;}
          let f=kl_vf(self.get(k,ein),xin,self.get(k,eout),xo,spv); if f==0.0{continue;} let a2=amp*f;
          if i==m-1{ if a2.abs()>1e-14{ if let Ok(jx)=self.keys.binary_search(&k2){ out.push((jx,a2)); } } } else { stack.push((i+1,self.set(k2,eout,xo),a2,xo)); } } } } }
  pub fn diag(&self,k:u128,kappa:f64)->f64{ (0..self.g.ne).filter(|&e|self.g.real[e]).map(|e|{let x=self.get(k,e) as f64/2.0; kappa*x*(x+1.0)}).sum() }
  /// y = H x (multithreaded)
  pub fn apply(&self,kappa:f64,gamma:f64,x:&[f64],y:&mut [f64]){ let nt=8; let n=x.len(); let ch=(n+nt-1)/nt;
    thread::scope(|sc|{ for (t,yc) in y.chunks_mut(ch).enumerate(){ sc.spawn(move||{ let mut buf=vec![];
      for (o,yi) in yc.iter_mut().enumerate(){ let i=t*ch+o; let k=self.keys[i]; let mut acc=self.diag(k,kappa)*x[i];
        for p in 0..self.g.plaq.len(){ buf.clear(); self.wp(p,k,&mut buf); for &(j,a) in &buf{ acc-=gamma*a*x[j]; } } *yi=acc; } }); } }); }
}
fn kl_tri(a:i64,b:i64,c:i64)->bool{ (a+b+c)%2==0&&a+b>=c&&a+c>=b&&b+c>=a }
fn kl_vf(a:i64,a2:i64,b:i64,b2:i64,c:i64)->f64{ if !kl_tri(a2,b2,c){return 0.0;} let ph=(a+b2+c+1)/2; let s=if ph%2==0{1.0}else{-1.0};
  s*(((a2+1)*(b+1)) as f64).sqrt()*kl::sixj(a,b,c,b2,a2,1) }
/// memory-light Lanczos (no reorthogonalisation, Cullum-Willoughby ghost filter, second pass for Ritz vectors).
/// Returns lowest `k` distinct converged (theta, residual ||H x - theta x||).
pub fn lanczos(n:usize,apply:&dyn Fn(&[f64],&mut [f64]),m:usize,k:usize,seed:u64)->Vec<(f64,f64)>{ lanczos_full(n,apply,m,k,seed).into_iter().map(|t|(t.0,t.1)).collect() }
pub fn lanczos_full(n:usize,apply:&dyn Fn(&[f64],&mut [f64]),m:usize,k:usize,seed:u64)->Vec<(f64,f64,Vec<f64>)>{
  let mut st=seed; let mut rnd=||{st^=st<<13;st^=st>>7;st^=st<<17;(st%1000003) as f64/1000003.0-0.5};
  let v0:Vec<f64>=(0..n).map(|_|rnd()).collect(); let nv=v0.iter().map(|x|x*x).sum::<f64>().sqrt(); let v0:Vec<f64>=v0.iter().map(|x|x/nv).collect();
  let run=|coef:Option<&Vec<Vec<f64>>>,out:&mut Vec<Vec<f64>>|->(Vec<f64>,Vec<f64>){ let (mut al,mut be)=(vec![],vec![0.0]);
    let mut vp=vec![0.0;n]; let mut v=v0.clone(); let mut w=vec![0.0;n];
    for j in 0..m{ if let Some(c)=coef{ for (i,o) in out.iter_mut().enumerate(){ let cj=c[i][j]; for t in 0..n{o[t]+=cj*v[t];} } }
      apply(&v,&mut w); let b=be[j]; for t in 0..n{w[t]-=b*vp[t];} let a:f64=w.iter().zip(&v).map(|(x,y)|x*y).sum(); for t in 0..n{w[t]-=a*v[t];}
      let bn=w.iter().map(|x|x*x).sum::<f64>().sqrt(); al.push(a); be.push(bn); if bn<1e-300{break;}
      for t in 0..n{ vp[t]=v[t]; v[t]=w[t]/bn; } } (al,be) };
  let mut dummy=vec![]; let (al,be)=run(None,&mut dummy); let mm=al.len();
  let tri=|skip:usize|->Vec<Vec<f64>>{ let d=mm-skip; let mut t=vec![vec![0.0;d];d]; for i in 0..d{ t[i][i]=al[i+skip]; if i+1<d{ t[i][i+1]=be[i+skip+1]; t[i+1][i]=be[i+skip+1]; } } t };
  let (th,sv)=kl::eigh(tri(0)); let (th2,_)=kl::eigh(tri(1));
  let tol=1e-9*th.iter().map(|x|x.abs()).fold(1.0,f64::max);
  let mut good:Vec<usize>=vec![]; for i in 0..mm{ if good.iter().any(|&g|(th[g]-th[i]).abs()<tol){continue;} // keep one copy of multiples
    let mult=th.iter().filter(|&&x|(x-th[i]).abs()<tol).count(); let spurious= mult==1 && th2.iter().any(|&x|(x-th[i]).abs()<tol); if !spurious{good.push(i);} if good.len()==k{break;} }
  // Ritz vectors (second pass): coef[i][j] = s_j of eigvec good[i]
  let coef:Vec<Vec<f64>>=good.iter().map(|&g|sv[g].clone()).collect(); let mut xs=vec![vec![0.0;n];good.len()]; run(Some(&coef),&mut xs);
  good.iter().enumerate().map(|(i,&g)|{ let x=&xs[i]; let nx=x.iter().map(|t|t*t).sum::<f64>().sqrt(); let mut y=vec![0.0;n]; apply(x,&mut y);
    let r=y.iter().zip(x).map(|(a,b)|(a-th[g]*b).powi(2)).sum::<f64>().sqrt()/nx; (th[g],r,x.iter().map(|t|t/nx).collect()) }).collect() }
/// U(1) cube: face variables m_0..m_4 (m_5 = 0), n_e = m_f1 - m_f2; truncation |n_e| <= nmax. H = kappa sum n^2 - gamma sum_f (S_f + S_f^dag)/2
pub fn u1_cube(nmax:i64)->(Vec<[i64;5]>,Vec<(usize,usize)>){ let g=cube(); // face pairs per edge from the plaquette paths
  let mut fe:Vec<Vec<usize>>=vec![vec![];12]; for (f,p) in g.plaq.iter().enumerate(){ for &(e,_,_) in p{ fe[e].push(f); } }
  let pairs:Vec<(usize,usize)>=fe.iter().map(|v|(v[0],v[1])).collect(); let b=2*nmax; let mut st=vec![];
  let mf=|m:&[i64;5],f:usize|if f==5{0}else{m[f]};
  for c in 0..(2*b+1).pow(5){ let mut m=[0i64;5]; let mut t=c; for i in 0..5{ m[i]=(t%(2*b+1)) as i64-b; t/=2*b+1; }
    if pairs.iter().all(|&(f1,f2)|(mf(&m,f1)-mf(&m,f2)).abs()<=nmax){ st.push(m);} } st.sort(); (st,pairs) }
fn certify(name:&str,mu:&[(f64,f64)],kappa:f64,gamma:f64,wnorm:f64,np_e:f64,ne:f64,nmax:i64,cas:&dyn Fn(i64)->f64){
  let j=gamma*np_e*wnorm; let eps=|k:i64,d:f64|->f64{ (1..=k).map(|m|{let den=kappa*cas(m)-d; if den>0.0{(j/den).min(1.0)}else{1.0}}).product() };
  let er=|d:f64|->(f64,f64){ let (a,b)=(eps(nmax,d),eps(nmax+1,d)); (ne*b*b, gamma*wnorm*np_e*ne*a*b) };
  let (eta0,r0)=er(0.0); let (m0,res0)=mu[0]; let (m1,res1)=mu[1];
  if eta0>=1.0{ println!("  [{name}] no certificate (eta0^2={eta0:.2e})"); return; }
  let e0lo=m0-res0-r0/(1.0-eta0); let e0hi=m0+res0; let d1=m1+res1-e0lo; let (eta,r)=er(d1);
  if eta>=1.0{ println!("  [{name}] E0 in [{e0lo:.8},{e0hi:.8}]  E1: no certificate (eta^2={eta:.2e}, delta={d1:.3})"); return; }
  let e1lo=e0lo+((m1-res1-e0lo)*(1.0-eta)-r)/(1.0+eta); let e1hi=m1+res1;
  println!("  [{name}] E0 in [{e0lo:.8},{e0hi:.8}]  E1 in [{e1lo:.8},{e1hi:.8}]  GAP in [{:.6},{:.6}]  (eta^2={eta:.1e}, R={r:.1e})",e1lo-e0hi,e1hi-e0lo); }
/// dense Cholesky: true iff A is (numerically) positive definite; margin handled by caller
pub fn chol_ok(mut a:Vec<Vec<f64>>)->bool{ let n=a.len(); for j in 0..n{ let mut d=a[j][j]; for k in 0..j{ d-=a[j][k]*a[j][k]; } if !(d>0.0){return false;} let d=d.sqrt(); a[j][j]=d;
    for i in j+1..n{ let mut s=a[i][j]; for k in 0..j{ s-=a[i][k]*a[j][k]; } a[i][j]=s/d; } } true }
/// largest x (bisection) with A - x I positive definite, minus rounding margin
pub fn chol_lower(a:&Vec<Vec<f64>>,lo:f64,hi:f64)->f64{ let n=a.len(); let nrm=a.iter().map(|r|r.iter().map(|x|x.abs()).sum::<f64>()).fold(0.0,f64::max);
  let (mut l,mut h)=(lo,hi); for _ in 0..50{ let m=0.5*(l+h); let mut b=a.clone(); for i in 0..n{b[i][i]-=m;} if chol_ok(b){l=m;}else{h=m;} }
  l-4.0*(n as f64+1.0)*f64::EPSILON*nrm }
fn main(){ let a:Vec<String>=std::env::args().collect(); let gname=a.get(1).map(|s|s.as_str()).unwrap_or("cube"); let nmax:i64=a.get(2).and_then(|s|s.parse().ok()).unwrap_or(2);
  let g=if gname=="torus2"{torus2()}else if gname.starts_with("box"){ let d:Vec<usize>=gname[3..].split('x').map(|t|t.parse().unwrap()).collect(); boxg(d[0],d[1],d[2]) }else{cube()}; let np=g.plaq.len(); let t0=std::time::Instant::now();
  let s=Space::new(g,nmax); let n=s.keys.len(); println!("{gname} nmax={nmax}: edges={} (real {}) nodes={} plaquettes={np} dim={n} ({:.1}s)",s.g.ne,s.g.real.iter().filter(|&&r|r).count(),s.g.nodes.len(),t0.elapsed().as_secs_f64());
  if a.get(3).map(|s|s=="count").unwrap_or(false){return;}
  if a.get(3).map(|s|s=="spec2").unwrap_or(false){ // SU(2) on any graph: Lanczos + a-priori certificate (Satz 20b)
    let m:usize=a[4].parse().unwrap(); let mut cnt=vec![0usize;s.g.ne]; for pp in &s.g.plaq{ for t in pp{ if s.g.real[t.0]{cnt[t.0]+=1;} } }
    let npmax=*cnt.iter().max().unwrap() as f64; let ner=s.g.real.iter().filter(|&&r|r).count() as f64;
    let x=vec![1.0/(n as f64).sqrt();n]; let mut y=vec![0.0;n]; let t1=std::time::Instant::now(); s.apply(1.0,1.0,&x,&mut y); println!("one matvec: {:.1}s (N_p={npmax}, N_e={ner})",t1.elapsed().as_secs_f64());
    for g2 in a[5..].iter().map(|x|x.parse::<f64>().unwrap()){ let (kappa,gamma)=(g2/2.0,2.0/g2);
      let su=lanczos(n,&|x,y|s.apply(kappa,gamma,x,y),m,3,7);
      println!("g^2={g2}: E0={:.10}(r {:.1e}) E1={:.10}(r {:.1e}) E2={:.10} gap={:.6} gap/kappa={:.4}",su[0].0,su[0].1,su[1].0,su[1].1,su.get(2).map(|t|t.0).unwrap_or(f64::NAN),su[1].0-su[0].0,(su[1].0-su[0].0)/kappa);
      certify("SU(2)",&su,kappa,gamma,2.0,npmax,ner,nmax,&|m|(m*(m+2)) as f64/4.0); }
    return; }
  if a.get(3).map(|s|s=="fcert").unwrap_or(false){ // two-copy block certificate: Delta >= sum_B w_B omega_B - 2F, F = E0 - sum_B e_B (absolute)
    // blocks B = plaquettes, h_p = sum_{e in p} kappa C_e / n_p(e) - gamma W_p, embedded in the full gauge-invariant space (all Gauss sectors, boundary intertwiners kept)
    let mut cnt=vec![0usize;s.g.ne]; for pp in &s.g.plaq{ for t in pp{ if s.g.real[t.0]{cnt[t.0]+=1;} } }
    let dense=n<=1200;
    for g2 in a[4..].iter().map(|x|x.parse::<f64>().unwrap()){ let (kappa,gamma)=(g2/2.0,2.0/g2);
      let hp=|p:usize,x:&[f64],y:&mut [f64]|{ let mut b=vec![]; for i in 0..x.len(){ let k=s.keys[i];
        let mut acc=s.g.plaq[p].iter().filter(|t|s.g.real[t.0]).map(|t|{let j=s.get(k,t.0) as f64/2.0; kappa*j*(j+1.0)/cnt[t.0] as f64}).sum::<f64>()*x[i];
        b.clear(); s.wp(p,k,&mut b); for &(j,amp) in &b{ acc-=gamma*amp*x[j]; } y[i]=acc; } };
      let ev=lanczos(n,&|x,y|s.apply(kappa,gamma,x,y),200,2,7); let (e0,e1)=(ev[0].0,ev[1].0);
      let (mut se,mut so)=(0.0,0.0); let mut out=vec![];
      for p in 0..np{ let (l0,l1)= if dense { let mut h=vec![vec![0.0;n];n]; let mut y=vec![0.0;n]; let mut x=vec![0.0;n];
          for i in 0..n{ x.iter_mut().for_each(|v|*v=0.0); x[i]=1.0; hp(p,&x,&mut y); for j in 0..n{ h[j][i]=y[j]; } }
          let (w,_)=kl::eigh(h); (w[0],w[1]) } else { let l=lanczos(n,&|x,y|hp(p,x,y),150,2,7); (l[0].0,f64::NAN) };
        se+=l0; so+=l1-l0; out.push(format!("{:.3e}",l1-l0)); }
      let f=e0-se; println!("g^2={g2}: E0={e0:.10} gap={:.6} | sum e_B={se:.10} F=E0-sum e_B={f:.6e} F/N_p={:.3e} | sum omega_B={so:.3e} => cert sum omega - 2F = {:.4e} | omega_B: {}",e1-e0,f/np as f64,so-2.0*f,out[..out.len().min(4)].join(",")); }
    return; }
  if a.get(3).map(|s|s=="frust").unwrap_or(false){ // Anderson bound E0 >= sum_p lambda_min(h_p), h_p = (kappa/2) sum_{e in p} C_e - gamma W_p (cube: each edge in 2 faces)
    for g2 in a[4..].iter().map(|x|x.parse::<f64>().unwrap()){ let (kappa,gamma)=(g2/2.0,2.0/g2);
      let pe:Vec<usize>=s.g.plaq[0].iter().map(|t|t.0).collect();
      let hp=|x:&[f64],y:&mut [f64]|{ let mut b=vec![]; for i in 0..x.len(){ let k=s.keys[i]; let mut acc=pe.iter().map(|&e|{let j=s.get(k,e) as f64/2.0; 0.5*kappa*j*(j+1.0)}).sum::<f64>()*x[i];
        b.clear(); s.wp(0,k,&mut b); for &(j,amp) in &b{ acc-=gamma*amp*x[j]; } y[i]=acc; } };
      let lp=lanczos(n,&hp,150,1,7)[0].0; let e0=lanczos(n,&|x,y|s.apply(kappa,gamma,x,y),150,2,7);
      println!("g^2={g2}: E0={:.8} gap={:.6} | 6*lambda_min(h_p)={:.8} | frustration E0-6 lmin = {:.6} per plaquette {:.6} (ratio to gap {:.3})",e0[0].0,e0[1].0-e0[0].0,6.0*lp,e0[0].0-6.0*lp,(e0[0].0-6.0*lp)/6.0,(e0[0].0-6.0*lp)/6.0/(e0[1].0-e0[0].0)); }
    return; }
  if a.get(3).map(|s|s=="bn").unwrap_or(false){ // test of the proposed B_n (no N_e in the cross term) on M disjoint copies
    let g2:f64=a[4].parse().unwrap(); let ntr:i64=a[5].parse().unwrap(); let (kappa,gamma)=(g2/2.0,2.0/g2);
    let r=lanczos_full(n,&|x,y|s.apply(kappa,gamma,x,y),200,1,7); let (e0,res,psi)=(&r[0].0,r[0].1,&r[0].2);
    let rk=|k:i64|->f64{ (0..12).map(|e|psi.iter().zip(&s.keys).filter(|(_,&key)|s.get(key,e)>=k).map(|(c,_)|c*c).sum::<f64>().sqrt()).fold(0.0,f64::max) };
    let st=Space::new(cube(),ntr); let rt=lanczos(st.keys.len(),&|x,y|st.apply(kappa,gamma,x,y),200,1,7); let s1=rt[0].0-e0;
    let (t1,t2)=(rk(ntr),rk(ntr+1)); let npp=2.0; let ne1=12.0;
    println!("g^2={g2} ref nmax={nmax}: E0={e0:.12} (res {res:.1e}); truncation N={ntr}: mu0={:.12} (res {:.1e}); s1=mu0-E0={s1:.3e}; t_(n-1)=max_e||Q>={ntr} psi||={t1:.3e}, t_n={t2:.3e}",rt[0].0,rt[0].1);
    println!("  M copies: actual shift M*s1; proposed B(M)=4 gamma Np t t/(1-12M t^2); corrected B'(M)=2 gamma Np (12M) t t/(1-12M t^2)");
    for mexp in 0..12{ let m=10f64.powi(mexp); let den=1.0-ne1*m*t2*t2; if den<=0.0{ println!("  M=1e{mexp}: N_e t_n^2 >= 1, bound void"); break; }
      let bp=4.0*gamma*npp*t1*t2/den; let bc=2.0*gamma*npp*ne1*m*t1*t2/den; println!("  M=1e{mexp}: M*s1={:.3e}  proposed B={bp:.3e} {}  corrected B'={bc:.3e} {}",m*s1, if m*s1>bp{"VIOLATED"}else{"ok"}, if m*s1>bc{"VIOLATED"}else{"ok"}); }
    return; }
  if a.get(3).map(|s|s=="twocopy").unwrap_or(false){ let g2:f64=a.get(4).and_then(|s|s.parse().ok()).unwrap_or(8.0); let (kappa,gamma)=(g2/2.0,2.0/g2);
    // dense H
    let mut h=vec![vec![0.0;n];n]; let mut b=vec![]; for i in 0..n{ h[i][i]=s.diag(s.keys[i],kappa); for p in 0..np{ b.clear(); s.wp(p,s.keys[i],&mut b); for &(j,amp) in &b{ h[j][i]-=gamma*amp; } } }
    let (ev,vec)=kl::eigh(h.clone()); println!("dense eigh: E0={:.12} E1={:.12} E0+E1={:.12} gap={:.12}",ev[0],ev[1],ev[0]+ev[1],ev[1]-ev[0]);
    // two-copy: dense K on wedge^2 in basis (|ij>-|ji>)/sqrt2, i<j:  K_{(ij),(kl)} = H_ik d_jl + d_ik H_jl - H_il d_jk - d_il H_jk
    if n<=200 { let pairs:Vec<(usize,usize)>=(0..n).flat_map(|i|(i+1..n).map(move|j|(i,j))).collect(); let m=pairs.len();
      let dl=|a:usize,b:usize|if a==b{1.0}else{0.0}; let mut kw=vec![vec![0.0;m];m];
      for (x,&(i,j)) in pairs.iter().enumerate(){ for (y,&(k,l)) in pairs.iter().enumerate(){ kw[x][y]=h[i][k]*dl(j,l)+dl(i,k)*h[j][l]-h[i][l]*dl(j,k)-dl(i,l)*h[j][k]; } }
      let (tk,_)=kl::eigh(kw); println!("two-copy dense K on wedge^2 (dim {m}): lambda_min = {:.12} vs E0+E1 = {:.12} diff {:.2e}; next {:.6} vs E0+E2 {:.6}",tk[0],ev[0]+ev[1],tk[0]-ev[0]-ev[1],tk[1],ev[0]+ev[2]); }
    // single-copy certificate without the exact vacuum: v = approximate ground vector (perturbed), u = <v,Hv>, l' = lambda_min(H + sigma v v^T) via Cholesky
    let mut v=vec[0].clone(); for i in 0..n{ v[i]+=1e-3*((i*7919%13) as f64-6.0)/6.0; } let nvv=v.iter().map(|x|x*x).sum::<f64>().sqrt(); for x in v.iter_mut(){*x/=nvv;}
    let hv:Vec<f64>=(0..n).map(|i|(0..n).map(|j|h[i][j]*v[j]).sum()).collect(); let u:f64=v.iter().zip(&hv).map(|(a,b)|a*b).sum();
    let sigma=4.0*(ev[1]-ev[0]).abs()+10.0; let mut hs=h.clone(); for i in 0..n{ for j in 0..n{ hs[i][j]+=sigma*v[i]*v[j]; } }
    let lp=chol_lower(&hs,ev[0]-10.0,ev[1]+10.0); let e0lo=chol_lower(&h,ev[0]-10.0,ev[1]+10.0);
    println!("certificate (no exact vacuum): u=<v,Hv>={u:.12} >= E0^(n); E1^(n) >= l'={lp:.12}; E0^(n) >= {e0lo:.12}; GAP^(n) >= l'-u = {:.10} (true {:.10})",lp-u,ev[1]-ev[0]);
    println!("two-copy form: l = l'+E0lo = {:.12} <= E0+E1; l - 2u = {:.10}",lp+e0lo,lp+e0lo-2.0*u);
    return; }
  if a.get(3).map(|s|s=="spec").unwrap_or(false){ let m:usize=a.get(4).and_then(|s|s.parse().ok()).unwrap_or(150);
    let (st,pairs)=u1_cube(nmax); let idx:std::collections::HashMap<[i64;5],usize>=st.iter().cloned().enumerate().map(|(i,x)|(x,i)).collect();
    for g2 in a[5..].iter().map(|s|s.parse::<f64>().unwrap()){ let (kappa,gs,gu)=(g2/2.0,2.0/g2,1.0/g2);
      let su=lanczos(n,&|x,y|s.apply(kappa,gs,x,y),m,2,7);
      let mf=|m:&[i64;5],f:usize|if f==5{0}else{m[f]};
      let applyu=|x:&[f64],y:&mut [f64]|{ for (i,mm) in st.iter().enumerate(){ let mut acc=kappa*pairs.iter().map(|&(f1,f2)|{let d=(mf(mm,f1)-mf(mm,f2)) as f64; d*d}).sum::<f64>()*x[i];
          for f in 0..6{ for sg in [-1i64,1]{ let mut t=*mm; if f<5{t[f]+=sg;}else{ for q in 0..5{t[q]-=sg;} } if let Some(&j)=idx.get(&t){ acc-=gu*0.5*x[j]; } } } y[i]=acc; } };
      let uu=lanczos(st.len(),&applyu,m,2,7);
      println!("g^2={g2}: SU(2) dim={n} E0={:.10}(r {:.1e}) E1={:.10}(r {:.1e}) gap={:.6} | U(1) dim={} E0={:.10}(r {:.1e}) E1={:.10}(r {:.1e}) gap={:.6} | gap ratio SU2/U1={:.4}",
        su[0].0,su[0].1,su[1].0,su[1].1,su[1].0-su[0].0,st.len(),uu[0].0,uu[0].1,uu[1].0,uu[1].1,uu[1].0-uu[0].0,(su[1].0-su[0].0)/(uu[1].0-uu[0].0));
      certify("SU(2)",&su,kappa,gs,2.0,2.0,12.0,nmax,&|m|(m*(m+2)) as f64/4.0);
      certify("U(1)",&uu,kappa,gu,1.0,2.0,12.0,nmax,&|m|(m*m) as f64); }
    return; }
  // validation: Hermiticity of each W_p, commutators on low states, vacuum Haar moments
  let vac=s.keys.binary_search(&0u128).unwrap(); let mut herm=0.0f64; let mut buf=vec![]; let mut buf2=vec![];
  let lim=n.min(4000);
  for p in 0..np{ for i in 0..lim{ buf.clear(); s.wp(p,s.keys[i],&mut buf); for &(j,amp) in &buf{ buf2.clear(); s.wp(p,s.keys[j],&mut buf2); let back=buf2.iter().filter(|t|t.0==i).map(|t|t.1).sum::<f64>(); herm=herm.max((back-amp).abs()); } } }
  // moments via sparse vectors
  let apply_w=|p:usize,v:&std::collections::HashMap<usize,f64>|->std::collections::HashMap<usize,f64>{ let mut o=std::collections::HashMap::new(); let mut b=vec![];
    for (&i,&c) in v{ b.clear(); s.wp(p,s.keys[i],&mut b); for &(j,amp) in &b{ *o.entry(j).or_insert(0.0)+=c*amp; } } o };
  let mom=|seq:&[usize]|->f64{ let mut v=std::collections::HashMap::new(); v.insert(vac,1.0); for &p in seq{ v=apply_w(p,&v);} *v.get(&vac).unwrap_or(&0.0) };
  println!("max|W_p - W_p^T| (first {lim} states) = {herm:.2e}");
  println!("<W0^2>={:.6} (1)  <W0^4>={:.6} (2)  <W0^2 W1^2>={:.6} (1)  <W0 W1 W0 W1>={:.6}  <W0W1W1W0>={:.6}",mom(&[0,0]),mom(&[0,0,0,0]),mom(&[0,0,1,1]),mom(&[0,1,0,1]),mom(&[0,1,1,0]));
  { let mut cnt=vec![0usize;s.g.ne]; for pp in &s.g.plaq{ for t in pp{ if s.g.real[t.0]{cnt[t.0]+=1;} } }
    let outer:Vec<usize>=(0..np).filter(|&p|s.g.plaq[p].iter().any(|t|s.g.real[t.0]&&cnt[t.0]==2)).collect(); let f=outer.len() as i32;
    println!("closed-surface test over {f} outer faces: <prod W_f> = {:.8}  expected 2^2*2^-F = {:.8}",mom(&outer),4.0*2f64.powi(-f)); }
  let all:Vec<usize>=(0..np).collect(); println!("<prod_p W_p> = {:.6}   <W2 W3 W0 W1 ...> reorder = {:.6}",mom(&all),mom(&all.iter().rev().cloned().collect::<Vec<_>>()));
}
