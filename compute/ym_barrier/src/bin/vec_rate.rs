//! Full 4D one-form effective coarse kernel with spin term and block constraint (all 12 dof: 4 Lorentz x 3 colour):
//!   W(kc) = sum_n Q(q_n) H(q_n)^{-1} Q(q_n)^dag,  H_eff = (W + 1/k)^{-1}   (Gaussian integral of the fine field at penalty k;
//!   valid in the stable domain H + k Q^dag Q > 0, see stab.rs). H(q) = sum_mu X_mu^dag X_mu (x) 1_4 + 2 s adF.
use std::f64::consts::PI;
type Cx=(f64,f64);
fn cm(a:Cx,b:Cx)->Cx{(a.0*b.0-a.1*b.1,a.0*b.1+a.1*b.0)}
type Mat=Vec<Vec<Cx>>;
fn zeros(n:usize)->Mat{vec![vec![(0.0,0.0);n];n]}
fn eye(n:usize)->Mat{let mut m=zeros(n);for i in 0..n{m[i][i]=(1.0,0.0);}m}
fn mul(a:&Mat,b:&Mat)->Mat{let n=a.len();let mut r=zeros(n);for i in 0..n{for k in 0..n{let x=a[i][k];if x==(0.0,0.0){continue;}for j in 0..n{let y=cm(x,b[k][j]);r[i][j].0+=y.0;r[i][j].1+=y.1;}}}r}
fn dag(a:&Mat)->Mat{let n=a.len();let mut r=zeros(n);for i in 0..n{for j in 0..n{r[i][j]=(a[j][i].0,-a[j][i].1);}}r}
fn inv(a:&Mat)->Mat{let n=a.len();let mut m=a.clone();let mut r=eye(n);
  for c in 0..n{let p=(c..n).max_by(|&i,&j|{let f=|z:Cx|z.0*z.0+z.1*z.1;f(m[i][c]).partial_cmp(&f(m[j][c])).unwrap()}).unwrap();m.swap(c,p);r.swap(c,p);
    let d=m[c][c];let dn=d.0*d.0+d.1*d.1;let di=(d.0/dn,-d.1/dn);for j in 0..n{m[c][j]=cm(m[c][j],di);r[c][j]=cm(r[c][j],di);}
    for i in 0..n{if i==c{continue;}let f=m[i][c];if f==(0.0,0.0){continue;}for j in 0..n{let x=cm(f,m[c][j]);m[i][j].0-=x.0;m[i][j].1-=x.1;let y=cm(f,r[c][j]);r[i][j].0-=y.0;r[i][j].1-=y.1;}}}r}
fn cross(v:[f64;3])->[[f64;3];3]{[[0.0,-v[2],v[1]],[v[2],0.0,-v[0]],[-v[1],v[0],0.0]]}
fn rot(v:[f64;3])->Mat{let t=(v[0]*v[0]+v[1]*v[1]+v[2]*v[2]).sqrt();let mut r=eye(3);if t==0.0{return r;}
  let k=cross([v[0]/t,v[1]/t,v[2]/t]);for i in 0..3{for j in 0..3{let mut k2=0.0;for l in 0..3{k2+=k[i][l]*k[l][j];}r[i][j].0+=t.sin()*k[i][j]+(1.0-t.cos())*k2;}}r}
fn heff(m:usize,kc:[f64;4],a:&[[f64;3];4],kpen:f64,s:f64)->Mat{
  let mf=m as f64; let hh=(m as i64-1)/2;
  let ks:Vec<[[f64;3];3]>=(0..4).map(|mu|cross(a[mu])).collect();
  let mut adf=vec![vec![[[0.0;3];3];4];4]; for mu in 0..4{for nu in 0..4{for i in 0..3{for j in 0..3{for l in 0..3{adf[mu][nu][i][j]+=ks[mu][i][l]*ks[nu][l][j]-ks[nu][i][l]*ks[mu][l][j];}}}}}
  let tabs:Vec<Vec<(Mat,Mat)>>=(0..4).map(|mu|{let r=rot([a[mu][0]/mf,a[mu][1]/mf,a[mu][2]/mf]);(0..m).map(|n|{
    let q=kc[mu]+2.0*PI*n as f64; let z=((q/mf).cos(),(q/mf).sin()); let mut b=r.clone(); for row in b.iter_mut(){for x in row.iter_mut(){*x=cm(*x,z);}}
    let bi=dag(&b); let mut p=eye(3); for _ in 0..hh{p=mul(&p,&bi);} let mut sm=zeros(3); for _ in 0..m{for i in 0..3{for j in 0..3{sm[i][j].0+=p[i][j].0/mf;sm[i][j].1+=p[i][j].1/mf;}} p=mul(&p,&b);}
    let mut x=b.clone(); for i in 0..3{x[i][i].0-=1.0;} for row in x.iter_mut(){for v in row.iter_mut(){v.0*=mf;v.1*=mf;}}
    (sm,mul(&dag(&x),&x))}).collect()}).collect();
  let w=std::thread::scope(|sc|{let hs:Vec<_>=(0..m).map(|n0|{let (tabs,adf)=(&tabs,&adf);sc.spawn(move||{
    let mut w=zeros(12);
    for n1 in 0..m{let q01=mul(&tabs[0][n0].0,&tabs[1][n1].0);for n2 in 0..m{let q012=mul(&q01,&tabs[2][n2].0);for n3 in 0..m{
      let q3=mul(&q012,&tabs[3][n3].0); let mut lap=zeros(3); for (mu,n) in [(0,n0),(1,n1),(2,n2),(3,n3)]{for i in 0..3{for j in 0..3{lap[i][j].0+=tabs[mu][n].1[i][j].0;lap[i][j].1+=tabs[mu][n].1[i][j].1;}}}
      let mut h=zeros(12); let mut qb=zeros(12);
      for l in 0..4{for i in 0..3{for j in 0..3{h[3*l+i][3*l+j]=lap[i][j];qb[3*l+i][3*l+j]=q3[i][j];}}}
      for mu in 0..4{for nu in 0..4{if mu==nu{continue;}for i in 0..3{for j in 0..3{h[3*mu+i][3*nu+j].0+=2.0*s*adf[mu][nu][i][j];}}}}
      let t=mul(&mul(&qb,&inv(&h)),&dag(&qb)); for i in 0..12{for j in 0..12{w[i][j].0+=t[i][j].0;w[i][j].1+=t[i][j].1;}}
    }}} w})}).collect(); hs.into_iter().fold(zeros(12),|mut a,h|{let b=h.join().unwrap();for i in 0..12{for j in 0..12{a[i][j].0+=b[i][j].0;a[i][j].1+=b[i][j].1;}}a})});
  let mut w=w; for i in 0..12{w[i][i].0+=1.0/kpen;} inv(&w) }
