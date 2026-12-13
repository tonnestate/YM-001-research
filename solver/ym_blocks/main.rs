// (copied core) YM-001: exact order-g^2 (fourth order in fields) connected cumulant of log Z on the open hypercube {0,1}^4,
// axial gauge, SU(2) vs U(1). Exact rational arithmetic (i128). Covariance C = Delta^{-1} = M/48 (ym_hypercube_cov).
use std::collections::HashMap;
fn gcd(a: i128, b: i128) -> i128 { let (mut a, mut b) = (a.abs(), b.abs()); while b != 0 { let t = a % b; a = b; b = t; } a }
#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
impl Q {
    fn new(n: i128, d: i128) -> Q { let g = gcd(n, d).max(1); let s = if d < 0 { -1 } else { 1 }; Q { n: s * n / g, d: s * d / g } }
    fn i(n: i128) -> Q { Q { n, d: 1 } }
    fn add(self, o: Q) -> Q { let g = gcd(self.d, o.d); Q::new(self.n * (o.d / g) + o.n * (self.d / g), self.d / g * o.d) }
    fn mul(self, o: Q) -> Q { let g1 = gcd(self.n, o.d).max(1); let g2 = gcd(o.n, self.d).max(1); Q::new((self.n / g1) * (o.n / g2), (self.d / g2) * (o.d / g1)) }
    fn neg(self) -> Q { Q { n: -self.n, d: self.d } }
    fn f(self) -> f64 { self.n as f64 / self.d as f64 }
}
impl std::fmt::Display for Q { fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result { if self.d == 1 { write!(f, "{}", self.n) } else { write!(f, "{}/{}", self.n, self.d) } } }
type Poly = HashMap<Vec<u8>, Q>;
const MAXD: usize = 4;
fn padd(a: &mut Poly, b: &Poly, s: Q) { for (m, c) in b { let e = a.entry(m.clone()).or_insert(Q::i(0)); *e = e.add(c.mul(s)); } a.retain(|_, c| c.n != 0); }
fn pmul(a: &Poly, b: &Poly) -> Poly { let mut r = Poly::new();
    for (m1, c1) in a { for (m2, c2) in b { if m1.len() + m2.len() > MAXD { continue; }
        let mut m = m1.clone(); m.extend(m2); m.sort(); let e = r.entry(m).or_insert(Q::i(0)); *e = e.add(c1.mul(*c2)); } }
    r.retain(|_, c| c.n != 0); r }
fn hom(a: &Poly, k: usize) -> Poly { a.iter().filter(|(m, _)| m.len() == k).map(|(m, c)| (m.clone(), *c)).collect() }
type Qt = [Poly; 4];
fn qmul(a: &Qt, b: &Qt) -> Qt { // Hamilton product
    let p = |i: usize, j: usize| pmul(&a[i], &b[j]);
    let mut r: Qt = Default::default();
    let terms: [(usize, usize, usize, i128); 16] = [(0,0,0,1),(0,1,1,-1),(0,2,2,-1),(0,3,3,-1),(1,0,1,1),(1,1,0,1),(1,2,3,1),(1,3,2,-1),
        (2,0,2,1),(2,2,0,1),(2,3,1,1),(2,1,3,-1),(3,0,3,1),(3,3,0,1),(3,1,2,1),(3,2,1,-1)];
    for &(k, i, j, s) in &terms { let t = p(i, j); padd(&mut r[k], &t, Q::i(s)); }
    r }
fn qexp(x: &Qt) -> Qt { // sum_{k<=4} x^k/k!
    let mut one: Qt = Default::default(); one[0].insert(vec![], Q::i(1));
    let (mut r, mut t) = (one.clone(), one);
    for k in 1..=MAXD as i128 { t = qmul(&t, x); for c in 0..4 { let mut s = Poly::new(); padd(&mut s, &t[c], Q::new(1, k)); t[c] = s; }
        for c in 0..4 { let tc = t[c].clone(); padd(&mut r[c], &tc, Q::i(1)); } }
    r }

