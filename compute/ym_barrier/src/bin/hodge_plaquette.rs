//! T155: SUSY/Witten partner of the single-plaquette KS operator. K−E0 = c Q†Q, Q = d − w′ (w = ln ground state).
//! Partner K̃ = c QQ† = c(−d² + w′² − w″) is the 1-form (gradient-intertwining) operator. Its bottom is what any
//! annihilator/intertwining certificate can at best certify. U(1): zero mode 1/Ω (H¹(S¹)≠0) ⇒ bottom 0 although gap>0.
//! SU(2) (class functions, u = sinθ·φ): 1/u0 not normalisable (H¹(S³)=0) ⇒ bottom = gap.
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
fn ops(c: f64, v: &dyn Fn(f64) -> f64, shift: f64, neumann: bool, m: usize, h: f64) -> Vec<f64> {
    (0..m).map(|i| { let t = (i as f64 + 0.5) * h; let mut d = 2.0 * c / (h * h) + v(t) - shift;
        if i == 0 || i == m - 1 { d += if neumann { -c / (h * h) } else { c / (h * h) } } d }).collect()
}
fn partner(c: f64, u0: &[f64], neumann: bool, h: f64) -> Vec<f64> {
    // potential w'^2 - w'' with w = ln u0, central differences, mirror ghosts (even: u0 symmetric; odd: Dirichlet ghost -u0 -> use one-sided)
    let m = u0.len(); let w: Vec<f64> = u0.iter().map(|x| x.abs().max(1e-300).ln()).collect();
    let g = |i: isize| -> f64 { if i < 0 { if neumann { w[(-i - 1) as usize] } else { 2.0 * w[0] - w[1] } } else if i as usize >= m { let j = 2 * m - 1 - i as usize; if neumann { w[j] } else { 2.0 * w[m - 1] - w[m - 2] } } else { w[i as usize] } };
    (0..m).map(|i| { let i = i as isize; let w1 = (g(i + 1) - g(i - 1)) / (2.0 * h); let w2 = (g(i + 1) - 2.0 * g(i) + g(i - 1)) / (h * h);
        let mut d = 2.0 * c / (h * h) + c * (w1 * w1 - w2); if i == 0 || i as usize == m - 1 { d += if neumann { -c / (h * h) } else { c / (h * h) } } d }).collect()
}
fn main() {
    let pi = std::f64::consts::PI;
    println!("  g2 | U1 gap   U1 partner-bottom(even) partner(odd) | SU2 gap   SU2 partner-bottom");
    for &g2 in &[4.0f64, 2.0, 1.0, 0.5] {
        let v = |t: f64| 2.0 / g2 * (1.0 - t.cos());
        let mut out = String::new();
        for &m in &[2000usize, 4000] {
            let h = pi / m as f64;
            // U(1): c = 2 g^2 on circle, parity sectors on [0,pi]
            let cu = 2.0 * g2;
            let ev = tridiag_lowest(&ops(cu, &v, 0.0, true, m, h), -cu / (h * h), 2);
            let od = tridiag_lowest(&ops(cu, &v, 0.0, false, m, h), -cu / (h * h), 1);
            let e0 = ev[0].0; let gap_u = od[0].0.min(ev[1].0) - e0;
            let pev = tridiag_lowest(&partner(cu, &ev[0].1, true, h), -cu / (h * h), 2);
            let (pe, pe2) = (pev[0].0, pev[1].0);
            let po = tridiag_lowest(&partner(cu, &ev[0].1, false, h), -cu / (h * h), 1)[0].0;
            // SU(2): c = g^2/2, K = c(-d^2 - 1) + V, Dirichlet
            let cs = g2 / 2.0;
            let s = tridiag_lowest(&ops(cs, &|t| v(t) - cs, 0.0, false, m, h), -cs / (h * h), 2);
            let gap_s = s[1].0 - s[0].0;
            let ps = tridiag_lowest(&partner(cs, &s[0].1, false, h), -cs / (h * h), 1)[0].0;
            out = format!("{g2:>4} | {gap_u:.5}  {pe:+.2e} {po:.5} | {gap_s:.5}  {ps:.5}   (m={m})");
            assert!(gap_u > 0.1 && pe.abs() < 0.02 * gap_u, "U1: partner bottom not ~0");
            // T156 Satz 76: on the closure of the exact range (orthogonal to the harmonic mode 1/Ω, which is the even-sector bottom)
            // the partner spectrum equals the positive scalar spectrum, parity-crossed: exact even 1-forms = d(odd scalars).
            let (ex_e, ex_o) = (pe2, po);
            let (sc_o, sc_e) = (od[0].0 - e0, ev[1].0 - e0);
            assert!((ex_e - sc_o).abs() < 0.02 * sc_o && (ex_o - sc_e).abs() < 0.02 * sc_e, "U1 exact-range != scalar spectrum");
            if m == 4000 { println!("       U1 exact range: even-partner 2nd {ex_e:.5} vs odd scalar {sc_o:.5} | odd-partner {ex_o:.5} vs even scalar {sc_e:.5}"); }
            assert!((ps - gap_s).abs() < 0.02 * gap_s, "SU2: partner bottom != gap");
            println!("{out}");
        }
    }
    println!("OK: U(1) full-form bottom = 0 (harmonic, outside ran d); exact range reproduces scalar gap (T156 Satz 76); SU(2) bottom = gap");
}
