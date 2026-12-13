mod pullback;
const EPS: f64 = 1e-12;
fn g(y: f64) -> f64 { y / 2.0 - y.ln().powi(2) }
fn gp(y: f64) -> f64 { 0.5 - 2.0 * y.ln() / y }
fn barrier() -> (f64, f64) {
    assert!(gp(9.0) > EPS);
    let (mut lo, mut hi) = (9.0_f64, 100.0_f64);
    assert!(g(lo) < -EPS && g(hi) > EPS && g(5.0) < -EPS);
    while hi - lo > 1e-9 {
        let mid = 0.5 * (lo + hi);
        let v = g(mid);
        if v > EPS { hi = mid } else if v < -EPS { lo = mid } else { break }
    }
    (lo, hi)
}
fn main() {
    for x in [8.966772e5_f64, 1e6, 1e8, 1e12] { let (m,t,r,f,b)=level0(x); println!("level0 x={x:.3e}: M={m:.3}, t={t:.4}, reg={r:.3e}, forced={f:.3e}, B={b}"); }
    let (lo, hi) = barrier();
    println!("[III.2.1(5)] y* in [{lo:.9},{hi:.9}], bar_beta_min = {:.6e}", hi.exp());
    // large_contraction (RG08/Flat/KStep.lean:130): pullback_gain at d=3, rows alpha=TypeFace 1 (card 4,
    // gauge-group independent); block threshold L >= max(tau/eta, K^2), rate A -> A/sqrt(L).
    for sigma in [1.0_f64, 0.5, 0.1] {
        let p = pullback::pullback(sigma, 1.0, 1.0, 3, 4.0);
        let ln_l = (2.0 * p.ln_k).max((1.0 / p.eta).ln());
        println!("large_contraction sigma={sigma}: eta={:.3e}, log10 K={:.4}, N: log10 L >= {:.4}", p.eta, p.ln_k / 10f64.ln(), ln_l / 10f64.ln());
    }
}

/// Level-0 admissibility data of III.2.3 at barrier x = bar_beta (b_hat_0 = bar_beta, s_0 = 0):
/// M = e^{(ln ln x)^2}, t = x^{-1/2} M, regular allowance x^{-11/10}, forced allowance e^{-M^{1/5}},
/// cover size B = ceil((ln x)^2).
#[allow(dead_code)]
pub fn level0(x: f64) -> (f64, f64, f64, f64, f64) {
    let m = (x.ln().ln().powi(2)).exp();
    (m, m / x.sqrt(), x.powf(-1.1), (-m.powf(0.2)).exp(), x.ln().powi(2).ceil())
}
#[test]
fn large_contraction_threshold() {
    let p = pullback::pullback(1.0, 1.0, 1.0, 3, 4.0);
    assert!(2.0 * p.ln_k > (1.0 / p.eta).ln()); // K^2 binds, not tau/eta
}
#[test]
fn level0_at_barrier() {
    let (_, hi) = barrier();
    let (m, t, reg, forced, b) = level0(hi.exp());
    assert!((t - 1.0).abs() < 1e-6, "t at barrier must be 1, got {t}");
    println!("M0={m:.4}, t0={t:.6}, reg={reg:.4e}, forced={forced:.4e}, B0={b}");
}
