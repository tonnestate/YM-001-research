// Reference-system check: 1D half-filled Hubbard charge gap (Lieb-Wu / Ovchinnikov 1970)
// Delta_c = U - 4t + 8t * int_0^inf J1(w) / (w (1 + exp(w U/(2t)))) dw, vs weak-coupling (8/pi) sqrt(Ut) exp(-2 pi t/U).
use std::f64::consts::PI;
fn j1(x:f64)->f64{ // J1(x) = (1/pi) int_0^pi cos(tau - x sin tau) dtau, Simpson
 let n=4000;let h=PI/n as f64;let mut s=0.0;for k in 0..=n{let t=k as f64*h;let f=(t-x*t.sin()).cos();s+=f*if k==0||k==n{1.0}else if k%2==1{4.0}else{2.0};}s*h/(3.0*PI)}
fn gap(u:f64)->f64{let c=u/2.0;let wmax=60.0/c+40.0;let h=0.005;let n=(wmax/h) as usize;let mut s=0.0;
 for k in 1..=n{let w=k as f64*h;let f=j1(w)/(w*(1.0+(c*w).exp()));s+=f*if k==n{0.5}else{1.0};}
 s+=0.5*0.25; // w=0 endpoint, half weight, limit 1/4
 u-4.0+8.0*s*h}
fn main(){for &u in &[8.0,4.0,2.0,1.5,1.0]{let d=gap(u);let a=8.0/PI*u.sqrt()*(-2.0*PI/u).exp();println!("U/t={u}: Delta_c={d:.6e}  asympt={a:.6e}  ratio={:.4}",d/a);}}
