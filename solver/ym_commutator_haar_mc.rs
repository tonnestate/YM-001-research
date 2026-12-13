// MC check: A,B independent Haar on SU(2): eta = E[1-W(C)^2] = 2/3; E[chi_d(C)/d] = 1/d^2.
fn mul(p:[f64;4],q:[f64;4])->[f64;4]{[p[0]*q[0]-p[1]*q[1]-p[2]*q[2]-p[3]*q[3],p[0]*q[1]+p[1]*q[0]+p[2]*q[3]-p[3]*q[2],p[0]*q[2]-p[1]*q[3]+p[2]*q[0]+p[3]*q[1],p[0]*q[3]+p[1]*q[2]-p[2]*q[1]+p[3]*q[0]]}
fn cj(p:[f64;4])->[f64;4]{[p[0],-p[1],-p[2],-p[3]]}
fn main(){let mut s:u64=99;let mut u=||{s=s.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407);((s>>11) as f64)/((1u64<<53) as f64)};
 let mut g=||{let (a,b)=(u().max(1e-300),u());(-2.*a.ln()).sqrt()*(2.*std::f64::consts::PI*b).cos()};
 let n=4_000_000; let (mut eta,mut c2,mut c3)=(0.,0.,0.);
 for _ in 0..n{let mut a=[g(),g(),g(),g()];let mut b=[g(),g(),g(),g()];
  let na=a.iter().map(|x|x*x).sum::<f64>().sqrt();let nb=b.iter().map(|x|x*x).sum::<f64>().sqrt();for i in 0..4{a[i]/=na;b[i]/=nb;}
  let w=mul(mul(mul(a,b),cj(a)),cj(b))[0]; eta+=1.-w*w; c2+=w; c3+=(4.*w*w-1.)/3.;}
 let n=n as f64; println!("eta={:.5} (2/3=0.66667)  E chi2/2={:.5} (1/4)  E chi3/3={:.5} (1/9=0.11111)",eta/n,c2/n,c3/n);}
