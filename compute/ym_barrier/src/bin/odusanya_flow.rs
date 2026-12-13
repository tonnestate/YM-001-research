//! Audit of Odusanya Paper III, eq. (27) vs Lemma 6.11 / Cor. 3.4.
//! Recursion (27) (coarse-graining, one-loop): g²_{k+1} = g²_k + b0 g⁴_k ln L.
//! Lemma 6.11 claims g²_k <= 1/(b0 k ln L); Cor 3.4 needs sum_k g⁴_k small by choosing beta0 large.
fn main() {
    let b0 = 11.0 / (24.0 * std::f64::consts::PI.powi(2));
    let ll = 2f64.ln();
    let gstar2 = 1.0; // stop where perturbation theory is surely over
    println!("b0 lnL = {:.5}", b0 * ll);
    println!("{:>8} {:>10} {:>14} {:>14} {:>18}", "g0^2", "K*", "first viol k", "sum g^4", "sum/(gK^2-g0^2)");
    for &g02 in &[0.5f64, 0.25, 0.1, 0.05, 0.02, 0.01] {
        let (mut g2, mut k, mut s) = (g02, 0u64, 0.0f64);
        let mut viol: Option<u64> = None;
        while g2 < gstar2 {
            s += g2 * g2;
            g2 += b0 * g2 * g2 * ll;
            k += 1;
            if viol.is_none() && g2 > 1.0 / (b0 * k as f64 * ll) { viol = Some(k); }
        }
        // exact continuum value of the sum is (gK^2 - g0^2)/(b0 lnL) to leading order
        let ratio = s / ((g2 - g02) / (b0 * ll));
        println!("{:>8} {:>10} {:>14} {:>14.4} {:>18.4}", g02, k, viol.map_or("none".into(), |v| v.to_string()), s, ratio);
        assert!(viol.is_some(), "Lemma 6.11 bound would hold");
        assert!(s >= 0.95 * (1.0 - g02) / (b0 * ll), "tail sum is O(1/(b0 lnL)), not small");
    }
    println!("Verdict: bound g_k^2 <= 1/(b0 k lnL) violated for every g0; sum g^4 over the coarse-graining tower ~ g*^2/(b0 lnL), independent of g0 (beta0).");
}