fn eigs(a:&Mat)->Vec<f64>{ // Hermitian -> real symmetric 2n embedding, cyclic Jacobi; eigenvalues appear twice
  let n=a.len(); let m=2*n; let mut b=vec![vec![0.0;m];m];
  for i in 0..n{for j in 0..n{b[i][j]=a[i][j].0;b[i+n][j+n]=a[i][j].0;b[i][j+n]=-a[i][j].1;b[i+n][j]=a[i][j].1;}}
  for _ in 0..60{ for p in 0..m{for q in p+1..m{ if b[p][q].abs()<1e-14{continue;} let th=(b[q][q]-b[p][p])/(2.0*b[p][q]);
    let t=if th==0.0{1.0}else{th.signum()/(th.abs()+(th*th+1.0).sqrt())}; let c=1.0/(t*t+1.0).sqrt(); let s=t*c;
    for k in 0..m{let (x,y)=(b[k][p],b[k][q]);b[k][p]=c*x-s*y;b[k][q]=s*x+c*y;} for k in 0..m{let (x,y)=(b[p][k],b[q][k]);b[p][k]=c*x-s*y;b[q][k]=s*x+c*y;} }}}
  let mut e:Vec<f64>=(0..m).map(|i|b[i][i]).collect(); e.sort_by(|x,y|x.partial_cmp(y).unwrap()); e.into_iter().step_by(2).collect() }
fn fro(a:&Mat)->f64{a.iter().flatten().map(|z|z.0*z.0+z.1*z.1).sum::<f64>().sqrt()}
fn main(){
  if std::env::args().nth(1).as_deref()==Some("deep"){ let a=[[0.7,0.0,0.0],[0.0,0.7,0.0],[0.0;3],[0.0;3]]; let kc=[0.4,0.28,0.16,0.08];
    for (n,aa) in [("free",[[0.0;3];4]),("NA xy a=0.7",a)]{ let h:Vec<Mat>=[9usize,27,81].iter().map(|&m|heff(m,kc,&aa,4.0,1.0)).collect();
      let d=|x:&Mat,y:&Mat|fro(&x.iter().zip(y).map(|(r,q)|r.iter().zip(q).map(|(u,v)|(u.0-v.0,u.1-v.1)).collect()).collect());
      println!("{n}: D(9)={:.4e} D(27)={:.4e} D27/D9={:.5}",d(&h[0],&h[1]),d(&h[1],&h[2]),d(&h[1],&h[2])/d(&h[0],&h[1])); } return; }
  let kpen=4.0; let kc=[0.4,0.28,0.16,0.08];
  let cases:[(&str,f64,[[f64;3];4]);5]=[("free",1.0,[[0.0;3];4]),("NA xy a=0.7 s=+",1.0,[[0.7,0.0,0.0],[0.0,0.7,0.0],[0.0;3],[0.0;3]]),
    ("NA xy a=0.7 s=-",-1.0,[[0.7,0.0,0.0],[0.0,0.7,0.0],[0.0;3],[0.0;3]]),("NA T136 a=0.7",1.0,[[0.7,0.0,0.0],[0.0,0.7,0.0],[0.0,0.0,0.35],[0.21,0.0,0.21]]),
    ("abelian a=0.7",1.0,[[0.0,0.0,0.7],[0.0,0.0,0.7],[0.0,0.0,0.35],[0.0,0.0,0.3]])];
  for (n,s,a) in cases{ for kk in [kc,[0.0;4]]{ if n=="free"&&kk==[0.0;4]{continue;}
    let h:Vec<Mat>=[3usize,9,27].iter().map(|&m|heff(m,kk,&a,kpen,s)).collect();
    let d1=fro(&h[0].iter().zip(&h[1]).map(|(x,y)|x.iter().zip(y).map(|(u,v)|(u.0-v.0,u.1-v.1)).collect()).collect());
    let d2=fro(&h[1].iter().zip(&h[2]).map(|(x,y)|x.iter().zip(y).map(|(u,v)|(u.0-v.0,u.1-v.1)).collect()).collect());
    let e=eigs(&h[2]); println!("{n} kc={:?}: |H_eff|={:.5e}, D(3)={d1:.4e}, D(9)={d2:.4e}, D9/D3={:.5}, M=27 lam_min={:.4}, n_neg={}",kk,fro(&h[2]),d2/d1,e[0],e.iter().filter(|&&x|x<0.0).count()); } }
}
