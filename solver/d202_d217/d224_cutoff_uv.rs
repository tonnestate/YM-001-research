// D224 (1) C_r = sup_z |c^{(r)}(z)|, c(z)=h(1-z)/(h(z)+h(1-z)), h(z)=exp(-1/z) (z>0), via Taylor jets (exact arithmetic on truncated series).
// (2) UV-budget bookkeeping at the entry threshold log2(beta0)=5767 with A = 32*Cstar*eps_reg0, eps_reg=beta^{-11/10}, k=1/(2(2B0+3)) and owner k=1/(4(2B0+3)).
const N:usize=10;
type J=[f64;N];
fn mul(a:&J,b:&J)->J{let mut r=[0.;N];for i in 0..N{for j in 0..N-i{r[i+j]+=a[i]*b[j]}}r}
fn recip(a:&J)->J{let mut r=[0.;N];r[0]=1./a[0];for n in 1..N{let mut s=0.;for k in 1..=n{s+=a[k]*r[n-k]}r[n]=-s/a[0]}r}
fn expj(a:&J)->J{let mut r=[0.;N];r[0]=a[0].exp();for n in 1..N{let mut s=0.;for k in 1..=n{s+=k as f64*a[k]*r[n-k]}r[n]=s/n as f64}r}
fn hj(z0:f64,sign:f64)->J{ // jet of h(s) with s = z0 + sign*t
 let mut s=[0.;N];s[0]=z0;s[1]=sign;let mut m=recip(&s);for v in m.iter_mut(){*v=-*v}expj(&m)}
fn main(){let mut cr=[0f64;N];let mut fact=[1f64;N];for i in 1..N{fact[i]=fact[i-1]*i as f64}
 let m=200000;for i in 1..m{let z=i as f64/m as f64;let a=hj(1.-z,-1.);let b=hj(z,1.);let mut den=a;for k in 0..N{den[k]+=b[k]}let c=mul(&a,&recip(&den));
  for r in 1..N{cr[r]=cr[r].max((c[r]*fact[r]).abs())}}
 for r in 1..N{print!("C_{}={:.4e}  ",r,cr[r])}println!();
 let l2b=5767f64;let lnb=l2b*2f64.ln();let b0=(lnb*lnb).ceil();let eps_l2=-1.1*l2b;
 for (name,k) in [("k=1/(2(2B0+3))",1./(2.*(2.*b0+3.))),("k=1/(4(2B0+3)) owner",1./(4.*(2.*b0+3.)))]{
  // B_UV <= (A/k^10)(20/e)^10 e^{-k L/2}/(1-e^{-k L (sqrt3-1)/2}); take minimal L_p >= 100(B0+1) (D_0=1), A=32*Cstar*eps
  let lp=100.*(b0+1.);let x=k*lp;let den=1.-(-x*(3f64.sqrt()-1.)/2.).exp();
  let log2_bound_wo_c=5.0+eps_l2-10.*k.log2()+10.*(20./std::f64::consts::E).log2()-x/2./2f64.ln()-den.log2();
  let eta=(450f64/449.).ln();
  println!("{}: B0={:.6e} k={:.4e} kL_p={:.2} log2(B_UV/Cstar) <= {:.1}; allowed log2 Cstar for B_UV<=ln(450/449)/2: {:.1}",name,b0,k,x,log2_bound_wo_c,(eta/2.).log2()-log2_bound_wo_c);}}
