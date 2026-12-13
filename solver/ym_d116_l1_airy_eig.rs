// Lowest eigenvalues of -u'' + r u + l(l+1)/r^2 u on (0,R), u(0)=u(R)=0, FD + Sturm bisection.
fn count_below(d:&[f64],off:f64,x:f64)->usize{let mut c=0;let mut q=1.0f64;for (i,&di) in d.iter().enumerate(){q=di-x-if i==0{0.0}else{off*off/q};if q==0.0{q=1e-300;}if q<0.0{c+=1;}}c}
fn eig(l:f64,k:usize)->f64{let n=200000;let rmax=20.0;let h=rmax/(n as f64+1.0);
 let d:Vec<f64>=(1..=n).map(|i|{let r=i as f64*h;2.0/(h*h)+r+l*(l+1.0)/(r*r)}).collect();
 let off=-1.0/(h*h);let(mut a,mut b)=(0.0,20.0);for _ in 0..80{let m=0.5*(a+b);if count_below(&d,off,m)>k{b=m}else{a=m}}0.5*(a+b)}
fn main(){println!("l=0 n=1 {:.6} (|a1|=2.338107)",eig(0.0,0));println!("l=0 n=2 {:.6} (|a2|=4.087949)",eig(0.0,1));
 let e1=eig(1.0,0);println!("l=1 n=1 {:.6} (bound 3.245063)",e1);
 println!("E_rot true = {:.6}, E_rad = {:.6}",2.338107/2.0+e1,(2.0*2.338107+4.087949)/2.0);}
