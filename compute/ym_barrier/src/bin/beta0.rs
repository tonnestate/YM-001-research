//! Log-divergent a^4 coefficient of the one-loop effective action from the interacting kernel, EXACT via S^3 moments.
//! Delta(p) = p^2 + V1 + V2, V1 = -2i sum_mu p_mu K_mu (linear in A), V2 = -sum K_mu K_mu (+ spin 2adF on 1-forms).
//! a^4 part of tr log: -1/2 tr V2^2/p^4 + tr V1^2 V2/p^6 - 1/4 tr V1^4/p^8; angular moments <p_mu p_nu> = d/4,
//! <p_mu p_nu p_rho p_sig> = (dd+dd+dd)/24. Shell factor 2 pi^2/(2pi)^4 * log(L2/L1) is common and dropped.
//! Gamma = 1/2 tr log Delta_1 - tr log Delta_0 (vector + ghosts). Compare with sum_{mu,nu} tr_adj(adF_{mu nu}^2).
type M=Vec<Vec<f64>>; // real matrices suffice: V1^2 = -4 (p.K)^2 real
fn z(n:usize)->M{vec![vec![0.0;n];n]}
fn mul(a:&M,b:&M)->M{let n=a.len();let mut r=z(n);for i in 0..n{for k in 0..n{if a[i][k]!=0.0{for j in 0..n{r[i][j]+=a[i][k]*b[k][j];}}}}r}
fn add(a:&M,b:&M,s:f64)->M{a.iter().zip(b).map(|(x,y)|x.iter().zip(y).map(|(u,v)|u+s*v).collect()).collect()}
fn tr(a:&M)->f64{(0..a.len()).map(|i|a[i][i]).sum()}
fn cross(v:[f64;3])->M{vec![vec![0.0,-v[2],v[1]],vec![v[2],0.0,-v[0]],vec![-v[1],v[0],0.0]]}
fn kron4(a:&M)->M{let d=a.len();let mut r=z(4*d);for l in 0..4{for i in 0..d{for j in 0..d{r[d*l+i][d*l+j]=a[i][j];}}}r}
/// SU(3) adjoint: (ad T_a)_{bc} = f_{abc}; K = sum_a A^a ad T_a
fn su3_dev(seed:&mut u64)->f64{ let mut f=[[[0.0f64;8];8];8]; let h=3f64.sqrt()/2.0;
  for &(a,b,c,v) in &[(0,1,2,1.0),(0,3,6,0.5),(1,3,5,0.5),(1,4,6,0.5),(2,3,4,0.5),(0,4,5,-0.5),(2,5,6,-0.5),(3,4,7,h),(5,6,7,h)]{
    for (x,y,zz,sg) in [(a,b,c,1.0),(b,c,a,1.0),(c,a,b,1.0),(b,a,c,-1.0),(a,c,b,-1.0),(c,b,a,-1.0)]{ f[x][y][zz]=sg*v; } }
  let mut k:Vec<M>=vec![]; for _ in 0..4{ let mut m=z(8); for a in 0..8{ *seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); let x=((*seed>>11) as f64/(1u64<<53) as f64*2.0-1.0)*2.0; for b in 0..8{for c in 0..8{ m[b][c]+=x*f[a][b][c]; }}} k.push(m); }
  let k=[k[0].clone(),k[1].clone(),k[2].clone(),k[3].clone()];
  let fm=|m:usize,n:usize|add(&mul(&k[m],&k[n]),&mul(&k[n],&k[m]),-1.0); let mut f2=0.0; for m in 0..4{for n in 0..4{f2+=tr(&mul(&fm(m,n),&fm(m,n)));}}
  let k32=[kron4(&k[0]),kron4(&k[1]),kron4(&k[2]),kron4(&k[3])]; let mut spin=z(32); for m in 0..4{for n in 0..4{if m==n{continue;} let x=fm(m,n); for i in 0..8{for j in 0..8{spin[8*m+i][8*n+j]=2.0*x[i][j];}}}}
  let tot=0.5*coef(&k32,&spin)-coef(&k,&z(8)); (tot-11.0/12.0*f2).abs()/(1.0+f2.abs()) }
