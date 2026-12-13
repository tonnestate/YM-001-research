// D128-D130 control: curve 37a (y^2+y=x^3-x, non-CM). a_p via Legendre sums; Sato-Tate moments,
// prime-average of Z(h) vs Haar 2 I1(|h|)/|h|, and W_inf angle discrepancy delta_X.
fn powm(mut b:u64,mut e:u64,m:u64)->u64{let mut r=1;b%=m;while e>0{if e&1==1{r=r*b%m;}b=b*b%m;e>>=1;}r}
fn main(){let xmax=30000u64;let mut sieve=vec![true;(xmax+1) as usize];let mut th=vec![];
 let (mut m2,mut m4,mut n)=(0f64,0f64,0f64);
 for p in 2..=xmax{if !sieve[p as usize]{continue;}let mut k=p*p;while k<=xmax{sieve[k as usize]=false;k+=p;}
  if p==2||p==37{continue;}
  // squares table via Euler criterion is O(p log p); use QR table
  let mut qr=vec![false;p as usize];for y in 1..p{qr[(y*y%p) as usize]=true;}
  let mut s:i64=0;for x in 0..p{let v=((4*x%p*x%p*x%p)+p*4-4*x%p+1)%p; if v!=0{ if qr[v as usize]{s+=1}else{s-=1} }}
  let ap=-s;let x=ap as f64/(2.0*(p as f64).sqrt());let _=powm;
  m2+=x*x;m4+=x.powi(4);n+=1.0;th.push(x.clamp(-1.0,1.0).acos());}
 println!("primes={} E x^2={:.4} (1/4) E x^4={:.4} (1/8)",n,m2/n,m4/n);
 // Z(h) for h=(h0,|hv|)
 for (h0,hv) in [(1.0f64,1.0f64),(3.0,2.0)]{let mut z=0.0;for &t in &th{let x=t.cos();let r=(1.0-x*x).max(0.0).sqrt();let a=hv*r;z+=(h0*x).exp()*if a>1e-12{a.sinh()/a}else{1.0};}z/=n;
  let h=(h0*h0+hv*hv).sqrt();let mut i1=0.0;let mut term=h/2.0;for k in 0..60{i1+=term;term*=(h/2.0).powi(2)/((k+1) as f64*(k+2) as f64);}
  println!("h=({h0},{hv}): prime avg Z={:.5}, Haar 2I1(|h|)/|h|={:.5}",z,2.0*i1/h);}
 // W_inf: sorted empirical angles vs Sato-Tate quantiles F(t)=(t - sin t cos t)/pi
 th.sort_by(|a,b|a.partial_cmp(b).unwrap());let nn=th.len();let mut d=0f64;
 for (i,&t) in th.iter().enumerate(){for u in [i as f64/nn as f64,(i+1) as f64/nn as f64]{let (mut lo,mut hi)=(0.0,std::f64::consts::PI);for _ in 0..60{let m=0.5*(lo+hi);if (m-m.sin()*m.cos())/std::f64::consts::PI<u{lo=m}else{hi=m}}d=d.max((t-lo).abs());}}
 println!("delta_X (W_inf angle) = {:.4}; needed for 768*beta*n^4*delta<0.01 at beta=2,n=2: delta<{:.2e}",d,0.01/(768.0*2.0*16.0));}
