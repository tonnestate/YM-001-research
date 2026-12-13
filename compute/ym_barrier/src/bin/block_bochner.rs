// YM-T162 falsification test of Satz 97 (spectral-gap Otto–Reznikoff on products of compact manifolds):
// gap(L_mu) >= lambda_min(M), M = [[rho1, -kap],[-kap, rho2]], rho_i = worst-case conditional gap, kap = sup|d1 d2 H|.
// Model: two rotors (S^1 x S^1), H = a1 cos t1 + a2 cos t2 + k cos(t1 - t2) + c cos(2 t1 + t2).
// Gap via ground-state transform: S = -Lap + |grad H|^2/4 - Lap H/2 on L^2(dtheta), Fourier basis |n_i| <= NM.
use std::f64::consts::PI;

fn jacobi_eig(a: &[f64], n: usize) -> Vec<f64> {
    let mut a = a.to_vec();
    for _ in 0..80 {
        let mut off = 0.0; for i in 0..n { for j in 0..n { if i != j { off += a[i * n + j] * a[i * n + j]; } } }
        if off < 1e-22 { break; }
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

#[derive(Clone, Copy)] struct Pm { a1: f64, a2: f64, k: f64, c: f64 }
fn hh(p: Pm, t1: f64, t2: f64) -> (f64, f64, f64, f64, f64, f64) {
    // H, H1, H2, H11, H22, H12
    let h = p.a1 * t1.cos() + p.a2 * t2.cos() + p.k * (t1 - t2).cos() + p.c * (2.0 * t1 + t2).cos();
    let h1 = -p.a1 * t1.sin() - p.k * (t1 - t2).sin() - 2.0 * p.c * (2.0 * t1 + t2).sin();
    let h2 = -p.a2 * t2.sin() + p.k * (t1 - t2).sin() - p.c * (2.0 * t1 + t2).sin();
    let h11 = -p.a1 * t1.cos() - p.k * (t1 - t2).cos() - 4.0 * p.c * (2.0 * t1 + t2).cos();
    let h22 = -p.a2 * t2.cos() - p.k * (t1 - t2).cos() - p.c * (2.0 * t1 + t2).cos();
    let h12 = p.k * (t1 - t2).cos() - 2.0 * p.c * (2.0 * t1 + t2).cos();
    (h, h1, h2, h11, h22, h12)
}

// gap of 1D operator -d^2 + w on the circle, Fourier |n| <= nm, w given on grid of size g
fn gap1d(w: &[f64], nm: i64) -> f64 {
    let g = w.len(); let n = (2 * nm + 1) as usize;
    let wh = |m: i64| -> f64 { (0..g).map(|j| w[j] * (2.0 * PI * j as f64 * m as f64 / g as f64).cos()).sum::<f64>() / g as f64 }; // w even? use full complex below
    let _ = wh;
    // general (real w, complex coeffs) -> real symmetric via cos/sin basis: use real basis {1, cos m t, sin m t}
    let basis = |b: usize, t: f64| -> f64 { if b == 0 { 1.0 / (2.0 * PI).sqrt() } else { let m = ((b + 1) / 2) as f64; if b % 2 == 1 { (m * t).cos() / PI.sqrt() } else { (m * t).sin() / PI.sqrt() } } };
    let mut a = vec![0.0; n * n];
    let dt = 2.0 * PI / g as f64;
    for i in 0..n { for j in i..n {
        let mut s = 0.0; for q in 0..g { let t = q as f64 * dt; s += basis(i, t) * w[q] * basis(j, t); }
        s *= dt; if i == j { let m = ((i + 1) / 2) as f64; s += m * m; }
        a[i * n + j] = s; a[j * n + i] = s; } }
    let e = jacobi_eig(&a, n); e[1] - e[0]
}

// [refuter add] inverse iteration for eigenvector of symmetric a (n x n) near shift sig, deflating against `defl`
fn inv_iter(a: &[f64], n: usize, sig: f64, defl: &[Vec<f64>]) -> Vec<f64> {
    let mut x: Vec<f64> = (0..n).map(|i| 1.0 + 0.37 * (i as f64).sin()).collect();
    for _ in 0..30 {
        for d in defl { let pr: f64 = x.iter().zip(d).map(|(u, v)| u * v).sum(); for i in 0..n { x[i] -= pr * d[i]; } }
        let mut m: Vec<f64> = a.to_vec(); for i in 0..n { m[i * n + i] -= sig; }
        let mut b = x.clone();
        for c in 0..n { // Gaussian elimination, partial pivoting
            let piv = (c..n).max_by(|&i, &j| m[i * n + c].abs().partial_cmp(&m[j * n + c].abs()).unwrap()).unwrap();
            if piv != c { for k in 0..n { m.swap(c * n + k, piv * n + k); } b.swap(c, piv); }
            let d = m[c * n + c];
            for r in c + 1..n { let f = m[r * n + c] / d; if f == 0.0 { continue; } for k in c..n { m[r * n + k] -= f * m[c * n + k]; } b[r] -= f * b[c]; } }
        for c in (0..n).rev() { let mut s = b[c]; for k in c + 1..n { s -= m[c * n + k] * b[k]; } b[c] = s / m[c * n + c]; }
        let nr = b.iter().map(|v| v * v).sum::<f64>().sqrt(); x = b.iter().map(|v| v / nr).collect();
    }
    for d in defl { let pr: f64 = x.iter().zip(d).map(|(u, v)| u * v).sum(); for i in 0..n { x[i] -= pr * d[i]; } }
    let nr = x.iter().map(|v| v * v).sum::<f64>().sqrt(); x.iter().map(|v| v / nr).collect()
}

fn main() {
    let nm: i64 = 7; let g = 64;
    let cases = [Pm { a1: 1.0, a2: 1.5, k: 0.3, c: 0.0 }, Pm { a1: 2.0, a2: 0.5, k: 0.6, c: 0.2 }, Pm { a1: 0.0, a2: 0.0, k: 1.0, c: 0.0 },
                 Pm { a1: 3.0, a2: 3.0, k: 1.2, c: 0.4 }, Pm { a1: 0.5, a2: 0.5, k: 0.1, c: 0.05 },
                 Pm { a1: 1.0, a2: 1.5, k: 0.0, c: 0.0 }, Pm { a1: 2.0, a2: 0.5, k: 0.0, c: 0.0 }]; // last two: product positive control, gap == min rho
    println!("block Bochner (Satz 97) on S^1 x S^1: gap vs lambda_min(M)");
    for p in cases {
        // full 2D gap, real tensor basis
        let nb = (2 * nm + 1) as usize; let n = nb * nb; let dt = 2.0 * PI / g as f64;
        let bas = |b: usize, t: f64| -> f64 { if b == 0 { 1.0 / (2.0 * PI).sqrt() } else { let m = ((b + 1) / 2) as f64; if b % 2 == 1 { (m * t).cos() / PI.sqrt() } else { (m * t).sin() / PI.sqrt() } } };
        let tab: Vec<Vec<f64>> = (0..nb).map(|b| (0..g).map(|q| bas(b, q as f64 * dt)).collect()).collect();
        let mut w = vec![0.0; g * g];
        for q1 in 0..g { for q2 in 0..g { let (_, h1, h2, h11, h22, _) = hh(p, q1 as f64 * dt, q2 as f64 * dt);
            w[q1 * g + q2] = 0.25 * (h1 * h1 + h2 * h2) - 0.5 * (h11 + h22); } }
        let mut a = vec![0.0; n * n];
        for i in 0..n { let (i1, i2) = (i / nb, i % nb);
            for j in i..n { let (j1, j2) = (j / nb, j % nb);
                let mut s = 0.0;
                for q1 in 0..g { let b1 = tab[i1][q1] * tab[j1][q1]; if b1 == 0.0 { continue; }
                    for q2 in 0..g { s += b1 * tab[i2][q2] * tab[j2][q2] * w[q1 * g + q2]; } }
                s *= dt * dt;
                if i == j { let (m1, m2) = (((i1 + 1) / 2) as f64, ((i2 + 1) / 2) as f64); s += m1 * m1 + m2 * m2; }
                a[i * n + j] = s; a[j * n + i] = s; } }
        let e = jacobi_eig(&a, n); let gap = e[1] - e[0];
        // Satz 99 (T164): Bochner + Kato, local Schroedinger operators -L + V_i, V_i = d_i^2 H - |d1 d2 H| (Ric S^1 = 0)
        let mut rk = f64::MAX;
        for idx in 0..2 {
            let mut v = vec![0.0; g * g];
            for q1 in 0..g { for q2 in 0..g { let (_, _, _, h11, h22, h12) = hh(p, q1 as f64 * dt, q2 as f64 * dt);
                v[q1 * g + q2] = if idx == 0 { h11 } else { h22 } - h12.abs(); } }
            let mut ai = a.clone();
            for i in 0..n { let (i1, i2) = (i / nb, i % nb);
                for j in i..n { let (j1, j2) = (j / nb, j % nb); let mut s = 0.0;
                    for q1 in 0..g { let b1 = tab[i1][q1] * tab[j1][q1]; if b1 == 0.0 { continue; }
                        for q2 in 0..g { s += b1 * tab[i2][q2] * tab[j2][q2] * v[q1 * g + q2]; } }
                    s *= dt * dt; ai[i * n + j] += s; if i != j { ai[j * n + i] += s; } } }
            rk = rk.min(jacobi_eig(&ai, n)[0] - e[0]);
        }
        println!("    Satz 99 (Kato-Schroedinger): r = {rk:.6}, gap - r = {:+.3e}", gap - rk);
        assert!(gap >= rk - 1e-6, "Satz 99 violated");
        // conditional gaps (worst case over the other angle) and kappa
        let (mut r1, mut r2, mut kap) = (f64::MAX, f64::MAX, 0.0f64);
        for q in 0..g { let o = q as f64 * dt;
            let w1: Vec<f64> = (0..g).map(|j| { let (_, h1, _, h11, _, _) = hh(p, j as f64 * dt, o); 0.25 * h1 * h1 - 0.5 * h11 }).collect();
            let w2: Vec<f64> = (0..g).map(|j| { let (_, _, h2, _, h22, _) = hh(p, o, j as f64 * dt); 0.25 * h2 * h2 - 0.5 * h22 }).collect();
            r1 = r1.min(gap1d(&w1, nm)); r2 = r2.min(gap1d(&w2, nm));
            for j in 0..g { kap = kap.max(hh(p, q as f64 * dt, j as f64 * dt).5.abs()); } }
        // Satz 98: pointwise matrix M(u) with rho_1(t2), rho_2(t1), kappa(t1,t2); Holley-Stroock check rho_i(u) >= e^{-osc}
        let mut r1v = vec![0.0; g]; let mut r2v = vec![0.0; g]; let mut hs_ok = true;
        for q in 0..g { let o = q as f64 * dt;
            let w1: Vec<f64> = (0..g).map(|j| { let (_, h1, _, h11, _, _) = hh(p, j as f64 * dt, o); 0.25 * h1 * h1 - 0.5 * h11 }).collect();
            let w2: Vec<f64> = (0..g).map(|j| { let (_, _, h2, _, h22, _) = hh(p, o, j as f64 * dt); 0.25 * h2 * h2 - 0.5 * h22 }).collect();
            r1v[q] = gap1d(&w1, nm); r2v[q] = gap1d(&w2, nm);
            let osc1 = { let v: Vec<f64> = (0..g).map(|j| hh(p, j as f64 * dt, o).0).collect(); v.iter().cloned().fold(f64::MIN, f64::max) - v.iter().cloned().fold(f64::MAX, f64::min) };
            let osc2 = { let v: Vec<f64> = (0..g).map(|j| hh(p, o, j as f64 * dt).0).collect(); v.iter().cloned().fold(f64::MIN, f64::max) - v.iter().cloned().fold(f64::MAX, f64::min) };
            if r1v[q] < (-osc1).exp() - 1e-9 || r2v[q] < (-osc2).exp() - 1e-9 { hs_ok = false; } }
        let mut lloc = f64::MAX;
        for q1 in 0..g { for q2 in 0..g { let (a, b) = (r1v[q2], r2v[q1]); let k = hh(p, q1 as f64 * dt, q2 as f64 * dt).5.abs();
            lloc = lloc.min(0.5 * (a + b) - (0.25 * (a - b).powi(2) + k * k).sqrt()); } }
        println!("    Satz 98: inf_u lambda_min(M(u)) = {lloc:.6} (gap - it = {:+.3e}); Holley-Stroock rho_i(u) >= e^-osc: {hs_ok}", gap - lloc);
        assert!(gap >= lloc - 1e-6 && hs_ok);
        // [refuter add] Satz 98 (b) with the actual first excitation f = psi1/psi0, mu = psi0^2:
        // check E|grad f|^2 = lambda E f^2 (normalisation) and lambda E|grad f|^2 >= E[b^T M(u) b] >= E[Lambda |grad f|^2]
        {
            let psi0 = inv_iter(&a, n, e[0] - 1e-7, &[]);
            let psi1 = inv_iter(&a, n, e[1] - 1e-7, &[psi0.clone()]);
            let dbas = |b: usize, t: f64| -> f64 { if b == 0 { 0.0 } else { let m = ((b + 1) / 2) as f64; if b % 2 == 1 { -m * (m * t).sin() / PI.sqrt() } else { m * (m * t).cos() / PI.sqrt() } } };
            let dtab: Vec<Vec<f64>> = (0..nb).map(|b| (0..g).map(|q| dbas(b, q as f64 * dt)).collect()).collect();
            let (mut eg, mut ef2, mut rhs, mut elam) = (0.0, 0.0, 0.0, 0.0);
            for q1 in 0..g { for q2 in 0..g {
                let (mut p0, mut p1, mut d10, mut d20, mut d11, mut d21) = (0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
                for i in 0..n { let (i1, i2) = (i / nb, i % nb);
                    let v = tab[i1][q1] * tab[i2][q2]; let x1 = dtab[i1][q1] * tab[i2][q2]; let x2 = tab[i1][q1] * dtab[i2][q2];
                    p0 += psi0[i] * v; p1 += psi1[i] * v; d10 += psi0[i] * x1; d20 += psi0[i] * x2; d11 += psi1[i] * x1; d21 += psi1[i] * x2; }
                let w1 = (p0 * d11 - p1 * d10).powi(2) / (p0 * p0); let w2 = (p0 * d21 - p1 * d20).powi(2) / (p0 * p0); // psi0^2 |d_i f|^2
                let (ra, rb) = (r1v[q2], r2v[q1]); let k = hh(p, q1 as f64 * dt, q2 as f64 * dt).5.abs();
                let lam = 0.5 * (ra + rb) - (0.25 * (ra - rb).powi(2) + k * k).sqrt();
                eg += w1 + w2; ef2 += p1 * p1; rhs += ra * w1 + rb * w2 - 2.0 * k * (w1 * w2).sqrt(); elam += lam * (w1 + w2); } }
            let c = dt * dt; eg *= c; ef2 *= c; rhs *= c; elam *= c;
            println!("    Satz 98(b): E|grad f|^2={eg:.6} lambda*E f^2={:.6}; lambda*E|grad f|^2={:.6} >= E[bMb]={rhs:.6} >= E[Lambda|grad f|^2]={elam:.6}; E_w[Lambda]={:.6} <= lambda={gap:.6}",
                gap * ef2, gap * eg, elam / eg);
            assert!((eg - gap * ef2).abs() < 1e-5 * gap.max(1e-3), "(b) normalisation");
            assert!(gap * eg >= rhs - 1e-6 && rhs >= elam - 1e-9 && gap >= elam / eg - 1e-6, "Satz 98(b) violated");
        }
        let lm = 0.5 * (r1 + r2) - (0.25 * (r1 - r2).powi(2) + kap * kap).sqrt();
        println!("  a1={} a2={} k={} c={}: gap={:.6} rho=({:.4},{:.4}) kappa={:.4} lambda_min(M)={:.6} slack={:+.3e}",
            p.a1, p.a2, p.k, p.c, gap, r1, r2, kap, lm, gap - lm);
        assert!(gap >= lm - 1e-6, "Satz 97 violated");
        if p.k == 0.0 && p.c == 0.0 { assert!((gap - lm).abs() < 1e-8, "product control not sharp"); }
    }
}
