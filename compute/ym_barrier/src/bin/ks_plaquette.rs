//! Single-plaquette Kogut-Susskind for general compact G on class functions: H = kappa C(lambda) - gamma Re chi_F(U).
//! Re chi_F acts by the fusion matrix (Racah-Speiser/Brauer-Klimyk, exact integer multiplicities). Tests the generalised truncation bound
//! ||Q_{d>=n}P|| <= J/(kappa Cmin(n) - delta) ||Q_{d>=n-1}P||, d = depth in the fusion graph, Cmin(n) = min{C(l): d(l)>=n}, J = dim F.
use std::collections::{HashMap,VecDeque};
#[path="ks_ladder.rs"] #[allow(dead_code)] mod kl;
struct G{ name:&'static str, cartan:[[i64;2];2], wf:Vec<[i64;2]>, metric:[[f64;2];2], dimf:f64, selfconj:bool, u1:bool }
impl G{
  fn cas(&self,l:[i64;2])->f64{ if self.u1{return (l[0]*l[0]) as f64;} let v=[l[0] as f64+2.0,l[1] as f64+2.0]; let w=[l[0] as f64,l[1] as f64];
    let ip=|x:[f64;2],y:[f64;2]|x[0]*y[0]*self.metric[0][0]+(x[0]*y[1]+x[1]*y[0])*self.metric[0][1]+x[1]*y[1]*self.metric[1][1]; ip(w,v) } // <l,l+2rho>, rho=(1,1)
  /// Racah-Speiser: l (x) F = sum_mu sign * dominant(l+mu)
  fn fuse(&self,l:[i64;2],conj:bool)->Vec<([i64;2],i64)>{ if self.u1{ let s=if conj{-1}else{1}; return vec![([l[0]+s,0],1)]; }
    let mut out:HashMap<[i64;2],i64>=HashMap::new();
    for mu in &self.wf{ let mu=if conj{ self.conjw(*mu) } else {*mu}; let mut v=[l[0]+mu[0]+1,l[1]+mu[1]+1]; let mut sign=1; let mut ok=true;
      for _ in 0..50{ if v[0]==0||v[1]==0{ok=false;break;} if v[0]>0&&v[1]>0{break;}
        let i=if v[0]<0{0}else{1}; let c=v[i]; v=[v[0]-c*self.cartan[i][0], v[1]-c*self.cartan[i][1]]; sign=-sign; }
      if ok{ *out.entry([v[0]-1,v[1]-1]).or_insert(0)+=sign; } }
    out.into_iter().filter(|(_,m)|*m!=0).collect() }
  fn conjw(&self,mu:[i64;2])->[i64;2]{ if self.selfconj{mu}else{[mu[1],mu[0]]} } // SU(3): 3bar weights = swap labels
}
fn weyl_dim(g:&G,l:[i64;2])->f64{ let (a,b)=(l[0] as f64,l[1] as f64); match g.name{ "SU(2)"=>a+1.0, "SU(3)"=>(a+1.0)*(b+1.0)*(a+b+2.0)/2.0,
  "G2"=>(a+1.0)*(b+1.0)*(a+b+2.0)*(a+2.0*b+3.0)*(a+3.0*b+4.0)*(2.0*a+3.0*b+5.0)/120.0, _=>1.0 } }
fn run(g:&G,cmax:f64,kappa:f64,gamma:f64,delta:f64){
  // enumerate irreps by BFS in fusion graph up to Casimir cmax
  let mut d:HashMap<[i64;2],i64>=HashMap::new(); let mut q=VecDeque::new(); d.insert([0,0],0); q.push_back([0,0]); let mut dimerr=0.0f64;
  while let Some(l)=q.pop_front(){ let dd=d[&l]; for conj in [false,true]{ let f=g.fuse(l,conj);
      if !g.u1{ let s:f64=f.iter().map(|(m,c)|*c as f64*weyl_dim(g,*m)).sum(); dimerr=dimerr.max((s-g.dimf*weyl_dim(g,l)).abs()); }
      for (m,c) in f{ assert!(c>0,"negative multiplicity"); if g.cas(m)>cmax{continue;} if !d.contains_key(&m){d.insert(m,dd+1);q.push_back(m);} } } }
  let mut irr:Vec<[i64;2]>=d.keys().cloned().collect(); irr.sort_by(|a,b|g.cas(*a).partial_cmp(&g.cas(*b)).unwrap());
  let idx:HashMap<[i64;2],usize>=irr.iter().enumerate().map(|(i,l)|(*l,i)).collect(); let n=irr.len();
  let mut h=vec![vec![0.0;n];n];
  for (i,l) in irr.iter().enumerate(){ h[i][i]=kappa*g.cas(*l);
    for conj in [false,true]{ if g.selfconj&&conj{continue;} let w=if g.selfconj{1.0}else{0.5};
      for (m,c) in g.fuse(*l,conj){ if let Some(&j)=idx.get(&m){ h[j][i]-=gamma*w*c as f64; } } } }
  let asym=(0..n).flat_map(|i|(0..n).map(move|j|(i,j))).map(|(i,j)|(h[i][j]-h[j][i]).abs()).fold(0.0,f64::max);
  let (ev,vecs)=kl::eigh(h); let e0=ev[0]; let k=ev.iter().filter(|&&e|e<=e0+delta).count(); let pv=&vecs[..k];
  println!("[{} single plaquette] irreps={n} (C<={cmax}) Weyl-dim fusion check maxdev={dimerr:.1e} |H-H^T|={asym:.1e} E0={e0:.8} E1-E0={:.6} dimP={k} J={}",g.name,ev[1]-e0,gamma*g.dimf);
  let dmax=*d.values().max().unwrap(); let mut prev=1.0;
  for nn in 1..=dmax{ let cmin=irr.iter().filter(|l|d[*l]>=nn).map(|l|g.cas(*l)).fold(f64::INFINITY,f64::min);
    let mut m=vec![vec![0.0;k];k]; for a in 0..k{for b in 0..k{ m[a][b]=(0..n).filter(|&i|d[&irr[i]]>=nn).map(|i|pv[a][i]*pv[b][i]).sum(); }}
    let x=kl::eigh(m).0[k-1].max(0.0).sqrt(); let den=kappa*cmin-delta; let b=if den>0.0{gamma*g.dimf/den}else{f64::INFINITY}; let r=x/prev;
    if nn<=8 || r>b { println!("  d>={nn:2} Cmin={cmin:7.3} ||QP||={x:.3e} ratio={r:.3e} bound={b:.3e} {}", if r>b*(1.0+1e-9){"VIOLATION"}else{"ok"}); }
    prev=x; if x<1e-13{break;} } } // below 1e-13 the ratio is roundoff
fn main(){ let a:Vec<String>=std::env::args().collect(); let f=|i:usize,d:f64|a.get(i).and_then(|s|s.parse().ok()).unwrap_or(d);
  let (kappa,gamma,delta)=(f(1,1.0),f(2,1.0),f(3,0.0));
  let gs=[ G{name:"U(1)",cartan:[[2,0],[0,2]],wf:vec![],metric:[[0.0;2];2],dimf:2.0,selfconj:false,u1:true},
    G{name:"SU(2)",cartan:[[2,0],[0,2]],wf:vec![[1,0],[-1,0]],metric:[[0.25,0.0],[0.0,0.0]],dimf:2.0,selfconj:true,u1:false},
    G{name:"SU(3)",cartan:[[2,-1],[-1,2]],wf:vec![[1,0],[-1,1],[0,-1]],metric:[[2.0/9.0*1.5,1.0/9.0*1.5],[1.0/9.0*1.5,2.0/9.0*1.5]],dimf:3.0,selfconj:false,u1:false},
    G{name:"G2",cartan:[[2,-1],[-3,2]],wf:vec![[1,0],[-1,1],[2,-1],[0,0],[-2,1],[1,-1],[-1,0]],metric:[[2.0,3.0],[3.0,6.0]],dimf:7.0,selfconj:true,u1:false} ];
  for g in &gs{ let cm=if g.name=="G2"{600.0}else if g.name=="U(1)"{900.0}else{60.0}; run(g,cm,kappa,gamma,delta); } }
