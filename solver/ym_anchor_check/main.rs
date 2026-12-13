// D25: owner's decoupled anisotropic anchor. Z = c0^{2n^4} S(n^2)^{2n^2}, S(A) = sum_j (I_{2j+1}/I_1)^A.
// rho_m = I_{m+1}(b)/I_m(b) by backward recurrence rho_m = 1/(2(m+1)/b + rho_{m+1}); r_k = prod_{m=1..k} rho_m.
fn rhos(b: f64, k: usize) -> Vec<f64> {
    let top = k + 100 + (4.0 * b) as usize; let mut r = vec![0.0; top + 2];
    for m in (1..=top).rev() { r[m] = 1.0 / (2.0 * (m as f64 + 1.0) / b + r[m + 1]); }
    r[..=k].to_vec() // r[0] unused
}
fn ln_s(lr: &[f64], a: f64) -> f64 { // ln S(A), lr[k] = ln r_k
    let mut s = 0.0; for k in 1..lr.len() { let t = (a * lr[k]).exp(); if t < 1e-300 { break; } s += t; } s.ln_1p() }
fn main() {
    let (m, d2) = (2.0f64, 2.02e-3); let kmax = 200;
    let q = |b: f64| (-(1.5 / b).asinh()).exp();
    let mut p1 = true; let mut p2 = true;
    for &b in &[0.5, 1.0, 2.0, 4.0, 8.0, 16.0, 32.0, 64.0] {
        let r = rhos(b, kmax); let qb = q(b);
        p1 &= r[1] <= qb * (1.0 + 1e-14) && (1..kmax).all(|i| r[i + 1] <= r[i]);
        let mut lr = vec![0.0; kmax + 1]; for k in 1..=kmax { lr[k] = lr[k - 1] + r[k].ln(); }
        let mut nstar = 0; let mut nbound = 0;
        for n in 2..=400usize {
            let a = (n * n) as f64;
            let ex = 2.0 * m.powi(4) * a * ln_s(&lr, a) - 2.0 * m * m * a * ln_s(&lr, m * m * a);
            let bd = 2.0 * m.powi(4) * a * (-(-(qb.powf(a))).ln_1p());
            if !(ex >= -1e-300 && ex <= bd * (1.0 + 1e-12)) { p2 = false; println!("P2 FAIL b={b} n={n} ex={ex:e} bd={bd:e}"); }
            if nstar == 0 && ex <= d2 { nstar = n; } if nbound == 0 && bd <= d2 { nbound = n; }
        }
        println!("beta={b:5} rho1={:.6} q={qb:.6} n*(exact)={nstar} n*(bound)={nbound}", r[1]);
    }
    println!("P1={p1} P2={p2}");
    // P4: along the physical trajectory beta = ln(n)/2.69 = 0.372 ln n (a ~ exp(-2.69 beta))
    let mut prev = f64::INFINITY; let mut mono_from = 0;
    for e in 1..=60 { let n = (1.25f64).powi(e).round().max(2.0); let b = (n.ln() / 2.69).max(0.5); let a = n * n;
        let bd = 2.0 * m.powi(4) * a * (-(-(q(b).powf(a))).ln_1p());
        if bd > prev { mono_from = e; } prev = bd;
        if e % 6 == 0 { println!("n={n:9} beta={b:6.2} bound={bd:.3e}"); } }
    println!("P4 bound monotone decreasing after step {mono_from}");
}
