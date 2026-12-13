//! T155 §8 probe: Bakry–Émery constant of the KS vacuum measure for two SU(2) plaquettes sharing one link.
//! Links: s, a1..a3 (plaquette p), b1..b3 (plaquette q); X = U_s U_a1 U_a2 U_a3, Y = U_s U_b1 U_b2 U_b3 (same orientation).
//! H = (g²/2) Σ_e C_e + (2/g²) Σ_p (1 − F_p),  F = ½ tr.  Basis Ψ_{j1 j2 l}(X,Y) = Tr[Π_l (D^{j1}(X)⊗D^{j2}(Y))].
//! χ_½(X) Ψ_{j1 j2 l} = Σ_{j1',L} (2j1'+1)(2l+1){½ j1 j1'; j2 L l}² Ψ_{j1' j2 L};  ‖Ψ‖² = (2l+1)/((2j1+1)(2j2+1)).
//! Output: true gap, and ρ_min = ½ + inf λ_min(Hess V_Ω | horizontal) (Ric = ½ for E_a = iσ_a/2 frame), BE bound κρ_min, κ = g²/2.
#[path = "ks_ladder.rs"] #[allow(dead_code)] mod kl;
use std::ops::{Add, Mul, Sub};
#[derive(Clone, Copy, Debug)] struct C(f64, f64);
impl Add for C { type Output = C; fn add(self, o: C) -> C { C(self.0 + o.0, self.1 + o.1) } }
impl Sub for C { type Output = C; fn sub(self, o: C) -> C { C(self.0 - o.0, self.1 - o.1) } }
impl Mul for C { type Output = C; fn mul(self, o: C) -> C { C(self.0 * o.0 - self.1 * o.1, self.0 * o.1 + self.1 * o.0) } }
impl C { fn s(self, k: f64) -> C { C(self.0 * k, self.1 * k) } fn cj(self) -> C { C(self.0, -self.1) } }
type M2 = [[C; 2]; 2];
fn m2(a: &M2, b: &M2) -> M2 { let mut r = [[C(0., 0.); 2]; 2]; for i in 0..2 { for j in 0..2 { for k in 0..2 { r[i][j] = r[i][j] + a[i][k] * b[k][j]; } } } r }
fn su2(q: [f64; 4]) -> M2 { [[C(q[0], q[3]), C(q[2], q[1])], [C(-q[2], q[1]), C(q[0], -q[3])]] } // q0 + i q·σ
fn expg(v: [f64; 3]) -> M2 { let t = (v[0] * v[0] + v[1] * v[1] + v[2] * v[2]).sqrt() / 2.0; if t == 0.0 { return su2([1., 0., 0., 0.]); }
    let s = t.sin() / (2.0 * t); su2([t.cos(), v[0] * s, v[1] * s, v[2] * s]) } // exp(i v·σ/2)
fn fact(n: usize) -> f64 { (1..=n).map(|k| k as f64).product() }
fn binom(n: usize, k: usize) -> f64 { fact(n) / (fact(k) * fact(n - k)) }
/// spin n/2 rep on homogeneous polynomials: (D p)(x,y) = p(a x + c y, b x + d y), basis x^k y^{n-k}/sqrt(k!(n-k)!)
fn dmat(u: &M2, n: usize) -> Vec<Vec<C>> {
    let (a, b, c, d) = (u[0][0], u[0][1], u[1][0], u[1][1]);
    let pw = |z: C, p: usize| (0..p).fold(C(1., 0.), |acc, _| acc * z);
    let mut m = vec![vec![C(0., 0.); n + 1]; n + 1];
    for k in 0..=n { // (a x + c y)^k (b x + d y)^{n-k}
        for i in 0..=k { for j in 0..=n - k {
            let coef = (pw(a, i) * pw(c, k - i) * pw(b, j) * pw(d, n - k - j)).s(binom(k, i) * binom(n - k, j));
            let kp = i + j; // power of x
            m[kp][k] = m[kp][k] + coef.s((fact(kp) * fact(n - kp)).sqrt() / (fact(k) * fact(n - k)).sqrt());
        } }
    }
    m
}
fn mmul(a: &Vec<Vec<C>>, b: &Vec<Vec<C>>) -> Vec<Vec<C>> { let n = a.len(); let mut r = vec![vec![C(0., 0.); n]; n];
    for i in 0..n { for k in 0..n { let x = a[i][k]; if x.0 == 0.0 && x.1 == 0.0 { continue } for j in 0..n { r[i][j] = r[i][j] + x * b[k][j]; } } } r }
