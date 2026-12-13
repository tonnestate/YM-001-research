// T171 checks. (1) SU(2) heat kernel eigen/fusion identities by quadrature on the class angle.
// (2) Maxwell (Feynman gauge, b=1) heat-smoothed Gaussian: precision P=(1/t)(I-R), R=(1+tÂ)^{-1};
//     Dobrushin row ratio Σ_{j≠i}|P_ij|/P_ii computed by lattice Fourier sums, L^4 torus.
use std::f64::consts::PI;
fn chi(j2: usize, th: f64) -> f64 { ((j2 as f64 + 1.0) * th).sin() / th.sin() }
fn su2_mean(t: f64, f: &dyn Fn(f64) -> f64) -> f64 {
    let n = 200_000; let mut s = 0.0;
    for k in 0..n {
        let th = (k as f64 + 0.5) * PI / n as f64;
        let mut kt = 0.0;
        for j2 in 0..200 { let j = j2 as f64 / 2.0; kt += (j2 as f64 + 1.0) * (-t * j * (j + 1.0)).exp() * chi(j2, th); }
        s += f(th) * kt * (2.0 / PI) * th.sin().powi(2) * PI / n as f64;
    }
    s
}
fn main() {
    for t in [0.1, 0.5, 1.0] {
        let a = su2_mean(t, &|th| chi(1, th));
        let b = su2_mean(t, &|th| chi(1, th).powi(2));
        println!("SU2 t={t}: E chi_1/2={a:.8} (2e^-3t/4={:.8})  E chi_1/2^2={b:.8} (1+3e^-2t={:.8})",
                 2.0 * (-0.75 * t).exp(), 1.0 + 3.0 * (-2.0 * t).exp());
        assert!((a - 2.0 * (-0.75 * t).exp()).abs() < 1e-6 && (b - 1.0 - 3.0 * (-2.0 * t).exp()).abs() < 1e-6);
        // U(1): K_t(θ)=Σ_n e^{-t n²} e^{inθ}; E[e^{2iθ}] = e^{-4t} by orthogonality (exact Fourier); numeric:
        let n = 100_000; let mut u = 0.0;
        for k in 0..n { let th = (k as f64 + 0.5) * 2.0 * PI / n as f64;
            let mut kt = 1.0; for m in 1..60 { kt += 2.0 * (-t * (m * m) as f64).exp() * (m as f64 * th).cos(); }
            u += (2.0 * th).cos() * kt / n as f64; }
        println!("U1  t={t}: E cos2θ={u:.8} (e^-4t={:.8})", (-4.0 * t).exp());
    }
    let l = 8usize; let n = l.pow(4);
    for t in [0.1, 1.0, 10.0] {
        // R(x) = (1/N) Σ_p cos(p·x)/(1+tÂ(p)); compute R at all x, then ratio.
        let mut r = vec![0.0; n];
        let ps: Vec<f64> = (0..l).map(|k| 2.0 * PI * k as f64 / l as f64).collect();
        let mut den = vec![0.0; n];
        for (i, d) in den.iter_mut().enumerate() { let mut a = 0.0; let mut q = i;
            for _ in 0..4 { a += 2.0 * (1.0 - ps[q % l].cos()); q /= l; } *d = 1.0 / (1.0 + t * a); }
        for (x, rx) in r.iter_mut().enumerate() { let mut s = 0.0;
            for (p, d) in den.iter().enumerate() { let (mut xx, mut pp, mut ph) = (x, p, 0.0);
                for _ in 0..4 { ph += ps[pp % l] * (xx % l) as f64; xx /= l; pp /= l; } s += ph.cos() * d; }
            *rx = s / n as f64; }
        let pii = (1.0 - r[0]) / t; let off: f64 = r[1..].iter().map(|v| v.abs() / t).sum();
        println!("Maxwell b=1 t={t}: R00={:.5}  min R={:.2e}  ratio={:.10}", r[0], r.iter().cloned().fold(1.0, f64::min), off / pii);
    }
}
