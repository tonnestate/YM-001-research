// YM-001: certified Feshbach-Schur spectral enclosure for the physical (gauge-invariant) Kogut-Susskind
// Hamiltonian of SU(2), 2+1D torus L=1 (links U1,U2; plaquette U1U2U1^-1U2^-1):
//   H = (g^2/2)(C1+C2) + (1/g^2) W,  W = 2 - tr U_p = 4 - t1^2 - t2^2 - t3^2 + t1 t2 t3 >= 0  (Fricke),
// t1=trU1, t2=trU2, t3=tr(U1U2). Retained sector P_n = {j1,j2 <= n/2} (exact Casimir partition),
// basis Phi_abc = chi_a(t1)chi_b(t2)chi_c(t3), a+c<=n, b+c<=n, chi_m = U_m(t/2), exact Haar Gram.
// Feshbach/Haynsworth: for E < d := (g^2/2)(n+1)(n+3)/4 <= inf(QHQ) (V>=0),
//   #{eig H < E} = #neg(H_eff(E) - E) <= #neg(A - E - BB*/(d-E)),  BB* = P V Q V P = (PW^2P - PWPWP)/g^4,
//   PWPWP >= WY + Y^T W - Y^T G Y  for every Y.  No gap assumption. Interval arithmetic, no libm.
use std::collections::HashMap;
#[derive(Clone, Copy, Debug)]
struct I { l: f64, h: f64 }
fn dn(x: f64) -> f64 { x.next_down() } fn up(x: f64) -> f64 { x.next_up() }
impl I {
    fn p(x: f64) -> I { I { l: x, h: x } }
    fn add(self, o: I) -> I { I { l: dn(self.l + o.l), h: up(self.h + o.h) } }
    fn sub(self, o: I) -> I { I { l: dn(self.l - o.h), h: up(self.h - o.l) } }
    fn mul(self, o: I) -> I { let c = [self.l * o.l, self.l * o.h, self.h * o.l, self.h * o.h];
        I { l: dn(c.iter().cloned().fold(f64::INFINITY, f64::min)), h: up(c.iter().cloned().fold(f64::NEG_INFINITY, f64::max)) } }
    fn div(self, o: I) -> I { assert!(o.l > 0.0 || o.h < 0.0); let c = [self.l / o.l, self.l / o.h, self.h / o.l, self.h / o.h];
        I { l: dn(c.iter().cloned().fold(f64::INFINITY, f64::min)), h: up(c.iter().cloned().fold(f64::NEG_INFINITY, f64::max)) } }
    fn m(self) -> f64 { 0.5 * (self.l + self.h) }
}
type Ex = HashMap<(i32, i32, i32), f64>;
fn gram(x: (i32, i32, i32), y: (i32, i32, i32)) -> I {
    let (s1, s2, s3) = (x.0 + y.0, x.1 + y.1, x.2 + y.2);
    if s1 % 2 != s2 % 2 || s2 % 2 != s3 % 2 { return I::p(0.0); }
    let lo = (x.0 - y.0).abs().max((x.1 - y.1).abs()).max((x.2 - y.2).abs()); let hi = s1.min(s2).min(s3);
    let mut r = I::p(0.0); let mut k = lo; while k <= hi { r = r.add(I::p(1.0).div(I::p((k + 1) as f64))); k += 2; } r }
fn mul_t(e: &Ex, v: usize) -> Ex { let mut r = Ex::new();
    for (&k, &c) in e { for d in [-1, 1] { let mut k2 = [k.0, k.1, k.2]; k2[v] += d; if k2[v] < 0 { continue; }
        *r.entry((k2[0], k2[1], k2[2])).or_insert(0.0) += c; } } r.retain(|_, c| *c != 0.0); r }
fn addto(r: &mut Ex, e: &Ex, s: f64) { for (&k, &c) in e { *r.entry(k).or_insert(0.0) += s * c; } }
fn w_op(phi: (i32, i32, i32)) -> Ex { let mut e = Ex::new(); e.insert(phi, 1.0); let mut r = Ex::new(); addto(&mut r, &e, 4.0);
    for v in 0..3 { let t = mul_t(&mul_t(&e, v), v); addto(&mut r, &t, -1.0); }
    let t = mul_t(&mul_t(&mul_t(&e, 0), 1), 2); addto(&mut r, &t, 1.0); r.retain(|_, c| *c != 0.0); r }