fn kron_id(a: &Vec<Vec<C>>, m: usize, left: bool) -> Vec<Vec<C>> { let n = a.len(); let d = n * m; let mut r = vec![vec![C(0., 0.); d]; d];
    for i in 0..n { for j in 0..n { for k in 0..m { if left { r[i * m + k][j * m + k] = a[i][j] } else { r[k * n + i][k * n + j] = a[i][j] } } } } r }
/// spin generators J_a from finite differences of dmat (consistent with dmat's convention)
fn gens(n: usize) -> Vec<Vec<Vec<C>>> { let h = 1e-6; (0..3).map(|a| { let mut v = [0.0; 3]; v[a] = h; let p = dmat(&expg(v), n); v[a] = -h; let q = dmat(&expg(v), n);
    p.iter().zip(q.iter()).map(|(r1, r2)| r1.iter().zip(r2.iter()).map(|(x, y)| C((x.1 - y.1) / (2.0 * h), -(x.0 - y.0) / (2.0 * h))).collect()).collect() }).collect() } // J = -i dD/dt
struct Basis { st: Vec<(usize, usize, usize)>, nmax: usize }
fn tri(a: usize, b: usize, c: usize) -> bool { (a + b + c) % 2 == 0 && a + b >= c && a + c >= b && b + c >= a }
impl Basis {
    fn new(nmax: usize) -> Basis { let mut st = vec![]; for a in 0..=nmax { for b in 0..=nmax { for l in 0..=nmax { if tri(a, b, l) { st.push((a, b, l)) } } } } Basis { st, nmax } }
    fn idx(&self, s: (usize, usize, usize)) -> Option<usize> { self.st.iter().position(|&t| t == s) }
    fn nrm(s: (usize, usize, usize)) -> f64 { ((s.2 + 1) as f64 / ((s.0 + 1) * (s.1 + 1)) as f64).sqrt() }
    /// χ_½(X) (which=0) or χ_½(Y) (which=1) acting on Ψ_s: list of (target, coefficient in Ψ-basis)
    fn chi(&self, s: (usize, usize, usize), which: usize) -> Vec<((usize, usize, usize), f64)> {
        let (j, o, l) = if which == 0 { (s.0, s.1, s.2) } else { (s.1, s.0, s.2) };
        let mut out = vec![];
        for jp in [j as i64 - 1, j as i64 + 1] { if jp < 0 || jp as usize > self.nmax { continue } let jp = jp as usize;
            for lp in [l as i64 - 1, l as i64 + 1] { if lp < 0 || lp as usize > self.nmax { continue } let lp = lp as usize;
                if !tri(jp, o, lp) { continue }
                let sj = kl::sixj(1, j as i64, jp as i64, o as i64, lp as i64, l as i64);
                let c = (jp + 1) as f64 * (l + 1) as f64 * sj * sj;
                if c.abs() < 1e-15 { continue }
                out.push((if which == 0 { (jp, o, lp) } else { (o, jp, lp) }, c));
            } }
        out
    }
}
struct Vac { pairs: Vec<(usize, usize, Vec<Vec<C>>)> } // (n1, n2, C = Σ_l a/‖Ψ‖ Π_l)
fn projectors(n1: usize, n2: usize) -> Vec<(usize, Vec<Vec<C>>)> {
    let (g1, g2) = (gens(n1), gens(n2)); let d = (n1 + 1) * (n2 + 1);
    let mut j2 = vec![vec![C(0., 0.); d]; d];
    for a in 0..3 { let t1 = kron_id(&g1[a], n2 + 1, true); let t2 = kron_id(&g2[a], n1 + 1, false);
        let jt: Vec<Vec<C>> = t1.iter().zip(t2.iter()).map(|(r, s)| r.iter().zip(s.iter()).map(|(x, y)| *x + *y).collect()).collect();
        let sq = mmul(&jt, &jt); for i in 0..d { for k in 0..d { j2[i][k] = j2[i][k] + sq[i][k]; } } }
    let ls: Vec<usize> = (0..=n1 + n2).filter(|&l| tri(n1, n2, l)).collect();
    ls.iter().map(|&l| { let cl = |l: usize| (l as f64 / 2.0) * (l as f64 / 2.0 + 1.0);
        let mut p: Vec<Vec<C>> = (0..d).map(|i| (0..d).map(|k| if i == k { C(1., 0.) } else { C(0., 0.) }).collect()).collect();
        for &m in &ls { if m == l { continue } let den = cl(l) - cl(m);
            let f: Vec<Vec<C>> = (0..d).map(|i| (0..d).map(|k| { let mut x = j2[i][k].s(1.0 / den); if i == k { x = x - C(cl(m) / den, 0.) } x }).collect()).collect();
            p = mmul(&p, &f); }
        (l, p) }).collect()
}
fn tr_kron(d1: &Vec<Vec<C>>, d2: &Vec<Vec<C>>, c: &Vec<Vec<C>>) -> C { // Tr[(D1⊗D2) C]
    let (n, m) = (d1.len(), d2.len()); let mut s = C(0., 0.);
    for i in 0..n { for j in 0..n { let x = d1[i][j]; for k in 0..m { for l in 0..m { s = s + x * d2[k][l] * c[j * m + l][i * m + k]; } } } } s }