// ---------- general box / boundary-background cumulants ----------
type V4 = [u8; 4];
struct Geo { verts: Vec<V4>, edges: Vec<(V4, usize)>, plaq: Vec<[(usize, i128); 4]> }
fn geo(l: [u8; 4]) -> Geo {
    let mut verts = vec![]; for a in 0..=l[0] { for b in 0..=l[1] { for c in 0..=l[2] { for d in 0..=l[3] { verts.push([a, b, c, d]); } } } }
    let sh = |v: V4, mu: usize| { let mut w = v; w[mu] += 1; w };
    let mut edges = vec![]; for &v in &verts { for mu in 0..4 { if v[mu] < l[mu] { edges.push((v, mu)); } } }
    let eid = |v: V4, mu: usize, ed: &Vec<(V4, usize)>| ed.iter().position(|&e| e == (v, mu)).unwrap();
    let mut plaq = vec![]; for &v in &verts { for mu in 0..4 { for nu in mu + 1..4 { if v[mu] < l[mu] && v[nu] < l[nu] {
        plaq.push([(eid(v, mu, &edges), 1), (eid(sh(v, mu), nu, &edges), 1), (eid(sh(v, nu), mu, &edges), -1), (eid(v, nu, &edges), -1)]); } } } }
    Geo { verts, edges, plaq } }
fn inverse(a0: &Vec<Vec<Q>>) -> (Vec<Vec<Q>>, Q) { let n = a0.len(); let mut a = a0.clone();
    let mut inv: Vec<Vec<Q>> = (0..n).map(|i| (0..n).map(|j| Q::i((i == j) as i128)).collect()).collect(); let mut det = Q::i(1);
    for c in 0..n { let p = (c..n).find(|&r| a[r][c].n != 0).expect("singular"); if p != c { a.swap(p, c); inv.swap(p, c); det = det.neg(); }
        let pv = a[c][c]; det = det.mul(pv); let ip = Q::new(pv.d, pv.n);
        for j in 0..n { a[c][j] = a[c][j].mul(ip); inv[c][j] = inv[c][j].mul(ip); }
        for r in 0..n { if r != c && a[r][c].n != 0 { let f = a[r][c].neg(); for j in 0..n { let t = f.mul(a[c][j]); a[r][j] = a[r][j].add(t); let t = f.mul(inv[c][j]); inv[r][j] = inv[r][j].add(t); } } } }
    (inv, det) }
const SV: u8 = 240; // background parameter variables s_r
fn pmul_free(a: &Poly, b: &Poly) -> Poly { let mut r = Poly::new(); for (m1, c1) in a { for (m2, c2) in b { let mut m = m1.clone(); m.extend(m2); m.sort();
    let e = r.entry(m).or_insert(Q::i(0)); *e = e.add(c1.mul(*c2)); } } r.retain(|_, c| c.n != 0); r }
fn show(p: &Poly) -> String { let mut v: Vec<_> = p.iter().collect(); v.sort_by(|a, b| a.0.cmp(b.0));
    if v.is_empty() { return "0".into(); }
    v.iter().map(|(m, c)| { let mon: Vec<String> = m.iter().map(|&x| format!("s{}", x - SV)).collect(); format!("{}{}", c, if mon.is_empty() { String::new() } else { format!("*{}", mon.join("*")) }) }).collect::<Vec<_>>().join(" + ") }
