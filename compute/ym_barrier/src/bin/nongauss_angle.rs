// YM-T160: non-Gaussian falsification test of T159 Satz 89/91 (s(p) >= q(p)/(1+C)), 2D finite-difference model.
// V(x,y) = x^2/(2 sx) + (y - b x)^2/(2 sz) + lam*cos(2y - x) + kap*x^2*y^2/2 ; mu ~ exp(-V) on a box.
// Computes inf_p s(p)/q(p) (discrete Schur complement), C_{-1} = sup_x ||score||^2_{H^-1}, C = sup Var(score)/gap,
// and checks 1/(1+C_{-1}) <= inf s/q (up to discretisation) and C_{-1} <= C.
use std::f64::consts::PI;

fn chol_solve(a: &[f64], n: usize, bs: &mut [f64], m: usize) {
    // a SPD n x n (copied), solves a X = B for m right-hand sides stored row-major n x m
    let mut l = a.to_vec();
    let dmax = (0..n).map(|i| a[i * n + i]).fold(0.0f64, f64::max);
    // ponytail: pivot floor 1e-15*max diag (directions living where the density underflows); negligible on s/q
    for j in 0..n {
        let mut d = l[j * n + j];
        for k in 0..j { d -= l[j * n + k] * l[j * n + k]; }
        let d = d.max(1e-15 * dmax).sqrt(); l[j * n + j] = d;
        for i in j + 1..n { let mut s = l[i * n + j]; for k in 0..j { s -= l[i * n + k] * l[j * n + k]; } l[i * n + j] = s / d; }
    }
    for c in 0..m {
        for i in 0..n { let mut s = bs[i * m + c]; for k in 0..i { s -= l[i * n + k] * bs[k * m + c]; } bs[i * m + c] = s / l[i * n + i]; }
        for i in (0..n).rev() { let mut s = bs[i * m + c]; for k in i + 1..n { s -= l[k * n + i] * bs[k * m + c]; } bs[i * m + c] = s / l[i * n + i]; }
    }
}
fn jacobi_eig(a: &[f64], n: usize) -> Vec<f64> {
    let mut a = a.to_vec();
    for _ in 0..60 {
        let mut off = 0.0; for i in 0..n { for j in 0..n { if i != j { off += a[i * n + j] * a[i * n + j]; } } }
        if off < 1e-24 { break; }
        for p in 0..n { for q in p + 1..n {
            let apq = a[p * n + q]; if apq.abs() < 1e-300 { continue; }
            let th = (a[q * n + q] - a[p * n + p]) / (2.0 * apq);
            let t = if th == 0.0 { 1.0 } else { th.signum() / (th.abs() + (th * th + 1.0).sqrt()) };
            let c = 1.0 / (t * t + 1.0).sqrt(); let s = t * c;
            for k in 0..n { let (x, y) = (a[k * n + p], a[k * n + q]); a[k * n + p] = c * x - s * y; a[k * n + q] = s * x + c * y; }
            for k in 0..n { let (x, y) = (a[p * n + k], a[q * n + k]); a[p * n + k] = c * x - s * y; a[q * n + k] = s * x + c * y; }
        } }
    }
    let mut e: Vec<f64> = (0..n).map(|i| a[i * n + i]).collect(); e.sort_by(|x, y| x.partial_cmp(y).unwrap()); e
}

struct P { sx: f64, sz: f64, b: f64, lam: f64, kap: f64 }
fn v(p: &P, x: f64, y: f64) -> f64 { x * x / (2.0 * p.sx) + (y - p.b * x).powi(2) / (2.0 * p.sz) + p.lam * (2.0 * y - x).cos() + p.kap * x * x * y * y / 2.0 }
fn vx(p: &P, x: f64, y: f64) -> f64 { x / p.sx - p.b * (y - p.b * x) / p.sz + p.lam * (2.0 * y - x).sin() + p.kap * x * y * y }

