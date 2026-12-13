//! Kogut-Susskind SU(2) on a ladder of P plaquettes, exact gauge-invariant spin-network basis (3-valent vertices: unique
//! intertwiner). H = kappa sum_e C_e - gamma sum_p W_p,  C_e = j(j+1),  W_p = tr U_p (fundamental).
//! W_p matrix element = product over its 4 corner vertices of f = (-1)^{a+b'+c+1/2} sqrt((2a'+1)(2b+1)) {a b c; b' a' 1/2}
//! (a incoming, b outgoing along the plaquette orientation, c spectator). Spins stored doubled (n = 2j), truncation n <= nmax.
use std::collections::HashMap;
fn lf(n:i64)->f64{ (1..=n).map(|k|(k as f64).ln()).sum() }
/// 6j symbol {a b c; d e f} with doubled arguments (Racah formula, log-factorials)
pub fn sixj(a:i64,b:i64,c:i64,d:i64,e:i64,f:i64)->f64{
  let tri=|x:i64,y:i64,z:i64|->Option<f64>{ if (x+y+z)%2!=0||x+y<z||x+z<y||y+z<x {None} else {Some(0.5*(lf((x+y-z)/2)+lf((x-y+z)/2)+lf((-x+y+z)/2)-lf((x+y+z)/2+1)))} };
  let (t1,t2,t3,t4)=match (tri(a,b,c),tri(a,e,f),tri(d,b,f),tri(d,e,c)){(Some(p),Some(q),Some(r),Some(s))=>(p,q,r,s),_=>return 0.0};
  let s1=(a+b+c)/2; let s2=(a+e+f)/2; let s3=(d+b+f)/2; let s4=(d+e+c)/2; let p1=(a+b+d+e)/2; let p2=(b+c+e+f)/2; let p3=(c+a+f+d)/2;
  let tmin=s1.max(s2).max(s3).max(s4); let tmax=p1.min(p2).min(p3); let mut sum=0.0;
  for t in tmin..=tmax{ let l=lf(t+1)-lf(t-s1)-lf(t-s2)-lf(t-s3)-lf(t-s4)-lf(p1-t)-lf(p2-t)-lf(p3-t)+t1+t2+t3+t4; sum+= if t%2==0{l.exp()}else{-l.exp()}; }
  sum }
fn tri_ok(x:i64,y:i64,z:i64)->bool{ (x+y+z)%2==0 && x+y>=z && x+z>=y && y+z>=x }
/// vertex factor, doubled spins: a->a2 (incoming), b->b2 (outgoing), spectator c
fn vf(a:i64,a2:i64,b:i64,b2:i64,c:i64)->f64{ if !tri_ok(a2,b2,c){return 0.0;} let ph=(a+b2+c+1)/2; let s=if ph%2==0{1.0}else{-1.0};
  s*(((a2+1)*(b+1)) as f64).sqrt()*sixj(a,b,c,b2,a2,1) }
