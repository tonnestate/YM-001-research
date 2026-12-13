// T205 neutral (σ3) sector of the exact Wilson Hessian; written by the T205 refuter, reviewed and adopted. p=0 harmonic temporal mode regulated by vv† (v ε-independent kernel vector).
// T205: exact discrete Wilson Hessian (oriented links, adjoint transport, ordered plaquette products), SF slab.
// F1(ε) = ½ ln det(H+λDD†) − ½ ln det(λD†D) − ½ ln det(D†D), per spatial momentum, charged colours only.
use std::f64::consts::PI;
#[derive(Clone, Copy, Debug, PartialEq)] struct C(f64, f64);
impl std::ops::Add for C { type Output = C; fn add(self, o: C) -> C { C(self.0 + o.0, self.1 + o.1) } }
impl std::ops::Sub for C { type Output = C; fn sub(self, o: C) -> C { C(self.0 - o.0, self.1 - o.1) } }
impl std::ops::Mul for C { type Output = C; fn mul(self, o: C) -> C { C(self.0 * o.0 - self.1 * o.1, self.0 * o.1 + self.1 * o.0) } }
impl C { fn conj(self) -> C { C(self.0, -self.1) } fn s(self, r: f64) -> C { C(self.0 * r, self.1 * r) } fn ei(a: f64) -> C { C(a.cos(), a.sin()) } }
const Z: C = C(0.0, 0.0); const ONE: C = C(1.0, 0.0);
type M2 = [[C; 2]; 2];
fn mm(a: &M2, b: &M2) -> M2 { let mut r = [[Z; 2]; 2]; for i in 0..2 { for j in 0..2 { r[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j]; } } r }
fn dag(a: &M2) -> M2 { [[a[0][0].conj(), a[1][0].conj()], [a[0][1].conj(), a[1][1].conj()]] }
fn madd(a: &M2, b: &M2) -> M2 { [[a[0][0] + b[0][0], a[0][1] + b[0][1]], [a[1][0] + b[1][0], a[1][1] + b[1][1]]] }
fn msc(a: &M2, r: f64) -> M2 { [[a[0][0].s(r), a[0][1].s(r)], [a[1][0].s(r), a[1][1].s(r)]] }
fn tr(a: &M2) -> C { a[0][0] + a[1][1] }
const I2: M2 = [[ONE, Z], [Z, ONE]];
fn gens() -> [M2; 3] { // T_a = i σ_a / 2
    [[[Z, C(0.0, 0.5)], [C(0.0, 0.5), Z]], [[Z, C(0.5, 0.0)], [C(-0.5, 0.0), Z]], [[C(0.0, 0.5), Z], [Z, C(0.0, -0.5)]]]
}
// link key: (dx,dy,dz,t,dir)
type Link = ([i32; 3], usize, usize);
struct Geo { t: usize, theta0: f64 }
impl Geo {
    fn pinned(&self, l: &Link) -> bool { l.2 != 0 && (l.1 == 0 || l.1 == self.t) }
    fn class(&self, l: &Link) -> usize { if l.2 == 0 { l.1 } else { self.t + (l.2 - 1) * (self.t - 1) + (l.1 - 1) } }
    fn nlinks(&self) -> usize { self.t + 3 * (self.t - 1) }
    fn u(&self, l: &Link, eps: f64) -> M2 {
        if l.2 == 0 { I2 } else { let sym = if std::env::var("SYM").is_ok() { 0.5 } else { 0.0 }; let th = self.theta0 + eps * (l.1 as f64 / self.t as f64 - sym); [[C::ei(th / 2.0), Z], [Z, C::ei(-th / 2.0)]] }
    }
}
// local Hessian entries of S = Σ(1 − ½ Re tr U_p) (β = 1); returns list (link_i, a, link_j, b, value) and gradient check
fn plaquette_hessian(links: [Link; 4], g: &Geo, eps: f64, tg: &[M2; 3], out: &mut Vec<(Link, usize, Link, usize, f64)>, gmax: &mut f64) {
    // factors: F1=A(l1), F2=A(l2), F3=A(l3)†, F4=A(l4)†
    let mut m0 = [I2; 4]; let mut m1 = [[I2; 3]; 4]; let mut m2 = [[[I2; 3]; 3]; 4]; let mut var = [false; 4];
    for (k, l) in links.iter().enumerate() {
        let u = g.u(l, eps); let dg = k >= 2; var[k] = !g.pinned(l);
        m0[k] = if dg { dag(&u) } else { u };
        for a in 0..3 { m1[k][a] = if dg { msc(&mm(&dag(&u), &tg[a]), -1.0) } else { mm(&tg[a], &u) };
            for b in 0..3 { let s = msc(&madd(&mm(&tg[a], &tg[b]), &mm(&tg[b], &tg[a])), 0.5);
                m2[k][a][b] = if dg { mm(&dag(&u), &s) } else { mm(&s, &u) }; } }
    }
    let prod = |f: [M2; 4]| -> f64 { tr(&mm(&mm(&f[0], &f[1]), &mm(&f[2], &f[3]))).0 };
    for i in 0..4 { if !var[i] { continue; }
        for a in 0..3 { let mut f = m0; f[i] = m1[i][a]; let gr = -0.5 * prod(f); if gr.abs() > *gmax { *gmax = gr.abs(); } } }
    for i in 0..4 { if !var[i] { continue; } for j in 0..4 { if !var[j] { continue; }
        for a in 0..3 { for b in 0..3 {
            let mut f = m0;
            if i == j { f[i] = m2[i][a][b]; } else { f[i] = m1[i][a]; f[j] = m1[j][b]; }
            let v = -0.5 * prod(f);
            if v != 0.0 { out.push((links[i], a, links[j], b, v)); }
        }}}}
}
fn ln_det_chol(m: &mut Vec<Vec<C>>) -> f64 { // Hermitian positive definite, in place
    let n = m.len(); let mut ld = 0.0;
    for j in 0..n {
        let mut d = m[j][j].0; for k in 0..j { let x = m[j][k]; d -= x.0 * x.0 + x.1 * x.1; }
        if d <= 0.0 { panic!("not PD n={} j={} d={:e}", n, j, d); }
        let dj = d.sqrt(); ld += 2.0 * dj.ln(); m[j][j] = C(dj, 0.0);
        for i in j + 1..n { let mut s = m[i][j]; for k in 0..j { s = s - m[i][k] * m[j][k].conj(); } m[i][j] = s.s(1.0 / dj); }
    }
    ld
}
struct Local { h: Vec<(Link, usize, Link, usize, f64)>, gmax: f64, col3: f64 }
fn local(g: &Geo, eps: f64) -> Local {
    let tg = gens(); let mut h = Vec::new(); let mut gmax = 0.0f64; let t = g.t;
    let e = |d: usize| -> [i32; 3] { let mut v = [0; 3]; if d > 0 { v[d - 1] = 1; } v };
    let add = |a: [i32; 3], b: [i32; 3]| [a[0] + b[0], a[1] + b[1], a[2] + b[2]];
    for tt in 0..t { for k in 1..4usize { // (0,k): U0(x,t) Uk(x,t+1) U0(x+k,t)† Uk(x,t)†
        let l = [([0; 3], tt, 0), ([0; 3], tt + 1, k), (e(k), tt, 0), ([0; 3], tt, k)];
        plaquette_hessian(l, g, eps, &tg, &mut h, &mut gmax); } }
    for tt in 1..t { for k in 1..4usize { for m in k + 1..4 { // Uk(x) Um(x+k) Uk(x+m)† Um(x)†
        let l = [([0; 3], tt, k), (e(k), tt, m), (e(m), tt, k), ([0; 3], tt, m)];
        plaquette_hessian(l, g, eps, &tg, &mut h, &mut gmax); } } }
    let _ = add;
    let col3 = h.iter().filter(|x| (x.1 == 2) != (x.3 == 2)).map(|x| x.4.abs()).fold(0.0, f64::max);
    Local { h, gmax, col3 }
}
fn adj(u: &M2, tg: &[M2; 3]) -> [[f64; 3]; 3] { // R_ab = −2 tr(T_a U T_b U†)
    let mut r = [[0.0; 3]; 3]; for a in 0..3 { for b in 0..3 { r[a][b] = -2.0 * tr(&mm(&tg[a], &mm(&mm(u, &tg[b]), &dag(u)))).0; } } r
}
fn f1(g: &Geo, loc: &Local, eps: f64, p: [f64; 3], lam: f64) -> f64 {
    let t = g.t; let nl = g.nlinks(); let n = nl; let ns = t - 1;
    let ph = |d: [i32; 3]| C::ei(p[0] * d[0] as f64 + p[1] * d[1] as f64 + p[2] * d[2] as f64);
    let mut hm = vec![vec![Z; n]; n];
    for &(li, a, lj, b, v) in &loc.h { if a != 2 || b != 2 { continue; }
        let (i, j) = (g.class(&li), g.class(&lj));
        let d = [lj.0[0] - li.0[0], lj.0[1] - li.0[1], lj.0[2] - li.0[2]];
        hm[i][j] = hm[i][j] + ph(d).s(v); }
    // D(p): links × sites
    let tg = gens(); let mut dm = vec![vec![Z; ns]; n];
    for c in 0..nl {
        let (dir, tt) = if c < t { (0, c) } else { ((c - t) / (t - 1) + 1, (c - t) % (t - 1) + 1) };
        let link: Link = ([0; 3], tt, dir);
        let (t2, shift) = if dir == 0 { (tt + 1, [0; 3]) } else { let mut v = [0; 3]; v[dir - 1] = 1; (tt, v) };
        let r = adj(&g.u(&link, eps), &tg);
        let _ = &r;
            if tt >= 1 && tt <= t - 1 { dm[c][tt - 1] = dm[c][tt - 1] + ONE; }
            if t2 >= 1 && t2 <= t - 1 { dm[c][t2 - 1] = dm[c][t2 - 1] - ph(shift).s(r[2][2]); }
    }
    let mut k = hm.clone(); if p.iter().all(|x| *x == 0.0) { for i in 0..t { for j in 0..t { k[i][j] = k[i][j] + ONE; } } }
    for i in 0..n { for j in 0..n { let mut s = Z; for q in 0..ns { s = s + dm[i][q] * dm[j][q].conj(); } k[i][j] = k[i][j] + s.s(lam); } }
    let mut gg = vec![vec![Z; ns]; ns];
    for i in 0..ns { for j in 0..ns { let mut s = Z; for q in 0..n { s = s + dm[q][i].conj() * dm[q][j]; } gg[i][j] = s; } }
    let mut gl = gg.clone(); for r in gl.iter_mut() { for x in r.iter_mut() { *x = x.s(lam); } }
    0.5 * ln_det_chol(&mut k) - 0.5 * ln_det_chol(&mut gl) - 0.5 * ln_det_chol(&mut gg)
}
fn total(g: &Geo, l: usize, eps: f64, lam: f64) -> f64 {
    let loc = local(g, eps);
    let mut keys: Vec<[usize; 3]> = Vec::new(); let mut mult: Vec<f64> = Vec::new();
    for a in 0..l { for b in a..l { for c in b..l {
        let mult_ = if a == b && b == c { 1.0 } else if a == b || b == c { 3.0 } else { 6.0 };
        keys.push([a, b, c]); mult.push(mult_); }}}
    let nth = 8; let res: Vec<f64> = std::thread::scope(|sc| {
        let hs: Vec<_> = (0..nth).map(|w| { let (keys, mult, loc) = (&keys, &mult, &loc); sc.spawn(move || {
            let mut s = 0.0; for i in (w..keys.len()).step_by(nth) {
                let p = [0, 1, 2].map(|d| 2.0 * PI * keys[i][d] as f64 / l as f64); s += mult[i] * f1(g, loc, eps, p, lam); } s }) }).collect();
        hs.into_iter().map(|h| h.join().unwrap()).collect() });
    res.iter().sum()
}
fn main() {
    let args: Vec<usize> = std::env::args().skip(1).map(|a| a.parse().unwrap()).collect();
    let th0 = std::env::var("THETA0").ok().and_then(|s| s.parse::<f64>().ok()).unwrap_or(PI / 2.0);
    for &l in &args {
        let th0 = if std::env::var("THETA0").map(|v| v == "pi/l").unwrap_or(false) { PI / l as f64 } else { th0 };
        let g = Geo { t: l, theta0: th0 };
        let loc = local(&g, 0.0);
        let h = 1e-3;
        let (fp, f0, fm) = (total(&g, l, h, 1.0), total(&g, l, 0.0, 1.0), total(&g, l, -h, 1.0));
        let f0b = total(&g, l, 0.0, 0.37);
        let d2 = (fp + fm - 2.0 * f0) / (h * h);
        let c = 0.75 * (l * l * l) as f64 / l as f64;
        println!("l={l:3} theta0={th0:.4} grad_max={:.1e} col3_cross={:.1e} lambda_dep={:.2e} F1''={d2:.8} R_exact={:.8}",
            loc.gmax, loc.col3, (f0 - f0b).abs(), d2 / c);
    }
}
