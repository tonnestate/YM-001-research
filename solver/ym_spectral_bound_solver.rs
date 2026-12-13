// YM-001 certified spectral-bound solver (v0.1 of the rebuilt quantum solver).
// Implements the owner's spec (3 Dec 2026):
//  (1) V0.2 moment reconstruction  M_k=V*H^kV, S=M2^{1/2}M1^{-1}M2^{1/2}, Sigma=M2^{-1/2}M3 M2^{-1/2}-S.
//  (2) Krylov UPPER bound on the gap from T=exp(-tau H):
//        G_ij=V* T^{i+j} V, K_ij=V* T^{i+j+1} V, lambda_n=max c*Kc/c*Gc, m_G <= -ln(lambda_n)/tau.
//  (3) LOWER-bound / certification machinery: BB* = P T^2 P - (P T P)^2,
//        a=||PTP||, b=||B||, d=||QTQ||;  ||T|| <= (a+d+sqrt((a-d)^2+4b^2))/2;
//        gap certified iff a<1, d<1, b^2 < (1-a)(1-d).
// Honesty: d=||QTQ|| needs the complement; here it is COMPUTED in a finite diagonal model,
//   but for real YM it must come from the nonabelian structure and may NOT be assumed.
// Test spectra = owner's exact 4-moment counter-witness: mu1 (gap 1) and mu2 (gap 0),
//   which share M0..M3 exactly. The solver must (a) reproduce identical S,Sigma,r^2,
//   (b) separate them via the Krylov upper bound, (c) refuse to certify the gapless mu2.
// NO external crates. All computation in Rust (permanent owner directive).

type Mat = Vec<Vec<f64>>;
fn zeros(r:usize,c:usize)->Mat{vec![vec![0.0;c];r]}
fn eye(n:usize)->Mat{let mut a=zeros(n,n);for i in 0..n{a[i][i]=1.0;}a}
fn matmul(a:&Mat,b:&Mat)->Mat{let(r,k,c)=(a.len(),b.len(),b[0].len());let mut o=zeros(r,c);
    for i in 0..r{for p in 0..k{let v=a[i][p];if v!=0.0{for j in 0..c{o[i][j]+=v*b[p][j];}}}}o}
fn transpose(a:&Mat)->Mat{let(r,c)=(a.len(),a[0].len());let mut o=zeros(c,r);
    for i in 0..r{for j in 0..c{o[j][i]=a[i][j];}}o}
fn jacobi(a_in:&Mat)->(Vec<f64>,Mat){
    let n=a_in.len();let mut a=a_in.clone();let mut v=eye(n);
    for _ in 0..200{let mut off=0.0;for p in 0..n{for q in p+1..n{off+=a[p][q]*a[p][q];}}
        if off<1e-30{break;}
        for p in 0..n{for q in p+1..n{ if a[p][q].abs()<1e-300{continue;}
            let th=(a[q][q]-a[p][p])/(2.0*a[p][q]);
            let t=th.signum()/(th.abs()+(th*th+1.0).sqrt());
            let c=1.0/(t*t+1.0).sqrt();let s=t*c;
            for i in 0..n{let aip=a[i][p];let aiq=a[i][q];a[i][p]=c*aip-s*aiq;a[i][q]=s*aip+c*aiq;}
            for i in 0..n{let api=a[p][i];let aqi=a[q][i];a[p][i]=c*api-s*aqi;a[q][i]=s*api+c*aqi;}
            for i in 0..n{let vip=v[i][p];let viq=v[i][q];v[i][p]=c*vip-s*viq;v[i][q]=s*vip+c*viq;}
        }}}
    let mut ev=vec![0.0;n];for i in 0..n{ev[i]=a[i][i];}(ev,v)
}
fn symfun(a:&Mat,f:&dyn Fn(f64)->f64)->Mat{let(ev,q)=jacobi(a);let n=a.len();let mut d=zeros(n,n);
    for i in 0..n{d[i][i]=f(ev[i]);}matmul(&matmul(&q,&d),&transpose(&q))}