pub struct Ladder{ pub p:usize, pub nmax:i64, pub states:Vec<Vec<i64>>, pub index:HashMap<Vec<i64>,usize> }
// link layout: t_1..t_P (0..P), b_1..b_P (P..2P), r_0..r_P (2P..3P+1)
impl Ladder{
  pub fn t(&self,p:usize)->usize{p-1} pub fn b(&self,p:usize)->usize{self.p+p-1} pub fn r(&self,i:usize)->usize{2*self.p+i}
  pub fn new(p:usize,nmax:i64)->Ladder{ let nl=3*p+1; let mut st=vec![]; let mut cur=vec![0i64;nl];
    let mut l=Ladder{p,nmax,states:vec![],index:HashMap::new()};
    fn rec(l:&Ladder,k:usize,cur:&mut Vec<i64>,out:&mut Vec<Vec<i64>>){ if k==cur.len(){ if l.valid(cur){out.push(cur.clone());} return; }
      for n in 0..=l.nmax{ cur[k]=n; rec(l,k+1,cur,out);} }
    rec(&l,0,&mut cur,&mut st); for (i,s) in st.iter().enumerate(){ l.index.insert(s.clone(),i);} l.states=st; l }
  pub fn valid(&self,s:&[i64])->bool{ let p=self.p;
    if s[self.t(1)]!=s[self.r(0)]||s[self.b(1)]!=s[self.r(0)]||s[self.t(p)]!=s[self.r(p)]||s[self.b(p)]!=s[self.r(p)]{return false;}
    for i in 1..p{ if !tri_ok(s[self.t(i)],s[self.t(i+1)],s[self.r(i)])||!tri_ok(s[self.b(i)],s[self.b(i+1)],s[self.r(i)]){return false;} } true }
  /// W_p applied to basis state: list of (target index, amplitude)
  pub fn wp(&self,p:usize,s:&[i64])->Vec<(usize,f64)>{ let (t,b,rl,rr)=(self.t(p),self.b(p),self.r(p-1),self.r(p)); let mut out=vec![];
    let sp=|lk:Option<usize>,s:&[i64]|lk.map(|x|s[x]).unwrap_or(0);
    let (ct_r,cb_r)=(if p<self.p{Some(self.t(p+1))}else{None}, if p<self.p{Some(self.b(p+1))}else{None});
    let (ct_l,cb_l)=(if p>1{Some(self.t(p-1))}else{None}, if p>1{Some(self.b(p-1))}else{None});
    for dt in [-1i64,1]{for db in [-1i64,1]{for dl in [-1i64,1]{for dr in [-1i64,1]{
      let mut s2=s.to_vec(); s2[t]+=dt; s2[b]+=db; s2[rl]+=dl; s2[rr]+=dr;
      if [s2[t],s2[b],s2[rl],s2[rr]].iter().any(|&x|x<0||x>self.nmax){continue;}
      let Some(&j)=self.index.get(&s2) else {continue};
      // corners: TR (in t, out rr, spect t_{p+1}), BR (in rr, out b, spect b_{p+1}), BL (in b, out rl, spect b_{p-1}), TL (in rl, out t, spect t_{p-1})
      let amp=vf(s[t],s2[t],s[rr],s2[rr],sp(ct_r,s))*vf(s[rr],s2[rr],s[b],s2[b],sp(cb_r,s))*vf(s[b],s2[b],s[rl],s2[rl],sp(cb_l,s))*vf(s[rl],s2[rl],s[t],s2[t],sp(ct_l,s));
      if amp.abs()>1e-15{out.push((j,amp));} }}}}
    out }
  pub fn dense(&self,kappa:f64,gamma:f64)->Vec<Vec<f64>>{ let n=self.states.len(); let mut h=vec![vec![0.0;n];n];
    for (i,s) in self.states.iter().enumerate(){ h[i][i]=kappa*s.iter().map(|&x|(x as f64/2.0)*(x as f64/2.0+1.0)).sum::<f64>();
      for p in 1..=self.p{ for (j,a) in self.wp(p,s){ h[j][i]-=gamma*a; } } } h }
}
/// symmetric eigen-decomposition (cyclic Jacobi), returns (eigenvalues ascending, eigenvectors as columns)
pub fn eigh_jacobi(mut a:Vec<Vec<f64>>)->(Vec<f64>,Vec<Vec<f64>>){ let n=a.len(); let mut v=vec![vec![0.0;n];n]; for i in 0..n{v[i][i]=1.0;}
  for _ in 0..100{ let mut off=0.0; for i in 0..n{for j in 0..n{if i!=j{off+=a[i][j]*a[i][j];}}} if off<1e-26{break;}
    for p in 0..n{for q in p+1..n{ if a[p][q].abs()<1e-300{continue;} let th=(a[q][q]-a[p][p])/(2.0*a[p][q]);
      let t=if th==0.0{1.0}else{th.signum()/(th.abs()+(th*th+1.0).sqrt())}; let c=1.0/(t*t+1.0).sqrt(); let s=t*c;
      for k in 0..n{let (x,y)=(a[k][p],a[k][q]);a[k][p]=c*x-s*y;a[k][q]=s*x+c*y;} for k in 0..n{let (x,y)=(a[p][k],a[q][k]);a[p][k]=c*x-s*y;a[q][k]=s*x+c*y;}
      for k in 0..n{let (x,y)=(v[k][p],v[k][q]);v[k][p]=c*x-s*y;v[k][q]=s*x+c*y;} }}}
  let mut idx:Vec<usize>=(0..n).collect(); idx.sort_by(|&x,&y|a[x][x].partial_cmp(&a[y][y]).unwrap());
  (idx.iter().map(|&i|a[i][i]).collect(), idx.iter().map(|&i|(0..n).map(|k|v[k][i]).collect()).collect()) }
