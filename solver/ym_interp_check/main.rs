// Control of the monotone-free-energy interpolation (Owner-Vorschlag 2026-12-11) in the free massive 4D lattice scalar.
// Spatial n^3 torus, time T: Z = prod_k e^{-T th/2}/(1-e^{-T th}), cosh th = 1 + (m^2+sum 4 sin^2)/2.
// E(n) = B(n) - n^4 f_inf ; z_n = prod 1/(1-e^{-n th}) - 1 ; checks z_n <= e^{2E}-1, 2B-B_rect<=2E, E(n)<=16E(n_k) (M=2).
fn th(n: usize, m2: f64) -> Vec<f64> {
    let s: Vec<f64> = (0..n).map(|k| 4.0 * (std::f64::consts::PI * k as f64 / n as f64).sin().powi(2)).collect();
    let mut v = Vec::new(); for a in &s { for b in &s { for c in &s { v.push((1.0 + (m2 + a + b + c) / 2.0).acosh()); } } } v
}
fn ksum<I: Iterator<Item = f64>>(it: I) -> f64 { let (mut s, mut c) = (0.0f64, 0.0f64); for x in it { let y = x - c; let t = s + y; c = (t - s) - y; s = t; } s }
fn main() {
    let m: f64 = std::env::args().nth(1).unwrap().parse().unwrap(); let m2 = m * m;
    let tbar: f64 = { let v = th(160, m2); ksum(v.iter().cloned()) / v.len() as f64 };
    let e_of = |n: usize, t: usize| -> f64 { // B(n^3 x t) - n^3 t f_inf
        let v = th(n, m2); let bulk: f64 = ksum(v.iter().map(|x| x - tbar));
        -(t as f64) / 2.0 * bulk - v.iter().map(|x| (-(-(t as f64) * x).exp()).ln_1p()).sum::<f64>() };
    let es: Vec<f64> = (0..=40).map(|n| if n < 2 { f64::NAN } else { e_of(n, n) }).collect();
    let mut all = true;
    for n in 2..=40usize {
        let v = th(n, m2);
        let z = (-v.iter().map(|x| (-(-(n as f64) * x).exp()).ln_1p()).sum::<f64>()).exp_m1();
        let e = es[n]; let gap2 = 2.0 * e - e_of(n, 2 * n);
        let nk = { let mut k = 2; while 2 * k <= n { k *= 2 } k };
        let floor = 1e-12 * (n as f64).powi(4); if e < floor { println!("m={m} n={n:2} E={e:.3e} below f64 floor {floor:.1e}: unresolved, skipped"); continue; }
        let c1 = z <= (2.0 * e).exp_m1() * (1.0 + 1e-9); let c2 = gap2 >= -1e-9 && gap2 <= 2.0 * e + 1e-9; let c3 = e <= 16.0 * es[nk] + 1e-12;
        all &= c1 && c2 && c3;
        if n % 4 == 0 || (n >= 11 && n <= 14) || !(c1 && c2 && c3) { println!("m={m} n={n:2} E={e:.4e} z={z:.4e} e^2E-1={:.4e} 2B-Brect={gap2:.4e} n_k={nk} 16E(n_k)={:.4e} ok={}", (2.0*e).exp_m1(), 16.0*es[nk], c1&&c2&&c3); }
    }
    println!("m={m} ALL_OK={all}");
}
