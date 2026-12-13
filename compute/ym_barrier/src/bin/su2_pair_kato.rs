// T164c: Satz 99 for two coupled SU(2) blocks. x,y in S^3, H = -beta(x0+y0) - k x.y.
// SO(3)-invariant sector: coordinates (psi1, psi2, gamma), weight w = sin^2 psi1 sin^2 psi2 sin gamma e^{-H},
// |grad g|^2 = g_1^2 + g_2^2 + (csc^2 psi1 + csc^2 psi2) g_gamma^2.
// V_1 = Ric + lambda_min(Hess_1 H) - kappa = 2 + beta x0 + k x.y - k. r = bottom of -L + V_1 (positive ground state -> invariant).
// gap_inv = 2nd eigenvalue of -L in the invariant sector (>= true gap, NOT sharp). Inverse iteration + CG.
use std::f64::consts::PI;

fn tri_eig(d: &[f64], e: &[f64], k: usize) -> f64 {
    let n = d.len();
    let count = |x: f64| -> usize { let mut c = 0; let mut q = 1.0;
        for i in 0..n { q = d[i] - x - if i > 0 { e[i - 1] * e[i - 1] / q } else { 0.0 }; if q == 0.0 { q = 1e-300; } if q < 0.0 { c += 1; } } c };
    let (mut lo, mut hi) = (-1e7, 1e7);
    for _ in 0..200 { let m = 0.5 * (lo + hi); if count(m) > k { hi = m } else { lo = m } }
    0.5 * (lo + hi)
}

struct Op { n: usize, cx: [Vec<f64>; 3], diag: Vec<f64> } // symmetrised: (A u)_c = diag_c u_c - sum_nb cx * u_nb

fn build(n: usize, beta: f64, k: f64, with_v: bool) -> Op { build2(n, beta, beta, k, if with_v { Some(k) } else { None }) }
// H = -b1 x0 - b2 y0 - k x.y ; V = 2 + b1 x0 + k x.y - vshift (vshift = sum of kappa at x)
fn build2(n: usize, b1: f64, b2: f64, k: f64, vshift: Option<f64>) -> Op {
    let h = PI / n as f64;
    let hh = |a: f64, b: f64, g: f64| { let xy = a.cos() * b.cos() + a.sin() * b.sin() * g.cos(); -b1 * a.cos() - b2 * b.cos() - k * xy };
    let w = |a: f64, b: f64, g: f64| a.sin().powi(2) * b.sin().powi(2) * g.sin() * (-hh(a, b, g)).exp();
    let c = |i: usize| (i as f64 + 0.5) * h;
    let id = |i: usize, j: usize, l: usize| (i * n + j) * n + l;
    let nn = n * n * n;
    let mut m = vec![0.0; nn];
    for i in 0..n { for j in 0..n { for l in 0..n { m[id(i, j, l)] = w(c(i), c(j), c(l)); } } }
    let mut diag = vec![0.0; nn];
    let mut cx = [vec![0.0; nn], vec![0.0; nn], vec![0.0; nn]]; // coupling to +1 neighbour along axis
    for i in 0..n { for j in 0..n { for l in 0..n {
        let p = id(i, j, l);
        let (a, b, g) = (c(i), c(j), c(l));
        // faces: weight at face midpoint times metric coefficient
        let faces: [(usize, Option<usize>, f64); 3] = [
            (0, if i + 1 < n { Some(id(i + 1, j, l)) } else { None }, w(a + 0.5 * h, b, g)),
            (1, if j + 1 < n { Some(id(i, j + 1, l)) } else { None }, w(a, b + 0.5 * h, g)),
            (2, if l + 1 < n { Some(id(i, j, l + 1)) } else { None }, w(a, b, g + 0.5 * h) * (1.0 / a.sin().powi(2) + 1.0 / b.sin().powi(2))),
        ];
        for (ax, q, f) in faces { if let Some(q) = q { let t = f / (h * h);
            diag[p] += t / m[p]; diag[q] += t / m[q]; cx[ax][p] = t / (m[p] * m[q]).sqrt(); } }
        if let Some(vs) = vshift { let xy = a.cos() * b.cos() + a.sin() * b.sin() * g.cos(); diag[p] += 2.0 + b1 * a.cos() + k * xy - vs; }
    } } }
    Op { n, cx, diag }
}