/// spectral projector data: returns (E0, columns of eigvecs with E <= E0+delta)
fn low(h:&Vec<Vec<f64>>,delta:f64)->(f64,Vec<Vec<f64>>,Vec<f64>){ let (ev,vecs)=eigh(h.clone()); let e0=ev[0];
  let k=ev.iter().filter(|&&e|e<=e0+delta).count(); (e0,vecs[..k].to_vec(),ev) }
/// ||Q P|| for diagonal mask q over basis: sqrt(max eig of P^T Q P)
fn qp(pv:&[Vec<f64>],q:&[bool])->f64{ let k=pv.len(); let mut m=vec![vec![0.0;k];k];
  for a in 0..k{for b in 0..k{ m[a][b]=(0..q.len()).filter(|&i|q[i]).map(|i|pv[a][i]*pv[b][i]).sum(); }}
  let (e,_)=eigh(m); e[k-1].max(0.0).sqrt() }
/// generic check: basis flux on edge (|n| for U(1), 2j for SU(2)), casimir c(n), H; reports ratios vs bounds; also E'(n)
fn check(name:&str,flux:&[i64],cas:&dyn Fn(i64)->f64,h:&Vec<Vec<f64>>,hprime:&Vec<Vec<f64>>,kappa:f64,jj:f64,delta:f64){
  let (e0,pv,ev)=low(h,delta); let nmax=*flux.iter().max().unwrap();
  println!("[{name}] dim={} E0={e0:.10} dim P_delta={} (E1-E0={:.6}) J={jj}",flux.len(),pv.len(),ev[1]-e0);
  // local ground state comparison: E'(n) = inf A' on sector flux=n
  let mut ep=vec![]; for n in 0..=nmax{ let idx:Vec<usize>=(0..flux.len()).filter(|&i|flux[i]==n).collect(); if idx.is_empty(){ep.push(f64::NAN);continue;}
    let sub:Vec<Vec<f64>>=idx.iter().map(|&i|idx.iter().map(|&j|hprime[i][j]).collect()).collect(); ep.push(eigh(sub).0[0]); }
  let mut prev=1.0f64; let mut prod=1.0f64;
  for n in 1..=nmax{ let q:Vec<bool>=flux.iter().map(|&f|f>=n).collect(); let x=qp(&pv,&q); let r=x/prev;
    let d1=kappa*cas(n)-delta; let d2=kappa*cas(n)-jj-delta; let b1=if d1>0.0{jj/d1}else{f64::INFINITY}; let b2=if d2>0.0{jj/d2}else{f64::INFINITY};
    prod*= b1.min(1.0);
    println!("  n={n:2} ||Q>=n P||={x:.3e} ratio={r:.3e} | J/(kc-d)={b1:.3e} J/(kc-J-d)={b2:.3e} | prod-bound={prod:.3e} | E'(n)-E0={:.6} E'(n)-E'(0)={:.6} {}",
      ep[n as usize]-e0, ep[n as usize]-ep[0], if r>b1*(1.0+1e-9){"VIOLATION"}else{"ok"});
    prev=x; if x<1e-13{break;} }
}
fn u1(p:usize,m:i64,kappa:f64,gamma:f64,delta:f64,edge:usize){
  // plaquette variables m_p in [-m,m]; links: b_p=m_p, t_p=-m_p, r_i=m_{i+1}-m_i; edge index: 0..P rails b, P..2P+1 rungs r_0..r_P
  let mut st=vec![vec![]]; for _ in 0..p{ st=st.into_iter().flat_map(|s:Vec<i64>|(-m..=m).map(move |x|{let mut t=s.clone();t.push(x);t})).collect(); }
  let idx:HashMap<Vec<i64>,usize>=st.iter().cloned().enumerate().map(|(i,s)|(s,i)).collect();
  let links=|s:&[i64]|->Vec<i64>{ let mm=|i:i64|->i64{ if i<1||i>p as i64{0}else{s[(i-1) as usize]} }; let mut l:Vec<i64>=(1..=p as i64).map(|i|mm(i)).collect();
    for i in 0..=p as i64{ l.push(mm(i+1)-mm(i)); } l };
  let n=st.len(); let mut h=vec![vec![0.0;n];n]; let mut hp=vec![vec![0.0;n];n];
  // plaquettes containing edge
  let inp=|q:usize|->bool{ if edge<p{q==edge+1}else{let r=edge-p; q==r||q==r+1} };
  let np=(1..=p).filter(|&q|inp(q)).count();
  for (i,s) in st.iter().enumerate(){ let l=links(s); let c:f64=l.iter().map(|&x|(x*x) as f64).sum::<f64>()+l[..p].iter().map(|&x|(x*x) as f64).sum::<f64>(); // b_p and t_p both carry m_p
    // each rail plaquette var appears in b_p and t_p (two links, same |flux|): sum over all 2P+P+1 links
    h[i][i]=kappa*c; hp[i][i]=kappa*(c-(l[edge]*l[edge]) as f64*if edge<p{1.0}else{1.0});
    for q in 0..p{ for d in [-1i64,1]{ let mut t=s.clone(); t[q]+=d; if let Some(&j)=idx.get(&t){ h[j][i]-=gamma; if !inp(q+1){hp[j][i]-=gamma;} } } } }
  let flux:Vec<i64>=st.iter().map(|s|links(s)[edge].abs()).collect();
  check(&format!("U(1) P={p} M={m} k={kappa} g={gamma} edge={edge}"),&flux,&|n|(n*n) as f64,&h,&hp,kappa,2.0*gamma*np as f64,delta);
}
fn su2(p:usize,nmax:i64,kappa:f64,gamma:f64,delta:f64,edge:usize){
  let l=Ladder::new(p,nmax); let n=l.states.len(); let h=l.dense(kappa,gamma);
  // A' = H minus C_e minus plaquettes containing edge (edge: 0..P top rails t, P..2P bottom b, 2P.. rungs)
  let inp=|q:usize|->bool{ if edge<2*p{ q==edge%p+1 } else { let r=edge-2*p; q==r||q==r+1 } };
  let np=(1..=p).filter(|&q|inp(q)).count();
  let mut hp=vec![vec![0.0;n];n];
  for (i,s) in l.states.iter().enumerate(){ let x=s[edge] as f64/2.0; hp[i][i]=h[i][i]-kappa*x*(x+1.0);
    for q in 1..=p{ if inp(q){continue;} for (j,a) in l.wp(q,s){ hp[j][i]-=gamma*a; } } }
  let flux:Vec<i64>=l.states.iter().map(|s|s[edge]).collect();
  check(&format!("SU(2) P={p} nmax={nmax} k={kappa} g={gamma} edge={edge}"),&flux,&|m|(m*(m+2)) as f64/4.0,&h,&hp,kappa,2.0*gamma*np as f64,delta);
}
/// Householder tridiagonalisation + implicit QL (port of EISPACK tred2/tql2 as in JAMA). Returns (ascending eigenvalues, eigenvectors).
pub fn eigh(a:Vec<Vec<f64>>)->(Vec<f64>,Vec<Vec<f64>>){ let n=a.len(); let mut v=a; let mut d=vec![0.0;n]; let mut e=vec![0.0;n];
  for j in 0..n{d[j]=v[n-1][j];}
  for i in (1..n).rev(){ let mut scale=0.0; let mut h=0.0; for k in 0..i{scale+=d[k].abs();}
    if scale==0.0{ e[i]=d[i-1]; for j in 0..i{d[j]=v[i-1][j]; v[i][j]=0.0; v[j][i]=0.0;} }
    else{ for k in 0..i{d[k]/=scale; h+=d[k]*d[k];} let mut f=d[i-1]; let mut g=h.sqrt(); if f>0.0{g=-g;}
      e[i]=scale*g; h-=f*g; d[i-1]=f-g; for j in 0..i{e[j]=0.0;}
      for j in 0..i{ f=d[j]; v[j][i]=f; g=e[j]+v[j][j]*f; for k in j+1..i{ g+=v[k][j]*d[k]; e[k]+=v[k][j]*f; } e[j]=g; }
      f=0.0; for j in 0..i{ e[j]/=h; f+=e[j]*d[j]; } let hh=f/(h+h); for j in 0..i{e[j]-=hh*d[j];}
      for j in 0..i{ f=d[j]; g=e[j]; for k in j..i{ v[k][j]-=f*e[k]+g*d[k]; } d[j]=v[i-1][j]; v[i][j]=0.0; } }
    d[i]=h; }
  for i in 0..n-1{ v[n-1][i]=v[i][i]; v[i][i]=1.0; let h=d[i+1];
    if h!=0.0{ for k in 0..=i{d[k]=v[k][i+1]/h;} for j in 0..=i{ let mut g=0.0; for k in 0..=i{g+=v[k][i+1]*v[k][j];} for k in 0..=i{v[k][j]-=g*d[k];} } }
    for k in 0..=i{v[k][i+1]=0.0;} }
  for j in 0..n{ d[j]=v[n-1][j]; v[n-1][j]=0.0; } v[n-1][n-1]=1.0; e[0]=0.0;
  for i in 1..n{e[i-1]=e[i];} e[n-1]=0.0; let mut f=0.0; let mut tst1=0.0f64; let eps=f64::EPSILON;
  for l in 0..n{ tst1=tst1.max(d[l].abs()+e[l].abs()); let mut m=l; while m<n-1{ if e[m].abs()<=eps*tst1{break;} m+=1; }
    if m>l{ loop{ let mut g=d[l]; let mut p=(d[l+1]-g)/(2.0*e[l]); let mut r=p.hypot(1.0); if p<0.0{r=-r;}
      d[l]=e[l]/(p+r); d[l+1]=e[l]*(p+r); let dl1=d[l+1]; let mut h=g-d[l]; for i in l+2..n{d[i]-=h;} f+=h;
      p=d[m]; let (mut c,mut c2,mut c3)=(1.0,1.0,1.0); let el1=e[l+1]; let (mut s,mut s2)=(0.0,0.0);
      for i in (l..m).rev(){ c3=c2; c2=c; s2=s; g=c*e[i]; h=c*p; r=p.hypot(e[i]); e[i+1]=s*r; s=e[i]/r; c=p/r;
        p=c*d[i]-s*g; d[i+1]=h+s*(c*g+s*d[i]);
        for k in 0..n{ h=v[k][i+1]; v[k][i+1]=s*v[k][i]+c*h; v[k][i]=c*v[k][i]-s*h; } }
      p=-s*s2*c3*el1*e[l]/dl1; e[l]=s*p; d[l]=c*p; if e[l].abs()<=eps*tst1{break;} } }
    d[l]+=f; e[l]=0.0; }
  let mut idx:Vec<usize>=(0..n).collect(); idx.sort_by(|&x,&y|d[x].partial_cmp(&d[y]).unwrap());
  (idx.iter().map(|&i|d[i]).collect(), idx.iter().map(|&i|(0..n).map(|k|v[k][i]).collect()).collect()) }
