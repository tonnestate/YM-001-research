// T170 Lemma 110: TV(vMF_b(v), vMF_b(-v)) on S^3 = ∫_0^1 sinh(bt)√(1-t²) / ∫_0^1 cosh(bt)√(1-t²).
// Single-link Dobrushin needs 2·TV(b_max) < 1 with b_max = 2(d-1)β (worst-case aligned staples).
fn tv(b: f64) -> f64 {
    let n = 200_000;
    let (mut s, mut c) = (0.0, 0.0);
    for k in 0..n {
        let t = (k as f64 + 0.5) / n as f64;
        let w = (1.0 - t * t).sqrt();
        s += (b * t).sinh() * w;
        c += (b * t).cosh() * w;
    }
    s / c
}
fn main() {
    assert!(tv(0.0).abs() < 1e-12);
    for b in [0.1, 0.5, 1.0, 2.0, 5.0, 20.0] { println!("b={b:5} TV={:.6}", tv(b)); }
    let (mut lo, mut hi) = (0.0, 10.0);
    for _ in 0..60 { let m = 0.5 * (lo + hi); if tv(m) < 0.5 { lo = m } else { hi = m } }
    println!("TV=1/2 at b*={lo:.6}; d=4: beta* = b*/6 = {:.6}", lo / 6.0);
}
