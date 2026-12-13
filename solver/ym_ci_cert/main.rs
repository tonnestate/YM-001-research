// YM-001 T124: certified evaluation of the explicit g^4 remainder constant C_I (user formula + tightened majorants),
// rigorous log conversion, coupled blocks, boundary holonomies (face-axial reduction), T122 decomposition reconciliation.
// Interval arithmetic with outward rounding (no libm in certified paths); exact i128 rationals where stated.
use std::f64::consts::PI as PIF;
#[derive(Clone, Copy, Debug)] struct I { l: f64, h: f64 }
fn dn(x: f64) -> f64 { x.next_down() } fn up(x: f64) -> f64 { x.next_up() }
impl I {
    fn p(x: f64) -> I { I { l: x, h: x } }
    fn add(self, o: I) -> I { I { l: dn(self.l + o.l), h: up(self.h + o.h) } }
    fn sub(self, o: I) -> I { I { l: dn(self.l - o.h), h: up(self.h - o.l) } }
    fn mul(self, o: I) -> I { let c = [self.l * o.l, self.l * o.h, self.h * o.l, self.h * o.h];
        I { l: dn(c.iter().cloned().fold(f64::INFINITY, f64::min)), h: up(c.iter().cloned().fold(f64::NEG_INFINITY, f64::max)) } }
    fn div(self, o: I) -> I { assert!(o.l > 0.0); let c = [self.l / o.l, self.l / o.h, self.h / o.l, self.h / o.h];
        I { l: dn(c.iter().cloned().fold(f64::INFINITY, f64::min)), h: up(c.iter().cloned().fold(f64::NEG_INFINITY, f64::max)) } }
    fn sqrt(self) -> I { I { l: dn(self.l.max(0.0).sqrt()), h: up(self.h.sqrt()) } }
    fn powi(self, n: u32) -> I { let mut r = I::p(1.0); for _ in 0..n { r = r.mul(self); } r }
    fn max(self, o: I) -> I { I { l: self.l.max(o.l), h: self.h.max(o.h) } }
}
fn pi() -> I { I { l: PIF, h: up(PIF) } }
// exp: argument reduction 2^20, Taylor deg 12 + remainder (|y| <= 1/2)
fn exp(x: I) -> I { if x.h < -700.0 { return I { l: 0.0, h: 1e-300 }; } let k = 20; let y = x.mul(I::p(1.0 / (1u64 << k) as f64)); assert!(y.l.abs().max(y.h.abs()) < 0.5);
    let (mut t, mut s) = (I::p(1.0), I::p(1.0)); for i in 1..=12 { t = t.mul(y).div(I::p(i as f64)); s = s.add(t); }
    let rem = up(2.0 * y.l.abs().max(y.h.abs()).powi(13) / 6227020800.0); let mut r = I { l: dn(s.l - rem), h: up(s.h + rem) }; for _ in 0..k { r = r.mul(r); } r }
// log for x >= 1e-300 via bisection on exp (certified enclosure)
fn ln(x: I) -> I { assert!(x.l > 0.0); let f = |v: f64, hi: bool| -> f64 { let (mut a, mut b) = (-700.0f64, 710.0f64);
        for _ in 0..80 { let m = 0.5 * (a + b); let e = exp(I::p(m)); if hi { if e.l >= v { b = m } else { a = m } } else { if e.h <= v { a = m } else { b = m } } } if hi { b } else { a } };
    I { l: f(x.l, false), h: f(x.h, true) } }
fn lg(x: I) -> String { format!("[{:.6e}, {:.6e}]", x.l, x.h) }
type P = Vec<I>;
fn padd(a: &P, b: &P) -> P { let n = a.len().max(b.len()); (0..n).map(|i| a.get(i).cloned().unwrap_or(I::p(0.0)).add(b.get(i).cloned().unwrap_or(I::p(0.0)))).collect() }
fn pmul(a: &P, b: &P) -> P { let mut r = vec![I::p(0.0); a.len() + b.len() - 1]; for (i, x) in a.iter().enumerate() { for (j, y) in b.iter().enumerate() { r[i + j] = r[i + j].add(x.mul(*y)); } } r }
fn psc(a: &P, c: I) -> P { a.iter().map(|x| x.mul(c)).collect() }
fn mono(c: I, d: usize) -> P { let mut v = vec![I::p(0.0); d + 1]; v[d] = c; v }
fn binom(n: usize, k: usize) -> f64 { let mut r = 1.0; for i in 0..k { r = r * (n - i) as f64 / (i + 1) as f64; } r }
// complete Bell polynomials B_0..B_K: B_{n+1} = sum_k C(n,k) B_{n-k} x_{k+1}
fn bells(x: &[P], kmax: usize) -> Vec<P> { let mut b = vec![mono(I::p(1.0), 0)];
    for n in 0..kmax { let mut s: P = vec![I::p(0.0)]; for k in 0..=n { s = padd(&s, &psc(&pmul(&b[n - k], &x[k + 1]), I::p(binom(n, k)))); } b.push(s); } b }