struct Out { det: Q, tr: Q, c2: Poly, c1: Poly, cl: Poly, u1: Poly, nfree: usize }
// role: 0 tree, 1 free, 2 boundary(background index b)
fn cumulants(g: &Geo, role: &Vec<u8>, bg: &Vec<Vec<Q>>) -> Out {
    let free: Vec<usize> = (0..g.edges.len()).filter(|&e| role[e] == 1).collect();
    let bnd: Vec<usize> = (0..g.edges.len()).filter(|&e| role[e] == 2).collect();
    let nf = free.len(); let nb = bnd.len();
    let fidx = |e: usize| free.iter().position(|&f| f == e); let bidx = |e: usize| bnd.iter().position(|&f| f == e);
    let mut dff = vec![vec![0i128; nf]; nf]; let mut dfb = vec![vec![0i128; nb]; nf];
    for p in &g.plaq { for &(e1, s1) in p { if let Some(i) = fidx(e1) { for &(e2, s2) in p {
        if let Some(j) = fidx(e2) { dff[i][j] += s1 * s2; } if let Some(j) = bidx(e2) { dfb[i][j] += s1 * s2; } } } } }
    let (cinv, det) = inverse(&dff.iter().map(|r| r.iter().map(|&x| Q::i(x)).collect()).collect());
    let tr = (0..nf).fold(Q::i(0), |s, i| s.add(cinv[i][i]));
    // background: bg[r][3*b+a] ; mean of free field m = -C Dfb beta
    let nr = bg.len();
    let mut mean = vec![vec![Q::i(0); 3 * nf]; nr];
    for r in 0..nr { for i in 0..nf { for a in 0..3 { let mut s = Q::i(0);
        for k in 0..nf { for b in 0..nb { if dfb[k][b] != 0 { s = s.add(cinv[i][k].mul(Q::i(dfb[k][b])).mul(bg[r][3 * b + a])); } } } mean[r][3 * i + a] = s.neg(); } } }
    let comp = |e: usize, a: usize| -> Poly { let mut p = Poly::new();
        if let Some(i) = fidx(e) { p.insert(vec![(3 * i + a) as u8], Q::i(1)); for r in 0..nr { if mean[r][3 * i + a].n != 0 { p.insert(vec![SV + r as u8], mean[r][3 * i + a]); } } }
        else if let Some(b) = bidx(e) { for r in 0..nr { if bg[r][3 * b + a].n != 0 { p.insert(vec![SV + r as u8], bg[r][3 * b + a]); } } } p };
    let link = |e: usize, s: i128| -> Qt { let mut x: Qt = Default::default(); for a in 0..3 { let c = comp(e, a); padd(&mut x[a + 1], &c, Q::new(s, 2)); } qexp(&x) };
    let cov = |a: u8, b: u8| -> Q { if a % 3 != b % 3 { Q::i(0) } else { cinv[(a / 3) as usize][(b / 3) as usize] } };
    fn wick(v: &[u8], cov: &dyn Fn(u8, u8) -> Q) -> Q { if v.is_empty() { return Q::i(1); } if v.len() % 2 == 1 { return Q::i(0); }
        let mut s = Q::i(0); for j in 1..v.len() { let c = cov(v[0], v[j]); if c.n == 0 { continue; }
            let rest: Vec<u8> = v[1..].iter().enumerate().filter(|(k, _)| k + 1 != j).map(|(_, &x)| x).collect(); s = s.add(c.mul(wick(&rest, cov))); } s }
    let ev = |mo: &Vec<u8>| -> (Vec<u8>, Q) { let (f, s): (Vec<u8>, Vec<u8>) = mo.iter().partition(|&&x| x < SV); (s, wick(&f, &cov)) };
    let evp = |p: &Poly| -> Poly { let mut r = Poly::new(); for (m, c) in p { let (s, w) = ev(m); if w.n == 0 { continue; } let e = r.entry(s).or_insert(Q::i(0)); *e = e.add(c.mul(w)); } r.retain(|_, c| c.n != 0); r };
    let (mut s2, mut s3s, mut s4) = (Poly::new(), vec![], Poly::new());
    let mut u1 = Poly::new();
    for p in &g.plaq {
        let mut u = link(p[0].0, p[0].1); for &(e, s) in &p[1..] { u = qmul(&u, &link(e, s)); }
        padd(&mut s2, &hom(&u[0], 2), Q::i(-4));
        let mut t3 = Poly::new(); padd(&mut t3, &hom(&u[0], 3), Q::i(-4)); s3s.push(t3);
        padd(&mut s4, &hom(&u[0], 4), Q::i(-4));
        // U(1) (colour-2 component = e_3 as the abelian field): S = (1/g^2)(1-cos gF), c2 contribution <F^4>/24
        let mut f = Poly::new(); for &(e, s) in p { let c = comp(e, 2); padd(&mut f, &c, Q::i(s)); }
        let f4 = pmul_free(&pmul_free(&f, &f), &pmul_free(&f, &f)); padd(&mut u1, &evp(&f4), Q::new(1, 24));
    }
    // S2 must split: phi-quadratic (Delta_ff) + pure background (classical) ; no cross terms
    for (m, _) in &s2 { let nphi = m.iter().filter(|&&x| x < SV).count(); assert!(nphi != 1, "cross term phi*s in S2"); }
    let cl: Poly = { let mut c = Poly::new(); for (m, q) in &s2 { if m.iter().all(|&x| x >= SV) { c.insert(m.clone(), q.neg()); } } c };
    let s3all = { let mut t = Poly::new(); for x in &s3s { padd(&mut t, x, Q::i(1)); } t };
    let m3 = evp(&s3all);
    let c1 = { let mut t = Poly::new(); padd(&mut t, &m3, Q::i(-1)); t };
    // <S3 S3> by monomial pairs over all plaquette pairs
    let mut s33 = Poly::new();
    let terms: Vec<(&Vec<u8>, &Q)> = s3all.iter().collect();
    for (m1, c1q) in &terms { for (m2, c2q) in &terms { let mut mo = (*m1).clone(); mo.extend(*m2); mo.sort(); let (s, w) = ev(&mo); if w.n == 0 { continue; }
        let e = s33.entry(s).or_insert(Q::i(0)); *e = e.add(c1q.mul(**c2q).mul(w)); } }
    let mut c2 = Poly::new(); padd(&mut c2, &evp(&s4), Q::i(-1));
    padd(&mut c2, &s33, Q::new(1, 2)); padd(&mut c2, &pmul_free(&m3, &m3), Q::new(-1, 2));
    // Haar: -|A_e|^2/12 per free link
    let mut j2 = Poly::new(); for &e in &free { for a in 0..3 { let c = comp(e, a); let t = pmul_free(&c, &c); padd(&mut j2, &evp(&t), Q::new(-1, 12)); } }
    padd(&mut c2, &j2, Q::i(1));
    Out { det, tr, c2, c1, cl, u1, nfree: nf } }
