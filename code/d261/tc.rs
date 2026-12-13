// D261 checks.
// (1) P12 P23 P12 = d^-2 P12 and λmax(P12+P23) = 1+1/d on R⊗R̄⊗R, |Ω> = d^{-1/2} Σ|ii>  (group-independent).
// (2) SU(2) conditional link law dμ_t ∝ e^{t cosθ} sin²θ dθ on [0,π]: P_t(1/2 ≤ √(1+t) θ ≤ 1), inf over t; χ₃ limit.
// (3) Plancherel-weighted inverse dimension <1/d>_t = Σ n ĉ_n / Σ n² ĉ_n, ĉ_n = I_n(t)/I_1(t) (SU(2) character coefficients);
//     prediction <1/d>_t ~ sqrt(2/(π t)) for t→∞, → 1 for t→0.
use std::f64::consts::PI;
fn identity_check(d: usize) -> (f64, f64) {
    let n = d * d * d;
    let idx = |a: usize, b: usize, c: usize| (a * d + b) * d + c;
    // P12 = |Ω><Ω|_{12} ⊗ I_3, P23 = I_1 ⊗ |Ω><Ω|_{23}
    let mut p12 = vec![0.0f64; n * n]; let mut p23 = vec![0.0f64; n * n];
    for a in 0..d { for b in 0..d { for c in 0..d { for c2 in 0..d {
        p12[idx(a, a, c) * n + idx(b, b, c)] = if c == c2 { 1.0 / d as f64 } else { 0.0 };
        p23[idx(c, a, a) * n + idx(c, b, b)] = if c == c2 { 1.0 / d as f64 } else { 0.0 };
    }}}}
    let mm = |x: &Vec<f64>, y: &Vec<f64>| { let mut z = vec![0.0; n * n];
        for i in 0..n { for k in 0..n { let a = x[i * n + k]; if a != 0.0 { for j in 0..n { z[i * n + j] += a * y[k * n + j]; } } } } z };
    let t = mm(&mm(&p12, &p23), &p12);
    let err = (0..n * n).map(|i| (t[i] - p12[i] / (d * d) as f64).abs()).fold(0.0, f64::max);
    // λmax(P12+P23) by power iteration
    let s: Vec<f64> = (0..n * n).map(|i| p12[i] + p23[i]).collect();
    let mut v: Vec<f64> = (0..n).map(|i| 1.0 + (i as f64 * 0.37).sin()).collect(); let mut lam = 0.0;
    for _ in 0..2000 { let mut w = vec![0.0; n]; for i in 0..n { for j in 0..n { w[i] += s[i * n + j] * v[j]; } }
        let nr = w.iter().map(|x| x * x).sum::<f64>().sqrt(); lam = nr / v.iter().map(|x| x * x).sum::<f64>().sqrt(); v = w.iter().map(|x| x / nr).collect(); }
    (err, lam)
}
fn prob(t: f64) -> f64 {
    let (lo, hi) = (0.5 / (1.0 + t).sqrt(), 1.0 / (1.0 + t).sqrt());
    let f = |th: f64| ((th.cos() - 1.0) * t).exp() * th.sin().powi(2);
    let simp = |a: f64, b: f64, m: usize| { let h = (b - a) / m as f64; let mut s = f(a) + f(b);
        for i in 1..m { s += if i % 2 == 1 { 4.0 } else { 2.0 } * f(a + h * i as f64); } s * h / 3.0 };
    // split normalisation where the mass sits
    let w = (8.0 / (1.0 + t).sqrt()).min(PI);
    let z = simp(0.0, w, 20000) + if w < PI { simp(w, PI, 2000) } else { 0.0 };
    simp(lo, hi, 4000) / z
}
fn bessel_ratio_seq(t: f64, nmax: usize) -> Vec<f64> {
    // I_n(t) for n=0..nmax via Miller backward recurrence, normalised by exp series for I_0... use ratios only.
    let start = nmax + 60 + (t as usize);
    let mut ip1 = 0.0f64; let mut i = 1e-300f64; let mut v = vec![0.0f64; start + 2];
    for n in (1..=start).rev() { let im1 = ip1 + 2.0 * n as f64 / t * i; ip1 = i; i = im1; v[n - 1] = i;
        if i > 1e250 { for x in v.iter_mut() { *x /= 1e250; } ip1 /= 1e250; i /= 1e250; } }
    v.truncate(nmax + 1); v // proportional to I_n, n=0..nmax
}
fn main() {
    println!("# (1) identity P12P23P12 = P12/d^2, lambda_max(P12+P23) vs 1+1/d");
    for d in 1..=6 { let (e, l) = identity_check(d); println!("d={} max|P12P23P12-P12/d^2|={:.1e} lambda_max={:.12} 1+1/d={:.12}", d, e, l, 1.0 + 1.0 / d as f64); }
    println!("# (2) P_t(1/2<=sqrt(1+t)theta<=1); chi_3 limit = {:.6}", {
        let g = |x: f64| x * x * (-x * x / 2.0).exp(); let m = 20000; let h = 0.5 / m as f64; let mut s = g(0.5) + g(1.0);
        for i in 1..m { s += if i % 2 == 1 { 4.0 } else { 2.0 } * g(0.5 + h * i as f64); } s * h / 3.0 * (2.0f64 / PI).sqrt() });
    let mut mn = (1.0, 0.0);
    let ts: Vec<f64> = (0..=120).map(|k| if k == 0 { 0.0 } else { 10f64.powf(-3.0 + 9.0 * k as f64 / 120.0) }).collect();
    for &t in &ts { let p = prob(t); if p < mn.0 { mn = (p, t); } }
    for &t in &[0.0, 0.1, 1.0, 3.0, 10.0, 100.0, 1e4, 1e6] { println!("t={:<8} P={:.6}", t, prob(t)); }
    println!("inf over grid (121 pts, t in {{0}}∪[1e-3,1e6]) = {:.6} at t={:.4e}", mn.0, mn.1);
    println!("# (3) <1/d>_t = sum n c_n / sum n^2 c_n ; asymptote sqrt(2/(pi t))");
    for &t in &[0.5f64, 1.0, 2.0, 4.0, 8.0, 16.0, 64.0, 256.0, 1024.0, 4096.0] {
        let nmax = (40.0 * t.sqrt() + 60.0) as usize; let iv = bessel_ratio_seq(t, nmax);
        let (mut a, mut b) = (0.0, 0.0); for n in 1..=nmax { a += n as f64 * iv[n]; b += (n * n) as f64 * iv[n]; }
        println!("t={:<7} <1/d>={:.6} sqrt(2/(pi t))={:.6} ratio={:.5}", t, a / b, (2.0 / (PI * t)).sqrt(), a / b / (2.0 / (PI * t)).sqrt());
    }
}