// Gamma(a + k/2)/Gamma(a), with twoa = 2a integer
fn gratio(twoa: u64, k: usize) -> I { let a = twoa as f64 / 2.0; let sp = pi().sqrt();
    let half = if twoa % 2 == 0 { let m = twoa / 2; let mut r = sp.mul(I::p(0.5)); for i in 1..m { r = r.mul(I::p(i as f64 + 0.5)).div(I::p(i as f64)); } r }
               else { let m = (twoa - 1) / 2; let mut r = I::p(m as f64).div(I::p(0.5).mul(sp)); for i in 1..m { r = r.mul(I::p(i as f64)).div(I::p(i as f64 + 0.5)); } r };
    let mut r = if k % 2 == 1 { half } else { I::p(1.0) }; let base = if k % 2 == 1 { a + 0.5 } else { a };
    for i in 0..k / 2 { r = r.mul(I::p(base + i as f64)); } r }
fn halfpow(x: I, m: u64) -> I { let r = x.powi((m / 2) as u32); if m % 2 == 1 { r.mul(x.sqrt()) } else { r } } // x^{m/2}
// (1/Z_G) int_{R^{3n}} e^{-kappa |A|^2} |A|^k dA,  Z_G = (2pi)^{3n/2} det^{-3/2}
fn mom(det: I, n: u64, kappa: I, k: usize) -> I { halfpow(det, 3).mul(halfpow(I::p(1.0).div(I::p(2.0).mul(kappa)), 3 * n)).mul(halfpow(I::p(1.0).div(kappa), k as u64)).mul(gratio(3 * n, k)) }
// integral of polynomial q(r), r^2 = |A|^2 + beta2 (beta2 >= 0), odd powers via r^m <= (r^{m-1}+r^{m+1})/2
fn integ(q: &P, det: I, n: u64, kappa: I, beta2: I) -> I { let even = |m: usize| -> I { let mut s = I::p(0.0);
        for i in 0..=m / 2 { let bp = if m / 2 - i == 0 { I::p(1.0) } else { beta2.powi((m / 2 - i) as u32) }; s = s.add(I::p(binom(m / 2, i)).mul(bp).mul(mom(det, n, kappa, 2 * i))); } s };
    q.iter().enumerate().fold(I::p(0.0), |s, (m, c)| { if c.h <= 1e-300 { return s; } assert!(c.l >= -1e-300); let c = I { l: c.l.max(0.0), h: c.h };
        let v = if m % 2 == 0 { even(m) } else { even(m - 1).add(even(m + 1)).mul(I::p(0.5)) }; s.add(c.mul(v)) }) }
// remainder constant: K = Taylor order (4 symmetric / 3 with background), D_i = d(i) r^{i+2}, Jacobian majorant cj*r
fn cconst(det: I, n: u64, kappa: I, d: &dyn Fn(usize) -> I, cj: I, tailfac: I, k: usize, sym: bool, beta2: I) -> (I, I) {
    let mut x: Vec<P> = vec![vec![]]; for i in 1..=k { x.push(mono(d(i), i + 2)); } x[1] = padd(&x[1], &mono(cj, 1));
    let b = bells(&x, k); let fact = |m: usize| (1..=m).fold(1.0, |a, i| a * i as f64);
    let main = psc(&b[k], I::p(1.0 / fact(k)));
    let mut t: P = vec![I::p(0.0)]; for j in 0..k { if sym && (k - j) % 2 == 1 { continue; } t = padd(&t, &psc(&b[j], I::p(1.0 / fact(j)))); }
    let tail = psc(&pmul(&t, &mono(I::p(1.0), k)), tailfac);
    (integ(&main, det, n, kappa, beta2), integ(&tail, det, n, kappa, beta2)) }
