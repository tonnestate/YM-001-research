// D126: Abrikosov beta_A for square LLL lattice: direct quadrature vs theta formula
fn main(){let m=400;let (mut s2,mut s4)=(0f64,0f64);
 for i in 0..m{for j in 0..m{let x=(i as f64+0.5)/m as f64;let y=(j as f64+0.5)/m as f64;
  let (mut re,mut im)=(0f64,0f64);for n in -8i32..=8{let a=(-std::f64::consts::PI*(y-n as f64).powi(2)).exp();let ph=2.0*std::f64::consts::PI*n as f64*x;re+=a*ph.cos();im+=a*ph.sin();}
  let p=re*re+im*im;s2+=p;s4+=p*p;}}
 let n=(m*m) as f64;let beta=(s4/n)/((s2/n).powi(2));
 let th:f64=(-30i32..=30).map(|k|(-std::f64::consts::PI*(k*k) as f64).exp()).sum();
 println!("beta_A direct = {beta:.6}, theta^2 = {:.6}, 1-1/beta = {:.6}",th*th,1.0-1.0/(th*th));}
