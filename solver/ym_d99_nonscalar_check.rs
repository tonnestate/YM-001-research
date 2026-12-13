#[derive(Clone,Copy,Debug)] struct C(f64,f64);
fn add(a:C,b:C)->C{C(a.0+b.0,a.1+b.1)} fn mul(a:C,b:C)->C{C(a.0*b.0-a.1*b.1,a.0*b.1+a.1*b.0)} fn cj(a:C)->C{C(a.0,-a.1)}
type M=[[C;3];3];
fn mm(a:&M,b:&M)->M{let mut r=[[C(0.,0.);3];3];for i in 0..3{for j in 0..3{for k in 0..3{r[i][j]=add(r[i][j],mul(a[i][k],b[k][j]));}}}r}
fn dag(a:&M)->M{let mut r=[[C(0.,0.);3];3];for i in 0..3{for j in 0..3{r[i][j]=cj(a[j][i]);}}r}
fn su2(a:f64,u:[f64;3])->M{ // a + i u.sigma embedded in 2x2 block
 let z=C(0.,0.);[[C(a,u[2]),C(u[1],u[0]),z],[C(-u[1],u[0]),C(a,-u[2]),z],[z,z,C(1.,0.)]]}
fn so3(a:f64,u:[f64;3])->M{ // adjoint rotation of unit quaternion
 let (w,x,y,z)=(a,u[0],u[1],u[2]);let r=|v:f64|C(v,0.);
 [[r(1.-2.*(y*y+z*z)),r(2.*(x*y-w*z)),r(2.*(x*z+w*y))],[r(2.*(x*y+w*z)),r(1.-2.*(x*x+z*z)),r(2.*(y*z-w*x))],[r(2.*(x*z-w*y)),r(2.*(y*z+w*x)),r(1.-2.*(x*x+y*y))]]}
fn sym(a:&M,b:&M)->M{let p=mm(a,b);let q=mm(b,a);let mut r=p;for i in 0..3{for j in 0..3{r[i][j]=C(0.5*(p[i][j].0+q[i][j].0),0.5*(p[i][j].1+q[i][j].1));}}r}
fn show(n:&str,m:&M){println!("{n}");for i in 0..3{println!("  {:.5} {:.5} {:.5}",m[i][0].0,m[i][1].0,m[i][2].0);} let mut off=0.0f64;for i in 0..3{for j in 0..3{if i!=j{off=off.max((m[i][j].0.powi(2)+m[i][j].1.powi(2)).sqrt());}}}println!("  max offdiag {:.3e}",off);}
fn main(){
 let s=0.5f64.sqrt();
 let (a,u)=(s,[s,0.,0.]); let (b,v)=(s,[0.,s,0.]);
 let cr=[u[1]*v[2]-u[2]*v[1],u[2]*v[0]-u[0]*v[2],u[0]*v[1]-u[1]*v[0]]; let c2:f64=cr.iter().map(|x|x*x).sum();
 println!("|u x v|^2 = {c2}, f = {}",1.-c2);
 let (U,V)=(su2(a,u),su2(b,v)); let M=sym(&U,&V); show("SU(3) block-embedded M^dag M",&mm(&dag(&M),&M));
 let K=mm(&mm(&U,&V),&mm(&dag(&U),&dag(&V))); println!("half tr_2 K = {:.5}, (1+halftrK)/2 = {:.5}",0.5*(K[0][0].0+K[1][1].0),(1.+0.5*(K[0][0].0+K[1][1].0))/2.);
 let (R,S)=(so3(a,u),so3(b,v)); let N=sym(&R,&S); show("SO(3) adjoint M^dag M",&mm(&dag(&N),&N));
 let c=6.0/(4.0+6.0*2.4f64).powi(2); println!("c={c:.6}");
 for n in [100,345,690,1000,2000]{println!("N={n} exp(-cN/2)={:.4e} (1-c)^(N/2)={:.4e}",(-c*n as f64/2.).exp(),(1.-c).powf(n as f64/2.));}
}
