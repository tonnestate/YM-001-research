// D225/D226: (1) T(Theta) smallest root of T=e^{Theta T}, series check; (2) threshold L*=log2 b solving
// log2 C_j + 8 log2(2B+1) + w/ln2 - L/16 = log2 eta, B=ceil((ln b)^2), eta=99/21^4, for w in {104+eta, 103+eta, 103+eta+delta}.
fn t_of(th:f64)->f64{let mut t=1.0;for _ in 0..10000{t=(th*t).exp()}t}
fn series(th:f64)->f64{let mut s=0.0;let mut lt=0.0f64;for k in 1..400{let kf=k as f64; // log(k^{k-1}/k!)
 lt=(kf-1.)*kf.ln()-(1..=k).map(|i|(i as f64).ln()).sum::<f64>();s+=(lt+(kf-1.)*th.ln()).exp();}let _=lt;s}
fn main(){let th=0.1;println!("T(0.1) iter={:.6} series={:.6}; 1/e-0.1={:.4} ; (1/e-0.1)/(1/e)={:.4}",t_of(th),series(th),(-1f64).exp()-th,1.-th*1f64.exp());
 let eta=99./21f64.powi(4);println!("eta={:.6e} log2 eta={:.4}",eta,eta.log2());
 for (name,w,lcj) in [("104+eta, C_j=1",104.+eta,0.),("103+eta, C_j=1",103.+eta,0.),("103+eta+0.01, C_j=1",103.01+eta,0.),("104+eta, C_j=2^10",104.+eta,10.)]{
  let f=|l:f64|{let lnb=l*2f64.ln();let b=(lnb*lnb).ceil();lcj+8.*(2.*b+1.).log2()+w/2f64.ln()-l/16.-eta.log2()};
  let (mut lo,mut hi)=(1000.,20000.);for _ in 0..200{let m=(lo+hi)/2.;if f(m)>0.{lo=m}else{hi=m}}
  println!("{}: L* = {:.3}  (f(5767)={:.3})",name,hi,f(5767.));}}
