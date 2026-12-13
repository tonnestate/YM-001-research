// D96: E_beta[chi_f(K)/2], K = U V U^-1 V^-1, weight e^{(beta/2) tr K} on SU(2)^2
// (2D SU(2) LGT on the 1x1 torus). Exact via characters:
// Z = sum_j c_j ; E = (1/(2Z)) sum_j d_j c_j (1/(d_j+1) + [d_j>1]/(d_j-1)),  c_j = 2 I_{d_j}(beta)/beta
fn bessel_i(nu: u32, x: f64) -> f64 {
    // series sum_k (x/2)^{2k+nu}/(k!(k+nu)!) in log space
    let mut s = 0.0; let lh = (x / 2.0).ln();
    for k in 0..400u32 {
        let lg = |n: u32| (1..=n).map(|i| (i as f64).ln()).sum::<f64>();
        let t = ((2 * k + nu) as f64 * lh - lg(k) - lg(k + nu)).exp();
        s += t; if k > 10 && t < 1e-18 * s { break; }
    }
    s
}
fn main() {
    // beta = 0 limit: c_0 = 1, others 0 -> E = 1/4
    println!("beta=0 (Haar): E = 0.250000 (exact)");
    for &b in &[0.25f64, 0.5, 1.0, 2.0, 4.0, 8.0, 16.0, 32.0] {
        let (mut z, mut num, mut chk) = (0.0, 0.0, 0.0);
        for d in 1..=200u32 {
            let c = 2.0 * bessel_i(d, b) / b; let df = d as f64;
            z += c; chk += df * df * c;
            num += df * c * (1.0 / (df + 1.0) + if d > 1 { 1.0 / (df - 1.0) } else { 0.0 });
        }
        println!("beta={b:5}: E[chi(K)/2] = {:.6}   (sum d^2 c / e^beta = {:.9})", num / (2.0 * z), chk / b.exp());
    }
}