fn k_op(phi: (i32, i32, i32), dchi: &Vec<Vec<f64>>) -> Ex { let (a, b, c) = phi; let mut r = Ex::new();
    r.insert(phi, ((a * (a + 2) + c * (c + 2)) as f64 + (b * (b + 2) + c * (c + 2)) as f64) / 4.0);
    for (p, &cp) in dchi[a as usize].iter().enumerate() { if cp == 0.0 { continue; } for (q, &cq) in dchi[c as usize].iter().enumerate() { if cq == 0.0 { continue; }
        let mut e = Ex::new(); e.insert((p as i32, b, q as i32), 0.5 * cp * cq);
        let t = mul_t(&mul_t(&e, 0), 2); addto(&mut r, &t, 1.0); let t = mul_t(&e, 1); addto(&mut r, &t, -2.0); } }
    for (p, &cp) in dchi[b as usize].iter().enumerate() { if cp == 0.0 { continue; } for (q, &cq) in dchi[c as usize].iter().enumerate() { if cq == 0.0 { continue; }
        let mut e = Ex::new(); e.insert((a, p as i32, q as i32), 0.5 * cp * cq);
        let t = mul_t(&mul_t(&e, 1), 2); addto(&mut r, &t, 1.0); let t = mul_t(&e, 0); addto(&mut r, &t, -2.0); } }
    r.retain(|_, c| *c != 0.0); r }
fn pair(x: &Ex, y: &Ex) -> I { let mut s = I::p(0.0); for (&k1, &c1) in x { for (&k2, &c2) in y { let g = gram(k1, k2); if g.h == 0.0 { continue; } s = s.add(g.mul(I::p(c1 * c2))); } } s }
type M = Vec<Vec<I>>;
fn mid(a: &M) -> Vec<Vec<f64>> { a.iter().map(|r| r.iter().map(|x| x.m()).collect()).collect() }
fn chol(a: &Vec<Vec<f64>>) -> Vec<Vec<f64>> { let n = a.len(); let mut l = vec![vec![0.0; n]; n];
    for j in 0..n { let mut s = a[j][j]; for k in 0..j { s -= l[j][k] * l[j][k]; } assert!(s > 0.0); l[j][j] = s.sqrt();
        for i in j + 1..n { let mut s = a[i][j]; for k in 0..j { s -= l[i][k] * l[j][k]; } l[i][j] = s / l[j][j]; } } l }
fn jacobi(mut a: Vec<Vec<f64>>) -> (Vec<f64>, Vec<Vec<f64>>) { let n = a.len(); let mut v: Vec<Vec<f64>> = (0..n).map(|i| (0..n).map(|j| (i == j) as i32 as f64).collect()).collect();
    for _ in 0..100 { let mut off = 0.0; for p in 0..n { for q in p + 1..n { off += a[p][q] * a[p][q]; } } if off < 1e-26 { break; }
        for p in 0..n { for q in p + 1..n { if a[p][q].abs() < 1e-300 { continue; }
            let th = (a[q][q] - a[p][p]) / (2.0 * a[p][q]); let t = th.signum() / (th.abs() + (th * th + 1.0).sqrt()); let t = if th == 0.0 { 1.0 } else { t };
            let c = 1.0 / (t * t + 1.0).sqrt(); let s = t * c;
            for k in 0..n { let (x, y) = (a[k][p], a[k][q]); a[k][p] = c * x - s * y; a[k][q] = s * x + c * y; }
            for k in 0..n { let (x, y) = (a[p][k], a[q][k]); a[p][k] = c * x - s * y; a[q][k] = s * x + c * y; }
            for k in 0..n { let (x, y) = (v[k][p], v[k][q]); v[k][p] = c * x - s * y; v[k][q] = s * x + c * y; } } } }
    let mut idx: Vec<usize> = (0..n).collect(); idx.sort_by(|&i, &j| a[i][i].partial_cmp(&a[j][j]).unwrap());
    (idx.iter().map(|&i| a[i][i]).collect(), (0..n).map(|r| idx.iter().map(|&i| v[r][i]).collect()).collect()) }
