// D23 control: E(n) = X(n) + C(n) in the free massive 4D lattice scalar; checks C >= 0 (periodic Casimir sign).
// theta from cosh th = 1 + (m^2 + sum 4 sin^2)/2 ; f_inf via grid average at n_ref (exp. accurate for m >= 0.2).
fn th(n: usize, m2: f64) -> Vec<f64> {
    let s: Vec<f64> = (0..n).map(|k| 4.0 * (std::f64::consts::PI * k as f64 / n as f64).sin().powi(2)).collect();
    let mut v = Vec::with_capacity(n * n * n); for a in &s { for b in &s { for c in &s { v.push((1.0 + (m2 + a + b + c) / 2.0).acosh()); } } } v
}
fn ksum<I: Iterator<Item = f64>>(it: I) -> f64 { let (mut s, mut c) = (0.0f64, 0.0f64); for x in it { let y = x - c; let t = s + y; c = (t - s) - y; s = t; } s }
fn main() {
    let m: f64 = std::env::args().nth(1).unwrap().parse().unwrap(); let m2 = m * m;
    let nref = 200; let tbar = { let v = th(nref, m2); ksum(v.iter().cloned()) / v.len() as f64 };
    let mut ok = true; let mut cmin = f64::INFINITY;
    for n in 2..=40usize {
        let v = th(n, m2); let nf = n as f64;
        let x = -ksum(v.iter().map(|t| (-(-nf * t).exp()).ln_1p()));        // log sum (lambda_i/lambda_0)^n
        let c = -nf / 2.0 * ksum(v.iter().map(|t| t - tbar));                // n (log lambda_0 - n^3 f_inf)
        let e = c + x;                                                       // = B(n) - n^4 f_inf (same formula as ym_interp_check)
        let tol = 1e-12 * nf.powi(4); if e.abs() < tol { println!("m={m} n={n:2} E={e:.3e} below f64 floor {tol:.1e}: unresolved"); continue; }
        let good = c >= -tol && x >= 0.0 && x <= e + tol; ok &= good; cmin = cmin.min(c / nf.powi(4));
        if n % 6 == 2 || !good { println!("m={m} n={n:2} E={e:.6e} X={x:.6e} C={c:.6e} ok={good}"); }
    }
    println!("m={m} min C/n^4={cmin:.3e} ALL_OK={ok}");
}