fn run(p: &P, nx: usize, ny: usize, xr: f64, yr: f64) -> (f64, f64, f64) {
    let (hx, hy) = (2.0 * xr / (nx - 1) as f64, 2.0 * yr / (ny - 1) as f64);
    let xs: Vec<f64> = (0..nx).map(|i| -xr + i as f64 * hx).collect();
    let ys: Vec<f64> = (0..ny).map(|j| -yr + j as f64 * hy).collect();
    let mut mu = vec![0.0; nx * ny]; let mut z = 0.0;
    for i in 0..nx { for j in 0..ny { mu[i * ny + j] = (-v(p, xs[i], ys[j])).exp(); z += mu[i * ny + j]; } }
    for m in mu.iter_mut() { *m /= z; }
    let rho: Vec<f64> = (0..nx).map(|i| (0..ny).map(|j| mu[i * ny + j]).sum()).collect();
    let pi = |i: usize, j: usize| mu[i * ny + j] / rho[i];
    // edge weights: midpoint density (continuum density sampled at edge midpoints, same normalisation)
    let wx = |i: usize, j: usize| (-v(p, xs[i] + hx / 2.0, ys[j])).exp() / z / (hx * hx);
    let wy = |i: usize, j: usize| (-v(p, xs[i], ys[j] + hy / 2.0)).exp() / z / (hy * hy);
    // variables: p_1..p_{nx-1} (p_0 = 0), v_{i,j} j=1..ny-1 ; g_ij = p_i + v_ij - sum_j pi_ij v_ij
    let np = nx - 1; let nv = nx * (ny - 1); let n = np + nv;
    // columns of T: g-vector for each variable (sparse: store dense per column, nx*ny)
    let ng = nx * ny;
    let col = |k: usize| -> Vec<(usize, f64)> {
        if k < np { let i = k + 1; (0..ny).map(|j| (i * ny + j, 1.0)).collect() }
        else { let r = k - np; let (i, j) = (r / (ny - 1), r % (ny - 1) + 1);
            (0..ny).map(|jj| (i * ny + jj, if jj == j { 1.0 } else { 0.0 } - pi(i, j))).collect() }
    };
    // q(g) as sum over edges; A = T^T Qg T computed by applying Qg to columns
    let qg_apply = |g: &[f64]| -> Vec<f64> {
        let mut o = vec![0.0; ng];
        for i in 0..nx { for j in 0..ny {
            if i + 1 < nx { let w = wx(i, j); let d = g[(i + 1) * ny + j] - g[i * ny + j]; o[(i + 1) * ny + j] += w * d; o[i * ny + j] -= w * d; }
            if j + 1 < ny { let w = wy(i, j); let d = g[i * ny + j + 1] - g[i * ny + j]; o[i * ny + j + 1] += w * d; o[i * ny + j] -= w * d; }
        } }
        o
    };
    let cols: Vec<Vec<(usize, f64)>> = (0..n).map(col).collect();
    let mut a = vec![0.0; n * n];
    for k in 0..n {
        let mut g = vec![0.0; ng]; for &(idx, val) in &cols[k] { g[idx] += val; }
        let qg = qg_apply(&g);
        for l in 0..n { a[l * n + k] = cols[l].iter().map(|&(idx, val)| val * qg[idx]).sum(); }
    }
    // Schur: S = App - Apv Avv^-1 Avp
    let avv: Vec<f64> = (0..nv).flat_map(|r| (0..nv).map(move |c| (r, c))).map(|(r, c)| a[(np + r) * n + np + c]).collect();
    let mut avp: Vec<f64> = (0..nv).flat_map(|r| (0..np).map(move |c| (r, c))).map(|(r, c)| a[(np + r) * n + c]).collect();
    let avp0 = avp.clone();
    chol_solve(&avv, nv, &mut avp, np);
    let mut s = vec![0.0; np * np]; let mut app = vec![0.0; np * np];
    for r in 0..np { for c in 0..np {
        app[r * np + c] = a[r * n + c];
        s[r * np + c] = a[r * n + c] - (0..nv).map(|k| avp0[k * np + r] * avp[k * np + c]).sum::<f64>(); } }
    // inf s/q: eigen of App^{-1/2} S App^{-1/2} via Cholesky: L^-1 S L^-T
    let mut lmat = app.clone();
    for j in 0..np { let mut d = lmat[j * np + j]; for k in 0..j { d -= lmat[j * np + k].powi(2); } let d = d.sqrt(); lmat[j * np + j] = d;
        for i in j + 1..np { let mut t = lmat[i * np + j]; for k in 0..j { t -= lmat[i * np + k] * lmat[j * np + k]; } lmat[i * np + j] = t / d; }
        for i in 0..j { lmat[i * np + j] = 0.0; } }
    let fsolve = |b: &mut Vec<f64>| { for i in 0..np { let mut t = b[i]; for k in 0..i { t -= lmat[i * np + k] * b[k]; } b[i] = t / lmat[i * np + i]; } };
    let mut y = vec![0.0; np * np]; // Y = L^-1 S
    for c in 0..np { let mut b: Vec<f64> = (0..np).map(|r| s[r * np + c]).collect(); fsolve(&mut b); for r in 0..np { y[r * np + c] = b[r]; } }
    let mut m = vec![0.0; np * np]; // M = Y L^-T = (L^-1 Y^T)^T
    for r in 0..np { let mut b: Vec<f64> = (0..np).map(|c| y[r * np + c]).collect(); fsolve(&mut b); for c in 0..np { m[r * np + c] = b[c]; } }
    for r in 0..np { for c in r + 1..np { let t = 0.5 * (m[r * np + c] + m[c * np + r]); m[r * np + c] = t; m[c * np + r] = t; } }
    let infratio = jacobi_eig(&m, np)[0];
    // fibre quantities
    let (mut cm1, mut cv) = (0.0f64, 0.0f64);
    for i in 0..nx {
        let ex: f64 = (0..ny).map(|j| pi(i, j) * vx(p, xs[i], ys[j])).sum();
        let sc: Vec<f64> = (0..ny).map(|j| -(vx(p, xs[i], ys[j]) - ex)).collect();
        // fibre Dirichlet (normalised by rho_i), grounded at j=0
        let m1 = ny - 1; let mut l = vec![0.0; m1 * m1];
        let add = |l: &mut Vec<f64>, a: usize, b: usize, w: f64| { // edge between a and b (fibre indices)
            if a > 0 { l[(a - 1) * m1 + a - 1] += w; } if b > 0 { l[(b - 1) * m1 + b - 1] += w; }
            if a > 0 && b > 0 { l[(a - 1) * m1 + b - 1] -= w; l[(b - 1) * m1 + a - 1] -= w; } };
        for j in 0..ny - 1 { add(&mut l, j, j + 1, wy(i, j) / rho[i]); }
        let c: Vec<f64> = (0..ny).map(|j| pi(i, j) * sc[j]).collect();
        let mut phi: Vec<f64> = c[1..].to_vec();
        chol_solve(&l, m1, &mut phi, 1);
        cm1 = cm1.max((0..m1).map(|k| phi[k] * c[k + 1]).sum());
        // gap: generalised eigen of fibre Dirichlet vs diag(pi): M = D^-1/2 Lfull D^-1/2, second smallest
        let mut lf = vec![0.0; ny * ny];
        for j in 0..ny - 1 { let w = wy(i, j) / rho[i]; lf[j * ny + j] += w; lf[(j + 1) * ny + j + 1] += w; lf[j * ny + j + 1] -= w; lf[(j + 1) * ny + j] -= w; }
        for r in 0..ny { for q in 0..ny { lf[r * ny + q] /= (pi(i, r).max(1e-150) * pi(i, q).max(1e-150)).sqrt(); } }
        let gap = jacobi_eig(&lf, ny)[1];
        let var: f64 = (0..ny).map(|j| pi(i, j) * sc[j] * sc[j]).sum();
        cv = cv.max(var / gap);
    }
    (infratio, cm1, cv)
}

