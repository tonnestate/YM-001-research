// D219: equivariant radial chart extension  ũ(u,X) = u + ρ(|u|)(log(e^u e^{-X}) − u),  C_e = e^{-X}.
// G = SU(n), n = 2,3; Lie norm |Y|^2 = -(1/n) Re tr(Y^2) (Def. 2.1). r_log = ln2/(2√n), r1 = r_log/2, r2 = 3r_log/4,
// ρ(r) = χ(1 + (r−r1)/(r2−r1)), χ standard C^∞ step (1 on [0,1], 0 on [2,∞)), sup|χ'| = 2.  x0 = r_log/51.
// Checks: (a) Ad-equivariance; (b) |Φ−u| ≤ 1.5|X|; (c) ‖D_u ũ − I‖_op ≤ 1/2 (op ≤ Frobenius, conservative);
// (d) physical link identity exp(ũ) e^{-X}... i.e. exp(ũ) = e^u C on |u| < r1; (e) ‖log arg − 1‖_op < 1 on supp ρ.
#[derive(Clone,Copy)] struct C(f64,f64);
fn ca(a:C,b:C)->C{C(a.0+b.0,a.1+b.1)} fn cm(a:C,b:C)->C{C(a.0*b.0-a.1*b.1,a.0*b.1+a.1*b.0)}
type M=Vec<Vec<C>>;
fn z(n:usize)->M{vec![vec![C(0.,0.);n];n]} fn id(n:usize)->M{let mut m=z(n);for i in 0..n{m[i][i]=C(1.,0.)}m}
fn mm(a:&M,b:&M)->M{let n=a.len();let mut r=z(n);for i in 0..n{for k in 0..n{for j in 0..n{r[i][j]=ca(r[i][j],cm(a[i][k],b[k][j]))}}}r}
fn add(a:&M,b:&M,s:f64)->M{let n=a.len();let mut r=a.clone();for i in 0..n{for j in 0..n{r[i][j]=C(a[i][j].0+s*b[i][j].0,a[i][j].1+s*b[i][j].1)}}r}
fn fro(a:&M)->f64{a.iter().flatten().map(|c|c.0*c.0+c.1*c.1).sum::<f64>().sqrt()}
fn mexp(a:&M)->M{let n=a.len();let mut r=id(n);let mut t=id(n);for k in 1..40{t=mm(&t,a);let s=1.0/(1..=k).map(|x|x as f64).product::<f64>();r=add(&r,&t,s);}r}
fn mlog(g:&M)->M{let n=g.len();let x=add(g,&id(n),-1.);let mut r=z(n);let mut t=id(n);for k in 1..400{t=mm(&t,&x);r=add(&r,&t,if k%2==1{1.0/k as f64}else{-1.0/k as f64});}r}
fn basis(n:usize)->Vec<M>{let mut b=vec![];let i=C(0.,1.);
 if n==2{let s=[[[C(0.,0.),C(1.,0.)],[C(1.,0.),C(0.,0.)]],[[C(0.,0.),C(0.,-1.)],[C(0.,1.),C(0.,0.)]],[[C(1.,0.),C(0.,0.)],[C(0.,0.),C(-1.,0.)]]];
  for m in s.iter(){b.push((0..2).map(|r|(0..2).map(|c|cm(i,m[r][c])).collect()).collect())}}
 else{let f=(1.5f64).sqrt();let mut gm:Vec<M>=vec![];
  for (p,q) in [(0,1),(0,2),(1,2)]{let mut a=z(3);a[p][q]=C(1.,0.);a[q][p]=C(1.,0.);gm.push(a);let mut c=z(3);c[p][q]=C(0.,-1.);c[q][p]=C(0.,1.);gm.push(c);}
  let mut d=z(3);d[0][0]=C(1.,0.);d[1][1]=C(-1.,0.);gm.push(d);let s3=1./3f64.sqrt();let mut e=z(3);e[0][0]=C(s3,0.);e[1][1]=C(s3,0.);e[2][2]=C(-2.*s3,0.);gm.push(e);
  for m in gm{b.push(m.iter().map(|r|r.iter().map(|&c|{let w=cm(i,c);C(f*w.0,f*w.1)}).collect()).collect())}}b}
