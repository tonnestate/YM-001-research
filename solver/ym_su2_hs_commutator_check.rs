// check ||[U,X]||_HS^2 = 8|u x x|^2 for U=u0 I + i u.sigma, X = x.sigma ; random samples
#[derive(Clone,Copy)] struct C(f64,f64);
fn add(a:C,b:C)->C{C(a.0+b.0,a.1+b.1)} fn mul(a:C,b:C)->C{C(a.0*b.0-a.1*b.1,a.0*b.1+a.1*b.0)}
type M=[[C;2];2];
fn mm(a:&M,b:&M)->M{let mut r=[[C(0.,0.);2];2];for i in 0..2{for j in 0..2{for k in 0..2{r[i][j]=add(r[i][j],mul(a[i][k],b[k][j]));}}}r}
fn pauli(x:[f64;3],s:C,o:C)->M{ // o*I + s*(x.sigma)
  let z=C(x[2],0.); let p=C(x[0],-x[1]); let q=C(x[0],x[1]);
  [[add(o,mul(s,z)),mul(s,p)],[mul(s,q),add(o,mul(s,C(-x[2],0.)))]]}
fn main(){ let mut seed=12345u64; let mut r=||{seed^=seed<<13;seed^=seed>>7;seed^=seed<<17;(seed>>11) as f64/(1u64<<53) as f64*2.0-1.0};
  let mut maxerr=0.0f64;
  for _ in 0..100000{ let mut q=[r(),r(),r(),r()]; let n=(q.iter().map(|a|a*a).sum::<f64>()).sqrt(); for a in q.iter_mut(){*a/=n;}
    let u=[q[1],q[2],q[3]]; let x=[r()*3.,r()*3.,r()*3.];
    let U=pauli(u,C(0.,1.),C(q[0],0.)); let X=pauli(x,C(1.,0.),C(0.,0.));
    let a=mm(&U,&X); let b=mm(&X,&U); let mut hs=0.0; for i in 0..2{for j in 0..2{let d=C(a[i][j].0-b[i][j].0,a[i][j].1-b[i][j].1); hs+=d.0*d.0+d.1*d.1;}}
    let cx=[u[1]*x[2]-u[2]*x[1],u[2]*x[0]-u[0]*x[2],u[0]*x[1]-u[1]*x[0]]; let rhs=8.0*cx.iter().map(|a|a*a).sum::<f64>();
    maxerr=maxerr.max((hs-rhs).abs()); }
  println!("max |HS - 8|uxx|^2| over 1e5 samples = {maxerr:.3e}");
  for b in [0.0f64,1.0,2.4,10.0,100.0]{ println!("beta={b:6.1} kappa=8/(4+6b)={:.6}",8.0/(4.0+6.0*b)); }
}