// generalized eigenpairs of (S,G) in floats: X with X^T G X ~ I
fn geig(s: &Vec<Vec<f64>>, g: &Vec<Vec<f64>>) -> (Vec<f64>, Vec<Vec<f64>>) { let n = s.len(); let l = chol(g);
    let mut li = vec![vec![0.0; n]; n]; for j in 0..n { for i in 0..n { let mut x = if i == j { 1.0 } else { 0.0 }; for k in 0..i { x -= l[i][k] * li[k][j]; } li[i][j] = x / l[i][i]; } }
    let mut t = vec![vec![0.0; n]; n]; for i in 0..n { for j in 0..n { let mut x = 0.0; for k in 0..n { x += li[i][k] * s[k][j]; } t[i][j] = x; } }
    let mut c = vec![vec![0.0; n]; n]; for i in 0..n { for j in 0..n { let mut x = 0.0; for k in 0..n { x += t[i][k] * li[j][k]; } c[i][j] = x; } }
    for i in 0..n { for j in 0..i { let a = 0.5 * (c[i][j] + c[j][i]); c[i][j] = a; c[j][i] = a; } }
    let (e, y) = jacobi(c); let mut x = vec![vec![0.0; n]; n];
    for i in 0..n { for j in 0..n { let mut z = 0.0; for k in 0..n { z += li[k][i] * y[k][j]; } x[i][j] = z; } } (e, x) }
// interval congruence X_cols^T S X_cols
fn cong(s: &M, x: &Vec<Vec<f64>>, cols: &[usize]) -> M { let n = s.len();
    let t: Vec<Vec<I>> = (0..n).map(|i| cols.iter().map(|&c| { let mut z = I::p(0.0); for k in 0..n { if x[k][c] != 0.0 { z = z.add(s[i][k].mul(I::p(x[k][c]))); } } z }).collect()).collect();
    cols.iter().map(|&a| (0..cols.len()).map(|b| { let mut z = I::p(0.0); for k in 0..n { z = z.add(I::p(x[k][a]).mul(t[k][b])); } z }).collect()).collect() }
// interval Cholesky: true => every symmetric matrix in the box is positive definite
fn pd(a: &M) -> bool { let n = a.len(); let mut l = vec![vec![I::p(0.0); n]; n];
    for j in 0..n { let mut s = a[j][j]; for k in 0..j { s = s.sub(l[j][k].mul(l[j][k])); } if s.l <= 0.0 { return false; }
        let d = I { l: dn(s.l.sqrt()), h: up(s.h.sqrt()) }; l[j][j] = d;
        for i in j + 1..n { let mut s = a[i][j]; for k in 0..j { s = s.sub(l[i][k].mul(l[j][k])); } l[i][j] = s.div(d); } } true }
