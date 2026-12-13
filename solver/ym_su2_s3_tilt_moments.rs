// E_k[x^2], E_k[z^2] under density ∝ e^{k cosθ} sin^2θ dθ on S^3 (x = q·ĥ, z ⊥ ĥ)
fn main(){
  let n=200000; let h=std::f64::consts::PI/n as f64;
  let mut worst=f64::INFINITY;
  for &k in &[0.0,0.1,0.5,1.0,2.0,6.0,14.4,24.0,60.0,120.0,600.0]{
    let (mut z0,mut z2)=(0.0,0.0);
    for i in 0..=n{ let t=i as f64*h; let w=if i==0||i==n{1.0}else if i%2==1{4.0}else{2.0};
      let c=t.cos(); let d=w*((k*(c-1.0)) as f64).exp()*t.sin().powi(2); z0+=d; z2+=d*c*c; }
    let ex2=z2/z0; let ez2=(1.0-ex2)/3.0; let r=(4.0+k)*ex2.min(ez2);
    worst=worst.min(r);
    println!("k={k:7.1}  E x^2={ex2:.6}  E z^2={ez2:.6}  (4+k)min={r:.6}  Ex2>=1/4:{}",ex2>=0.25-1e-12);
  }
  println!("min (4+k)*min(Ex2,Ez2) = {worst:.6}");
}