// ---------- geometry ----------
type V4 = [u8; 4];
struct Geo { edges: Vec<(V4, usize)>, plaq: Vec<[(usize, i8); 4]> }
fn geo(l: V4) -> Geo { let mut verts = vec![]; for a in 0..=l[0] { for b in 0..=l[1] { for c in 0..=l[2] { for d in 0..=l[3] { verts.push([a, b, c, d]); } } } }
    let sh = |v: V4, mu: usize| { let mut w = v; w[mu] += 1; w };
    let mut edges = vec![]; for &v in &verts { for mu in 0..4 { if v[mu] < l[mu] { edges.push((v, mu)); } } }
    let eid = |v: V4, mu: usize| edges.iter().position(|&e| e == (v, mu)).unwrap();
    let mut plaq = vec![]; for &v in &verts { for mu in 0..4 { for nu in mu + 1..4 { if v[mu] < l[mu] && v[nu] < l[nu] {
        plaq.push([(eid(v, mu), 1), (eid(sh(v, mu), nu), 1), (eid(sh(v, nu), mu), -1), (eid(v, nu), -1)]); } } } }
    Geo { edges, plaq } }
fn axial_free(g: &Geo) -> Vec<usize> { (0..g.edges.len()).filter(|&e| { let (v, mu) = g.edges[e]; !(0..mu).all(|nu| v[nu] == 0) }).collect() }
fn delta(g: &Geo, free: &[usize]) -> Vec<Vec<i128>> { let n = free.len(); let mut a = vec![vec![0i128; n]; n];
    for p in &g.plaq { for &(e1, s1) in p { for &(e2, s2) in p { if let (Some(i), Some(j)) = (free.iter().position(|&f| f == e1), free.iter().position(|&f| f == e2)) { a[i][j] += (s1 * s2) as i128; } } } } a }
fn bareiss(a0: &Vec<Vec<i128>>) -> i128 { let mut a = a0.clone(); let n = a.len(); let mut prev = 1i128; let mut sign = 1;
    for k in 0..n - 1 { if a[k][k] == 0 { let r = (k + 1..n).find(|&r| a[r][k] != 0).unwrap(); a.swap(k, r); sign = -sign; }
        for i in k + 1..n { for j in k + 1..n { a[i][j] = (a[i][j] * a[k][k] - a[i][k] * a[k][j]) / prev; } } prev = a[k][k]; } sign * a[n - 1][n - 1] }
// interval Cholesky: certifies A - lam I > 0
fn chol_ok(a: &Vec<Vec<i128>>, lam: f64) -> bool { let n = a.len(); let mut l = vec![vec![I::p(0.0); n]; n];
    for j in 0..n { let mut s = I::p(a[j][j] as f64).sub(I::p(lam)); for k in 0..j { s = s.sub(l[j][k].mul(l[j][k])); } if s.l <= 0.0 { return false; } l[j][j] = s.sqrt();
        for i in j + 1..n { let mut t = I::p(a[i][j] as f64); for k in 0..j { t = t.sub(l[i][k].mul(l[j][k])); } l[i][j] = t.div(l[j][j]); } } true }
fn lam_cert(a: &Vec<Vec<i128>>) -> f64 { let (mut lo, mut hi) = (0.0f64, 50.0f64); for _ in 0..60 { let m = 0.5 * (lo + hi); if chol_ok(a, m) { lo = m } else { hi = m } } lo }
// c_geo = max_e sum_{p∋e} n_p/4 (n_p = number of non-identity links in p): sum_p rho_p^2 <= c_geo r^2
fn cgeo(g: &Geo, var: &[usize]) -> f64 { let mut c = vec![0.0; g.edges.len()];
    for p in &g.plaq { let np = p.iter().filter(|(e, _)| var.contains(e)).count() as f64; for &(e, _) in p { if var.contains(&e) { c[e] += np / 4.0; } } } c.iter().cloned().fold(0.0, f64::max) }
