// D123 check: 0 <= x cosh2x/sinh x - 1 - 11/6 x^2 <= 10/13 x^4 on (0,1]; fails beyond? ; c_n series check
fn f(x:f64)->f64{x*(2.0*x).cosh()/x.sinh()-1.0-11.0/6.0*x*x}
fn main(){let mut mn=f64::MAX;let mut mx=0f64;for i in 1..=100000{let x=i as f64*1e-5;let r=f(x)/x.powi(4);if x>0.05{mn=mn.min(r);}mx=mx.max(r);}
 println!("on [0.05,1]: min f/x^4={:.6} (127/360={:.6}), max={:.6} (10/13={:.6})",mn,127.0/360.0,mx,10.0/13.0);
 for x in [1.5f64,2.0,3.0]{println!("x={x}: f/x^4={:.4}",f(x)/x.powi(4));}
 let mut s=0.0;let mut fa=1.0f64;for n in 1..40{fa*=(2*n-1) as f64*(2*n) as f64;let c=(4f64.powi(n)-1.0/(2*n+1) as f64-11.0*n as f64/3.0)/fa;if n>=2{s+=c;}if n<=3{println!("c_{n}={c:.6}");}}
 println!("sum c_n (n>=2) = {s:.6} <= 10/13");
 let b=5.0/(104.0*std::f64::consts::PI.powi(2));for a in [0.1f64,0.01,0.001,0.0001]{println!("a={a}: bound {:.3e} (b=1)",b*a.powi(4));}}
