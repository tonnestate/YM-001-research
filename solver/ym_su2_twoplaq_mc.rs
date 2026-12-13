// SU(2) heat bath, 4D L^4 periodic, measures E|u x v|^2 for plaquette pairs based at one site.
type Q=[f64;4];
fn mul(a:&Q,b:&Q)->Q{[a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3],
 a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2],
 a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1],
 a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]]}
fn cj(a:&Q)->Q{[a[0],-a[1],-a[2],-a[3]]}
struct R(u64);
impl R{fn u(&mut self)->f64{self.0^=self.0<<13;self.0^=self.0>>7;self.0^=self.0<<17;((self.0>>11) as f64+0.5)/9007199254740992.0}}
const L:usize=4;
fn idx(x:[usize;4])->usize{((x[0]*L+x[1])*L+x[2])*L+x[3]}
fn sh(x:[usize;4],m:usize,d:isize)->[usize;4]{let mut y=x;y[m]=((y[m] as isize+d).rem_euclid(L as isize)) as usize;y}
fn cross2(u:&Q,v:&Q)->f64{let c=[u[2]*v[3]-u[3]*v[2],u[3]*v[1]-u[1]*v[3],u[1]*v[2]-u[2]*v[1]];c[0]*c[0]+c[1]*c[1]+c[2]*c[2]}
fn main(){
 let n=L*L*L*L; let mut r=R(0x9E3779B97F4A7C15);
 let sites:Vec<[usize;4]>=(0..n).map(|i|[i/64,(i/16)%4,(i/4)%4,i%4]).collect();
 for &beta in &[1.0f64,2.4]{
  let mut u=vec![[1.0,0.0,0.0,0.0];n*4];
  let lk=|x:[usize;4],m:usize|idx(x)*4+m;
  let plaq=|u:&Vec<Q>,x:[usize;4],m:usize,v:usize|->Q{
   mul(&mul(&mul(&u[lk(x,m)],&u[lk(sh(x,m,1),v)]),&cj(&u[lk(sh(x,v,1),m)])),&cj(&u[lk(x,v)]))};
  let (nth,nme)=(300,2000);
  let mut acc=[0.0f64;3]; let mut acc2=[0.0f64;3]; let mut nb=0.0; let mut pl=0.0;
  for sw in 0..nth+nme{
   for &x in &sites{for m in 0..4{
    let mut s=[0.0;4];
    for v in 0..4{ if v==m{continue;}
     let f=mul(&mul(&u[lk(sh(x,m,1),v)],&cj(&u[lk(sh(x,v,1),m)])),&cj(&u[lk(x,v)]));
     let xm=sh(x,v,-1);
     let b=mul(&mul(&cj(&u[lk(sh(xm,m,1),v)]),&cj(&u[lk(xm,m)])),&u[lk(xm,v)]);
     for i in 0..4{s[i]+=f[i]+b[i];}}
    let k=(s.iter().map(|a|a*a).sum::<f64>()).sqrt(); let bk=beta*k;
    let a0=loop{let t=r.u();let a=1.0+(t+(1.0-t)*(-2.0*bk).exp()).ln()/bk; if r.u()<(1.0-a*a).max(0.0).sqrt(){break a;}};
    // random direction for imaginary part
    let (mut d,mut dn);loop{d=[2.0*r.u()-1.0,2.0*r.u()-1.0,2.0*r.u()-1.0];dn=(d[0]*d[0]+d[1]*d[1]+d[2]*d[2]).sqrt();if dn<=1.0&&dn>1e-9{break;}}
    let sr=(1.0-a0*a0).sqrt(); let xq=[a0,sr*d[0]/dn,sr*d[1]/dn,sr*d[2]/dn];
    let sb=cj(&s); let w=[sb[0]/k,sb[1]/k,sb[2]/k,sb[3]/k];
    u[lk(x,m)]=mul(&xq,&w);
   }}
   if sw>=nth{ let mut m=[0.0;3]; let mut p=0.0;
    for &x in &sites{
     let a=plaq(&u,x,0,1); let b=plaq(&u,x,2,3); let c=plaq(&u,x,0,2);
     p+=a[0];
     m[0]+=cross2(&a,&b); m[1]+=cross2(&a,&c);
     m[2]+=1.0-a[0]*a[0]; // |u|^2
    }
    for i in 0..3{let y=m[i]/n as f64;acc[i]+=y;acc2[i]+=y*y;} nb+=1.0; pl+=p/n as f64;}
  }
  let c=6.0/((4.0+6.0*beta)*(4.0+6.0*beta));
  println!("beta={beta} <½trUp>={:.4} bound c={:.5}",pl/nb,c);
  let nm=["(01)x(23) disjoint","(01)x(02) share link","E|u|^2"];
  for i in 0..3{let mu=acc[i]/nb;let sd=(acc2[i]/nb-mu*mu).sqrt();println!("  {:24} mean={:.5} sd_cfg={:.5} ratio/c={:.2}",nm[i],mu,sd,mu/c);}
 }}