fn apply(o: &Op, u: &[f64], out: &mut [f64]) {
    let n = o.n; let st = [n * n, n, 1];
    for p in 0..u.len() { out[p] = o.diag[p] * u[p]; }
    for ax in 0..3 { for p in 0..u.len() { let t = o.cx[ax][p]; if t != 0.0 { let q = p + st[ax]; out[p] -= t * u[q]; out[q] -= t * u[p]; } } }
}

fn dot(a: &[f64], b: &[f64]) -> f64 { a.iter().zip(b).map(|(x, y)| x * y).sum() }
// solve (A + sh) x = b by CG, optional deflation vector d (unit) projected out
fn cg(o: &Op, sh: f64, b: &[f64], d: Option<&[f64]>) -> Vec<f64> {
    let nn = b.len(); let proj = |v: &mut Vec<f64>| if let Some(d) = d { let c = dot(v, d); for i in 0..nn { v[i] -= c * d[i]; } };
    let mut x = vec![0.0; nn]; let mut r = b.to_vec(); proj(&mut r); let mut p = r.clone(); let mut ap = vec![0.0; nn];
    let mut rr = dot(&r, &r); let b0 = rr.sqrt();
    for _ in 0..20000 { apply(o, &p, &mut ap); for i in 0..nn { ap[i] += sh * p[i]; } proj(&mut ap);
        let a = rr / dot(&p, &ap); for i in 0..nn { x[i] += a * p[i]; r[i] -= a * ap[i]; }
        let rn = dot(&r, &r); if rn.sqrt() < 1e-11 * b0 { break; } let bb = rn / rr; rr = rn; for i in 0..nn { p[i] = r[i] + bb * p[i]; } }
    x
}
// lowest eigenvalue of A (orthogonal to d) by inverse iteration with shift -sh; returns Rayleigh quotient
fn lowest(o: &Op, sh: f64, d: Option<&[f64]>) -> f64 {
    let nn = o.diag.len(); let mut u: Vec<f64> = (0..nn).map(|i| 1.0 + ((i * 7919 % 101) as f64 / 101.0)).collect();
    let mut au = vec![0.0; nn]; let mut lam = 0.0;
    for _ in 0..40 { if let Some(d) = d { let c = dot(&u, d); for i in 0..nn { u[i] -= c * d[i]; } }
        let nr = dot(&u, &u).sqrt(); u.iter_mut().for_each(|x| *x /= nr);
        apply(o, &u, &mut au); let l = dot(&u, &au); if (l - lam).abs() < 1e-10 * (1.0 + l.abs()) { return l; } lam = l;
        u = cg(o, sh, &u, d); }
    lam
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let n: usize = args.get(1).and_then(|s| s.parse().ok()).unwrap_or(24);
    let m: usize = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(250);
    if args.get(3).map(|s| s == "cluster").unwrap_or(false) {
        // Satz 100 probe: chain, cluster {x,y}, outer neighbours collinear s_L e0 (at x), s_R e0 (at y); V_x shift 2k (two neighbours)
        println!("cluster probe n={n}: beta k | r_cluster (min over s_L,s_R) | r_site = r_single(|beta-2k|) - 2k");
        for &(beta, k) in &[(4.0, 0.5), (4.0, 1.0), (4.0, 2.0), (8.0, 1.0), (8.0, 2.0), (8.0, 4.0)] {
            let mut rc = f64::MAX;
            for &sl in &[1.0, -1.0] { for &sr in &[1.0, -1.0] {
                let o = build2(n, beta + k * sl, beta + k * sr, k, Some(2.0 * k));
                let lo = (2.0 * k + beta + k).max(0.0) + 1e-3; rc = rc.min(lowest(&o, lo, None)); } }
            // single site: decoupled pair (k_xy = 0) with field |beta-2k| on x, shift 2k
            let f = (beta - 2.0 * k).abs();
            let o = build2(n, f, 0.0, 0.0, Some(2.0 * k)); let rs = lowest(&o, 2.0 * k + f + 1e-3, None);
            println!("{beta:>5.1} {k:>5.1} | {rc:>9.5} | {rs:>9.5}");
        }
        return;
    }
    println!("two SU(2) blocks, Satz 99, invariant sector, n={n}, inverse iteration + CG");
    println!("{:>5} {:>5} {:>10} {:>10} {:>10} {:>10}", "beta", "k", "e0(-L)", "gap_inv", "r(Kato)", "minV");
    for &(beta, k) in &[(0.0, 0.0), (4.0, 0.0), (8.0, 0.0), (1.0, 0.5), (4.0, 0.5), (4.0, 1.0), (4.0, 2.0), (8.0, 1.0), (8.0, 2.0), (8.0, 4.0)] {
        let _ = m;
        let o0 = build(n, beta, k, false);
        // exact ground vector of the symmetrised -L: sqrt(cell weight), recovered as the kernel; compute it by inverse iteration with tiny shift
        let nn = o0.diag.len(); let mut gv: Vec<f64> = vec![1.0; nn];
        for _ in 0..3 { gv = cg(&o0, 1e-6, &gv, None); let nr = dot(&gv, &gv).sqrt(); gv.iter_mut().for_each(|x| *x /= nr); }
        let mut ag = vec![0.0; nn]; apply(&o0, &gv, &mut ag); let e0 = dot(&gv, &ag);
        let e1 = lowest(&o0, 1e-3, Some(&gv));
        let minv = 2.0 - beta - 2.0 * k;
        let ov = build(n, beta, k, true); let rv = lowest(&ov, (-minv).max(0.0) + 1e-3, None);
        // variational upper bound on the true gap from vector-sector test functions f = e.(c1 Im x + c2 Im y), orbit-averaged
        let h = PI / n as f64; let c = |i: usize| (i as f64 + 0.5) * h;
        let (mut g1, mut g2, mut v11, mut v12, mut z) = (0.0, 0.0, 0.0, 0.0, 0.0);
        for i in 0..n { for j in 0..n { for l in 0..n { let (a, b, gg) = (c(i), c(j), c(l));
            let xy = a.cos() * b.cos() + a.sin() * b.sin() * gg.cos();
            let wt = a.sin().powi(2) * b.sin().powi(2) * gg.sin() * (beta * (a.cos() + b.cos()) + k * xy).exp();
            let (s1, s2) = (a.sin(), b.sin());
            z += wt; g1 += wt * (1.0 - s1 * s1 / 3.0); g2 += wt * (1.0 - s2 * s2 / 3.0);
            v11 += wt * s1 * s1 / 3.0; v12 += wt * s1 * s2 * gg.cos() / 3.0; let _ = v11; } } }
        let _ = (g2, z);
        let ub_sym = 2.0 * g1 / (2.0 * v11 + 2.0 * v12); let ub_anti = 2.0 * g1 / (2.0 * v11 - 2.0 * v12);
        let ub = ub_sym.min(ub_anti);
        println!("{beta:>5.1} {k:>5.1} {e0:>10.2e} {:>10.5} {:>10.5} {:>10.3}  gap_ub={ub:.5} (sym {ub_sym:.4}, anti {ub_anti:.4}) r/ub={:.3}", e1 - e0, rv - e0, minv, (rv - e0) / ub);
        assert!(rv - e0 <= ub + 1e-3, "r > variational gap bound");
        assert!(rv - e0 <= e1 - e0 + 1e-3, "r > gap_inv");
    }
}