fn invsqrtm(a:&Mat)->Mat{symfun(a,&|x|1.0/x.sqrt())}
fn topeig(a:&Mat)->f64{let(ev,_)=jacobi(a);ev.iter().cloned().fold(f64::NEG_INFINITY,f64::max)}

// --- spectral model: v has component sqrt(w_i) on eigenvalue E_i of H=diag(E) ---
struct Model{e:Vec<f64>,w:Vec<f64>}
impl Model{
    fn tmom(&self,p:usize,tau:f64)->f64{ // <v, exp(-tau H)^p v> = sum w_i exp(-tau p E_i)
        self.e.iter().zip(&self.w).map(|(&e,&w)| w*(-tau*(p as f64)*e).exp()).sum()}
    fn hmom(&self,k:u32)->f64{ self.e.iter().zip(&self.w).map(|(&e,&w)| w*e.powi(k as i32)).sum()}
    fn gap(&self)->f64{ self.e.iter().cloned().filter(|&e|e>1e-9).fold(f64::INFINITY,f64::min)}
}

// generalized top eigenvalue of (K,G): max c*Kc/c*Gc, G SPD
fn gen_top(kk:&Mat,g:&Mat)->f64{let gi=invsqrtm(g);topeig(&matmul(&matmul(&gi,kk),&gi))}

fn solve(name:&str,m:&Model,tau:f64){
    println!("================ {} ================",name);
    println!("true gap = {:.4}", m.gap());
    // (1) V0.2 scalar reconstruction from H-moments
    let (m0,m1,m2,m3)=(m.hmom(0),m.hmom(1),m.hmom(2),m.hmom(3));
    let s=m2/m1; let sig=m3/m2 - s; let r2=m2*m0/(m1*m1)-1.0;
    println!("M0..M3 = {:.4} {:.4} {:.4} {:.4}   S={:.4}  Sigma={:.4}  r^2={:.4}",m0,m1,m2,m3,s,sig,r2);
    // (2) Krylov upper bound
    print!("Krylov upper bound m_G <= -ln(lambda_n)/tau : ");
    for n in 1..=7usize {
        let dim=n+1;
        let mut g=zeros(dim,dim); let mut kk=zeros(dim,dim);
        for i in 0..dim{for j in 0..dim{g[i][j]=m.tmom(i+j,tau); kk[i][j]=m.tmom(i+j+1,tau);}}
        // guard against G near-singular
        let (gev,_)=jacobi(&g);
        let gmin=gev.iter().cloned().fold(f64::INFINITY,f64::min);
        if gmin<1e-11 { print!("[n>={} ill-conditioned, stop] ",n); break; }
        let lam=gen_top(&kk,&g);
        print!("n={}:{:.4}  ",n,-lam.ln()/tau);
    }
    println!();
    // (3) certification in the finite diagonal model
    let dimh=m.e.len();
    let tvec:Vec<f64>=m.e.iter().map(|&e|(-tau*e).exp()).collect();
    let mut last_kdim=0usize;
    for nkry in [4usize,8,16] {
        // build Krylov basis q_0..q_nkry (full space), MGS
        let mut basis:Vec<Vec<f64>>=Vec::new();
        for k in 0..=nkry {
            let mut vk:Vec<f64>=(0..dimh).map(|i| m.w[i].sqrt()*tvec[i].powi(k as i32)).collect();
            for q in &basis {
                let dot:f64=(0..dimh).map(|i|q[i]*vk[i]).sum();
                for i in 0..dimh{vk[i]-=dot*q[i];}
            }
            let nrm:f64=(0..dimh).map(|i|vk[i]*vk[i]).sum::<f64>().sqrt();
            if nrm<1e-9 {break;}
            for i in 0..dimh{vk[i]/=nrm;}
            basis.push(vk);
        }
        let kdim=basis.len();
        if kdim==last_kdim { continue; } last_kdim=kdim;
        // Tqq, T2qq in basis
        let mut tqq=zeros(kdim,kdim); let mut t2qq=zeros(kdim,kdim);
        for a in 0..kdim{for b in 0..kdim{
            let mut s1=0.0;let mut s2=0.0;
            for i in 0..dimh{ s1+=basis[a][i]*tvec[i]*basis[b][i]; s2+=basis[a][i]*tvec[i]*tvec[i]*basis[b][i]; }
            tqq[a][b]=s1; t2qq[a][b]=s2;
        }}
        let a_norm=topeig(&tqq);
        let bbstar=sub(&t2qq,&matmul(&tqq,&tqq));
        let b2=topeig(&bbstar).max(0.0);
        // d = ||QTQ|| via matrix-free power iteration, Q=I-P, P=sum|q><q|
        let d_norm=qtq_topeig(&basis,&tvec,dimh);
        let norm_bound=0.5*(a_norm+d_norm+((a_norm-d_norm).powi(2)+4.0*b2).sqrt());
        let certified = a_norm<1.0 && d_norm<1.0 && b2 < (1.0-a_norm)*(1.0-d_norm);
        println!("  Krylov dim {:>2}: a=||PTP||={:.5}  b^2={:.3e}  d=||QTQ||={:.5}  ||T||<= {:.5}  gap-certified: {}",
                 kdim,a_norm,b2,d_norm,norm_bound, if certified{"YES"}else{"no"});
    }
    println!();
}
fn sub(a:&Mat,b:&Mat)->Mat{let(r,c)=(a.len(),a[0].len());let mut o=zeros(r,c);
    for i in 0..r{for j in 0..c{o[i][j]=a[i][j]-b[i][j];}}o}