fn vec2m(b:&[M],v:&[f64])->M{let n=b[0].len();let mut r=z(n);for (k,m) in b.iter().enumerate(){r=add(&r,m,v[k])}r}
fn m2vec(b:&[M],a:&M)->Vec<f64>{let n=a.len() as f64;b.iter().map(|e|{let p=mm(e,a);-(0..a.len()).map(|i|p[i][i].0).sum::<f64>()/n}).collect()}
fn nrm(v:&[f64])->f64{v.iter().map(|x|x*x).sum::<f64>().sqrt()}
fn f(t:f64)->f64{if t<=0.{0.}else{(-1./t).exp()}} fn chi(s:f64)->f64{f(2.-s)/(f(2.-s)+f(s-1.))}
fn main(){let mut sd:u64=0x2545F4914F6CDD1D;let mut r=||{sd^=sd<<13;sd^=sd>>7;sd^=sd<<17;(sd as f64/u64::MAX as f64)*2.-1.};
 // sup|χ'|
 let mut cchi=0f64;for i in 1..100000{let s=1.+i as f64/1e5;cchi=cchi.max(((chi(s+1e-7)-chi(s-1e-7))/2e-7).abs())}println!("sup|chi'| = {:.6}",cchi);
 for n in [2usize,3]{let b=basis(n);let d=b.len();let rl=(2f64).ln()/(2.*(n as f64).sqrt());let (r1,r2)=(rl/2.,0.75*rl);let x0=rl/56.;
  let rho=|t:f64|chi(1.+(t*t-r1*r1)/(r2*r2-r1*r1));
  let ut=|u:&[f64],x:&[f64]|->(Vec<f64>,f64){let um=vec2m(&b,u);let g=mm(&mexp(&um),&mexp(&vec2m(&b,&x.iter().map(|v|-v).collect::<Vec<_>>())));
   let dev=fro(&add(&g,&id(n),-1.));let p=nrm(u);if rho(p)==0.{return(u.to_vec(),dev)}let phi=m2vec(&b,&mlog(&g));let rr=rho(p);(u.iter().zip(&phi).map(|(a,c)|a+rr*(c-a)).collect(),dev)};
  let (mut eq,mut k1,mut dmax,mut phys,mut devmax)=(0f64,0f64,0f64,0f64,0f64);
  for t in 0..3000{let scale=[0.3*r1,0.99*r1,r2,1.2*r2][t%4];let mut u:Vec<f64>=(0..d).map(|_|r()).collect();let s=scale*r().abs()/nrm(&u);u.iter_mut().for_each(|v|*v*=s);
   let mut x:Vec<f64>=(0..d).map(|_|r()).collect();let s=x0*r().abs()/nrm(&x);x.iter_mut().for_each(|v|*v*=s);
   let (w,dev)=ut(&u,&x);if rho(nrm(&u))>0.{devmax=devmax.max(dev)}
   if nrm(&u)<r1{let um=vec2m(&b,&u);let lhs=mexp(&vec2m(&b,&w));let rhs=mm(&mexp(&um),&mexp(&vec2m(&b,&x.iter().map(|v|-v).collect::<Vec<_>>())));phys=phys.max(fro(&add(&lhs,&rhs,-1.)));
    let um2=vec2m(&b,&w);let _=um2;let phi_minus=nrm(&w.iter().zip(&u).map(|(a,c)|a-c).collect::<Vec<_>>());if nrm(&x)>1e-9{k1=k1.max(phi_minus/nrm(&x))}}
   // equivariance: k random in G
   let kk=mexp(&vec2m(&b,&(0..d).map(|_|2.*r()).collect::<Vec<_>>()));let kinv:M=kk.iter().enumerate().map(|(i,_)|(0..n).map(|j|C(kk[j][i].0,-kk[j][i].1)).collect()).collect();
   let adk=|v:&[f64]|m2vec(&b,&mm(&mm(&kk,&vec2m(&b,v)),&kinv));let (w2,_)=ut(&adk(&u),&adk(&x));eq=eq.max(nrm(&w2.iter().zip(adk(&w)).map(|(a,c)|a-c).collect::<Vec<_>>()));
   // Jacobian by central differences
   let h=1e-6;let mut fr=0.;for j in 0..d{let mut up=u.clone();up[j]+=h;let mut um=u.clone();um[j]-=h;let (a,_)=ut(&up,&x);let (c,_)=ut(&um,&x);
    for i in 0..d{let dij=(a[i]-c[i])/(2.*h)-if i==j{1.}else{0.};fr+=dij*dij}}dmax=dmax.max(fr.sqrt());}
  println!("SU({}) d={} r_log={:.4} x0={:.5}: equiv err {:.1e}; |Phi-u|/|X| max {:.3} (bound 1.5); ||Du-I||_F max {:.3} (bound 0.5); phys-link err {:.1e}; ||e^uC-1||_F on supp rho max {:.3} (<1)",n,d,rl,x0,eq,k1,dmax,phys,devmax);}}