fn main() {
    let _ = PI;
    println!("non-Gaussian 2D test: inf s/q vs 1/(1+C_-1) and 1/(1+C)");
    let cases = [
        P { sx: 1.0, sz: 0.5, b: 0.8, lam: 0.0, kap: 0.0 },
        P { sx: 1.0, sz: 0.5, b: 0.8, lam: 0.6, kap: 0.0 },
        P { sx: 1.0, sz: 1.0, b: 0.3, lam: 1.0, kap: 0.3 },
        P { sx: 0.7, sz: 0.3, b: 1.5, lam: 0.4, kap: 0.5 },
        P { sx: 1.0, sz: 2.0, b: 0.0, lam: 1.5, kap: 0.0 },
    ];
    for (ci, p) in cases.iter().enumerate() {
        for &nn in &[16usize, 24, 32] {
            let (r, cm1, cv) = run(p, nn, nn, 4.0 * p.sx.sqrt(), 4.0 * (p.sz.sqrt() + p.b.abs() * p.sx.sqrt()) + 1.0);
            println!("  case {ci} grid {nn}: inf s/q={r:.5}  1/(1+C-1)={:.5}  1/(1+C)={:.5}  slack={:+.2e}  C-1<=C:{}",
                1.0 / (1.0 + cm1), 1.0 / (1.0 + cv), r - 1.0 / (1.0 + cm1), cm1 <= cv + 1e-12);
        }
    }
}