/// Rayleigh-Ritz enclosure for global truncation Pi = {all 2j_e <= N}:
/// lambda_k(H) <= lambda_k(Pi H Pi) <= E0 + (d_k(1+eta) + 2 gamma sum_e Np(e) eps_e)/(1-eta^2), eta=||(1-Pi)P_k||, eps_e=||Q_{>N,e}P_k||
fn rr(p:usize,nref:i64,kappa:f64,gamma:f64,k:usize){ let l=Ladder::new(p,nref); let h=l.dense(kappa,gamma); let (ev,vecs)=eigh(h.clone()); let e0=ev[0];
  let nl=3*p+1; let np=|e:usize|->f64{ if e<2*p{1.0}else{ let r=e-2*p; if r==0||r==p{1.0}else{2.0} } };
  println!("[RR SU(2) P={p} ref nmax={nref} k={kappa} g={gamma}] E0..E{}: {:?}",k-1,ev[..k].iter().map(|x|format!("{:.8}",x)).collect::<Vec<_>>());
  for nt in 1..nref{ let keep:Vec<usize>=(0..l.states.len()).filter(|&i|l.states[i].iter().all(|&x|x<=nt)).collect(); if keep.len()<k{continue;}
    let sub:Vec<Vec<f64>>=keep.iter().map(|&i|keep.iter().map(|&j|h[i][j]).collect()).collect(); let (et,_)=eigh(sub);
    let pk=&vecs[..k]; let out:Vec<bool>=(0..l.states.len()).map(|i|l.states[i].iter().any(|&x|x>nt)).collect(); let eta=qp(pk,&out);
    let mut cross=0.0; for e in 0..nl{ let q:Vec<bool>=l.states.iter().map(|s|s[e]>nt).collect(); cross+=2.0*gamma*np(e)*qp(pk,&q); }
    let dk=ev[k-1]-e0; let bnd= if eta<1.0 {(dk*(1.0+eta)+cross)/(1.0-eta*eta)-dk} else {f64::INFINITY};
    let diff=et[k-1]-ev[k-1]; let low_ok=(0..k).all(|i|et[i]>=ev[i]-1e-9);
    println!("  N={nt:2} dim={:5} lambda_{}(PiHPi)-lambda_{}(H)={diff:.3e} bound={bnd:.3e} eta={eta:.2e} interlacing={low_ok} {}",keep.len(),k-1,k-1, if diff<=bnd+1e-9 {"ok"} else {"VIOLATION"});
    if diff<1e-13{break;} } }