// top eigenvalue of QTQ, Q=I-P, P projects onto span(basis). T=diag(tvec). Power iteration.
fn qtq_topeig(basis:&Vec<Vec<f64>>,tvec:&Vec<f64>,dim:usize)->f64{
    let proj=|x:&Vec<f64>|->Vec<f64>{ // P x
        let mut out=vec![0.0;dim];
        for q in basis{let dot:f64=(0..dim).map(|i|q[i]*x[i]).sum();for i in 0..dim{out[i]+=dot*q[i];}}
        out};
    let apply=|x:&Vec<f64>|->Vec<f64>{ // QTQ x = (I-P) T (I-P) x
        let px=proj(x); let u:Vec<f64>=(0..dim).map(|i|x[i]-px[i]).collect();
        let w:Vec<f64>=(0..dim).map(|i|tvec[i]*u[i]).collect();
        let pw=proj(&w); (0..dim).map(|i|w[i]-pw[i]).collect()};
    // start random-ish, orthogonal to basis
    let mut x:Vec<f64>=(0..dim).map(|i|(i as f64*0.9+0.3).sin()).collect();
    let mut lam=0.0;
    for _ in 0..1500{
        let y=apply(&x); let nrm:f64=(0..dim).map(|i|y[i]*y[i]).sum::<f64>().sqrt();
        if nrm<1e-14{return 0.0;}
        for i in 0..dim{x[i]=y[i]/nrm;}
        lam=nrm;
    }
    lam
}

fn main(){
    let tau=1.0;
    // mu1: masses 1/4 at E=1,2,3,4  -> gap 1
    let mu1=Model{e:vec![1.0,2.0,3.0,4.0], w:vec![0.25;4]};
    // mu2: continuous (E/5) on (0,1) + point masses 127,714,291,488 /1800 at E=1..4 -> gap 0
    let ng=400usize; let mut e2=Vec::new(); let mut w2=Vec::new();
    for mct in 1..=ng { let e=(mct as f64-0.5)/ng as f64; e2.push(e); w2.push((e/5.0)*(1.0/ng as f64)); }
    for (e,num) in [(1.0,127.0),(2.0,714.0),(3.0,291.0),(4.0,488.0)] { e2.push(e); w2.push(num/1800.0); }
    let mu2=Model{e:e2,w:w2};
    println!("tau = {}\n",tau);
    solve("System 1  (gap 1)",&mu1,tau);
    solve("System 2  (gap 0, shares M0..M3 with System 1)",&mu2,tau);
    // sanity: moments agree
    println!("moment agreement check (should match to grid error):");
    for k in 0..4{println!("  M{} : sys1={:.6}  sys2={:.6}",k,mu1.hmom(k),mu2.hmom(k));}
}