impl Vac {
    fn eval(&self, x: &M2, y: &M2) -> f64 { let mut s = C(0., 0.); let mut cache: Vec<Option<Vec<Vec<C>>>> = vec![None; 32]; let mut cy: Vec<Option<Vec<Vec<C>>>> = vec![None; 32];
        for (n1, n2, c) in &self.pairs { if cache[*n1].is_none() { cache[*n1] = Some(dmat(x, *n1)) } if cy[*n2].is_none() { cy[*n2] = Some(dmat(y, *n2)) }
            s = s + tr_kron(cache[*n1].as_ref().unwrap(), cy[*n2].as_ref().unwrap(), c); }
        s.0 }
}
fn rot(u: &M2, v: [f64; 3]) -> [f64; 3] { // Ad_U v: U (v·σ) U^†
    let sig = |a: usize| -> M2 { match a { 0 => [[C(0., 0.), C(1., 0.)], [C(1., 0.), C(0., 0.)]], 1 => [[C(0., 0.), C(0., -1.)], [C(0., 1.), C(0., 0.)]], _ => [[C(1., 0.), C(0., 0.)], [C(0., 0.), C(-1., 0.)]] } };
    let mut m = [[C(0., 0.); 2]; 2]; for a in 0..3 { let s = sig(a); for i in 0..2 { for j in 0..2 { m[i][j] = m[i][j] + s[i][j].s(v[a]); } } }
    let ud = [[u[0][0].cj(), u[1][0].cj()], [u[0][1].cj(), u[1][1].cj()]]; let r = m2(&m2(u, &m), &ud);
    [r[0][1].0, -r[0][1].1, r[0][0].0] }
