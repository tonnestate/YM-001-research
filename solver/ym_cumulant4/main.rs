// YM-001: exact order-g^2 (fourth order in fields) connected cumulant of log Z on the open hypercube {0,1}^4,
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
fn run(label: &str, tree_of: &dyn Fn(&[(u32,u32)]) -> Vec<bool>, verbose: bool) -> Q {
    let mut edges = vec![]; for v in 0..16u32 { for mu in 0..4 { if v >> mu & 1 == 0 { edges.push((v, mu)); } } }
    let eid = |v: u32, mu: u32| edges.iter().position(|&e| e == (v, mu)).unwrap();
    let tree: Vec<bool> = tree_of(&edges); assert_eq!(tree.iter().filter(|&&t| t).count(), 15);
    let free: Vec<usize> = (0..32).filter(|&e| !tree[e]).collect();
    let fidx = |e: usize| free.iter().position(|&f| f == e);
    let mut plaq = vec![]; for v in 0..16u32 { for mu in 0..4u32 { for nu in mu + 1..4 { if v >> mu & 1 == 0 && v >> nu & 1 == 0 {
        plaq.push([(eid(v, mu), 1), (eid(v | 1 << mu, nu), 1), (eid(v | 1 << nu, mu), -1), (eid(v, nu), -1)]); } } } }
    let mut drow = vec![];
    for p in &plaq { let mut r = vec![0i128; 17]; for &(e, sg) in p { if let Some(k) = fidx(e) { r[k] += sg as i128; } } drow.push(r); }
    let delta: Vec<Vec<i128>> = (0..17).map(|i| (0..17).map(|j| drow.iter().map(|r| r[i] * r[j]).sum()).collect()).collect();
    let mut a: Vec<Vec<Q>> = delta.iter().map(|r| r.iter().map(|&x| Q::i(x)).collect()).collect();
    let mut inv: Vec<Vec<Q>> = (0..17).map(|i| (0..17).map(|j| Q::i((i == j) as i128)).collect()).collect();
    let mut det = Q::i(1);
    for c in 0..17 { let p = (c..17).find(|&r| a[r][c].n != 0).expect("tree not spanning"); if p != c { a.swap(p, c); inv.swap(p, c); det = det.neg(); }
        let pv = a[c][c]; det = det.mul(pv); let ip = Q::new(pv.d, pv.n);
        for j in 0..17 { a[c][j] = a[c][j].mul(ip); inv[c][j] = inv[c][j].mul(ip); }
        for r in 0..17 { if r != c && a[r][c].n != 0 { let f = a[r][c].neg(); for j in 0..17 { let t = f.mul(a[c][j]); a[r][j] = a[r][j].add(t); let t = f.mul(inv[c][j]); inv[r][j] = inv[r][j].add(t); } } } }
    let tr = (0..17).fold(Q::i(0), |s, i| s.add(inv[i][i]));
    let cov = |a: u8, b: u8| -> Q { if a % 3 != b % 3 { Q::i(0) } else { inv[(a / 3) as usize][(b / 3) as usize] } };
    fn wick(v: &[u8], cov: &dyn Fn(u8, u8) -> Q) -> Q { if v.is_empty() { return Q::i(1); } if v.len() % 2 == 1 { return Q::i(0); }
        let mut s = Q::i(0); for j in 1..v.len() { let c = cov(v[0], v[j]); if c.n == 0 { continue; }
            let rest: Vec<u8> = v[1..].iter().enumerate().filter(|(k, _)| k + 1 != j).map(|(_, &x)| x).collect(); s = s.add(c.mul(wick(&rest, cov))); } s }
    let ev = |p: &Poly| p.iter().fold(Q::i(0), |s, (mo, c)| s.add(c.mul(wick(mo, &cov))));
    // link variable X_e = (0, A_e/2) (U = exp(i g A.sigma/2) <-> unit quaternion), g absorbed in degree
    let link = |e: usize, s: i128| -> Qt { let mut x: Qt = Default::default();
        if let Some(k) = fidx(e) { for a in 0..3 { x[a + 1].insert(vec![(3 * k + a) as u8], Q::new(s, 2)); } } qexp(&x) };
    let (mut s2, mut s3s, mut s4, mut s4ab): (Poly, Vec<Poly>, Poly, Poly) = (Poly::new(), vec![], Poly::new(), Poly::new());
    let mut fl: Vec<[Poly; 3]> = vec![];
    for p in &plaq {
        let mut u = link(p[0].0, p[0].1); for &(e, s) in &p[1..] { u = qmul(&u, &link(e, s)); }
        // S_p = (4/g^2)(1 - Re U_p) => S = -4 sum_k g^{k-2} P_k
        padd(&mut s2, &hom(&u[0], 2), Q::i(-4));
        let mut t3 = Poly::new(); padd(&mut t3, &hom(&u[0], 3), Q::i(-4)); s3s.push(t3);
        padd(&mut s4, &hom(&u[0], 4), Q::i(-4));
        // abelian field strength F^a = sum_l s_l A_l^a ; abelian quartic -|F|^4/96
        let mut f: [Poly; 3] = Default::default();
        for &(e, s) in p { if let Some(k) = fidx(e) { for a in 0..3 { let mut t = Poly::new(); t.insert(vec![(3 * k + a) as u8], Q::i(s)); padd(&mut f[a], &t, Q::i(1)); } } }
        let mut f2 = Poly::new(); for a in 0..3 { let t = pmul(&f[a], &f[a]); padd(&mut f2, &t, Q::i(1)); }
        let t = pmul(&f2, &f2); padd(&mut s4ab, &t, Q::new(-1, 96)); fl.push(f);
    }
    // check S_2 = 1/2 A^T (Delta x I) A
    let mut q = Poly::new(); for i in 0..17 { for j in 0..17 { if delta[i][j] == 0 { continue; } for a in 0..3 {
        let mut mo = vec![(3 * i + a) as u8, (3 * j + a) as u8]; mo.sort(); let mut t = Poly::new(); t.insert(mo, Q::new(delta[i][j], 2)); padd(&mut q, &t, Q::i(1)); } } }
    padd(&mut q, &s2, Q::i(-1)); assert!(q.is_empty(), "S2 != A^T Delta A / 2");
    if verbose { println!("check: S_2 = (1/2) A^T (Delta (x) I_3) A  exactly"); }
    // cumulant pieces: log Z/Z0 = g^2 [ -<S4> + 1/2 <S3^2> + <J2> ] + O(g^4)
    let e4 = ev(&s4).neg(); let e4ab = ev(&s4ab).neg();
    let mut s3diag = Q::i(0); let mut s3mix = Q::i(0);
    for i in 0..24 { for j in 0..24 { let mut e = Q::i(0);
        for (m1, c1) in &s3s[i] { for (m2, c2) in &s3s[j] { let mut mo = m1.clone(); mo.extend(m2); e = e.add(c1.mul(*c2).mul(wick(&mo, &cov))); } }
        if i == j { s3diag = s3diag.add(e) } else { s3mix = s3mix.add(e) } } }
    let half = Q::new(1, 2); let (s3d, s3m) = (s3diag.mul(half), s3mix.mul(half));
    // Haar Jacobian: dU = (sin(g|A|/2)/(g|A|/2))^2 d^3A  => log J = -g^2 |A|^2/12 per free link
    let mut j2 = Q::i(0); for k in 0..17 { j2 = j2.add(inv[k][k].mul(Q::new(-3, 12))); }
    let tot = e4.add(s3d).add(s3m).add(j2);
    let comm = e4.add(e4ab.neg());
    println!("[{}] det Delta = {}, tr Delta^-1 = {}, c2(SU2) = {}  (Haar {}, -<S4> {}, S3 diag {}, S3 mixed {})", label, det, tr, tot, j2, e4, s3d, s3m);
    if verbose {
    println!("SU(2) order-g^2 coefficient of log(Z/Z0), open hypercube:");
    println!("  -<S4> total            = {} = {:.6}", e4, e4.f());
    println!("     abelian |F|^4 part  = {} = {:.6}", e4ab, e4ab.f());
    println!("     commutator/BCH part = {} = {:.6}", comm, comm.f());
    println!("  1/2<S3^2> same plaq    = {} = {:.6}", s3d, s3d.f());
    println!("  1/2<S3^2> mixed plaq   = {} = {:.6}", s3m, s3m.f());
    println!("  <log J>_2 (Haar)       = {} = {:.6}", j2, j2.f());
    println!("  c2(SU2)                = {} = {:.6}", tot, tot.f());
    let mut u1 = Q::i(0); for f in &fl { let fp = &f[0]; let t = pmul(fp, fp); let t2 = pmul(&t, &t); u1 = u1.add(ev(&t2).mul(Q::new(1, 24))); }
    println!("U(1) c2 = <F^4>/24 = {} = {:.6}   (cubic = 0, commutator = 0, Haar Jacobian = 0)", u1, u1.f()); }
    tot
}
fn main() {
    let axial = |order: [u32; 4]| move |ed: &[(u32, u32)]| -> Vec<bool> { ed.iter().map(|&(v, mu)| {
        let r = order.iter().position(|&o| o == mu).unwrap(); order[..r].iter().all(|&o| v >> o & 1 == 0) }).collect() };
    // generic tree: Kruskal over edges in a given scrambled order
    let kruskal = |seed: u64| move |ed: &[(u32, u32)]| -> Vec<bool> { let mut idx: Vec<usize> = (0..ed.len()).collect();
        let mut x = seed; for i in (1..idx.len()).rev() { x ^= x << 13; x ^= x >> 7; x ^= x << 17; idx.swap(i, (x % (i as u64 + 1)) as usize); }
        let mut par: Vec<usize> = (0..16).collect(); fn f(p: &mut Vec<usize>, a: usize) -> usize { if p[a] != a { let r = f(p, p[a]); p[a] = r; } p[a] }
        let mut t = vec![false; ed.len()]; for &i in &idx { let (v, mu) = ed[i]; let (a, b) = (f(&mut par, v as usize), f(&mut par, (v | 1 << mu) as usize)); if a != b { par[a] = b; t[i] = true; } } t };
    let c = run("axial 0123", &axial([0, 1, 2, 3]), true);
    let mut ok = true;
    for (l, o) in [("axial 3210", [3, 2, 1, 0]), ("axial 2013", [2, 0, 1, 3])] { ok &= run(l, &axial(o), false) == c; }
    for sd in [7u64, 12345, 999331] { ok &= run(&format!("random tree {}", sd), &kruskal(sd), false) == c; }
    println!("tree independence of c2: {}", ok);
}
