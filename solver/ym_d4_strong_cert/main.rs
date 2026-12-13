// YM-001 D69: exact-integer certificate of the bootstrap initialization in the strong-coupling
// region of 4D SU(2) Wilson theory.
// Bound (Hoeffding/McDiarmid, bounded differences c=12 per link, 4n^4 links):
//   0 <= log Z_{n^4}(beta) <= 72 n^4 beta^2,   hence  D_4(n,beta) <= 1152 n^4 beta^2.
// Threshold: ln(450/449) >= 1/450 (Lean: log_threshold). We certify, in exact integer arithmetic,
// the largest beta = p/10^9 (p integer) with 1152 n^4 beta^2 <= 1/450, i.e. 1152*450*n^4*p^2 <= 10^18.
fn main() {
    let q: u128 = 1_000_000_000; // beta = p / q
    // thr = 1/den: den=450 (Grover threshold, ln(450/449) >= 1/450), den=512 (Lean chain FinalChain.rect_iterate)
    for den in [450u128, 512] {
    println!("== threshold D4 <= 1/{} ==", den);
    println!("n  beta_max (certified, beta = p/1e9)  1152 n^4 beta^2 (exact rational)  bootstrap gap >= ln2/n (lattice units)");
    for n in (2u128..=32).step_by(2) {
        let lhs_coef = 1152u128 * den * n.pow(4); // need lhs_coef * p^2 <= q^2
        // binary search largest p
        let (mut lo, mut hi) = (0u128, q);
        while lo < hi {
            let mid = (lo + hi + 1) / 2;
            if lhs_coef * mid * mid <= q * q { lo = mid; } else { hi = mid - 1; }
        }
        let p = lo;
        assert!(lhs_coef * p * p <= q * q && lhs_coef * (p + 1) * (p + 1) > q * q);
        // value 1152 n^4 p^2 / q^2 as decimal (for display only)
        let val = 1152.0 * (n as f64).powi(4) * (p as f64 / q as f64).powi(2);
        println!("{:2}  {}/1e9 = {:.6e}   {:.6e} (<= 1/{})   {:.4}",
                 n, p, p as f64 / q as f64, val, den, std::f64::consts::LN_2 / n as f64);
    }
    }
    // owner's reference point n=4, beta=1/12000: 1152*256/144e6 = 294912/144000000 = 0.002048 exactly
    let (num, den) = (1152u128 * 256, 12000u128 * 12000);
    assert!(num * 450 <= den); // 0.002048 <= 1/450
    println!("reference n=4, beta=1/12000: D4 <= {}/{} = 0.002048 <= 1/450: certified", num, den);
    assert!(num * 512 > den); // but 0.002048 > 1/512: NOT inside the Lean-chain threshold
    println!("reference n=4, beta=1/12000: 0.002048 > 1/512 = 0.001953: outside Lean-chain start (needs Grover route)");
}
