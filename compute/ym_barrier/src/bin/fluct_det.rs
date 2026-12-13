//! Wrap-locality of the Gaussian normalization of one block-spin step (4D scalar proxy).
//! Fine torus side n = L*l, A = -Lap + kappa*P, P = projection onto block-constant fields (Q Q^T = 1).
//! f(l) = log det A / n^4 (per site). Fourier: per alias class (coarse momentum p), det = prod_a lam_a * (1 + kappa sum_a |u_a|^2/lam_a),
//! u_a = prod_mu (1/L) sum_s e^{i k_mu s} (unit vector per class). Control: f0(l) = sum_{k!=0} log lam / n^4 (massless).
fn lam1(k:f64)->f64{ let s=(k/2.0).sin(); 4.0*s*s }
fn d1(k:f64,l:usize)->f64{ // |(1/L) sum_s e^{iks}|^2
  let (mut re,mut im)=(0.0,0.0); for s in 0..l{ re+=(k*s as f64).cos(); im+=(k*s as f64).sin(); } (re*re+im*im)/(l*l) as f64 }
fn f(l:usize,bl:usize,kappa:f64)->(f64,f64){ let n=l*bl; let tp=2.0*std::f64::consts::PI;
  // per-direction tables over fine index j=0..n-1
  let lam:Vec<f64>=(0..n).map(|j|lam1(tp*j as f64/n as f64)).collect(); let du:Vec<f64>=(0..n).map(|j|d1(tp*j as f64/n as f64,bl)).collect();
  let (mut tot,mut c,mut tot0,mut c0)=(0.0f64,0.0f64,0.0f64,0.0f64);
  let mut add=|t:&mut f64,c:&mut f64,y:f64|{ let yy=y-*c; let s=*t+yy; *c=(s-*t)-yy; *t=s; };
  for p0 in 0..l{ for p1 in 0..l{ for p2 in 0..l{ for p3 in 0..l{ // coarse momentum class
    let (mut slog,mut sq,mut zero,mut u0)=(0.0,0.0,false,0.0);
    for a0 in 0..bl{ let j0=p0+l*a0; for a1 in 0..bl{ let j1=p1+l*a1; for a2 in 0..bl{ let j2=p2+l*a2; for a3 in 0..bl{ let j3=p3+l*a3;
      let lm=lam[j0]+lam[j1]+lam[j2]+lam[j3]; let u=du[j0]*du[j1]*du[j2]*du[j3];
      if lm==0.0 { zero=true; u0=u; } else { slog+=lm.ln(); sq+=u/lm; add(&mut tot0,&mut c0,lm.ln()); } } } } }
    let cl= if zero { slog+(kappa*u0).ln() } else { slog+(1.0+kappa*sq).ln() }; add(&mut tot,&mut c,cl); } } } }
  let v=(n as f64).powi(4); (tot/v,tot0/v) }
fn main(){ let a:Vec<String>=std::env::args().collect(); let kappa:f64=a[1].parse().unwrap(); let bl:usize=a[2].parse().unwrap();
  let ls:Vec<usize>=a[3..].iter().map(|s|s.parse().unwrap()).collect();
  let r:Vec<(usize,f64,f64)>=ls.iter().map(|&l|{let (x,y)=f(l,bl,kappa);(l,x,y)}).collect();
  for w in r.windows(2){ if w[1].0==2*w[0].0 { println!("kappa={kappa} L={bl} l={}->{}: per-site Delta log det (block step) = {:.3e} | massless control Delta = {:.3e}",w[0].0,w[1].0,w[1].1-w[0].1,w[1].2-w[0].2); } } }
