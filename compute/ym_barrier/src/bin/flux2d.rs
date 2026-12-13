// T147 Satz 51 check (2D, exact): purity decomposition P = sum_e p_e^2 P_e >= p0^2 P0 by centre flux.
// SU(2) lattice: rho eigenvalues ∝ (I_{2j+1}(β)/I_1(β))^A, A=n^2 plaquettes, β=4n^2/(g^2 L^2), torus L=T.
// e = 2j mod 2. Continuum: weights e^{-y C_j/2}, y = g^2 A. G2 control (centreless): all sectors neutral.
fn log_ratios(beta: f64, nu0: usize, nmax: usize) -> Vec<f64> {
    let kk = nu0 + nmax + beta as usize + 600;
    let mut r = vec![0.0f64; kk + 2];
    for k in (0..=kk).rev() { r[k] = beta / (2.0 * (k as f64 + 1.0) + beta * r[k + 1]); }
    let mut out = vec![0.0; nmax + 1];
    for k in 1..=nmax { out[k] = out[k - 1] + r[nu0 + k - 1].ln(); }
    out
}
fn lse(v: &[f64]) -> f64 { let m = v.iter().cloned().fold(f64::NEG_INFINITY, f64::max); m + v.iter().map(|x| (x - m).exp()).sum::<f64>().ln() }
// given log-weights per state and sector label, return (-log P, -2 log p0, -log P0)
fn decomp(lw: &[f64], sec: &[usize]) -> (f64, f64, f64) {
    let lz = lse(lw);
    let lp = lse(&lw.iter().map(|x| 2.0 * x).collect::<Vec<_>>()) - 2.0 * lz;
    let n0: Vec<f64> = lw.iter().zip(sec).filter(|(_, &s)| s == 0).map(|(x, _)| *x).collect();
    let lz0 = lse(&n0);
    let lp0 = lse(&n0.iter().map(|x| 2.0 * x).collect::<Vec<_>>()) - 2.0 * lz0;
    // identity check: P = sum_e p_e^2 P_e  (sum over sectors)
    let mut s = 0.0;
    for e in 0..2 { let v: Vec<f64> = lw.iter().zip(sec).filter(|(_, &q)| q == e).map(|(x, _)| *x).collect();
        if v.is_empty() { continue; } let lze = lse(&v); let lpe = lse(&v.iter().map(|x| 2.0 * x).collect::<Vec<_>>()) - 2.0 * lze;
        s += (2.0 * (lze - lz) + lpe).exp(); }
    assert!((s.ln() - lp).abs() < 1e-10, "identity violated");
    (-lp, -2.0 * (lz0 - lz), -lp0)
}
fn main() {
    let jmax = 80usize;
    println!("SU(2) 2D: x=g^2A; columns -logP | -2log p0 (flux) | -logP0 (neutral); lattice n -> continuum");
    for &x in &[1.0f64, 4.0, 8.0, 16.0] {
        for &n in &[4usize, 16, 64, 0] {
            let (lw, sec): (Vec<f64>, Vec<usize>) = if n == 0 {
                (0..=jmax).map(|k| (-x * (k as f64 / 2.0) * (k as f64 / 2.0 + 1.0) / 2.0, k % 2)).unzip()
            } else {
                let a = (n * n) as f64; let beta = 4.0 * a / x;
                let lr = log_ratios(beta, 1, jmax);
                (0..=jmax).map(|k| (a * lr[k], k % 2)).unzip()
            };
            let (t, f, p0) = decomp(&lw, &sec);
            println!("  x={x:5.1} n={:>5}: {t:.4e} | {f:.4e} | {p0:.4e}", if n == 0 { "cont".to_string() } else { n.to_string() });
        }
    }
    // G2 continuum control, Casimirs (adjoint=4): 1:0, 7:2, 14:4, 27:14/3, 64:7, 77:8 ; all neutral (no centre)
    println!("G2 2D continuum (centreless): flux term identically 0, all weight in neutral purity");
    let cg = [0.0f64, 2.0, 4.0, 14.0 / 3.0, 7.0, 8.0];
    for &x in &[1.0f64, 4.0, 8.0, 16.0] {
        let lw: Vec<f64> = cg.iter().map(|c| -x * c / 2.0).collect();
        let (t, f, p0) = decomp(&lw, &vec![0; lw.len()]);
        println!("  x={x:5.1}: {t:.4e} | {f:.4e} | {p0:.4e}");
    }
}
