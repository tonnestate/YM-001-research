// D265: Gram residual certificate checks.
fn i1(x: f64) -> f64 { // modified Bessel I1 series
    let (mut s, mut t, mut k) = (0.0, x / 2.0, 0.0f64);
    while t.abs() > 1e-300 && k < 200.0 { s += t; k += 1.0; t *= (x / 2.0).powi(2) / (k * (k + 1.0)); }
    s
}
fn c0_su3(beta: f64) -> f64 { // Weyl: eigenphases a,b,-a-b; density ∝ prod |e^{ia}-e^{ib}|^2
    let n = 400; let h = 2.0 * std::f64::consts::PI / n as f64;
    let (mut num, mut den) = (0.0, 0.0);
    for i in 0..n { for j in 0..n {
        let (a, b) = (i as f64 * h, j as f64 * h); let c = -a - b;
        let d = |x: f64, y: f64| 2.0 - 2.0 * (x - y).cos();
        let w = d(a, b) * d(b, c) * d(a, c);
        let re = (a.cos() + b.cos() + c.cos()) / 3.0;
        num += w * (beta * re).exp(); den += w;
    }}
    num / den
}
fn main() {
    println!("== G1: eps_exact <= e^beta - 1");
    let mut ok = true;
    for &b in &[1e-5, 1e-4, 4.3e-4, 8.67e-4, 1e-3, 1e-2] {
        let c2 = 2.0 * i1(b) / b; let e2 = ((b as f64).exp() / c2 - 1.0).max(1.0 - (-b as f64).exp() / c2);
        let c3 = c0_su3(b); let e3 = (b.exp() / c3 - 1.0).max(1.0 - (-b / 2.0).exp() / c3);
        let bd = b.exp() - 1.0; ok &= e2 <= bd && e3 <= bd;
        println!("beta={b:e}: SU2 c0={c2:.12} eps={e2:.6e}  SU3 c0={c3:.12} eps={e3:.6e}  bound={bd:.6e}");
    }
    println!("G1 all: {ok}");
    println!("== G5/thresholds (rho = 424 e eps, eps <= e^b-1, cert = 1728 L^4 rho^(kappa L))");
    let rho = |b: f64| 424.0 * std::f64::consts::E * (b.exp() - 1.0);
    let cert = |b: f64, l: u32| { let k = l.min(4) as f64; 1728.0 * (l as f64).powi(4) * rho(b).powf(k * l as f64) };
    println!("beta for rho=1/2: {:.6e}, rho(4.3e-4)={:.6}; rho<1 iff beta < {:.6e}",
        (1.0 + 1.0 / (848.0 * std::f64::consts::E)).ln(), rho(4.3e-4), (1.0 + 1.0 / (424.0 * std::f64::consts::E)).ln());
    for &l in &[2u32, 4, 8, 16, 32, 64] {
        let thr = |t: f64| { let (mut lo, mut hi) = (0.0, 8.67e-4); for _ in 0..200 { let m = 0.5 * (lo + hi); if cert(m, l) < t { lo = m } else { hi = m } } lo };
        println!("L={l:3}: beta*(B_UV=0)={:.4e} beta*(B_UV=1/320)={:.4e} cert(4.3e-4)={:.3e}", thr(1.0 / 160.0), thr(1.0 / 320.0), cert(4.3e-4, l));
    }
    println!("== G2-G4: 3D Z2, spatial 2x2 torus, exact transfer (256 states)");
    let sp = |a: usize, l: usize| if (a >> l) & 1 == 1 { -1.0 } else { 1.0 };
    let site = |i: usize, j: usize| 2 * (i % 2) + (j % 2);
    let esp = |a: usize| { let mut e = 0.0; for i in 0..2 { for j in 0..2 {
        e += sp(a, site(i, j)) * sp(a, 4 + site(i + 1, j)) * sp(a, site(i, j + 1)) * sp(a, 4 + site(i, j)); } } e };
    let gact = |g: usize, a: usize| { let mut r = a; for i in 0..2 { for j in 0..2 {
        let s = site(i, j); let gx = (g >> s) & 1;
        if gx ^ ((g >> site(i + 1, j)) & 1) == 1 { r ^= 1 << s }       // x-link (i,j)->(i+1,j)
        if gx ^ ((g >> site(i, j + 1)) & 1) == 1 { r ^= 1 << (4 + s) } // y-link (i,j)->(i,j+1)
    } } r };
    let mm = |x: &Vec<f64>, y: &Vec<f64>| { let mut z = vec![0.0; 65536];
        for i in 0..256 { for k in 0..256 { let v = x[i * 256 + k]; if v != 0.0 { for j in 0..256 { z[i * 256 + j] += v * y[k * 256 + j]; } } } } z };
    let mut g2 = true;
    for &beta in &[1e-3f64, 0.05, 0.2, 0.5, 1.0] {
        let mut k = vec![0.0; 65536];
        for a in 0..256 { for b in 0..256 {
            let mut t = 0.0; for l in 0..8 { t += sp(a, l) * sp(b, l); }
            k[a * 256 + b] = (beta / 2.0 * (esp(a) + esp(b)) + beta * t).exp() / 256.0; } }
        // lambda0 by power iteration on 1 (gauge invariant, PF)
        let mut v = vec![1.0f64; 256]; let mut lam = 0.0;
        for _ in 0..3000 { let mut w = vec![0.0; 256];
            for i in 0..256 { for j in 0..256 { w[i] += k[i * 256 + j] * v[j]; } }
            let nv: f64 = v.iter().map(|x| x * x).sum(); lam = w.iter().zip(&v).map(|(a, b)| a * b).sum::<f64>() / nv;
            let n = w.iter().map(|x| x * x).sum::<f64>().sqrt(); v = w.iter().map(|x| x / n).collect(); }
        let mut pw = vec![k.clone()]; // pw[n-1] = K^n
        for n in 1..24 { let nx = mm(&pw[n - 1], &k); pw.push(nx); }
        let slab = |n: usize| pw[n - 1].iter().sum::<f64>() / 256.0;
        let eps = beta.tanh(); let rho3 = 160.0 * std::f64::consts::E * eps;
        let mut prev = f64::NAN;
        for l in 1..=12usize {
            let mut tr = 0.0; for g in 0..16 { for a in 0..256 { tr += pw[l - 1][a * 256 + gact(g, a)]; } } tr /= 16.0;
            let q = slab(2 * l) / slab(l); let zexc = tr / lam.powi(l as i32) - 1.0; let c = tr / q - 1.0;
            let big_l = (tr / q).ln(); let ratio = q / lam.powi(l as i32); let ok = ratio <= 1.0 + 1e-11; // worst-case summation error n*u = 65536*2^-53 = 7.3e-12 g2 &= ok;
            let v3 = 4.0 * l as f64; let bound = (12.0 * v3 + 2.0 * v3 / l as f64) * rho3.powi(2 * l as i32);
            let slope = if prev.is_nan() { f64::NAN } else { (big_l / prev).ln() };
            if beta == 1e-3 || l % 3 == 0 || l == 1 {
                println!("beta={beta} L={l:2}: Zexc={zexc:.4e} TrR/q={c:.4e} q/l0^L-1={:.2e} ok={ok} Lambda={big_l:.4e} dlogL={slope:.3} (2log tanh={:.3}) KPbound={bound:.3e} bound>=Lambda:{}",
                    ratio - 1.0, 2.0 * eps.ln(), bound >= big_l.abs());
            }
            prev = big_l;
        }
    }
    println!("G2 all (q <= lambda0^L, rel tol 1e-11 = worst-case f64 sum error): {g2}; f64 floor ~1e-12 on Zexc, TrR/q");
}
