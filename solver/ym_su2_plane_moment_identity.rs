// second-reader check: E(12+2kx)(x^2-z^2)^2 == 2 + 2k E x^3
fn main(){ for &k in &[0.0f64,0.7,3.0,14.4,60.0,600.0]{ let n=400000; let h=std::f64::consts::PI/n as f64; let (mut z0,mut l,mut x3)=(0.,0.,0.);
  for i in 0..=n{ let t=i as f64*h; let w=if i==0||i==n{1.}else if i%2==1{4.}else{2.}; let x=t.cos(); let d=w*(k*(x-1.0)).exp()*t.sin().powi(2); let y=1.0-x*x;
    let f2=x.powi(4)-2.0*x*x*y/3.0+y*y/5.0; z0+=d; l+=d*(12.0+2.0*k*x)*f2; x3+=d*x.powi(3); }
  println!("k={k:6.1} lhs={:.12} rhs={:.12} Ex3={:.6}",l/z0,2.0+2.0*k*x3/z0,x3/z0); } }
