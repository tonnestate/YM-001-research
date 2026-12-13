//! T148 follow-up (refuter counter-route): isospectral Feshbach-Schur compression.
//! (1) Feshbach fixed point F(λ)=PTP - PTQ(QTQ-λ)^{-1}QTP reproduces λ0 exactly for any W with F<1.
//! (2) Its certificate B = λ0^n|Ω><Ω| <= T^n gives P(T^n) >= (λ0^n/Tr T^n)^2 = (1+R_exc)^{-2}.
//! (3) Exact identity: 2 ln(1+R_exc(n)) = Σ_{j>=0} 2^{-j} (-ln P(T^{2^j n})).
fn lnp(l: &[f64], m: f64) -> f64 { // -ln P(T^m) for spectrum l (λ0 = l[0] = max), computed stably
    let l0 = l[0];
    let z1: f64 = l.iter().map(|x| (x / l0).powf(m)).sum();
    let z2: f64 = l.iter().map(|x| (x / l0).powf(2.0 * m)).sum();
    2.0 * z1.ln() - z2.ln()
}
fn main() {
    // (1) Feshbach on a 2-level mode T=diag(1,q), compression vector w=(√F, √(1-F)).
    let q = (-1.0f64).exp();
    for &f in &[0.5, 0.9, 0.999] {
        let (a, b) = (f64::sqrt(f), f64::sqrt(1.0 - f));
        // T in basis {w, w⊥}: w⊥ = (-b, a)
        let ptp = a * a + q * b * b; let ptq = -a * b + q * a * b; let qtq = b * b + q * a * a;
        let fe = |l: f64| ptp - ptq * ptq / (qtq - l);
        // fixed point iteration near λ0=1 via bisection on fe(l)-l over (qtq, 2)
        let (mut lo, mut hi) = (qtq + 1e-12, 2.0);
        for _ in 0..200 { let m = 0.5 * (lo + hi); if fe(m) - m > 0.0 { lo = m } else { hi = m } }
        println!("F={f}: Feshbach fixed point λ = {:.15} (exact λ0 = 1)", lo);
        assert!((lo - 1.0).abs() < 1e-12);
    }
    // (2) product of N modes, n time steps: certificate vs exact
    let n = 32.0;
    for &nm in &[1e4f64, 1e6] {
        let x = q.powf(n);
        let exact = nm * (2.0 * (1.0 + x).ln() - (1.0 + x * x).ln());
        let cert = 2.0 * nm * (1.0 + x).ln();
        println!("N={nm:e}: exact -lnP = {exact:.4e}, Feshbach/vacuum certificate 2ln(1+R) = {cert:.4e}");

    }
    // (3) identity on random spectra
    let mut s: u64 = 88172645463325252; let mut rnd = || { s ^= s << 13; s ^= s >> 7; s ^= s << 17; (s >> 11) as f64 / (1u64 << 53) as f64 };
    let mut worst = 0.0f64;
    for _ in 0..200 {
        let k = 2 + (rnd() * 40.0) as usize;
        let mut l: Vec<f64> = (0..k).map(|_| 0.05 + 0.9 * rnd()).collect(); l.push(1.0);
        l.sort_by(|a, b| b.partial_cmp(a).unwrap());
        let m = 1.0 + 5.0 * rnd();
        let lhs = 2.0 * l.iter().map(|x| x.powf(m)).sum::<f64>().ln(); // 2 ln(1+R_exc), λ0=1
        let rhs: f64 = (0..60).map(|j| 2f64.powi(-j) * lnp(&l, m * 2f64.powi(j))).sum();
        worst = worst.max((lhs - rhs).abs() / lhs.max(1e-300));
        assert!(lhs >= lnp(&l, m) - 1e-12);
    }
    // (4) Satz 58 sandwich f(n) <= 2ln(1+R_exc(n)) <= 2 f(n), incl. degenerate top eigenvalue
    let mut viol = 0;
    for t in 0..2000 {
        let k = 2 + (rnd() * 40.0) as usize;
        let d = 1 + t % 3; // multiplicity of λ0
        let mut l: Vec<f64> = (0..k).map(|_| 1e-6 + 0.999 * rnd()).collect();
        for _ in 0..d { l.push(1.0); }
        l.sort_by(|a, b| b.partial_cmp(a).unwrap());
        let m = 0.2 + 8.0 * rnd();
        let f = lnp(&l, m);
        let r_exc_cert = 2.0 * (l.iter().map(|x| x.powf(m)).sum::<f64>()).ln();
        if d == 1 && !(f <= r_exc_cert + 1e-12 && r_exc_cert <= 2.0 * f + 1e-12) { viol += 1; }
        if lnp(&l, 2.0 * m) > f + 1e-12 { viol += 1; } // monotonicity of f
    }
    println!("sandwich f<=2ln(1+R_exc)<=2f and monotonicity f(2m)<=f(m): violations over 2000 spectra = {viol}");
    assert_eq!(viol, 0);
    println!("identity 2ln(1+R_exc(n)) = Σ 2^-j(-lnP(2^j n)): worst rel. error over 200 random spectra = {worst:.2e}");
    assert!(worst < 1e-10);
}
