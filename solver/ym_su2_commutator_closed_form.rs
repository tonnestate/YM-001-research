// Check owner's closed form E_beta s = 1/(2b) - (I0-I1)/(2(e^b - I0)) against quadrature with p(s)=(4/pi)acos(sqrt s), weight e^{b(1-2s)}
fn lgam(x:f64)->f64{ // Stirling-ish via Lanczos
  let g=7.0; let c=[0.99999999999980993,676.5203681218851,-1259.1392167224028,771.32342877765313,-176.61502916214059,12.507343278686905,-0.13857109526572012,9.9843695780195716e-6,1.5056327351493116e-7];
  let x=x-1.0; let mut a=c[0]; let t=x+g+0.5; for i in 1..9{a+=c[i]/(x+i as f64);} 0.5*(2.0*std::f64::consts::PI).ln()+(x+0.5)*t.ln()-t+a.ln()}
fn scaled_i(n:f64,b:f64)->f64{ // e^{-b} I_n(b)
  let mut s=0.0; for k in 0..20000{ let k=k as f64; let l=(2.0*k+n)*(b/2.0).ln()-lgam(k+1.0)-lgam(k+n+1.0)-b; let t=l.exp(); s+=t; if k>b+50.0 && t<1e-300{break;} } s}
fn main(){
  for &b in &[0.5f64,1.0,2.0,8.0,32.0,100.0,1000.0]{
    let i0=scaled_i(0.0,b); let i1=scaled_i(1.0,b);
    let closed=1.0/(2.0*b)-(i0-i1)/(2.0*(1.0-i0));
    // quadrature s=cos^2 t, ds = 2 sin t cos t dt, t in [0,pi/2]; p=(4/pi) t
    let n=400000; let h=std::f64::consts::FRAC_PI_2/n as f64; let (mut z,mut m)=(0.0,0.0);
    for i in 0..=n{ let t=i as f64*h; let w=if i==0||i==n{1.0}else if i%2==1{4.0}else{2.0};
      let s=t.cos().powi(2); let d=w*t*2.0*t.sin()*t.cos()*(-2.0*b*s).exp(); z+=d; m+=d*s;}
    let q=m/z; let asym=1.0/(2.0*b)-1.0/(4.0*(2.0*std::f64::consts::PI).sqrt()*b.powf(1.5));
    println!("b={b:7.1} closed={closed:.8} quad={q:.8} 1-2Es={:.5} b*Es={:.5} asym2={asym:.8}",1.0-2.0*q,b*q);
  }
}