fn sym_min_eig(a: &Vec<Vec<f64>>) -> f64 { kl::eigh(a.clone()).0[0] }
fn main() {
    let args: Vec<String> = std::env::args().collect();
    let nmax: usize = args.get(1).map(|s| s.parse().unwrap()).unwrap_or(6);
    let ngrid: usize = args.get(2).map(|s| s.parse().unwrap()).unwrap_or(10);
    let g2s: Vec<f64> = args.get(3).map(|s| s.split(',').map(|x| x.parse().unwrap()).collect()).unwrap_or(vec![4.0, 2.0, 1.0]);
    let b = Basis::new(nmax); let n = b.st.len();
    // --- check 1: rep + multiplication formula at random points
    let mut seed = 0x1234567u64; let mut rnd = || { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; (seed >> 11) as f64 / (1u64 << 53) as f64 * 2.0 - 1.0 };
    let mut rq = || { let q = [rnd(), rnd(), rnd(), rnd()]; let nn = q.iter().map(|x| x * x).sum::<f64>().sqrt(); su2([q[0] / nn, q[1] / nn, q[2] / nn, q[3] / nn]) };
    let small = 4.min(nmax);
    let projs: Vec<((usize, usize), Vec<(usize, Vec<Vec<C>>)>)> = (0..=nmax).flat_map(|a| (0..=nmax).map(move |c| (a, c))).map(|(a, c)| ((a, c), projectors(a, c))).collect();
    let pj = |a: usize, c: usize, l: usize| -> &Vec<Vec<C>> { &projs.iter().find(|p| p.0 == (a, c)).unwrap().1.iter().find(|q| q.0 == l).unwrap().1 };
    let psi = |s: (usize, usize, usize), x: &M2, y: &M2| tr_kron(&dmat(x, s.0), &dmat(y, s.1), pj(s.0, s.1, s.2)).0;
    let mut err = 0f64;
    for _ in 0..5 { let (x, y) = (rq(), rq()); let (u, v) = (rq(), rq());
        let dd = dmat(&m2(&u, &v), 3); let pr = mmul(&dmat(&u, 3), &dmat(&v, 3)); let pr2 = mmul(&dmat(&v, 3), &dmat(&u, 3));
        let e1: f64 = dd.iter().zip(pr.iter()).flat_map(|(r, s)| r.iter().zip(s.iter()).map(|(p, q)| ((*p - *q).0.abs() + (*p - *q).1.abs()))).fold(0.0, f64::max);
        let e2: f64 = dd.iter().zip(pr2.iter()).flat_map(|(r, s)| r.iter().zip(s.iter()).map(|(p, q)| ((*p - *q).0.abs() + (*p - *q).1.abs()))).fold(0.0, f64::max);
        err = err.max(e1.min(e2)); // hom or anti-hom both acceptable (see note)
        for &s in b.st.iter().filter(|s| s.0 < small && s.1 < small && s.2 < small) { for w in 0..2 {
            let lhs = 2.0 * (if w == 0 { x[0][0].0 } else { y[0][0].0 }) * psi(s, &x, &y);
            let rhs: f64 = b.chi(s, w).iter().map(|&(t, c)| c * psi(t, &x, &y)).sum();
            err = err.max((lhs - rhs).abs()); } } }
    println!("check rep+mult formula: max err {err:.2e}"); assert!(err < 1e-6, "multiplication formula / representation failed");
    for g2 in g2s {
        let (kap, gam) = (g2 / 2.0, 1.0 / g2);
        // --- H in normalised basis φ = Ψ/‖Ψ‖
        let mut h = vec![vec![0.0; n]; n];
        for (i, &s) in b.st.iter().enumerate() { let cas = |m: usize| (m as f64 / 2.0) * (m as f64 / 2.0 + 1.0);
            h[i][i] += kap * (3.0 * cas(s.0) + 3.0 * cas(s.1) + cas(s.2)) + 2.0 * 2.0 * gam;
            for w in 0..2 { for (t, c) in b.chi(s, w) { if let Some(k) = b.idx(t) { h[k][i] -= 2.0 * gam * 0.5 * c * Basis::nrm(t) / Basis::nrm(s); } } } }
        let asym = (0..n).flat_map(|i| (0..n).map(move |k| (i, k))).map(|(i, k)| (h[i][k] - h[k][i]).abs()).fold(0.0, f64::max);
        assert!(asym < 1e-10, "H not symmetric: {asym:e}");
        let (ev, vecs) = kl::eigh(h.clone()); let gap = ev[1] - ev[0];
        // eigenvector of ground state: vecs layout from eigh — take column 0
        let mut a: Vec<f64> = (0..n).map(|i| vecs[i][0]).collect(); if a.iter().sum::<f64>() < 0.0 { a.iter_mut().for_each(|x| *x = -*x) }
        let neg = a.iter().filter(|&&x| x < -1e-12).count();
        // --- cross-check with ks_ladder P=2 (independent 6j vertex-factor engine)
        let lad = kl::Ladder::new(2, nmax as i64); let (el, _) = kl::eigh(lad.dense(kap, gam)); let gap_l = el[1] - el[0];
        // --- vacuum function
        let mut pairs = vec![];
        for n1 in 0..=nmax { for n2 in 0..=nmax { let d = (n1 + 1) * (n2 + 1); let mut c = vec![vec![C(0., 0.); d]; d]; let mut any = false;
            for (i, &s) in b.st.iter().enumerate() { if s.0 == n1 && s.1 == n2 { any = true; let w = a[i] / Basis::nrm(s); let p = pj(n1, n2, s.2);
                for r in 0..d { for k in 0..d { c[r][k] = c[r][k] + p[r][k].s(w); } } } }
            if any { pairs.push((n1, n2, c)); } } }
        let vac = Vac { pairs };
        // --- BE scan over orbit space (α, β, γ); gauge: U_s = 1, a1 = X, b1 = Y, others 1
        let links_src_tgt = [(0usize, 1usize), (1, 2), (2, 3), (3, 0), (1, 4), (4, 5), (5, 0)];
        let pi = std::f64::consts::PI; let hh = 2e-3;
        let (mut rho_min, mut arg, mut om_min) = (f64::MAX, (0.0, 0.0, 0.0), f64::MAX);
        for ia in 0..ngrid { for ib in 0..ngrid { for ic in 0..ngrid {
            let (al, be, ga) = ((ia as f64 + 0.5) * pi / ngrid as f64, (ib as f64 + 0.5) * pi / ngrid as f64, (ic as f64 + 0.5) * pi / ngrid as f64);
            let x = su2([al.cos(), 0., 0., al.sin()]); let y = su2([be.cos(), be.sin() * ga.sin(), 0., be.sin() * ga.cos()]);
            let base: Vec<M2> = vec![su2([1., 0., 0., 0.]), x, su2([1., 0., 0., 0.]), su2([1., 0., 0., 0.]), y, su2([1., 0., 0., 0.]), su2([1., 0., 0., 0.])];
            let vfun = |xi: &[f64]| -> f64 { let u: Vec<M2> = (0..7).map(|e| m2(&expg([xi[3 * e], xi[3 * e + 1], xi[3 * e + 2]]), &base[e])).collect();
                let xx = m2(&m2(&m2(&u[0], &u[1]), &u[2]), &u[3]); let yy = m2(&m2(&m2(&u[0], &u[4]), &u[5]), &u[6]);
                let o = vac.eval(&xx, &yy); if o <= 0.0 { f64::NAN } else { -2.0 * o.ln() } };
            let z = vec![0.0; 21]; let v0 = vfun(&z); let om = (-v0 / 2.0).exp(); om_min = om_min.min(om);
            let mut hess = vec![vec![0.0; 21]; 21];
            let dir = |i: usize, j: usize, si: f64, sj: f64| { let mut v = vec![0.0; 21]; v[i] += si * hh; v[j] += sj * hh; v };
            let mut dg = vec![0.0; 21];
            for i in 0..21 { let p = vfun(&dir(i, i, 0.5, 0.5)); let m = vfun(&dir(i, i, -0.5, -0.5)); dg[i] = (p - 2.0 * v0 + m) / (hh * hh); hess[i][i] = dg[i]; }
            for i in 0..21 { for j in i + 1..21 { let p = vfun(&dir(i, j, 1.0, 1.0)); let m = vfun(&dir(i, j, -1.0, -1.0));
                let s2 = (p - 2.0 * v0 + m) / (hh * hh); let hij = 0.5 * (s2 - dg[i] - dg[j]); hess[i][j] = hij; hess[j][i] = hij; } }
            // gauge directions ξ_e = η_s − Ad_{U_e} η_t
            let mut gv: Vec<Vec<f64>> = vec![];
            for vtx in 0..6 { for a in 0..3 { let mut eta = [0.0; 3]; eta[a] = 1.0; let mut v = vec![0.0; 21];
                for (e, &(s, t)) in links_src_tgt.iter().enumerate() { if s == vtx { for c in 0..3 { v[3 * e + c] += eta[c] } } if t == vtx { let r = rot(&base[e], eta); for c in 0..3 { v[3 * e + c] -= r[c] } } }
                gv.push(v); } }
            let mut q: Vec<Vec<f64>> = vec![]; // orthonormal basis of gauge span
            for v in gv { let mut w = v.clone(); for b in &q { let d: f64 = w.iter().zip(b).map(|(x, y)| x * y).sum(); for k in 0..21 { w[k] -= d * b[k] } }
                let nn = w.iter().map(|x| x * x).sum::<f64>().sqrt(); if nn > 1e-8 { q.push(w.iter().map(|x| x / nn).collect()) } }
            let mut hor: Vec<Vec<f64>> = vec![]; // complement
            for k in 0..21 { let mut w = vec![0.0; 21]; w[k] = 1.0; for b in q.iter().chain(hor.iter()) { let d: f64 = w.iter().zip(b).map(|(x, y)| x * y).sum(); for i in 0..21 { w[i] -= d * b[i] } }
                let nn = w.iter().map(|x| x * x).sum::<f64>().sqrt(); if nn > 1e-6 { hor.push(w.iter().map(|x| x / nn).collect()) } }
            let hd = hor.len();
            let ph: Vec<Vec<f64>> = (0..hd).map(|i| (0..hd).map(|j| { let mut s = 0.0; for p in 0..21 { for r in 0..21 { s += hor[i][p] * hess[p][r] * hor[j][r]; } } s }).collect()).collect();
            let rho = 0.5 + sym_min_eig(&ph);
            if rho.is_finite() && rho < rho_min { rho_min = rho; arg = (al, be, ga); }
            if ia == 0 && ib == 0 && ic == 0 { assert_eq!(hd, 3, "horizontal dimension") }
        } } }
        let be = kap * rho_min;
        println!("g2={g2:<4} nmax={nmax} dim={n} | gap {gap:.5} (ladder {gap_l:.5}) | neg coeffs {neg} | min Ω {om_min:.3e} | ρ_min {rho_min:+.4} at (α,β,γ)=({:.2},{:.2},{:.2}) | BE bound κρ {be:+.4} | BE/gap {:+.3}",
            arg.0, arg.1, arg.2, be / gap);
        assert!((gap - gap_l).abs() < 1e-8 * (1.0 + gap), "gap differs from ladder engine");
        assert!(be <= gap * (1.0 + 1e-6), "BE bound exceeds true gap — inconsistent");
    }
}