/// Satz 18' a-priori filter: enclosure of E_i using only kappa, gamma, c(n) and the spectrum of Pi H Pi (truncation N); reference H only for comparison.
fn rrap(p:usize,nref:i64,kappa:f64,gamma:f64,nt:i64,kmax:usize){ let l=Ladder::new(p,nref); let h=l.dense(kappa,gamma); let (ev,_)=eigh(h.clone());
  let keep:Vec<usize>=(0..l.states.len()).filter(|&i|l.states[i].iter().all(|&x|x<=nt)).collect();
  let sub:Vec<Vec<f64>>=keep.iter().map(|&i|keep.iter().map(|&j|h[i][j]).collect()).collect(); let (mu,_)=eigh(sub);
  let nl=3*p+1; let np=|e:usize|->f64{ if e<2*p{1.0}else{ let r=e-2*p; if r==0||r==p{1.0}else{2.0} } };
  let cas=|m:i64|(m*(m+2)) as f64/4.0;
  let eps=|e:usize,d:f64|->f64{ let j=gamma*np(e)*2.0; (1..=nt+1).map(|m|{let den=kappa*cas(m)-d; if den>0.0{(j/den).min(1.0)}else{1.0}}).product() };
  let rr=|d:f64|->(f64,f64){ let eta:f64=(0..nl).map(|e|eps(e,d)).sum(); let r:f64=(0..nl).map(|e|gamma*2.0*np(e)*eps(e,d)).sum(); (eta,r) };
  let (eta0,r0)=rr(0.0); if eta0>=1.0{ println!("N={nt}: eta0={eta0:.2e} >= 1, no certificate"); return; }
  let e0lo=mu[0]-r0/(1.0-eta0*eta0);
  println!("[a-priori filter SU(2) P={p} N={nt} dim={} g={gamma}] E0 in [{e0lo:.12}, {:.12}]  true E0={:.12}",keep.len(),mu[0],ev[0]);
  for i in 1..kmax{ let dk=mu[i]-e0lo; let (eta,r)=rr(dk); if eta>=1.0{println!("  i={i}: eta={eta:.2e}>=1");break;}
    let lo=e0lo.max(f64::NEG_INFINITY); let up_gap=(dk*(1.0+eta)+r)/(1.0-eta*eta); // mu_i <= E0 + ... is the Satz-18 upper side; lower bound on E_i:
    let _=(lo,up_gap); // Satz 18 inverted: E_i - E0 >= (mu_i-E0)(1-eta) - R/(1+eta), worst case E0 = e0lo
    let lo_i=e0lo+(mu[i]-e0lo)*(1.0-eta)-r/(1.0+eta);
    println!("  E_{i} in [{lo_i:.12}, {:.12}] width={:.2e} true={:.12} {}",mu[i],mu[i]-lo_i,ev[i], if ev[i]>=lo_i-1e-10&&ev[i]<=mu[i]+1e-10{"enclosed"}else{"FAIL"}); } }