// ---------- float coercivity probe (falsification only, NOT a certificate) ----------
fn qm(a: [f64; 4], b: [f64; 4]) -> [f64; 4] { [a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3], a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2], a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1], a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]] }
fn qe(y: &[f64]) -> [f64; 4] { let n = (y[0]*y[0]+y[1]*y[1]+y[2]*y[2]).sqrt(); if n < 1e-300 { return [1.0, 0.0, 0.0, 0.0]; } let s = (n / 2.0).sin() / n; [(n / 2.0).cos(), y[0]*s, y[1]*s, y[2]*s] }
fn probe(g: &Geo, free: &[usize], trials: usize) -> f64 { let nf = free.len();
    let ratio = |y: &Vec<f64>| -> f64 { let mut s = 0.0; for p in &g.plaq { let mut u = [1.0, 0.0, 0.0, 0.0];
        for &(e, sg) in p { if let Some(k) = free.iter().position(|&f| f == e) { let v: Vec<f64> = y[3*k..3*k+3].iter().map(|x| x * sg as f64).collect(); u = qm(u, qe(&v)); } }
        s += 4.0 * (1.0 - u[0]); } s / y.iter().map(|x| x * x).sum::<f64>() };
    let mut seed = 88172645463325252u64; let mut rnd = || { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; (seed >> 11) as f64 / (1u64 << 53) as f64 };
    let clamp = |y: &mut Vec<f64>| { for k in 0..nf { let n = (y[3*k]*y[3*k]+y[3*k+1]*y[3*k+1]+y[3*k+2]*y[3*k+2]).sqrt(); if n > 2.0 * PIF * 0.999 { for a in 0..3 { y[3*k+a] *= 2.0 * PIF * 0.999 / n; } } } };
    let mut best = f64::INFINITY;
    for tr in 0..trials { let sc = [0.01, 0.5, 2.0, 4.0, 6.28][tr % 5]; let mut y: Vec<f64> = (0..3 * nf).map(|_| (2.0 * rnd() - 1.0) * sc).collect(); clamp(&mut y);
        let mut r = ratio(&y); let mut step = 0.3 * sc.max(0.05);
        for _ in 0..2000 { let mut z = y.clone(); let i = (rnd() * (3 * nf) as f64) as usize % (3 * nf); z[i] += (2.0 * rnd() - 1.0) * step; clamp(&mut z); let rz = ratio(&z); if rz < r { y = z; r = rz; } else { step *= 0.999; } }
        best = best.min(r); } best }
// ---------- exact rationals (i128) ----------
fn gcd(a: i128, b: i128) -> i128 { let (mut a, mut b) = (a.abs(), b.abs()); while b != 0 { let t = a % b; a = b; b = t; } a }
#[derive(Clone, Copy, PartialEq, Debug)] struct Q { n: i128, d: i128 }
impl Q { fn new(n: i128, d: i128) -> Q { let g = gcd(n, d).max(1); let s = if d < 0 { -1 } else { 1 }; Q { n: s * n / g, d: s * d / g } }
    fn i(n: i128) -> Q { Q::new(n, 1) } fn add(self, o: Q) -> Q { Q::new(self.n * o.d + o.n * self.d, self.d * o.d) }
    fn mul(self, o: Q) -> Q { Q::new(self.n * o.n, self.d * o.d) } fn div(self, o: Q) -> Q { Q::new(self.n * o.d, self.d * o.n) } fn neg(self) -> Q { Q::new(-self.n, self.d) } }
impl std::fmt::Display for Q { fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result { if self.d == 1 { write!(f, "{}", self.n) } else { write!(f, "{}/{}", self.n, self.d) } } }
fn solve(a0: &Vec<Vec<Q>>, b0: &Vec<Q>) -> Vec<Q> { let n = a0.len(); let mut a = a0.clone(); let mut b = b0.clone();
    for k in 0..n { let r = (k..n).find(|&r| a[r][k].n != 0).unwrap(); a.swap(k, r); b.swap(k, r);
        for i in 0..n { if i != k && a[i][k].n != 0 { let f = a[i][k].div(a[k][k]); for j in k..n { a[i][j] = a[i][j].add(f.mul(a[k][j]).neg()); } b[i] = b[i].add(f.mul(b[k]).neg()); } } }
    (0..n).map(|i| b[i].div(a[i][i])).collect() }

