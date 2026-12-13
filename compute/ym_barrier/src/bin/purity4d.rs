//! Exact test of the spacetime purity bootstrap (Lu 2611.11049, Grover 2611.07400) on a reflection-positive
//! 4D lattice Gaussian field with mass M (M -> 0: massless control, Maxwell analogue).
//! log Z(x) = -1/2 sum_k log(M^2 + sum_i 4 sin^2(pi k_i/x_i)) + (extensive const, cancels exactly in all purities).
//! Checks: P_i <= 1; sharp squaring lemma 1-P_i(D_i y) <= e^2/(2(1-e)^2); transverse bound P_i(D_j y) >= P_j(D_i y) P_i(y)^2;
//! Grover recursion u' <= a^2 u^2/(2(1-a u)^2), a = 2^4-1 = 15; gap bound vs exact lattice mass 2 asinh(M/2).
fn logz(x:[usize;4],m2:f64)->f64{ // Kahan-summed
  let s:Vec<Vec<f64>>=x.iter().map(|&n|(0..n).map(|k|{let t=(std::f64::consts::PI*k as f64/n as f64).sin(); 4.0*t*t}).collect()).collect();
  let (mut sum,mut c)=(0.0f64,0.0f64);
  for a in &s[0]{ for b in &s[1]{ for d in &s[2]{ for e in &s[3]{ let y=-0.5*(m2+a+b+d+e).ln()-c; let t=sum+y; c=(t-sum)-y; sum=t; } } } }
  sum }
fn dbl(mut x:[usize;4],i:usize)->[usize;4]{ x[i]*=2; x }
fn main(){ let a:Vec<String>=std::env::args().collect(); let m:f64=a[1].parse().unwrap(); let m2=m*m;
  let ns:Vec<usize>=a[2..].iter().map(|s|s.parse().unwrap()).collect(); let mass=2.0*(m/2.0).asinh();
  let mut prev:Option<f64>=None; let aa=15.0f64;
  for &n in &ns { let x=[n;4]; let lz=logz(x,m2);
    // directional purities along the doubling path and Q = Z(2x)/Z(x)^16
    let mut y=x; let mut ly=lz; let mut lp=vec![]; for i in 0..4{ let y2=dbl(y,i); let l2=logz(y2,m2); lp.push(l2-2.0*ly); y=y2; ly=l2; }
    let lq=ly-16.0*lz; let u=-(lq.exp_m1()); // u = 1-Q
    let pi:Vec<f64>=lp.iter().map(|l|-(l.exp_m1())).collect();
    // sharp squaring lemma on direction 0 at y=x: 1-P0(D0 x) vs e^2/(2(1-e)^2)
    let e0=-(logz(dbl(x,0),m2)-2.0*lz).exp_m1(); let l00=logz(dbl(dbl(x,0),0),m2)-2.0*logz(dbl(x,0),m2); let e00=-(l00.exp_m1());
    // transverse bound: log P0(D1 x) >= log P1(D0 x) + 2 log P0(x)
    let lp0d1=logz(dbl(dbl(x,1),0),m2)-2.0*logz(dbl(x,1),m2); let lp1d0=logz(dbl(dbl(x,0),1),m2)-2.0*logz(dbl(x,0),m2); let lp0=logz(dbl(x,0),m2)-2.0*lz;
    let gb= if u>0.0 && u<1.0/(2.0*aa*aa) { format!("gap bound log(1/(a^2 u))/n = {:.4} (<= exact {:.4}: {})",(1.0/(aa*aa*u)).ln()/n as f64,mass,(1.0/(aa*aa*u)).ln()/n as f64<=mass) } else { "seed condition u<=1/450 not met".into() };
    println!("M={m} n={n}: u=1-Q={u:.4e} dir defects {:?} | squaring: 1-P0(D0x)={e00:.3e} <= {:.3e} {} | transverse: {:.3e} >= {:.3e} {} | {gb}",
      pi.iter().map(|v|format!("{v:.2e}")).collect::<Vec<_>>(), e0*e0/(2.0*(1.0-e0).powi(2)), e00<=e0*e0/(2.0*(1.0-e0).powi(2))*(1.0+1e-9)+1e-14, lp0d1,lp1d0+2.0*lp0, lp0d1>=lp1d0+2.0*lp0-1e-12, );
    if let Some(up)=prev{ let g=aa*aa*up*up/(2.0*(1.0-aa*up).powi(2)); println!("   Grover step from previous n: u'={u:.3e} vs a^2u^2/(2(1-au)^2)={g:.3e} {}", if up<=1.0/(2.0*aa*aa){ if u<=g*(1.0+1e-9)+1e-13 {"OK"} else {"VIOLATED"} } else {"(precondition u<=1/450 not met)"}); }
    prev=Some(u); } }
