// T175: SU(3) class-function integrals via Weyl integration formula (eigenangles a,b, c=-a-b).
// Haar density = |Δ|²/((2π)² 3!), Δ = Π_{i<j}(e^{iθi}-e^{iθj}).
use std::f64::consts::PI;
fn main() {
    let n = 400usize; let h = 2.0 * PI / n as f64;
    let mut acc = [[0.0f64; 2]; 5]; // re,im for: |χ|², χ², χ³, χ²χ̄, 1
    for i in 0..n { for j in 0..n {
        let (a, b) = (i as f64 * h, j as f64 * h); let c = -a - b;
        let (ch_re, ch_im) = (a.cos() + b.cos() + c.cos(), a.sin() + b.sin() + c.sin());
        let d2 = |x: f64, y: f64| 2.0 - 2.0 * (x - y).cos(); // |e^{ix}-e^{iy}|²
        let w = d2(a, b) * d2(a, c) * d2(b, c) * h * h / (4.0 * PI * PI * 6.0);
        let mul = |p: (f64, f64), q: (f64, f64)| (p.0 * q.0 - p.1 * q.1, p.0 * q.1 + p.1 * q.0);
        let ch = (ch_re, ch_im); let cb = (ch_re, -ch_im);
        let vals = [mul(ch, cb), mul(ch, ch), mul(mul(ch, ch), ch), mul(mul(ch, ch), cb), (1.0, 0.0)];
        for k in 0..5 { acc[k][0] += w * vals[k].0; acc[k][1] += w * vals[k].1; }
    }}
    let names = ["|chi|^2", "chi^2", "chi^3", "chi^2 chibar", "1"];
    let want = [1.0, 0.0, 1.0, 0.0, 1.0];
    for k in 0..5 {
        println!("{:14} = {:+.10} {:+.10}i (want {})", names[k], acc[k][0], acc[k][1], want[k]);
        assert!((acc[k][0] - want[k]).abs() < 1e-8 && acc[k][1].abs() < 1e-8);
    }
    // 2x2 tube transfer block lam^4 [[1,3lam],[3lam,1]]: eigen 1±3lam; C-even slower
    for lam in [0.05f64, 0.1, 0.2] { println!("lam={lam}: rho(switch)/rho(no switch) = {:.4}", 1.0 + 3.0 * lam); }
}
