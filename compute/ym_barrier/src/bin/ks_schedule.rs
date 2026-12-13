//! Satz 20 schedules: certified global spin cutoff N on the d=3 periodic lattice L^3 (|E| = 3L^3 links, N_p(e) = 4).
//! eps(k) = prod_{m<=k} min(1, J/(kappa c(m) - delta))  bounds ||Q_{>=k,e} P_delta||   (Satz 17, Q_{>=k} form)
//! eta^2  <= sum_e eps(N+1)^2 = |E| eps(N+1)^2                                              (l^2 projection estimate)
//! R2     <= gamma d_F sum_e N_p eps(N) eps(N+1)                                            (Cauchy-Schwarz cross term)
//! E_i in [ E0lo + (mu_i - E0lo)(1-eta^2) - R2/(1+eta^2) ... wait see T139 ],  E0 in [mu_0 - R2(0)/(1-eta0^2), mu_0].
//! KS normalisation (EXTERN): kappa = g^2/2, gamma = 2/g^2 (Re tr, SU(N), G2), U(1): C=n^2, gamma = 1/g^2, d_F=1 (cos).
//! One-loop trajectory (EXTERN): 1/g^2(a) = 2 b0 ln(1/(a Lambda)), b0 = 11 C_A/(48 pi^2) (C_A=N for SU(N), 4 for G2); U(1): fixed g.
#[derive(Clone,Copy)] enum Grp{SU2,SU3,G2,U1}
fn cmin(g:Grp,n:i64)->f64{ let x=n as f64; match g{ Grp::SU2=>x*(x+2.0)/4.0, Grp::U1=>x*x,
  Grp::SU3=>{ // min C(p,q) over p+q=n (depth = p+q exactly; C increasing in depth along minimisers)
    (0..=n).map(|p|{let q=n-p; ((p*p+q*q+p*q+3*p+3*q) as f64)/3.0}).fold(f64::INFINITY,f64::min) },
  Grp::G2=>{ // lower bound: min C over a+2b >= n (d <= a+2b), with C(7)=12 normalised to C(F)=... rescale to KS: C/12*C_F? keep raw / 12 * 2 so C(7)=2 ~ (N^2-1)/(2N)-like scale
    let mut m=f64::INFINITY; for a in 0..=n{for b in 0..=n{ if a+2*b>=n && a+2*b<=n+1{ m=m.min((2*a*a+6*a*b+6*b*b+10*a+18*b) as f64);} }} m/6.0 } } }
fn d_f(g:Grp)->f64{ match g{Grp::SU2=>2.0,Grp::SU3=>3.0,Grp::G2=>7.0,Grp::U1=>1.0} }
fn kg(g:Grp,g2:f64)->(f64,f64){ match g{ Grp::U1=>(g2/2.0,1.0/g2), _=>(g2/2.0,2.0/g2) } }
fn eps(g:Grp,g2:f64,delta:f64,k:i64)->f64{ let (ka,ga)=kg(g,g2); let j=4.0*ga*d_f(g);
  (1..=k).map(|m|{let den=ka*cmin(g,m)-delta; if den>0.0{(j/den).min(1.0)}else{1.0}}).product() }
/// minimal N with eta^2 <= tau and R2 <= tau*max(delta,1); returns (N, eta^2, R2)
fn sched(g:Grp,g2:f64,l:f64,delta:f64,tau:f64)->(i64,f64,f64){ let ne=3.0*l*l*l; let (_,ga)=kg(g,g2);
  for n in 0..4000{ let e1=eps(g,g2,delta,n+1); let e0=eps(g,g2,delta,n); let eta2=ne*e1*e1; let r2=ga*d_f(g)*4.0*ne*e0*e1;
    if eta2<=tau && r2<=tau*delta.max(1.0){ return (n,eta2,r2);} } (-1,f64::NAN,f64::NAN) }
fn main(){
  let gs=[("SU(2)",Grp::SU2,2.0),("SU(3)",Grp::SU3,3.0),("G2",Grp::G2,4.0),("U(1)",Grp::U1,0.0)];
  println!("== fixed-lattice schedules: minimal N (depth cutoff) for eta^2<=1e-6, R2<=1e-6*max(delta,1); delta=1 (lattice units)");
  for (nm,g,_) in gs{ for g2 in [8.0,4.0,2.0,1.0,0.5]{ let mut row=format!("{nm:5} g^2={g2:4}:"); for l in [2.0,4.0,16.0,64.0,1024.0]{ let (n,_,_)=sched(g,g2,l,1.0,1e-6); row+=&format!(" L={l:<5}N={n:<4}"); } println!("{row}"); } }
  println!("== continuum trajectory (one-loop, EXTERN): fixed physical box L*a*Lambda = 4, window delta = 1 lattice unit, tau = 1e-6");
  for (nm,g,ca) in gs{ if ca==0.0{continue;} let b0=11.0*ca/(48.0*std::f64::consts::PI.powi(2));
    for k in [2,4,6,8,10,12,16,20]{ let al=2f64.powi(-k); let g2=1.0/(2.0*b0*(1.0/al).ln()); let l=4.0/al; let (n,eta2,r2)=sched(g,g2,l,1.0,1e-6);
      println!("{nm:5} a*Lambda=2^-{k:<2} g^2={g2:7.4} L={l:<8} |E|={:.2e} N*={n:<4} eta^2={eta2:.1e} R2={r2:.1e} log10 dim_local={:.1}",3.0*l*l*l,((n+1) as f64).log10()); } }
}