fn validate(){
  { let l=Ladder::new(2,6); let h=l.dense(1.0,1.5); let (a,va)=eigh(h.clone()); let (b,_)=eigh_jacobi(h.clone()); let n=a.len();
    let dev=a.iter().zip(&b).map(|(x,y)|(x-y).abs()).fold(0.0,f64::max);
    let res=(0..n).map(|i|h[i].iter().zip(&va[0]).map(|(x,y)|x*y).sum::<f64>()-a[0]*va[0][i]).map(f64::abs).fold(0.0,f64::max);
    println!("tql2 vs Jacobi (dim {n}): max eigenvalue dev {dev:.2e}, ground residual {res:.2e}"); }
  // validation: Hermiticity, [W_1,W_2]=0 away from truncation edge, P=1 chain
  let l=Ladder::new(2,8); let n=l.states.len(); println!("P=2 nmax=8: dim={n}");
  let mut w=vec![vec![vec![0.0;n];n];2]; for (i,s) in l.states.iter().enumerate(){ for p in 1..=2{ for (j,a) in l.wp(p,s){ w[p-1][j][i]+=a; } } }
  let mut herm=0.0f64; for p in 0..2{for i in 0..n{for j in 0..n{herm=herm.max((w[p][i][j]-w[p][j][i]).abs());}}}
  let mut comm=0.0f64; for (i,s) in l.states.iter().enumerate(){ if s.iter().any(|&x|x>5){continue;} for j in 0..n{ let mut c=0.0; for k in 0..n{ c+=w[0][j][k]*w[1][k][i]-w[1][j][k]*w[0][k][i]; } comm=comm.max(c.abs()); } }
  println!("max |W-W^T| = {herm:.2e}; max |[W1,W2]| on states with all 2j<=5 = {comm:.2e}");
  let l1=Ladder::new(1,6); let mut ok=true; for s in &l1.states{ for (j,a) in l1.wp(1,s){ if (a-1.0).abs()>1e-12 || (l1.states[j][0]-s[0]).abs()!=1 {ok=false;} } }
  println!("P=1: W|j> = |j+1/2> + |j-1/2> exactly: {ok}");
}

fn main(){ let a:Vec<String>=std::env::args().collect(); let f=|i:usize|a[i].parse::<f64>().unwrap(); let u=|i:usize|a[i].parse::<usize>().unwrap();
  match a.get(1).map(|s|s.as_str()){ Some("su2")=>su2(u(2),u(3) as i64,f(4),f(5),f(6),u(7)), Some("rr")=>rr(u(2),u(3) as i64,f(4),f(5),u(6)), Some("rrap")=>rrap(u(2),u(3) as i64,f(4),f(5),u(6) as i64,u(7)), Some("u1")=>u1(u(2),u(3) as i64,f(4),f(5),f(6),u(7)), _=>validate() } }
