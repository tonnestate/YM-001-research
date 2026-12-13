// YM-001: explicit certified constant C with |log(Z/Z_G) - (2407/3072) g^2| <= C g^4 (open hypercube, axial gauge).
// Inputs: coercivity S_t(A) >= kappa |A|^2, kappa = 1/(51 pi^2)  [= 2/(51pi^2) sum |X|_HS^2, |X|_HS^2 = |A|^2/2];
// det Delta = 82944, Delta >= I/4 (ym_hypercube_cov), c2 = 2407/3072 (ym_cumulant4).
// Bounds (see T123): |d^j_t (S_t - S_2)| <= c_j r^{j+2} e^{g r},  c_j = 4*3^{(j+2)/2}/((j+1)(j+2));
// |d^m_t J_t| <= (sqrt(17) r)^m ;  d^4(EJ)/E <= sum_k C(4,k) B_k(psi) (sqrt17 r)^{4-k}.  Interval arithmetic, outward rounding, no libm.
#[derive(Clone, Copy, Debug)]
struct I { l: f64, h: f64 }
fn dn(x: f64) -> f64 { x.next_down() } fn up(x: f64) -> f64 { x.next_up() }
impl I {
    fn p(x: f64) -> I { I { l: x, h: x } }
    fn add(self, o: I) -> I { I { l: dn(self.l + o.l), h: up(self.h + o.h) } }
    fn sub(self, o: I) -> I { I { l: dn(self.l - o.h), h: up(self.h - o.l) } }
    fn mul(self, o: I) -> I { let c = [self.l * o.l, self.l * o.h, self.h * o.l, self.h * o.h];
        I { l: dn(c.iter().cloned().fold(f64::INFINITY, f64::min)), h: up(c.iter().cloned().fold(f64::NEG_INFINITY, f64::max)) } }
    fn div(self, o: I) -> I { assert!(o.l > 0.0); let c = [self.l / o.l, self.l / o.h, self.h / o.l, self.h / o.h];
        I { l: dn(c.iter().cloned().fold(f64::INFINITY, f64::min)), h: up(c.iter().cloned().fold(f64::NEG_INFINITY, f64::max)) } }
    fn sqrt(self) -> I { I { l: dn(self.l.sqrt()), h: up(self.h.sqrt()) } }
    fn powi(self, n: u32) -> I { let mut r = I::p(1.0); for _ in 0..n { r = r.mul(self); } r }
}
// exp for x in interval, x >= -50: argument reduction by 2^20, Taylor degree 12 with remainder
fn exp(x: I) -> I { if x.h < -700.0 { return I { l: 0.0, h: 1e-300 }; } let k = 20; let s = I::p(1.0 / (1u64 << k) as f64); let y = x.mul(s);
    let mut t = I::p(1.0); let mut sum = I::p(1.0);
    for i in 1..=12 { t = t.mul(y).div(I::p(i as f64)); sum = sum.add(t); }
    let ay = y.l.abs().max(y.h.abs()); let rem = up(2.0 * ay.powi(13) / 6227020800.0); // |y|<1/2: tail <= 2|y|^13/13!
    let mut r = I { l: dn(sum.l - rem), h: up(sum.h + rem) }; for _ in 0..k { r = r.mul(r); } r }
