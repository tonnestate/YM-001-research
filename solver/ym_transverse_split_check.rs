// check: for k in R^3\{0}, A ⊥ k:  sum_j T_j >= |A|^2, where T_j = |A_{-j}|^2 - (A_{-j}.k_{-j})^2/|k_{-j}|^2 (0-term if k_{-j}=0)
fn main(){ let mut s=88172645463325252u64; let mut r=||{s^=s<<13;s^=s>>7;s^=s<<17;(s>>11) as f64/(1u64<<53) as f64*2.0-1.0};
  let mut mn=f64::INFINITY; let mut mx=0.0f64;
  for it in 0..2_000_000{ let sc=if it%3==0{1e-4}else{1.0};
    let k=[r(),r()*sc,r()*if it%2==0{sc}else{1.0}]; let a0=[r(),r(),r()];
    let kk:f64=k.iter().map(|x|x*x).sum(); let d:f64=(0..3).map(|i|a0[i]*k[i]).sum();
    let a:Vec<f64>=(0..3).map(|i|a0[i]-d*k[i]/kk).collect(); let aa:f64=a.iter().map(|x|x*x).sum(); if aa<1e-12{continue;}
    let mut t=0.0; for j in 0..3{ let idx:Vec<usize>=(0..3).filter(|&i|i!=j).collect();
      let am:f64=idx.iter().map(|&i|a[i]*a[i]).sum(); let km:f64=idx.iter().map(|&i|k[i]*k[i]).sum(); let ak:f64=idx.iter().map(|&i|a[i]*k[i]).sum();
      t+= if km>0.0 {am-ak*ak/km} else {am}; }
    let q=t/aa; mn=mn.min(q); mx=mx.max(q); }
  println!("sum_j T_j / |A^T|^2 : min={mn:.6} max={mx:.6}"); }
