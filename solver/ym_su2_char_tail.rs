// SU(2) character coefficients c_j = 2 I_{2j+1}(b)/b; check sum d^2 c_j = e^b; truncation tails.
fn bessel_i(n: u32, x: f64) -> f64 { let mut t = (x/2.0).powi(n as i32); for k in 1..=n { t /= k as f64; }
  let mut s = 0.0; let mut k = 0u32; loop { s += t; k += 1; t *= (x*x/4.0)/((k as f64)*((k+n) as f64)); if t < 1e-300 || t < s*1e-18 { break; } } s }
fn main() {
  for &b in &[2.4f64, 3.0] {
    let eb = b.exp(); let mut s = 0.0; let c0 = 2.0*bessel_i(1,b)/b;
    let mut tot = 0.0; for n in 1..80u32 { tot += (n*n) as f64 * 2.0*bessel_i(n,b)/b; }
    println!("beta={b}: c0={c0:.6} e^b={eb:.6} sum d^2 c_j={tot:.6} ln(e^b/c0) per link={:.4}", (eb/c0).ln());
    let nn = 20f64; let nlinks = 3.0*nn*nn*nn;
    println!("  N=3*20^3={nlinks}: ln[(e^b/c0)^N] = {:.1}", nlinks*(eb/c0).ln());
    for jj2 in 0..14u32 { // J = jj2/2, n = 2J+1 up to jj2+1
      let n = jj2+1; s += (n*n) as f64*2.0*bessel_i(n,b)/b; let tail = 1.0 - s/eb;
      let dimlink: u32 = (1..=n).map(|k| k*k).sum();
      println!("  J={:>4.1} tail/link={:.3e}  N*tail={:.3e}  dim/link={}", jj2 as f64/2.0, tail, nlinks*tail, dimlink);
    }
  }
}