fn main() {
    let c2 = I::p(2407.0).div(I::p(3072.0));
    let kappa = I::p(1.0 / 256.0);
    let g1 = geo([1, 1, 1, 1]); let fr1 = axial_free(&g1); let n1 = fr1.len() as u64;
    let d1 = delta(&g1, &fr1); let det1 = bareiss(&d1); let lam1 = lam_cert(&d1); let cg1 = cgeo(&g1, &fr1);
    println!("== 0. single block: free={} plaq={} det Delta={} lambda_min >= {:.6} (interval Cholesky) c_geo={}", n1, g1.plaq.len(), det1, lam1, cg1);
    assert_eq!(det1, 82944); assert!(lam1 / 2.0 >= 1.0 / 256.0);
    let det = I::p(det1 as f64);
    // ---- 1. user formula, literally ----
    let du = |i: usize| -> I { I::p(48.0 * 2f64.powi(i as i32 + 2) / ((i + 1) * (i + 2)) as f64) };
    let (m_u, t_u) = cconst(det, n1, kappa, &du, I::p(6.0), I::p(1.0), 4, true, I::p(0.0));
    let ci_user = m_u.add(t_u);
    println!("== 1. C_I (user formula: D_j=48(2r)^(j+2)/((j+1)(j+2)), Haar (6r)^j, kappa=1/256)");
    println!("   prefactor det^(3/2)(2 kappa)^(-51/2) = {}", lg(mom(det, n1, kappa, 0)));
    println!("   Taylor part  int P4/24       = {}", lg(m_u));
    println!("   tail part    int r^4(1+P2/2) = {}", lg(t_u));
    println!("   C_I                          = {}   (log10 ~ {:.4})", lg(ci_user), ci_user.h.log10());
    // ---- 1b. tightened majorants (same proof): D_j = 4 (sqrt(c_geo) r)^{j+2}/((j+1)(j+2)), Haar sqrt(n) r, tail (2pi)^-4
    let cgi = I::p(cg1).sqrt();
    let dt = |i: usize| -> I { I::p(4.0).mul(cgi.powi(i as u32 + 2)).div(I::p(((i + 1) * (i + 2)) as f64)) };
    let tf = I::p(1.0).div(I::p(2.0).mul(pi()).powi(4));
    let (m_t, t_t) = cconst(det, n1, kappa, &dt, I::p(n1 as f64).sqrt(), tf, 4, true, I::p(0.0));
    let ci = m_t.add(t_t);
    println!("   C_I tightened (unitarity + Cauchy-Schwarz majorants) = {}  (log10 ~ {:.4}); main {} tail {}", lg(ci), ci.h.log10(), lg(m_t), lg(t_t));
    // ---- 2. log conversion ----
    println!("== 2. rigorous log conversion");
    for (name, c) in [("user", ci_user), ("tight", ci)] {
        let eps = I::p(0.45); let g04 = eps.div(c); let g02 = g04.sqrt(); let g0 = g02.sqrt();
        let y = c2.mul(g02).add(eps); assert!(y.h <= 0.5);
        let inner = c2.add(c.mul(g02)); let clog = c.add(inner.mul(inner));
        // global for g in [g0, 1]: L_up = log prefactor (J<=1, e^{-S}<=e^{-kappa r^2});
        // L_low: Z/Z_G >= P(r<=pi) exp(-g D1(pi) - g^2 pi^2/(12(1-pi^2/24))), D1 = (2/3)(sqrt(c_geo) pi)^3 ... uses g r <= pi
        let lup = ln(mom(det, n1, kappa, 0));
        let x = pi().mul(pi()).div(I::p(4.0)); let a = 1.5 * n1 as f64; // P(chi2_{3n} <= x) >= e^{-x/2}(x/2)^a / Gamma(a+1)
        let mut gam = pi().sqrt(); for i in 0..=(a as u64) { gam = gam.mul(I::p(i as f64 + 0.5)); } // Gamma(a+1), a+1 = 26.5 half-integer
        let half = x.mul(I::p(0.5)); let plow = exp(I::p(0.0).sub(half)).mul(half.powi(25).mul(half.sqrt())).div(gam);
        let d1pi = I::p(2.0 / 3.0).mul(cgi.mul(pi()).powi(3)); let jl = pi().mul(pi()).div(I::p(12.0).mul(I::p(1.0).sub(pi().mul(pi()).div(I::p(24.0)))));
        let llow = ln(plow).sub(d1pi).sub(jl); // lower bound for log(Z/Z_G), g <= 1
        let m = lup.max(I::p(0.0).sub(llow)).add(c2);
        let cglob = clog.max(m.div(g04));
        println!("   [{}] g0 = {:.4e}: |log(Z/Z_G) - (2407/3072)g^2| <= {:.6e} g^4 for 0<g<=g0", name, g0.l, clog.h);
        println!("   [{}] global 0<g<=1: L_up={:.3} L_low={:.3} M={:.3} -> C_glob <= {:.6e}", name, lup.h, llow.l, m.h, cglob.h);
    }
    // ---- 3. T122 reconciliation (exact rationals from M = 48 Delta^{-1}) ----
    println!("== 3. T122 decomposition reconciliation");
    let txt = std::fs::read_to_string("../ym_hypercube_cov/hypercube_cov_17x17.txt").unwrap();
    let secs: Vec<Vec<Vec<i128>>> = txt.split('#').skip(1).map(|s| s.lines().skip(1).filter(|l| !l.trim().is_empty()).map(|l| l.split_whitespace().map(|x| x.parse().unwrap()).collect()).collect()).collect();
    // file ordering: v = sum x_mu 2^mu ascending, then mu; map to ours
    let key = |k: usize| { let (v, mu) = g1.edges[fr1[k]]; ((0..4).map(|m| (v[m] as usize) << m).sum::<usize>(), mu) };
    let mut ord: Vec<usize> = (0..17).collect(); ord.sort_by_key(|&k| key(k)); // ord[file index] = our index
    let pos: Vec<usize> = (0..17).map(|k| ord.iter().position(|&o| o == k).unwrap()).collect(); // our -> file
    let (dl, mm0) = (&secs[0], &secs[1]);
    for i in 0..17 { for j in 0..17 { assert_eq!(dl[pos[i]][pos[j]], d1[i][j], "Delta from file differs from rebuilt Delta"); } }
    let mm: Vec<Vec<i128>> = (0..17).map(|i| (0..17).map(|j| mm0[pos[i]][pos[j]]).collect()).collect();
    println!("   Delta rebuilt from geometry == file Delta (after edge relabelling): true");
    let dmat: Vec<Vec<i128>> = g1.plaq.iter().map(|p| { let mut r = vec![0i128; 17]; for &(e, s) in p { if let Some(k) = fr1.iter().position(|&f| f == e) { r[k] += s as i128; } } r }).collect();
    let mut s4 = Q::i(0); let mut sig = vec![];
    for row in &dmat { let mut v = 0i128; for e in 0..17 { for f in 0..17 { v += row[e] * row[f] * mm[e][f]; } } let s = Q::new(v, 48); sig.push(s); s4 = s4.add(s.mul(s)); }
    println!("   sigma_p^2 = (D Delta^-1 D^T)_pp: all equal 17/24: {} ; sum_p sigma_p^4 = {}", sig.iter().all(|&s| s == Q::new(17, 24)), s4);
    let ab = Q::new(15, 96).mul(s4); let u1t = Q::new(3, 24).mul(s4); let u1m = Q::new(3, 96).mul(s4); let u13 = u1m.mul(Q::i(3)); let cross = ab.add(u13.neg());
    let c2q = Q::new(2407, 3072); let nonab = Q::new(-1379, 512).add(Q::new(43063, 9216)).add(Q::new(751, 1152)).add(Q::new(-179, 48));
    println!("   abelian quartic -<S4>_ab = 15/96 sum sigma^4 = {}   (T122: 1445/768)", ab);
    println!("   U(1), charge 1, S=(1/g^2)sum(1-cos gF): 3/24 sum sigma^4 = {}   (T122 c2(U1) 289/192)", u1t);
    println!("   U(1) embedded (charge 1/2 = SU(2) Cartan, coupling g/2), one colour = {} ; U(1)^3 = {}", u1m, u13);
    println!("   colour cross term (|F|^4 - sum_c F_c^4)/96 = {}", cross);
    println!("   commutator+S3+Haar = {} (T122 'nonabelian invariant' -3373/3072)", nonab);
    let tot = u13.add(cross).add(nonab); println!("   check: U(1)^3 + cross + (comm+S3+Haar) = {} == c2 {}", tot, tot == c2q);
    println!("   corrected nonabelian content relative to U(1)^3 at matched coupling: c2 - U(1)^3 = {}", c2q.add(u13.neg()));
    // ---- 4. coupled blocks ----
    println!("== 4. coupled blocks (hypothesis H_B: S_t >= |A|^2/256 on each block's principal domain)");
    let mut cs = vec![];
    for (name, l) in [("A (hypercube)", [1u8, 1, 1, 1]), ("AB (2x1x1x1)", [2, 1, 1, 1]), ("A∩B (3-cube)", [0, 1, 1, 1])] {
        let g = geo(l); let fr = axial_free(&g); let n = fr.len() as u64; let d = delta(&g, &fr); let de = bareiss(&d); let lm = lam_cert(&d); let cg = cgeo(&g, &fr);
        let cgs = I::p(cg).sqrt(); let dd = |i: usize| -> I { I::p(4.0).mul(cgs.powi(i as u32 + 2)).div(I::p(((i + 1) * (i + 2)) as f64)) };
        let (m, t) = cconst(I::p(de as f64), n, kappa, &dd, I::p(n as f64).sqrt(), tf, 4, true, I::p(0.0));
        let pr = probe(&g, &fr, if n > 20 { 300 } else { 600 });
        println!("   {:<14} free={:>2} plaq={:>2} det={:>11} lambda_min>={:.5} c_geo={} | C(tight) = {} | probe min s/|Y|^2 = {:.4} (need >= {:.5})", name, n, g.plaq.len(), de, lm, cg, lg(m.add(t)), pr, 1.0 / 256.0);
        assert!(lm / 2.0 >= 1.0 / 256.0); cs.push(m.add(t));
    }
    println!("   mixed remainder: |mixed log Z - (mixed c2) g^2| <= (C_AB + 2 C_A + C_AnB) g^4 (for g below each block's log threshold) = {}", lg(cs[1].add(cs[0].mul(I::p(2.0))).add(cs[2])));
    // ---- 5. boundary holonomies: Dirichlet face x0=0 in face-axial gauge = hypercube with the 5 free face links fixed ----
    println!("== 5. boundary holonomies");
    let bset: Vec<usize> = (0..17).filter(|&k| g1.edges[fr1[k]].0[0] == 0).collect(); let fset: Vec<usize> = (0..17).filter(|k| !bset.contains(k)).collect();
    println!("   face-0 free links (gauge-invariant boundary data): {:?}", bset.iter().map(|&k| g1.edges[fr1[k]]).collect::<Vec<_>>());
    let dff: Vec<Vec<i128>> = fset.iter().map(|&i| fset.iter().map(|&j| d1[i][j]).collect()).collect(); let detff = bareiss(&dff);
    // S_cl(b') = 1/2 b'^T (Delta^{-1})_bb^{-1} b' = 24 b'^T (M_bb)^{-1} b'   (per colour)
    let mbb: Vec<Vec<Q>> = bset.iter().map(|&i| bset.iter().map(|&j| Q::i(mm[i][j])).collect()).collect();
    let flux: Vec<Q> = bset.iter().map(|&k| { let (v, mu) = g1.edges[fr1[k]]; if v == [0, 1, 0, 0] && (mu == 2 || mu == 3) { Q::i(1) } else { Q::i(0) } }).collect();
    let x = solve(&mbb, &flux); let scl = flux.iter().zip(&x).fold(Q::i(0), |s, (a, b)| s.add(a.mul(*b))).mul(Q::i(24));
    println!("   det Delta_ff = {} (T123: 6125); S_cl for T123 flux s e3 on (0000,mu=1) -> b' = s(e_(0100,2)+e_(0100,3)): S_cl/s^2 = {} (T123: 41/35)", detff, scl);
    let sclf = scl.n as f64 / scl.d as f64;
    for &s in &[0.0f64, 0.25, 0.5, 1.0, 2.0] {
        let beta2 = I::p(2.0 * s * s); let pref = exp(I::p(sclf * s * s).sub(kappa.mul(beta2)));
        let (k, sym) = if s == 0.0 { (4, true) } else { (3, false) };
        let (m, t) = cconst(I::p(detff as f64), 12, kappa, &dt, I::p(12f64).sqrt(), I::p(1.0).div(I::p(2.0).mul(pi()).powi(k as u32)), k, sym, beta2);
        let c = m.add(t).mul(pref);
        println!("   s = {:>4}: order g^{} remainder of Z(b)/Z_G(b): C = {}  (log10 ~ {:.3}); valid for g s < 2pi/sqrt(2)... per-link g|b'_e| = g s < 2pi", s, k, lg(c), c.h.log10());
    }
}
