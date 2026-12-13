// T176: single-site fiber spectral gap rho for generator f'' - U'f' (measure e^{-U}).
// Symmetrized (Witten) discretization: diag (e^{-(U_{k+1}-U_k)/2}+e^{-(U_{k-1}-U_k)/2})/h^2, offdiag -1/h^2.
// Dense cyclic Jacobi eigen-solver (no crates). Circle (periodic) for rotors, interval (reflecting) for phi^4.
use std::f64::consts::PI;
fn eig2(u: &[f64], hh: f64, periodic: bool) -> f64 {
    let n = u.len();
    let mut a = vec![vec![0.0f64; n]; n];
    for k in 0..n {
        let mut d = 0.0;
        if periodic || k + 1 < n { let kp = (k + 1) % n; d += (-(u[kp] - u[k]) / 2.0).exp(); a[k][kp] = -1.0 / (hh * hh); a[kp][k] = a[k][kp]; }
        if periodic || k > 0 { let km = (k + n - 1) % n; d += (-(u[km] - u[k]) / 2.0).exp(); }
        a[k][k] = d / (hh * hh);
    }
    for _sweep in 0..60 {
        let off: f64 = (0..n).map(|i| (0..n).filter(|&j| j != i).map(|j| a[i][j] * a[i][j]).sum::<f64>()).sum();
        if off < 1e-18 { break; }
        for p in 0..n { for q in p + 1..n {
            if a[p][q].abs() < 1e-300 { continue; }
            let th = (a[q][q] - a[p][p]) / (2.0 * a[p][q]);
            let t = th.signum() / (th.abs() + (th * th + 1.0).sqrt());
            let t = if th == 0.0 { 1.0 } else { t };
            let c = 1.0 / (t * t + 1.0).sqrt(); let s = t * c;
            for k in 0..n { let (akp, akq) = (a[k][p], a[k][q]); a[k][p] = c * akp - s * akq; a[k][q] = s * akp + c * akq; }
            for k in 0..n { let (apk, aqk) = (a[p][k], a[q][k]); a[p][k] = c * apk - s * aqk; a[q][k] = s * apk + c * aqk; }
        }}
    }
    let mut ev: Vec<f64> = (0..n).map(|i| a[i][i]).collect();
    ev.sort_by(|x, y| x.partial_cmp(y).unwrap());
    assert!(ev[0].abs() < 1e-6 * ev[1].abs().max(1.0), "ground state not 0: {}", ev[0]);
    ev[1]
}
// Sturm bisection for the 2nd eigenvalue of the non-periodic symmetrized chain (interval, reflecting).
fn eig2_line(u: &[f64], hh: f64) -> f64 {
    let n = u.len();
    let a: Vec<f64> = (0..n).map(|k| {
        let mut d = 0.0;
        if k + 1 < n { d += (-(u[k + 1] - u[k]) / 2.0).exp(); }
        if k > 0 { d += (-(u[k - 1] - u[k]) / 2.0).exp(); }
        d / (hh * hh) }).collect();
    let b2 = 1.0 / (hh * hh * hh * hh);
    let count = |x: f64| -> usize { let (mut q, mut c) = (a[0] - x, 0usize); if q < 0.0 { c += 1; }
        for k in 1..n { let qq = if q == 0.0 { 1e-300 } else { q }; q = a[k] - x - b2 / qq; if q < 0.0 { c += 1; } } c };
    let (mut lo, mut hi) = (0.0f64, 1e7);
    for _ in 0..200 { let m = 0.5 * (lo + hi); if count(m) >= 2 { hi = m } else { lo = m } }
    0.5 * (lo + hi)
}
fn main() {
    let n = 240;
    // (A) compact Z2 rotors: W = -h cos2θ - J Σ_j cos(θ-θ_j), d=2, h=1, J=2.5; Σκ̃ = 2dJβ = 10β.
    let hh = 2.0 * PI / n as f64; let x: Vec<f64> = (0..n).map(|k| k as f64 * hh).collect();
    println!("(A) rotor: semiclassics predicts rho/beta -> min(U''(min), |U''(max)|) = min(14,6)=6 aligned; wall 6");
    for &beta in &[5.0f64, 10.0, 20.0] {
        let al: Vec<f64> = x.iter().map(|&t| beta * (-(2.0 * t).cos() - 10.0 * t.cos())).collect();
        let wl: Vec<f64> = x.iter().map(|&t| beta * (-(2.0 * t).cos() - 10.0 * t.sin())).collect();
        let (ra, rw) = (eig2(&al, hh, true), eig2(&wl, hh, true));
        println!("  beta={beta:4.1} rho_al/b={:.3} V_al/b={:+.3} | rho_wall/b={:.3} V_wall/b={:+.3}", ra / beta, ra / beta - 10.0, rw / beta, rw / beta - 10.0);
    }
    // (B) phi^4 on R (interval [-3,3]): W = -a φ² + bq φ⁴ + J Σ_j (φ-φ_j)², a=1,bq=0.5 (m=±1), d=2, J=1 (2dJ=4>a).
    // Σκ̃ = 2dJ·2β... Hessian cross term ∂i∂j = -2Jβ ⇒ Σκ = 2d·2Jβ = 8β. Aligned φ_j=1: U''(min) ≈ V''(1)+4dJ = 4+8 = 12 ⇒ V≈4β; wall φ_j=0: U'' = -2+8 = 6 ⇒ V≈-2β.
    let n = 6000; let (lo, hi) = (-3.0f64, 3.0f64); let h2 = (hi - lo) / (n - 1) as f64;
    let y: Vec<f64> = (0..n).map(|k| lo + k as f64 * h2).collect();
    println!("(B) phi^4: predicts V_al/beta -> +4, V_wall/beta -> -2");
    for &beta in &[5.0f64, 10.0, 20.0, 40.0, 80.0] {
        let f = |p: f64, e: f64| beta * (-p * p + 0.5 * p.powi(4) + 4.0 * (p - e).powi(2));
        let al: Vec<f64> = y.iter().map(|&p| f(p, 1.0)).collect();
        let wl: Vec<f64> = y.iter().map(|&p| f(p, 0.0)).collect();
        let (ra, rw) = (eig2_line(&al, h2), eig2_line(&wl, h2));
        println!("  beta={beta:4.1} rho_al/b={:.3} V_al/b={:+.3} | rho_wall/b={:.3} V_wall/b={:+.3}", ra / beta, ra / beta - 8.0, rw / beta, rw / beta - 8.0);
    }
}