fn ln10() -> f64 { std::f64::consts::LN_10 }
fn lg(x: I) -> String { if x.l <= 0.0 { return format!("<=10^{:.3}", x.h.log10()); } format!("10^[{:.3},{:.3}]", x.l.ln() / ln10(), x.h.ln() / ln10()) } // display only
type P = Vec<I>; // polynomial in r
fn padd(a: &P, b: &P) -> P { let n = a.len().max(b.len()); (0..n).map(|i| a.get(i).cloned().unwrap_or(I::p(0.0)).add(b.get(i).cloned().unwrap_or(I::p(0.0)))).collect() }
fn pmul(a: &P, b: &P) -> P { let mut r = vec![I::p(0.0); a.len() + b.len() - 1]; for (i, x) in a.iter().enumerate() { for (j, y) in b.iter().enumerate() { r[i + j] = r[i + j].add(x.mul(*y)); } } r }
fn psc(a: &P, c: I) -> P { a.iter().map(|x| x.mul(c)).collect() }
fn mono(c: I, d: usize) -> P { let mut v = vec![I::p(0.0); d + 1]; v[d] = c; v }
fn bell(k: usize, x: &[P]) -> P { // complete Bell polynomials B_0..B_4 in x1..x4
    let one = mono(I::p(1.0), 0); let m = |a: &P, b: &P| pmul(a, b); let s = |a: &P, c: f64| psc(a, I::p(c));
    match k { 0 => one, 1 => x[1].clone(), 2 => padd(&m(&x[1], &x[1]), &x[2]),
        3 => padd(&padd(&m(&m(&x[1], &x[1]), &x[1]), &s(&m(&x[1], &x[2]), 3.0)), &x[3]),
        4 => { let x1 = &x[1]; let a = m(&m(x1, x1), &m(x1, x1)); let b = s(&m(&m(x1, x1), &x[2]), 6.0); let c = s(&m(x1, &x[3]), 4.0); let d = s(&m(&x[2], &x[2]), 3.0);
            padd(&padd(&padd(&padd(&a, &b), &c), &d), &x[4]) }
        _ => unreachable!() } }
