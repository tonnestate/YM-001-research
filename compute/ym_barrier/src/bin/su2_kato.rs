// T164b: Satz 99 (Bochner-Kato, local Schroedinger operator) on one SU(2) = S^3 block (unit radius, Ric = 2).
// H = -beta cos(psi), Hess H = beta cos(psi) g, V = Ric + lambda_min(Hess H) = 2 + beta cos(psi).
// mu ∝ e^{-H} sin^2 psi dpsi dOmega. Sector l: -L g = -(w g')'/w + l(l+1)/sin^2 psi g, w = sin^2 psi e^{-H}.
// gap = min(second l=0 eigenvalue, first l=1 eigenvalue) of -L; r = bottom of -L + V (l = 0 sector, V and centrifugal >= 0 shift).
use std::f64::consts::PI;

// eigenvalues of symmetric tridiagonal (d, e) by Sturm bisection: k-th smallest
fn tri_eig(d: &[f64], e: &[f64], k: usize) -> f64 {
    let n = d.len();
    let count = |x: f64| -> usize { let mut c = 0; let mut q = 1.0;
        for i in 0..n { q = d[i] - x - if i > 0 { e[i - 1] * e[i - 1] / q } else { 0.0 }; if q == 0.0 { q = 1e-300; } if q < 0.0 { c += 1; } } c };
    let (mut lo, mut hi) = (-1e6, 1e6);
    for _ in 0..200 { let m = 0.5 * (lo + hi); if count(m) > k { hi = m } else { lo = m } }
    0.5 * (lo + hi)
}

// symmetrized FD operator for sector l with extra potential v(psi)
fn op(n: usize, beta: f64, l: f64, v: &dyn Fn(f64) -> f64) -> (Vec<f64>, Vec<f64>) {
    let h = PI / n as f64;
    let w = |p: f64| p.sin().powi(2) * (beta * p.cos()).exp();
    let ps: Vec<f64> = (0..n).map(|k| (k as f64 + 0.5) * h).collect();
    let m: Vec<f64> = ps.iter().map(|&p| w(p)).collect();
    let mut d = vec![0.0; n]; let mut e = vec![0.0; n - 1];
    for k in 0..n {
        let mut s = 0.0;
        if k > 0 { s += w(k as f64 * h); }
        if k + 1 < n { s += w((k + 1) as f64 * h); }
        d[k] = s / (h * h * m[k]) + l * (l + 1.0) / ps[k].sin().powi(2) + v(ps[k]);
        if k + 1 < n { e[k] = -w((k + 1) as f64 * h) / (h * h * (m[k] * m[k + 1]).sqrt()); }
    }
    (d, e)
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let n: usize = args.get(1).and_then(|s| s.parse().ok()).unwrap_or(2000);
    if args.get(2).map(|s| s == "vmf").unwrap_or(false) {
        // vMF lemma check: gap(b) >= 3 and monotone on a fine grid
        let z = |_: f64| 0.0; let mut prev = 0.0; let mut mn = f64::MAX; let mut mono = true;
        for i in 0..=400 { let beta = 0.05 * i as f64;
            let (d0, e0) = op(n, beta, 0.0, &z); let (d1, e1) = op(n, beta, 1.0, &z);
            let g0 = tri_eig(&d0, &e0, 0); let gap = tri_eig(&d0, &e0, 1).min(tri_eig(&d1, &e1, 0)) - g0;
            if gap < prev - 1e-9 { mono = false; } prev = gap; mn = mn.min(gap - 3.0);
            if i % 40 == 0 { println!("  b={beta:5.2} gap={gap:.6}"); } }
        println!("vMF: min(gap-3) over b in [0,20] = {mn:.3e}; monotone = {mono}"); return;
    }
    println!("SU(2) block, Satz 99: n={n}");
    println!("{:>6} {:>10} {:>10} {:>10} {:>10}", "beta", "gap", "r(Kato)", "2-beta", "gap-r");
    for &beta in &[0.0, 0.5, 1.0, 2.0, 3.0, 4.0, 6.0, 8.0, 12.0, 16.0, 24.0, 32.0] {
        let z = |_: f64| 0.0;
        let (d0, e0) = op(n, beta, 0.0, &z); let (d1, e1) = op(n, beta, 1.0, &z);
        let ground = tri_eig(&d0, &e0, 0);
        let gap = (tri_eig(&d0, &e0, 1)).min(tri_eig(&d1, &e1, 0)) - ground;
        let vf = move |p: f64| 2.0 + beta * p.cos();
        let (dv, ev) = op(n, beta, 0.0, &vf);
        let r = tri_eig(&dv, &ev, 0) - ground;
        println!("{beta:>6.1} {gap:>10.5} {r:>10.5} {:>10.3} {:>+10.3e}", 2.0 - beta, gap - r);
        assert!(gap >= r - 1e-3, "Satz 99 violated");
    }
}
