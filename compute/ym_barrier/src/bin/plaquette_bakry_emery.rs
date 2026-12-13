//! T152 diagnostic: ground-state transform and Bakry–Émery curvature for a single-plaquette Hamiltonian,
//! SU(2) (class functions, measure sin²θ) vs U(1) (negative control).
//! SU(2): u = sinθ·φ on (0,π), Dirichlet; H = (g²/2)(-u''-u) + (2/g²)(1-cosθ) u.   [χ_{1/2} -> 3g²/2 = (g²/2)·4·(3/4)]
//! U(1):  φ on (-π,π) periodic, H = 2g²(-φ'') + (2/g²)(1-cosθ) φ.
//! Ground-state transform: H-E0 ≅ L = c(∂² + 2(ln w0)'∂) on L²(w0² dθ); 1D Bakry–Émery: gap >= inf κ, κ(θ) = -2c (ln w0)''.
//! (For SU(2) the Ricci curvature of S³ appears through the Dirichlet factor sinθ in u0.)
fn tridiag_lowest(d: &[f64], e: f64, k: usize) -> Vec<(f64, Vec<f64>)> {
    // symmetric tridiagonal (diag d, constant offdiag e); bisection (Sturm) for eigenvalues, inverse iteration for vectors
    let n = d.len();
    let count = |x: f64| { let mut c = 0; let mut q = d[0] - x; if q < 0.0 { c += 1 }
        for i in 1..n { q = d[i] - x - e * e / if q == 0.0 { 1e-300 } else { q }; if q < 0.0 { c += 1 } } c };
    let (lo0, hi0) = (d.iter().cloned().fold(f64::MAX, f64::min) - 2.0 * e.abs(), d.iter().cloned().fold(f64::MIN, f64::max) + 2.0 * e.abs());
    (0..k).map(|j| {
        let (mut lo, mut hi) = (lo0, hi0);
        for _ in 0..200 { let m = 0.5 * (lo + hi); if count(m) > j { hi = m } else { lo = m } }
        let lam = 0.5 * (lo + hi);
        // inverse iteration with shift (Thomas algorithm)
        let mut v = vec![1.0; n];
        for _ in 0..6 {
            let s = lam - 1e-10 * (1.0 + lam.abs());
            let mut c = vec![0.0; n]; let mut y = vec![0.0; n];
            let mut b = d[0] - s; c[0] = e / b; y[0] = v[0] / b;
            for i in 1..n { b = d[i] - s - e * c[i - 1]; c[i] = e / b; y[i] = (v[i] - e * y[i - 1]) / b; }
            for i in (0..n - 1).rev() { y[i] -= c[i] * y[i + 1]; }
            let nr = y.iter().map(|x| x * x).sum::<f64>().sqrt(); v = y.iter().map(|x| x / nr).collect();
        }
        if v[n / 2] < 0.0 { v.iter_mut().for_each(|x| *x = -*x) }
        (lam, v)
    }).collect()
}
fn main() {
    let pi = std::f64::consts::PI; let n = 4000;
    println!("{:>6} | {:>10} {:>12} {:>9} | {:>10} {:>12} {:>9}", "g^2", "SU2 gap", "inf κ_BE", "BE ok", "U1 gap", "inf κ_BE", "BE ok");
    for &g2 in &[8.0f64, 4.0, 2.0, 1.0, 0.5, 0.25, 0.1] {
        // SU(2): grid θ_i = i h, i=1..n, h = π/(n+1), Dirichlet
        let h = pi / (n as f64 + 1.0); let c = g2 / 2.0;
        let d: Vec<f64> = (1..=n).map(|i| { let t = i as f64 * h; c * (2.0 / (h * h) - 1.0) + 2.0 / g2 * (1.0 - t.cos()) }).collect();
        let ev = tridiag_lowest(&d, -c / (h * h), 2);
        let gap_s = ev[1].0 - ev[0].0; let u = &ev[0].1;
        // κ(θ) = -2c (ln u)'' on interior points where u is well resolved
        let mut kin = f64::MAX;
        for i in 2..n - 2 { let l = |j: usize| u[j].abs().ln(); let k2 = -2.0 * c * (l(i + 1) - 2.0 * l(i) + l(i - 1)) / (h * h); if u[i].abs() > 1e-200 { kin = kin.min(k2) } }
        // U(1): even sector on [0,π] with Neumann ends (ground state & first even/odd excitation: use full periodic via both parities)
        let cu = 2.0 * g2; let m = n; let hu = pi / m as f64;
        let mk = |neu: bool| -> Vec<(f64, Vec<f64>)> {
            // cell-centred grid θ_i=(i+1/2)h on (0,π); Neumann (even) or Dirichlet (odd) at both ends
            let mut dd: Vec<f64> = (0..m).map(|i| { let t = (i as f64 + 0.5) * hu; cu * 2.0 / (hu * hu) + 2.0 / g2 * (1.0 - t.cos()) }).collect();
            let corr = if neu { -cu / (hu * hu) } else { cu / (hu * hu) }; dd[0] += corr; dd[m - 1] += corr;
            tridiag_lowest(&dd, -cu / (hu * hu), 2) };
        let even = mk(true); let odd = mk(false);
        let e0 = even[0].0; let e1 = even[1].0.min(odd[0].0); let gap_u = e1 - e0; let w = &even[0].1;
        let mut kiu = f64::MAX;
        for i in 1..m - 1 { let l = |j: usize| w[j].ln(); kiu = kiu.min(-2.0 * cu * (l(i + 1) - 2.0 * l(i) + l(i - 1)) / (hu * hu)); }
        println!("{:>6} | {:>10.5} {:>12.5} {:>9} | {:>10.5} {:>12.5} {:>9}", g2, gap_s, kin, kin > 0.0 && kin <= gap_s * 1.0001, gap_u, kiu, kiu > 0.0 && kiu <= gap_u * 1.0001);
        if kin > 0.0 { assert!(kin <= gap_s * 1.001, "BE bound must not exceed the gap"); }
        if kiu > 0.0 { assert!(kiu <= gap_u * 1.001); }
    }
}