fn axial(g: &Geo) -> Vec<u8> { g.edges.iter().map(|&(v, mu)| if (0..mu).all(|nu| v[nu] == 0) { 0 } else { 1 }).collect() }
fn kruskal(g: &Geo, seed: u64) -> Vec<u8> { let ne = g.edges.len(); let mut idx: Vec<usize> = (0..ne).collect();
    let mut x = seed; for i in (1..ne).rev() { x ^= x << 13; x ^= x >> 7; x ^= x << 17; idx.swap(i, (x % (i as u64 + 1)) as usize); }
    let vid = |v: V4| g.verts.iter().position(|&w| w == v).unwrap();
    let mut par: Vec<usize> = (0..g.verts.len()).collect(); fn f(p: &mut Vec<usize>, a: usize) -> usize { if p[a] != a { let r = f(p, p[a]); p[a] = r; } p[a] }
    let mut role = vec![1u8; ne]; for &i in &idx { let (v, mu) = g.edges[i]; let mut w = v; w[mu] += 1; let (a, b) = (f(&mut par, vid(v)), f(&mut par, vid(w))); if a != b { par[a] = b; role[i] = 0; } } role }
fn main() {
    let c0 = |o: &Out| o.c2.get(&vec![]).cloned().unwrap_or(Q::i(0));
    let u0 = |o: &Out| o.u1.get(&vec![]).cloned().unwrap_or(Q::i(0));
    println!("== part 1: blocks without boundary data (axial gauge) ==");
    let mut res = vec![];
    for (name, l) in [("hypercube A", [1, 1, 1, 1]), ("two blocks AB", [2, 1, 1, 1]), ("face cube A∩B (3D)", [0, 1, 1, 1])] {
        let g = geo(l); let r = axial(&g); assert_eq!(r.iter().filter(|&&x| x == 0).count(), g.verts.len() - 1);
        let o = cumulants(&g, &r, &vec![]);
        println!("{:<20} V={} E={} P={} free={} det Delta={} tr Delta^-1={} c2(SU2)={} = {:.6} | c2(U1)={} = {:.6}",
            name, g.verts.len(), g.edges.len(), g.plaq.len(), o.nfree, o.det, o.tr, c0(&o), c0(&o).f(), u0(&o), u0(&o).f());
        res.push((c0(&o), u0(&o)));
    }
    let mixed = res[1].0.add(res[0].0.mul(Q::i(-2))).add(res[2].0); let mixu = res[1].1.add(res[0].1.mul(Q::i(-2))).add(res[2].1);
    println!("mixed (inclusion-exclusion) c2(AB) - 2 c2(A) + c2(A∩B): SU(2) = {} = {:.6} ; U(1) = {} = {:.6}", mixed, mixed.f(), mixu, mixu.f());
    let gab = geo([2, 1, 1, 1]); let mut ok = true;
    for sd in [11u64, 4242] { let o = cumulants(&gab, &kruskal(&gab, sd), &vec![]); println!("  AB random tree {}: tr Delta^-1 = {}, c2 = {}", sd, o.tr, c0(&o)); ok &= c0(&o) == res[1].0; }
    println!("  tree independence (AB): {}", ok);
    println!("== part 2: hypercube with boundary holonomies on face x0=0 (Dirichlet), gauge: x0-edges = 1 ==");
    let g = geo([1, 1, 1, 1]);
    let role: Vec<u8> = g.edges.iter().map(|&(v, mu)| if mu == 0 { 0 } else if v[0] == 0 { 2 } else { 1 }).collect();
    let bnd: Vec<usize> = (0..g.edges.len()).filter(|&e| role[e] == 2).collect();
    let nb = bnd.len();
    let o0 = cumulants(&g, &role, &vec![]);
    println!("Dirichlet block: free={} det Delta_ff={} c2(B=1) = {} = {:.6} | U(1) {} ", o0.nfree, o0.det, c0(&o0), c0(&o0).f(), u0(&o0));
    // backgrounds on the 12 face edges: beta[3*b+a]
    let mk = |f: &dyn Fn(V4, usize, usize) -> i128| -> Vec<Q> { let mut v = vec![Q::i(0); 3 * nb]; for (b, &e) in bnd.iter().enumerate() { let (x, mu) = g.edges[e]; for a in 0..3 { v[3 * b + a] = Q::i(f(x, mu, a)); } } v };
    let lam = |x: V4| -> i128 { (x[1] as i128) * 3 + (x[2] as i128) * 5 - (x[3] as i128) * 2 + (x[1] * x[2]) as i128 * 7 };
    let fams: Vec<(&str, Vec<Vec<Q>>)> = vec![
        ("pure gauge, one colour: beta_e = (lam(v)-lam(v+mu)) e_3", vec![mk(&|x, mu, a| { let mut w = x; w[mu] += 1; if a == 2 { lam(x) - lam(w) } else { 0 } })]),
        ("abelian flux: beta = s e_3 on edge (000,mu=1) of face", vec![mk(&|x, mu, a| if x == [0, 0, 0, 0] && mu == 1 && a == 2 { 1 } else { 0 })]),
        ("nonabelian pair: s1 e_1 on (0000,1), s2 e_2 on (0000,2)", vec![mk(&|x, mu, a| if x == [0, 0, 0, 0] && mu == 1 && a == 0 { 1 } else { 0 }), mk(&|x, mu, a| if x == [0, 0, 0, 0] && mu == 2 && a == 1 { 1 } else { 0 })]),
        ("same pair, commuting: s1 e_3, s2 e_3", vec![mk(&|x, mu, a| if x == [0, 0, 0, 0] && mu == 1 && a == 2 { 1 } else { 0 }), mk(&|x, mu, a| if x == [0, 0, 0, 0] && mu == 2 && a == 2 { 1 } else { 0 })]),
    ];
    for (name, bg) in &fams {
        let o = cumulants(&g, &role, bg);
        println!("-- {}", name);
        println!("   classical  -S_cl(s) [g^0]   = {}", show(&o.cl));
        println!("   c1(s)      [g^1]           = {}", show(&o.c1));
        println!("   c2(s)      [g^2]           = {}", show(&o.c2));
        println!("   U(1) c2(s)                 = {}", show(&o.u1));
    }
}
