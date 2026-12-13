// T173: convolution dilution of the normalized SU(2) Wilson kernel K_b(U)=exp(b cos θ)/Z(b), U(1) control.
// Not interval-certified: f64 Bessel series.
fn bessel_i(n: u32, x: f64) -> f64 {
    let (h, mut t) = (x / 2.0, 1.0);
    for k in 1..=n { t *= h / k as f64; }
    let (mut s, mut k) = (t, 0u32);
    loop { k += 1; t *= h * h / (k as f64 * (k + n) as f64); s += t; if t <= 1e-18 * s { return s; } }
}
fn main() {
    let pstar = 1.0 / (2.0 * (48f64 * 48.0 * 81.0 * 81.0));
    println!("p* = {pstar:.6e}");
    for &b in &[2.0, 2.5, 8.0, 10.0] {
        let i1 = bessel_i(1, b);
        let lam: Vec<f64> = (1..200).map(|m| bessel_i(m + 1, b) / i1).collect(); // j=m/2, d=m+1
        let a = b * bessel_i(1, 2.0 * b) / (4.0 * i1 * i1) - 1.0;
        let a_chk: f64 = lam.iter().enumerate().map(|(m, l)| ((m + 2) as f64).powi(2) * l * l).sum();
        assert!((a - a_chk).abs() < 1e-9 * a, "Parseval");
        let n_bound = (2..).find(|&n| lam[0].powi(n - 2) * a <= pstar).unwrap();
        let exact = |n: i32| -> f64 { lam.iter().enumerate().map(|(m, l)| ((m + 2) as f64).powi(2) * l.powi(n)).sum() };
        let n_exact = (1..).find(|&n| exact(n) <= pstar).unwrap();
        let l0 = bessel_i(1, b) / bessel_i(0, b); // U(1) control, kernel exp(b cos θ)
        let a1: f64 = (1..400).map(|n| 2.0 * (bessel_i(n, b) / bessel_i(0, b)).powi(2)).sum();
        let n_u1 = (2..).find(|&n| l0.powi(n - 2) * a1 <= pstar).unwrap();
        println!("b={b:4.1} lam1/2={:.6} A={a:.6} n_bound={n_bound} n_exact={n_exact} | U(1): lam1={l0:.6} n_bound={n_u1}", lam[0]);
    }
}
