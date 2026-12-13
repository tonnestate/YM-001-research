// check (6+k) E (x^2 - z^2)^2 >= 1, using E[z^2|x]=(1-x^2)/3, E[z^4|x]=(1-x^2)^2/5
fn main(){ let mut worst=f64::INFINITY; let mut wk=0.0;
  let mut k=0.0f64; while k<=2000.0 { let n=200000; let h=std::f64::consts::PI/n as f64; let (mut z0,mut m)=(0.,0.);
    for i in 0..=n{ let t=i as f64*h; let w=if i==0||i==n{1.}else if i%2==1{4.}else{2.}; let x=t.cos(); let d=w*(k*(x-1.0)).exp()*t.sin().powi(2);
      let y=1.0-x*x; z0+=d; m+=d*(x.powi(4)-2.0*x*x*y/3.0+y*y/5.0); }
    let v=(6.0+k)*m/z0; if v<worst{worst=v;wk=k;} k = if k<10.0 {k+0.05} else {k*1.05}; }
  println!("min (6+k)E(x^2-z^2)^2 = {worst:.6} at k={wk:.2}"); }
