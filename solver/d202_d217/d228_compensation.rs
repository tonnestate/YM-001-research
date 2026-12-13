// D228: certified-arithmetic-in-f64 bookkeeping (not interval): rho bound, ln Lambda lower bound from (14.5)/(Z.14203), L_p^min.
fn main(){let sig=100f64;let sigp=100f64;let rho=sigp/(2.*(sig+2.));println!("rho<=sigma'/(2(sigma+2))={:.5}; 100(1-rho)={:.3}; eta={:.4e}",rho,100.*(1.-rho),99./21f64.powi(4));
 let t0=13f64.powi(4);let lnl_reg=(sig+3.)*t0;let lnl_a=(sig+2.)*t0;println!("T_r>=13^4={}; ln V_j>=(s+3)T_r={:.0}; ln A_m>=(s+2)13^4={:.0}; log2 A_m>={:.0}",t0,lnl_reg,lnl_a,lnl_a/2f64.ln());
 let lnb=5767.*2f64.ln();let b0=(lnb*lnb).ceil();for lnlam in [lnl_reg,lnl_reg+100.] {let lp=10.*(2.*b0+3.)*lnlam/(3f64.sqrt()-1.);println!("ln Lambda={:.0}: L_p^min={:.4e} (vs 100(B0+1)={:.4e})",lnlam,lp,100.*(b0+1.));}
 println!("log2((1+B0)^4)={:.2}",4.*(1.+b0).log2());}
