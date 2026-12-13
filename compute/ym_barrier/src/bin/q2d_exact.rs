//! Exact 2D Wilson torus: Z_a(l) = (scalar)^A * sum_rho r_rho(beta)^A, A=(l/a)^2 plaquettes (torus: d_rho factors cancel).
//! SU(2): r_j = I_{2j+1}(b)/I_1(b), b=4/(g^2 a^2). U(1): r_n = I_n(b)/I_0(b), b=1/(g^2 a^2).
//! Q_a(l) = Z_a(2l)/Z_a(l)^4 (2D: 2^2 copies). Scalar factors c_0^A cancel exactly (A(2l)=4A(l)).
//! Exact b x b decimation: r -> r^{b^2}, A -> A/b^2 leaves every Z_a(l) and Q_a invariant (eps_1=eps_2=0).
fn log_ratios(beta:f64,nu0:usize,nmax:usize)->Vec<f64>{ // log(I_{nu0+k}/I_{nu0}) k=0..=nmax via backward CF r_k=I_{k+1}/I_k
  let kk=nu0+nmax+(beta as usize)+600; let mut r=vec![0.0f64;kk+2]; let mut t=0.0;
  for k in (0..=kk).rev(){ t=beta/(2.0*(k as f64+1.0)+beta*t); r[k]=t; }
  let mut out=vec![0.0]; let mut acc=0.0; for k in nu0..nu0+nmax{ acc+=r[k].ln(); out.push(acc); } out }
fn lse(v:&[f64])->f64{ let m=v.iter().cloned().fold(f64::NEG_INFINITY,f64::max); m+v.iter().map(|x|(x-m).exp()).sum::<f64>().ln() }
fn main(){ let thr=(449.0f64/450.0).ln();
  for (grp,nu0) in [("SU(2)",1usize),("U(1)",0usize)]{
    for &l in &[2.0f64,3.0,4.0,4.5,5.0,6.0]{ let mut row=String::new();
      for &n in &[4usize,16,64,256,1024]{ let a=l/n as f64; let beta= if grp=="SU(2)"{4.0/(a*a)}else{1.0/(a*a)}; let area=(n*n) as f64;
        let lr=log_ratios(beta,nu0,60); // SU(2): index k <-> 2j=k ; U(1): |n|=k, multiplicity 2 for k>0
        let w=|s:f64|->f64{ let v:Vec<f64>=lr.iter().enumerate().map(|(k,x)|x*s + if grp=="U(1)"&&k>0{2f64.ln()}else{0.0}).collect(); lse(&v) };
        let lq=w(4.0*area)-4.0*w(area); row+=&format!(" n={n}:{lq:.6e}"); }
      // continuum: SU(2) r_j^A -> exp(-C_j g^2 l^2/2), C_j=j(j+1); U(1): exp(-k^2 g^2 l^2/2)
      let x=l*l; let wc=|s:f64|->f64{ let v:Vec<f64>=(0..61).map(|k|{ let c= if grp=="SU(2)"{let j=k as f64/2.0; j*(j+1.0)}else{(k*k) as f64}; -c*x*s/2.0 + if grp=="U(1)"&&k>0{2f64.ln()}else{0.0}}).collect(); lse(&v) };
      let lqc=wc(4.0)-4.0*wc(1.0);
      println!("{grp} g*l={l}: log Q_a:{row} | continuum {lqc:.6e} | seed log Q>=log(449/450)? {}",lqc>=thr); } } }