fn main() {
    let pi = I { l: std::f64::consts::PI, h: up(std::f64::consts::PI) };
    let kappa = I::p(1.0).div(I::p(51.0).mul(pi).mul(pi));
    let det15 = I::p(23887872.0); // 82944^{3/2} = 82944*288
    let s17 = I::p(17.0).sqrt();
    let c2 = I::p(2407.0).div(I::p(3072.0));
    // psi_j polynomials (without exponential factor)
    let cj = |j: u32| -> I { let t = if j % 2 == 0 { I::p(3.0).powi((j + 2) / 2) } else { I::p(3.0).powi((j + 1) / 2).mul(I::p(3.0).sqrt()) };
        I::p(4.0).mul(t).div(I::p(((j + 1) * (j + 2)) as f64)) };
    let psi: Vec<P> = (0..=4).map(|j| if j == 0 { vec![] } else { mono(cj(j), j as usize + 2) }).collect();
    let binom = [1.0, 4.0, 6.0, 4.0, 1.0];
    let mut q4: P = vec![I::p(0.0)];
    for k in 0..=4usize { let t = pmul(&psc(&bell(k, &psi), I::p(binom[k])), &mono(s17.powi((4 - k) as u32), 4 - k)); q4 = padd(&q4, &t); }
    // Taylor coefficients at t=0 for the tail: |tau_k| <= sum_i C(k,i) B_i(psi(0)) (sqrt17 r)^{k-i}
    let bin = |n: usize, k: usize| -> f64 { let mut r = 1.0; for i in 0..k { r = r * (n - i) as f64 / (i + 1) as f64; } r };
    let tau: Vec<P> = (0..=3usize).map(|k| { let mut t: P = vec![I::p(0.0)]; for i in 0..=k { t = padd(&t, &pmul(&psc(&bell(i, &psi), I::p(bin(k, i))), &mono(s17.powi((k - i) as u32), k - i))); } t }).collect();
    // Gaussian-type radial moment: (1/Z_G) int r^n e^{-a r^2} dA = det^{3/2} (2a)^{-25.5} [Gamma((51+n)/2)/Gamma(51/2)] a^{-n/2}, n even
    let mom_even = |n: usize, a: I| -> I { let base = I::p(1.0).div(I::p(2.0).mul(a)); let b255 = base.powi(25).mul(base.sqrt());
        let mut gr = I::p(1.0); for i in 0..n / 2 { gr = gr.mul(I::p(25.5 + i as f64)); } det15.mul(b255).mul(gr).div(a.powi((n / 2) as u32)) };
    let mom = |n: usize, a: I| -> I { if n % 2 == 0 { mom_even(n, a) } else { mom_even(n - 1, a).add(mom_even(n + 1, a)).mul(I::p(0.5)) } };
    let integ = |p: &P, a: I| -> I { p.iter().enumerate().fold(I::p(0.0), |s, (n, c)| if c.h == 0.0 { s } else { s.add(c.mul(mom(n, a))) }) };
    println!("kappa = {:.6e}; Q4 degree {}; c_1..c_4 = {:?}", kappa.l, q4.len() - 1, (1..=4).map(|j| format!("{:.4}", cj(j).h)).collect::<Vec<_>>());
    println!("{:>8} | {:>26} | {:>26} | {:>26}", "g0", "M4/24 (best theta)", "C_tail", "C1 (Z-level)");
    let mut rows = vec![];
    for &g0 in &[1e-1f64, 3e-2, 1e-2, 1e-3, 1e-6, 1e-12, 1e-18] {
        let g = I::p(g0);
        // e^{4 g r} e^{-kappa r^2} <= e^{4g^2/(theta kappa)} e^{-(1-theta) kappa r^2}; optimise theta
        let mut best = I::p(f64::INFINITY);
        for i in 1..400 { let th = I::p(i as f64 / 400.0); let a = I::p(1.0).sub(th).mul(kappa);
            let v = integ(&q4, a).mul(exp(I::p(4.0).mul(g).mul(g).div(th.mul(kappa)))).div(I::p(24.0)); if v.h < best.h { best = v; } }
        // global alternative: e^{t sigma_p} <= e^{4 pi} per factor, at most 4 factors
        let glob = integ(&q4, kappa).mul(exp(I::p(16.0).mul(pi))).div(I::p(24.0)); if glob.h < best.h { best = glob; }
        // tail: |E[T3 1_{r>2pi/g}]| <= sum_k g^k/k! (1/Z_G) int_{r>R} |tau_k| e^{-r^2/8} <= e^{-R^2/16} sum_k g^k/k! int |tau_k| e^{-r^2/16}
        let a16 = I::p(1.0 / 16.0); let fact = [1.0, 1.0, 2.0, 6.0];
        let mut tl = I::p(0.0); for k in 0..=3 { tl = tl.add(integ(&tau[k], a16).mul(g.powi(k as u32)).div(I::p(fact[k]))); }
        let r2 = I::p(2.0).mul(pi).div(g); let tail = tl.mul(exp(I::p(0.0).sub(r2.mul(r2).div(I::p(16.0))))).div(g.powi(4));
        // tail factor decreasing in g only for g <= 1.11: sup over g<=g0 attained at g0 (x^2 e^{-pi^2 x/4} decreasing for x>=8/pi^2) -- valid as g0 <= 1
        let c1 = best.add(tail);
        println!("{:>8.0e} | {:>26} | {:>26} | {:>26}", g0, lg(best), lg(tail), lg(c1));
        rows.push((g0, c1));
    }
    // log step: x = Z/Z_G - 1, |x| <= xi := c2 g^2 + C1 g^4. If xi <= 1/2: |log(1+x) - x| <= x^2 <= xi^2.
    // => |log(Z/Z_G) - c2 g^2| <= g^4 [C1 + (c2 + C1 g0^2)^2]  for all 0 < g <= g0 with xi(g0) <= 1/2.
    for (g0, c1) in rows { let g = I::p(g0); let xi = c2.mul(g).mul(g).add(c1.mul(g.powi(4)));
        if xi.h <= 0.5 { let inner = c2.add(c1.mul(g).mul(g)); let cc = c1.add(inner.mul(inner));
            println!("THEOREM (certified): for 0 < g <= {:.0e}:  |log(Z/Z_G) - 2407/3072 g^2| <= C g^4 with C <= {:.6e}", g0, cc.h);
        } else { println!("g0 = {:.0e}: xi = {} > 1/2, log step not covered", g0, lg(xi)); } }

    // ================= small-field / large-field split =================
    // exact Gaussian moments of r^2 under N(0, C (x) I3), C = M/48: cumulants k_j = 3 2^{j-1} (j-1)! tr(C^j)
    let txt = std::fs::read_to_string("../ym_hypercube_cov/hypercube_cov_17x17.txt").unwrap();
    let rows: Vec<Vec<i128>> = txt.lines().filter(|l| !l.starts_with('#')).map(|l| l.split(' ').map(|x| x.parse().unwrap()).collect()).collect();
    let m = &rows[17..34];
    let mut pw: Vec<Vec<i128>> = (0..17).map(|i| (0..17).map(|j| (i == j) as i128).collect()).collect();
    let mut trc = vec![I::p(0.0)];
    for k in 1..=8 { pw = (0..17).map(|i| (0..17).map(|j| (0..17).map(|l| pw[i][l] * m[l][j]).sum()).collect()).collect();
        let t: i128 = (0..17).map(|i| pw[i][i]).sum(); let tf = t as f64; trc.push(I { l: dn(tf), h: up(tf) }.div(I::p(48.0).powi(k as u32))); }
    println!("tr C = {:.6} (exact 179/12 = {:.6})", trc[1].h, 179.0 / 12.0);
    let gauss_mom = |scale: I| -> Vec<I> { // E[(r^2)^m], m=0..8, covariance C*scale
        let mut kap = vec![I::p(0.0)]; let mut f = I::p(1.0);
        for j in 1..=8usize { if j > 1 { f = f.mul(I::p((j - 1) as f64)); } kap.push(I::p(3.0).mul(I::p(2.0).powi(j as u32 - 1)).mul(f).mul(trc[j]).mul(scale.powi(j as u32))); }
        let mut mu = vec![I::p(1.0)];
        for mm in 1..=8usize { let mut s = I::p(0.0); for j in 1..=mm { s = s.add(I::p(bin(mm - 1, j - 1)).mul(kap[j]).mul(mu[mm - j])); } mu.push(s); } mu };
    let gint = |p: &P, scale: I| -> I { let mu = gauss_mom(scale); p.iter().enumerate().fold(I::p(0.0), |s, (n, c)| if c.h == 0.0 { s } else {
        let e = if n % 2 == 0 { mu[n / 2] } else { mu[(n - 1) / 2].add(mu[(n + 1) / 2]).mul(I::p(0.5)) }; s.add(c.mul(e)) }) };
    let s3 = I::p(3.0).sqrt();
    let mut best: Option<(f64, f64, f64, I, I, f64)> = None;
    for &th in &[0.02f64, 0.05, 0.1, 0.2, 0.3] { for &eta in &[0.5f64, 0.9, 0.99] {
        let thi = I::p(th);
        // eps: largest dyadic with 2 sqrt3 eps e^eps <= theta/8
        let mut eps = 1.0f64; while I::p(2.0).mul(s3).mul(I::p(eps)).mul(exp(I::p(eps))).h > th / 8.0 { eps *= 0.97; }
        let one_m = I::p(1.0).sub(thi);
        // small field: (1/24) e^{4 eps} (1-th)^{-25.5} E_{C/(1-th)}[Q4]
        let w = I::p(1.0).div(one_m); let pref = w.powi(25).mul(w.sqrt());
        let cs = gint(&q4, w).mul(pref).mul(exp(I::p(4.0 * eps))).div(I::p(24.0));
        // large field: g r > eps: (1/24) e^{16 pi} e^{-eta kappa eps^2/g^2} (1/Z_G) int e^{-(1-eta) kappa r^2} Q4
        let ml = integ(&q4, I::p(1.0).sub(I::p(eta)).mul(kappa)).mul(exp(I::p(16.0).mul(pi))).div(I::p(24.0));
        let c = I::p(eta).mul(kappa).mul(I::p(eps * eps));
        if best.map_or(true, |b| cs.h < b.3.h) { best = Some((th, eta, eps, cs, ml, c.l)); }
        println!("theta={:<5} eta={:<5} eps={:.5}  C_small={:.4e}  K_large={}  c={:.3e}", th, eta, eps, cs.h, lg(ml), c.l);
    } }
    // for each g0: optimise (theta, eta) for the total log-level constant
    let mut params = vec![];
    for &th in &[0.02f64, 0.05, 0.1, 0.2, 0.3, 0.5] { for &eta in &[0.3f64, 0.5, 0.7, 0.9] {
        let mut eps = 1.0f64; while I::p(2.0).mul(s3).mul(I::p(eps)).mul(exp(I::p(eps))).h > th / 8.0 { eps *= 0.97; }
        let w = I::p(1.0).div(I::p(1.0).sub(I::p(th))); let pref = w.powi(25).mul(w.sqrt());
        let cs = gint(&q4, w).mul(pref).mul(exp(I::p(4.0 * eps))).div(I::p(24.0));
        let ml = integ(&q4, I::p(1.0).sub(I::p(eta)).mul(kappa)).mul(exp(I::p(16.0).mul(pi))).div(I::p(24.0));
        let c = I::p(eta).mul(kappa).mul(I::p(eps * eps)).l; params.push((th, eta, eps, cs, ml, c)); } }
    for &g0 in &[1e-5f64, 3e-6, 2e-6, 1.5e-6, 1e-6, 5e-7, 1e-7] {
        let g = I::p(g0); let mut bestc: Option<(f64, f64, f64, f64)> = None;
        for &(th, eta, _eps, cs, ml, c) in &params {
            let lf = ml.mul(exp(I::p(-c).div(g.mul(g))));
            let a16 = I::p(1.0 / 16.0); let fact = [1.0, 1.0, 2.0, 6.0];
            let mut tl = I::p(0.0); for k in 0..=3 { tl = tl.add(integ(&tau[k], a16).mul(g.powi(k as u32)).div(I::p(fact[k]))); }
            let r2 = I::p(2.0).mul(pi).div(g); let tail = tl.mul(exp(I::p(0.0).sub(r2.mul(r2).div(I::p(16.0))))).div(g.powi(4));
            let c1 = cs.add(lf).add(tail); let xi = c2.mul(g).mul(g).add(c1.mul(g.powi(4)));
            if xi.h <= 0.5 { let inner = c2.add(c1.mul(g).mul(g)); let cc = c1.add(inner.mul(inner)).h;
                if bestc.map_or(true, |b| cc < b.0) { bestc = Some((cc, th, eta, lf.h)); } } }
        match bestc { Some((cc, th, eta, lf)) => println!("THEOREM (certified, given coercivity): 0<g<={:.1e}: |log(Z/Z_G) - 2407/3072 g^2| <= {:.4e} g^4  (theta={}, eta={}, large-field share {:.2e})", g0, cc, th, eta, lf),
            None => println!("g0={:.1e}: not covered", g0) } }
    // Z-level two-term form for all 0<g<=1 (domain bound, no restriction): print best small-field C and (K,c) pairs
    let (th, eta, eps, cs, ml, c) = params.iter().cloned().min_by(|a, b| a.3.h.partial_cmp(&b.3.h).unwrap()).unwrap();
    println!("Z-level, all 0<g<=1: |Z/Z_G-1-c2 g^2| <= {:.4e} g^4 + {} g^4 e^{{-{:.4e}/g^2}} + T(g), T(g) <= e^{{-pi^2/(4g^2)}}-tail  (theta={}, eta={}, eps={:.5})", cs.h, lg(ml), c, th, eta, eps);
}
