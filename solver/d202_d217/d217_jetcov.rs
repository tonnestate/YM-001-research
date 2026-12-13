// D217: SU(2) quaternions. F(U)=Im part (= P_g (U-U^-1)/2 up to factor). Test covariance of
// directional derivatives of G(v)=F(exp(v) W) under gauge V->k V k'^-1, W->k' W k^-1 (closed loop, base y).
// (A) left-trivialized directions V->exp(sX)V : X->Ad_k X  (expected exact)
// (B) log coordinates V=exp(v): direction delta -> Ad_k delta (expected NOT exact for k!=k')
// (C) log coordinates with directions pushed by the chain rule (curve s->log(k exp(v+s d)k'^-1)) (exact by construction)
type Q=[f64;4];
fn mul(a:Q,b:Q)->Q{[a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3],a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2],a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1],a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]]}
fn inv(a:Q)->Q{[a[0],-a[1],-a[2],-a[3]]}
fn ex(v:[f64;3])->Q{let t=(v[0]*v[0]+v[1]*v[1]+v[2]*v[2]).sqrt();if t<1e-300{return [1.,0.,0.,0.]}let s=t.sin()/t;[t.cos(),s*v[0],s*v[1],s*v[2]]}
fn lg(q:Q)->[f64;3]{let n=(q[1]*q[1]+q[2]*q[2]+q[3]*q[3]).sqrt();let t=n.atan2(q[0]);let f=if n<1e-300{1.}else{t/n};[f*q[1],f*q[2],f*q[3]]}
fn im(q:Q)->[f64;3]{[q[1],q[2],q[3]]}
fn ad(k:Q,x:[f64;3])->[f64;3]{im(mul(mul(k,[0.,x[0],x[1],x[2]]),inv(k)))}
fn ax(a:[f64;3],s:f64,b:[f64;3])->[f64;3]{[a[0]+s*b[0],a[1]+s*b[1],a[2]+s*b[2]]}
fn d2<Fn_:Fn(f64)->[f64;3]>(f:Fn_,h:f64)->[f64;3]{let(p,m,z)=(f(h),f(-h),f(0.));[(p[0]-2.*z[0]+m[0])/(h*h),(p[1]-2.*z[1]+m[1])/(h*h),(p[2]-2.*z[2]+m[2])/(h*h)]}
fn d1<Fn_:Fn(f64)->[f64;3]>(f:Fn_,h:f64)->[f64;3]{let(p,m)=(f(h),f(-h));[(p[0]-m[0])/(2.*h),(p[1]-m[1])/(2.*h),(p[2]-m[2])/(2.*h)]}
fn nrm(a:[f64;3],b:[f64;3])->f64{((a[0]-b[0]).powi(2)+(a[1]-b[1]).powi(2)+(a[2]-b[2]).powi(2)).sqrt()}
fn main(){let mut s:u64=0x9e3779b97f4a7c15;let mut r=||{s^=s<<13;s^=s>>7;s^=s<<17;(s as f64/u64::MAX as f64)*2.-1.};
 let h=1e-4;let(mut ea1,mut ea2,mut eb1,mut eb2,mut ec2)=(0f64,0f64,0f64,0f64,0f64);
 for _ in 0..2000{let v=[0.5*r(),0.5*r(),0.5*r()];let d=[r(),r(),r()];let w=ex([r(),r(),r()]);
  let k=ex([r(),r(),r()]);let k2=ex([r(),r(),r()]);
  let vk=lg(mul(mul(k,ex(v)),inv(k2)));let wk=mul(mul(k2,w),inv(k));let dk=ad(k,d);
  // (A) left-trivialized
  let ga=|s:f64|im(mul(mul(ex(ax([0.;3],s,d)),ex(v)),w));let gak=|s:f64|im(mul(mul(ex(ax([0.;3],s,dk)),ex(vk)),wk));
  ea1=ea1.max(nrm(d1(&gak,h),ad(k,d1(&ga,h))));ea2=ea2.max(nrm(d2(&gak,h),ad(k,d2(&ga,h))));
  // (B) log coords, naive Ad on direction
  let gb=|s:f64|im(mul(ex(ax(v,s,d)),w));let gbk=|s:f64|im(mul(ex(ax(vk,s,dk)),wk));
  eb1=eb1.max(nrm(d1(&gbk,h),ad(k,d1(&gb,h))));eb2=eb2.max(nrm(d2(&gbk,h),ad(k,d2(&gb,h))));
  // (C) chain-rule curve
  let gck=|s:f64|im(mul(ex(lg(mul(mul(k,ex(ax(v,s,d))),inv(k2)))),wk));
  ec2=ec2.max(nrm(d2(&gck,h),ad(k,d2(&gb,h))));}
 println!("A left-triv: d1 {:.2e} d2 {:.2e}",ea1,ea2);println!("B log+Ad: d1 {:.2e} d2 {:.2e}",eb1,eb2);println!("C chain-rule: d2 {:.2e}",ec2);}
