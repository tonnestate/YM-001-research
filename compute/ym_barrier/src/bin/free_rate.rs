//! Free (Gaussian, uncolored) block-averaged kernel: physical UV rate of the coarse Hessian.
//! Coarse covariance of the block average of a massless 4D lattice field of fine spacing 1/M:
//!   C_M(k) = sum_{n in Z_M^4} prod_mu f_M(q_mu) / omega_M(q),  q = k + 2 pi n,
//!   f_M(q) = sin^2(q/2) / (M^2 sin^2(q/2M)),  omega_M(q) = sum_mu 4 M^2 sin^2(q_mu/2M).
//! H_M = 1/C_M. All terms positive: naive f64 summation has relative error <= N*2^-53 (N = M^4 + 8).
use std::f64::consts::PI;

fn c_m(m: usize, k: [f64; 4]) -> f64 {
    let mf = m as f64;
    // per-axis tables: f(q) and s(q) = 4 M^2 sin^2(q/2M)
    let tab: Vec<Vec<(f64, f64)>> = (0..4).map(|mu| (0..m).map(|n| {
        let q = k[mu] + 2.0 * PI * n as f64;
        let s = (q / (2.0 * mf)).sin();
        ((q / 2.0).sin().powi(2) / (mf * mf * s * s), 4.0 * mf * mf * s * s)
    }).collect()).collect();
    std::thread::scope(|sc| {
        let hs: Vec<_> = (0..m).map(|a| { let tab = &tab; sc.spawn(move || {
            let mut acc = 0.0;
            let (fa, sa) = tab[0][a];
            for &(fb, sb) in &tab[1] { for &(fc, scc) in &tab[2] { for &(fd, sd) in &tab[3] {
                acc += fa * fb * fc * fd / (sa + sb + scc + sd);
            }}}
            acc })}).collect();
        hs.into_iter().map(|h| h.join().unwrap()).sum()
    })
}

fn main() {
    let dir = [1.0, 0.7, 0.4, 0.2];
    let ms = [3usize, 9, 27, 81];
    println!("s | H_3 | D(3) D(9) D(27) | D9/D3 D27/D9 | D(3)/|k|^4 | relerr bound(M=81)");
    for s in [0.05, 0.1, 0.2, 0.4, 0.8, 1.6] {
        let k = dir.map(|x| x * s);
        let k2: f64 = k.iter().map(|x| x * x).sum();
        let h: Vec<f64> = ms.iter().map(|&m| 1.0 / c_m(m, k)).collect();
        let d: Vec<f64> = (0..3).map(|i| h[i] - h[i + 1]).collect();
        let err = (81f64.powi(4) + 8.0) * 2f64.powi(-53) * h[3];
        println!("{s} | {:.9e} | {:.4e} {:.4e} {:.4e} | {:.5} {:.5} | {:.5e} | {:.1e}",
            h[0], d[0], d[1], d[2], d[1] / d[0], d[2] / d[1], d[0] / (k2 * k2), err);
    }
    println!("prediction P2: ratio -> 1/9 = {:.5}; Lean per-step bound 3^(-1/2) = {:.5}", 1.0 / 9.0, 3f64.powf(-0.5));
}
