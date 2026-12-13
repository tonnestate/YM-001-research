// check rotation-generator identity E(x^2-z^2)^2 - 4E x^2z^2 = k E[x z^2 (x^2-z^2)] and RHS>=0
fn main(){ for &k in &[0.0f64,0.7,3.0,14.4,60.0,600.0]{ let n=400000; let h=std::f64::consts::PI/n as f64; let (mut z0,mut a,mut b,mut c)=(0.,0.,0.,0.);
  for i in 0..=n{ let t=i as f64*h; let w=if i==0||i==n{1.}else if i%2==1{4.}else{2.}; let x=t.cos(); let d=w*(k*(x-1.0)).exp()*t.sin().powi(2); let y=1.0-x*x;
    let ez2=y/3.0; let ez4=y*y/5.0; z0+=d; a+=d*(x.powi(4)-2.0*x*x*ez2+ez4); b+=d*x*x*ez2; c+=d*x*(x*x*ez2-ez4); }
  let (a,b,c)=(a/z0,b/z0,c/z0); println!("k={k:6.1} lhs={:.3e} rhs={:.3e} E[xz^2(x^2-z^2)]={c:.6}", a-4.0*b, k*c); } }
