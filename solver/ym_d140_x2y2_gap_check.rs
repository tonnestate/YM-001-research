// D140 (2026-12-12): numerical control of the owner's bound for H = -d_x^2 - d_y^2 + x^2 y^2 (Simon 1983 type).
// Claim: E1 >= (|a'_1| + |a_1|)/2 = 1.678450191 (Airy comparison), E0 <= 3/2^{5/3}... = 1.190550789 (Gaussian), so E1 - E0 >= 0.48789.
// Check: finite differences on the quadrant per parity sector (ee, eo, oo), Dirichlet at L, Lanczos with full reorthogonalisation; grids h=0.05/0.033, L=8/10.
// EMPIRICAL control only; the bound itself is a hand proof.
// Parity sectors: quadrant x,y>0, grid x_i=(i+1/2)h, ghost v[-1] = px*v[0] (px=+1 even, -1 odd), Dirichlet at L.
fn lanczos(n: usize, h: f64, px: f64, py: f64, m: usize) -> Vec<f64> {
    let dim = n * n; let x = |i: usize| h * (i as f64 + 0.5);
    let apply = |v: &[f64], out: &mut [f64]| {
        for i in 0..n { for j in 0..n { let k = i * n + j; let (xi, yj) = (x(i), x(j));
            let mut s = (4.0 / (h * h) + xi * xi * yj * yj) * v[k];
            s -= if i > 0 { v[k - n] } else { px * v[k] } / (h * h); if i + 1 < n { s -= v[k + n] / (h * h); }
            s -= if j > 0 { v[k - 1] } else { py * v[k] } / (h * h); if j + 1 < n { s -= v[k + 1] / (h * h); }
            out[k] = s; } } };
    let mut q: Vec<Vec<f64>> = vec![]; let mut a = vec![]; let mut b: Vec<f64> = vec![];
    let mut v: Vec<f64> = (0..dim).map(|k| ((k * 7919 % 1000) as f64 / 1000.0) - 0.5).collect();
    let nv = v.iter().map(|z| z * z).sum::<f64>().sqrt(); v.iter_mut().for_each(|z| *z /= nv);
    let mut w = vec![0.0; dim];
    for it in 0..m {
        apply(&v, &mut w); let al: f64 = w.iter().zip(&v).map(|(p, q)| p * q).sum(); a.push(al);
        q.push(v.clone());
        for qq in &q { let c: f64 = w.iter().zip(qq).map(|(p, r)| p * r).sum(); for k in 0..dim { w[k] -= c * qq[k]; } }
        for qq in &q { let c: f64 = w.iter().zip(qq).map(|(p, r)| p * r).sum(); for k in 0..dim { w[k] -= c * qq[k]; } }
        let be = w.iter().map(|z| z * z).sum::<f64>().sqrt(); if it + 1 < m { b.push(be); } v = w.iter().map(|z| z / be).collect();
    }
    // eigenvalues of tridiagonal (a, b) by bisection (Sturm count)
    let cnt = |lam: f64| { let mut c = 0; let mut d = 1.0; for i in 0..a.len() { let bb = if i == 0 { 0.0 } else { b[i - 1] * b[i - 1] };
        d = a[i] - lam - if i == 0 { 0.0 } else { bb / d }; if d.abs() < 1e-300 { d = 1e-300; } if d < 0.0 { c += 1; } } c };
    (0..4).map(|k| { let (mut lo, mut hi) = (0.0, 20.0); for _ in 0..100 { let mid = 0.5 * (lo + hi); if cnt(mid) > k { hi = mid; } else { lo = mid; } } 0.5 * (lo + hi) }).collect()
}
fn main() {
    let (e1b, e0b) = ((1.0187929716 + 2.3381074105) / 2.0, { let al = 2f64.powf(-1.0 / 3.0); al + 1.0 / (4.0 * al * al) });
    println!("bounds: E1 >= {e1b:.9}, E0 <= {e0b:.9}, gap >= {:.6}", e1b - e0b);
    for &(n, l) in &[(160usize, 8.0f64), (240, 8.0), (240, 10.0)] {
        let h = l / n as f64;
        for (px, py, nm) in [(1.0, 1.0, "ee"), (1.0, -1.0, "eo"), (-1.0, -1.0, "oo")] {
            let ev = lanczos(n, h, px, py, 300);
            println!("n={n} L={l} h={h:.4} sector {nm}: lowest Ritz {:?}", ev[..3].iter().map(|e| format!("{e:.6}")).collect::<Vec<_>>()); } }
}