fn lin(terms: &[(&M, I)]) -> M { let n = terms[0].0.len(); (0..n).map(|i| (0..n).map(|j| terms.iter().fold(I::p(0.0), |s, (m, c)| s.add(m[i][j].mul(*c)))).collect()).collect() }
fn main() {
    let args: Vec<String> = std::env::args().collect();
    let n: i32 = args.get(1).map(|x| x.parse().unwrap()).unwrap_or(8);
    let g2s: Vec<f64> = args.get(2).map(|x| x.split(',').map(|y| y.parse().unwrap()).collect()).unwrap_or(vec![1.0, 2.0, 4.0]);
    let mmax = (n + 8) as usize; let mut dchi = vec![vec![]; mmax + 1]; dchi[1] = vec![1.0];
    for m in 1..mmax { let mut nx = vec![0.0; m + 1]; nx[m] += 1.0; for (k, &c) in dchi[m].iter().enumerate() { if k >= 1 { nx[k - 1] += c; } nx[k + 1] += c; }
        if m >= 1 { for (k, &c) in dchi[m - 1].iter().enumerate() { nx[k] -= c; } } dchi[m + 1] = nx; }
    let ecut = ((n + 1) * (n + 3)) as f64 / 4.0;
    println!("SU(2) 2+1D L=1, retained P_n: j1,j2 <= {}/2, Casimir cut E_cut = {}", n, ecut);
    let mut sectors: Vec<Vec<(i32, i32, i32)>> = vec![vec![]; 4];
    for c in 0..=n { for a in 0..=n - c { for b in 0..=n - c { sectors[(((a + c) % 2) * 2 + (b + c) % 2) as usize].push((a, b, c)); } } }
    struct Sec { g: M, k: M, w: M, w2: M, wy: M }
    let mut secs = vec![];
    for (si, bas) in sectors.iter().enumerate() {
        let nb = bas.len();
        let ke: Vec<Ex> = bas.iter().map(|&p| k_op(p, &dchi)).collect();
        let we: Vec<Ex> = bas.iter().map(|&p| w_op(p)).collect();
        let one: Vec<Ex> = bas.iter().map(|&p| { let mut e = Ex::new(); e.insert(p, 1.0); e }).collect();
        let g: M = (0..nb).map(|i| (0..nb).map(|j| gram(bas[i], bas[j])).collect()).collect();
        let k: M = (0..nb).map(|i| (0..nb).map(|j| pair(&one[i], &ke[j])).collect()).collect();
        let w: M = (0..nb).map(|i| (0..nb).map(|j| pair(&one[i], &we[j])).collect()).collect();
        let w2: M = (0..nb).map(|i| (0..nb).map(|j| pair(&we[i], &we[j])).collect()).collect();
        let mut asym = 0.0f64; for i in 0..nb { for j in 0..nb { asym = asym.max((k[i][j].m() - k[j][i].m()).abs()); } }
        // lower bound for PWPWP: Y = G^{-1} W (float), WY + Y^T W - Y^T G Y (interval)
        let gm = mid(&g); let l = chol(&gm); let wm = mid(&w);
        let mut y = vec![vec![0.0; nb]; nb];
        for c in 0..nb { let mut z = vec![0.0; nb]; for i in 0..nb { let mut s = wm[i][c]; for kk in 0..i { s -= l[i][kk] * z[kk]; } z[i] = s / l[i][i]; }
            for i in (0..nb).rev() { let mut s = z[i]; for kk in i + 1..nb { s -= l[kk][i] * y[kk][c]; } y[i][c] = s / l[i][i]; } }
        let gy: M = (0..nb).map(|i| (0..nb).map(|j| { let mut s = I::p(0.0); for kk in 0..nb { s = s.add(g[i][kk].mul(I::p(y[kk][j]))); } s }).collect()).collect();
        let wy: M = (0..nb).map(|i| (0..nb).map(|j| { let mut s = I::p(0.0); for kk in 0..nb { let yy = I::p(y[kk][j]); let yi = I::p(y[kk][i]);
            s = s.add(w[i][kk].mul(yy)).add(yi.mul(w[kk][j])).sub(yi.mul(gy[kk][j])); } s }).collect()).collect();
        // casimir spectrum check
        let (ev, _) = geig(&mid(&k), &gm);
        { let id: Vec<Vec<f64>> = (0..nb).map(|i| (0..nb).map(|j| (i == j) as i32 as f64).collect()).collect(); let (ge, _) = geig(&gm, &id);
          let mut wmax = 0.0f64; for r in &wy { for x in r { wmax = wmax.max(x.h - x.l); } }
          eprintln!("  diag: G eig range [{:.3e}, {:.3e}], max width WY' {:.2e}", ge[0], ge[nb - 1], wmax); }
        println!("sector {} (Z2xZ2 flux {:?}): dim {}, |K-K^T| {:.1e}, Casimir eig (first 6) {:?}", si, (si / 2, si % 2), nb, asym,
            ev.iter().take(6).map(|x| format!("{:.6}", x)).collect::<Vec<_>>());
        secs.push(Sec { g, k, w, w2, wy });
    }
    for &g2 in &g2s {
        let d = g2 / 2.0 * ecut;
        let ig2 = I::p(1.0).div(I::p(g2));
        // A = (g^2/2)K + W/g^2 ;  BB*_up = (W2 - WY')/g^4
        let mut lam0_up = f64::INFINITY; let mut cand: Vec<(usize, Vec<f64>)> = vec![];
        for (si, s) in secs.iter().enumerate() {
            let a = lin(&[(&s.k, I::p(g2 / 2.0)), (&s.w, ig2)]);
            let (ev, x) = geig(&mid(&a), &mid(&s.g));
            // Ritz upper bound for lowest eigenvalue in sector: interval Rayleigh quotient
            let num = cong(&a, &x, &[0])[0][0]; let den = cong(&s.g, &x, &[0])[0][0];
            let r = num.div(den).h; if r < lam0_up { lam0_up = r; }
            cand.push((si, ev));
        }
        // certify count: find E1 with #{eig < E1} <= 1 overall, via Feshbach lower operator
        let bb: Vec<M> = secs.iter().map(|s| lin(&[(&s.w2, I::p(1.0)), (&s.wy, I::p(-1.0))])).collect();
        let certify = |e: f64, maxneg: &dyn Fn(usize) -> usize| -> bool {
            if e >= d { return false; }
            let f = I::p(1.0).div(I::p(g2 * g2).mul(I::p(d).sub(I::p(e))));
            secs.iter().enumerate().all(|(si, s)| {
                let sm = lin(&[(&s.k, I::p(g2 / 2.0)), (&s.w, ig2), (&s.g, I::p(-e)), (&bb[si], I::p(0.0).sub(f))]);
                let (_, x) = geig(&mid(&sm), &mid(&s.g)); let k = maxneg(si);
                let cols: Vec<usize> = (k..sm.len()).collect(); pd(&cong(&sm, &x, &cols)) }) };
        // ground-state sector: the one with min Ritz value
        let s0 = (0..4).min_by(|&i, &j| cand[i].1[0].partial_cmp(&cand[j].1[0]).unwrap()).unwrap();
        // bisection on E for lambda_1 lower bound and lambda_0 lower bound
        let bis = |kmax: &dyn Fn(usize) -> usize, hi0: f64| -> f64 { let (mut lo, mut hi) = (0.0, hi0.min(d));
            if !certify(lo, kmax) { return f64::NAN; } for _ in 0..40 { let m = 0.5 * (lo + hi); if certify(m, kmax) { lo = m } else { hi = m } } lo };
        let mut all_ev: Vec<f64> = cand.iter().flat_map(|c| c.1.iter().take(3).cloned()).collect(); all_ev.sort_by(|a, b| a.partial_cmp(b).unwrap());
        let l1_lo = bis(&|si| if si == s0 { 1 } else { 0 }, all_ev[1] + 1.0);
        let l0_lo = bis(&|_| 0, all_ev[0] + 1.0);
        println!("g^2={:<5} d={:.4} | lambda0 in [{:.6}, {:.6}] | lambda1 >= {:.6} (Ritz {:.6}) | gap >= {:.6} | ground sector {} | U(1): gap = g^2/2 = {}",
            g2, d, l0_lo, lam0_up, l1_lo, all_ev[1], l1_lo - lam0_up, s0, g2 / 2.0);
        // zero-flux (sector 0) excitation: certify #{eig < E} <= 1 in sector 0 alone
        let cert0 = |e: f64| -> bool { if e >= d { return false; } let s = &secs[0];
            let f = I::p(1.0).div(I::p(g2 * g2).mul(I::p(d).sub(I::p(e))));
            let sm = lin(&[(&s.k, I::p(g2 / 2.0)), (&s.w, ig2), (&s.g, I::p(-e)), (&bb[0], I::p(0.0).sub(f))]);
            let (_, x) = geig(&mid(&sm), &mid(&s.g)); let cols: Vec<usize> = (1..sm.len()).collect(); pd(&cong(&sm, &x, &cols)) };
        let (mut lo, mut hi) = (0.0, (cand[0].1[1] + 1.0).min(d)); if cert0(lo) { for _ in 0..40 { let m = 0.5 * (lo + hi); if cert0(m) { lo = m } else { hi = m } } }
        println!("        zero-flux sector: second eig >= {:.6} (Ritz {:.6}) => glueball gap >= {:.6}", lo, cand[0].1[1], lo - lam0_up);
        let lows: Vec<String> = cand.iter().map(|c| format!("{:.5}", c.1[0])).collect();
        println!("        sector lowest Ritz values {:?}", lows);
    }
}
