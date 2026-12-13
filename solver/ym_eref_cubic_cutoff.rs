fn main(){ for &kk in &[8i64,32,96]{ let (mut num,mut den)=(0.0f64,0.0f64);
 for a in -kk..=kk{for b in -kk..=kk{for c in -kk..=kk{ if a==0&&b==0&&c==0{continue;}
  let k=[a as f64,b as f64,c as f64]; let n2:f64=k.iter().map(|x|x*x).sum(); let n=n2.sqrt();
  let s:f64=(0..3).map(|j|(n2-k[j]*k[j]).sqrt()).sum(); den+=n; num+=s/(2.0*2f64.sqrt()); }}}
 println!("K={kk}: E_ref/E0free = {:.5}, deficit = {:.5}",num/den,1.0-num/den);} }
