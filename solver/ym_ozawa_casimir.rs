// Check sum_ab Q_ab^2 = 2/3 C^2 - 1/2 C and C^2-3/4C = 3/2 sum Q^2 on spin-j irreps.
type C=(f64,f64);
fn mul(a:&Vec<Vec<C>>,b:&Vec<Vec<C>>)->Vec<Vec<C>>{let n=a.len();let mut r=vec![vec![(0.,0.);n];n];
 for i in 0..n{for k in 0..n{let x=a[i][k];if x==(0.,0.){continue}for j in 0..n{let y=b[k][j];r[i][j].0+=x.0*y.0-x.1*y.1;r[i][j].1+=x.0*y.1+x.1*y.0;}}}r}
fn add(a:&Vec<Vec<C>>,b:&Vec<Vec<C>>,s:f64)->Vec<Vec<C>>{a.iter().zip(b).map(|(r,q)|r.iter().zip(q).map(|(x,y)|(x.0+s*y.0,x.1+s*y.1)).collect()).collect()}
fn main(){for tj in 1..=6{let j=tj as f64/2.;let n=tj+1;
 let m:Vec<f64>=(0..n).map(|k|j-k as f64).collect();
 let z=vec![vec![(0.,0.);n];n];let (mut jx,mut jy,mut jz)=(z.clone(),z.clone(),z.clone());
 for k in 0..n{jz[k][k]=(m[k],0.);}
 for k in 1..n{let mm=m[k];let c=((j-mm)*(j+mm+1.)).sqrt();// J+ |m> = c|m+1>, row k-1 col k
  jx[k-1][k].0+=c/2.;jx[k][k-1].0+=c/2.;jy[k-1][k].1-=c/2.;jy[k][k-1].1+=c/2.;}
 let js=[jx,jy,jz];let mut cc=z.clone();for a in 0..3{cc=add(&cc,&mul(&js[a],&js[a]),1.);}
 let mut sq=z.clone();
 for a in 0..3{for b in 0..3{let mut q=add(&mul(&js[a],&js[b]),&mul(&js[b],&js[a]),1.);q=q.iter().map(|r|r.iter().map(|x|(x.0/2.,x.1/2.)).collect()).collect();
  if a==b{q=add(&q,&cc,-1./3.);} sq=add(&sq,&mul(&q,&q),1.);}}
 let rhs=add(&mul(&cc,&cc),&cc,0.); let target=add(&rhs.iter().map(|r|r.iter().map(|x|(x.0*2./3.,x.1*2./3.)).collect()).collect(),&cc,-0.5);
 let err=sq.iter().zip(&target).flat_map(|(r,q)|r.iter().zip(q).map(|(x,y)|((x.0-y.0).abs()+(x.1-y.1).abs()))).fold(0.,f64::max);
 println!("j={j}: C={:.4}  max|sumQ^2-(2/3C^2-C/2)|={err:.2e}",cc[0][0].0);}}