/// returns a^4 angular coefficient for operator with "K" generators k[mu] (n x n), V2 = -sum KK + extra
fn coef(k:&[M;4],extra:&M)->f64{
  let n=k[0].len(); let mut v2=extra.clone(); for mu in 0..4{v2=add(&v2,&mul(&k[mu],&k[mu]),-1.0);}
  // V1 = -2i p.K  =>  V1^2 = -4 (p.K)^2,  V1^4 = 16 (p.K)^4
  let mut t2=0.0; let mut t4=0.0;
  for mu in 0..4{for nu in 0..4{ if mu==nu { t2+= tr(&mul(&mul(&k[mu],&k[nu]),&v2))/4.0; } }}
  for a in 0..4{for b in 0..4{for c in 0..4{for d in 0..4{
    let w=((a==b&&c==d) as u8+(a==c&&b==d) as u8+(a==d&&b==c) as u8) as f64/24.0; if w==0.0{continue;}
    t4+=w*tr(&mul(&mul(&k[a],&k[b]),&mul(&k[c],&k[d]))); }}}}
  -0.5*tr(&mul(&v2,&v2)) + (-4.0)*t2 - 0.25*16.0*t4 }
fn identity_dev(a:&[[f64;3];4])->f64{ let k3=[cross(a[0]),cross(a[1]),cross(a[2]),cross(a[3])];
  let f=|m:usize,n:usize|add(&mul(&k3[m],&k3[n]),&mul(&k3[n],&k3[m]),-1.0); let mut f2=0.0; for m in 0..4{for n in 0..4{f2+=tr(&mul(&f(m,n),&f(m,n)));}}
  let k12=[kron4(&k3[0]),kron4(&k3[1]),kron4(&k3[2]),kron4(&k3[3])]; let mut spin=z(12); for m in 0..4{for n in 0..4{if m==n{continue;} let fm=f(m,n); for i in 0..3{for j in 0..3{spin[3*m+i][3*n+j]=2.0*fm[i][j];}}}}
  let tot=0.5*coef(&k12,&spin)-coef(&k3,&z(3)); (tot-11.0/12.0*f2).abs()/(1.0+f2.abs()) }
fn main(){
  let mut seed=99u64; let mut worst=0.0f64; for _ in 0..10000{ let mut a=[[0.0;3];4]; for mu in 0..4{for c in 0..3{seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); a[mu][c]=((seed>>11) as f64/(1u64<<53) as f64*2.0-1.0)*3.0;}} worst=worst.max(identity_dev(&a)); }
  let mut w3=0.0f64; for _ in 0..300{ w3=w3.max(su3_dev(&mut seed)); }
  println!("SU(3): identity over 300 random backgrounds: max rel deviation = {w3:.3e}");
  println!("identity total = 11/12 sum trF^2 over 10000 random backgrounds |A|<=3: max rel deviation = {worst:.3e}");
  let bgs:[(&str,[[f64;3];4]);4]=[("NA xy",[[1.0,0.0,0.0],[0.0,1.0,0.0],[0.0;3],[0.0;3]]),("NA T136",[[1.0,0.0,0.0],[0.0,1.0,0.0],[0.0,0.0,0.5],[0.3,0.0,0.3]]),
    ("NA rand",[[0.62,-0.31,0.9],[-0.4,0.75,0.1],[0.2,0.33,-0.81],[0.55,0.05,0.27]]),("abelian",[[0.0,0.0,1.0],[0.0,0.0,1.0],[0.0,0.0,0.5],[0.0,0.0,0.42]])];
  for (name,a) in bgs{
    let k3=[cross(a[0]),cross(a[1]),cross(a[2]),cross(a[3])];
    let f=|m:usize,n:usize|add(&mul(&k3[m],&k3[n]),&mul(&k3[n],&k3[m]),-1.0);
    let mut f2=0.0; for m in 0..4{for n in 0..4{ f2+=tr(&mul(&f(m,n),&f(m,n))); }} // sum tr_adj F^2 (<= 0)
    let c0=coef(&k3,&z(3));                                   // tr log(-D^2), adjoint scalar
    let k12=[kron4(&k3[0]),kron4(&k3[1]),kron4(&k3[2]),kron4(&k3[3])];
    let mut spin=z(12); for m in 0..4{for n in 0..4{ if m==n{continue;} let fm=f(m,n); for i in 0..3{for j in 0..3{ spin[3*m+i][3*n+j]=2.0*fm[i][j]; }}}}
    let c1=coef(&k12,&spin); let c1d=coef(&k12,&z(12));
    let dia=0.5*c1d-c0; let para=0.5*(c1-c1d); let tot=0.5*c1-c0;
    println!("{name}: sum trF^2={f2:.6}, dia={dia:.6}, para={para:.6}, total={tot:.6} | para/dia={:.6}, total/dia={:.6}, dia/trF2={:.6}",
      if dia!=0.0{para/dia}else{f64::NAN}, if dia!=0.0{tot/dia}else{f64::NAN}, if f2!=0.0{dia/f2}else{f64::NAN});
  }
}
