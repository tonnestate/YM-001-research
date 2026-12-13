// YM-001: exact axial-gauge covariance of the open hypercube {0,1}^4. Rational i128 arithmetic.
use std::fmt;
fn gcd(a: i128, b: i128) -> i128 { let (mut a, mut b) = (a.abs(), b.abs()); while b != 0 { let t = a % b; a = b; b = t; } a }
#[derive(Clone, Copy, PartialEq)]
struct Q { n: i128, d: i128 }
impl Q {
    fn new(n: i128, d: i128) -> Q { assert!(d != 0); let g = gcd(n, d).max(1); let s = if d < 0 { -1 } else { 1 }; Q { n: s * n / g, d: s * d / g } }
    fn i(n: i128) -> Q { Q { n, d: 1 } }
    fn add(self, o: Q) -> Q { Q::new(self.n.checked_mul(o.d).unwrap() + o.n.checked_mul(self.d).unwrap(), self.d.checked_mul(o.d).unwrap()) }
    fn sub(self, o: Q) -> Q { self.add(Q { n: -o.n, d: o.d }) }
    fn mul(self, o: Q) -> Q { Q::new(self.n.checked_mul(o.n).unwrap(), self.d.checked_mul(o.d).unwrap()) }
    fn div(self, o: Q) -> Q { Q::new(self.n.checked_mul(o.d).unwrap(), self.d.checked_mul(o.n).unwrap()) }
    fn z(self) -> bool { self.n == 0 }
}
impl fmt::Display for Q { fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result { if self.d == 1 { write!(f, "{}", self.n) } else { write!(f, "{}/{}", self.n, self.d) } } }

fn main() {
    // vertices: 4-bit ints; edge (v,mu) with bit mu of v = 0
    let mut edges = vec![];
    for v in 0..16u32 { for mu in 0..4 { if v >> mu & 1 == 0 { edges.push((v, mu)); } } }
    assert_eq!(edges.len(), 32);
    let eid = |v: u32, mu: u32| edges.iter().position(|&e| e == (v, mu)).unwrap();
    // axial tree: direction mu edges allowed only where all bits nu>mu... standard: edge (v,mu) in tree iff bits of v below mu are 0
    let tree: Vec<bool> = edges.iter().map(|&(v, mu)| v & ((1 << mu) - 1) == 0).collect();
    assert_eq!(tree.iter().filter(|&&t| t).count(), 15);
    let free: Vec<usize> = (0..32).filter(|&e| !tree[e]).collect();
    assert_eq!(free.len(), 17);
    // plaquettes (v,mu<nu): +e(v,mu) +e(v+mu,nu) -e(v+nu,mu) -e(v,nu)
    let mut d = vec![vec![0i128; 17]; 0];
    for v in 0..16u32 { for mu in 0..4u32 { for nu in mu + 1..4 {
        if v >> mu & 1 == 1 || v >> nu & 1 == 1 { continue; }
        let mut row = vec![0i128; 17];
        for (e, s) in [(eid(v, mu), 1), (eid(v | 1 << mu, nu), 1), (eid(v | 1 << nu, mu), -1), (eid(v, nu), -1)] {
            if let Some(k) = free.iter().position(|&f| f == e) { row[k] += s; }
        }
        d.push(row);
    } } }
    assert_eq!(d.len(), 24);
    let n = 17;
    let del: Vec<Vec<Q>> = (0..n).map(|i| (0..n).map(|j| Q::i((0..24).map(|p| d[p][i] * d[p][j]).sum())).collect()).collect();
    // Gauss-Jordan inverse + determinant
    let mut a = del.clone();
    let mut inv: Vec<Vec<Q>> = (0..n).map(|i| (0..n).map(|j| Q::i((i == j) as i128)).collect()).collect();
    let mut det = Q::i(1);
    for c in 0..n {
        let p = (c..n).find(|&r| !a[r][c].z()).expect("singular");
        if p != c { a.swap(p, c); inv.swap(p, c); det = det.mul(Q::i(-1)); }
        let pv = a[c][c]; det = det.mul(pv);
        for j in 0..n { a[c][j] = a[c][j].div(pv); inv[c][j] = inv[c][j].div(pv); }
        for r in 0..n { if r != c && !a[r][c].z() { let f = a[r][c];
            for j in 0..n { a[r][j] = a[r][j].sub(f.mul(a[c][j])); inv[r][j] = inv[r][j].sub(f.mul(inv[c][j])); } } }
    }
    let tr = (0..n).fold(Q::i(0), |s, i| s.add(inv[i][i]));
    let m: Vec<Vec<Q>> = inv.iter().map(|r| r.iter().map(|x| x.mul(Q::i(48))).collect()).collect();
    // check Delta M = 48 I
    for i in 0..n { for j in 0..n { let s = (0..n).fold(Q::i(0), |s, k| s.add(del[i][k].mul(m[k][j])));
        assert!(s == Q::i(if i == j { 48 } else { 0 })); } }
    // Delta - I/4 positive definite: LDL^T pivots (Sylvester); also smallest k with Delta - t I PD scan
    let ldl_min = |t: Q| -> Q { let mut b: Vec<Vec<Q>> = (0..n).map(|i| (0..n).map(|j| if i == j { del[i][j].sub(t) } else { del[i][j] }).collect()).collect();
        let mut mn = Q::i(1 << 40);
        for c in 0..n { let pv = b[c][c]; if (pv.n as f64 / pv.d as f64) < (mn.n as f64 / mn.d as f64) { mn = pv; } if pv.n <= 0 { return pv; }
            for r in c + 1..n { let f = b[r][c].div(pv); for j in c..n { b[r][j] = b[r][j].sub(f.mul(b[c][j])); } } }
        mn };
    let p14 = ldl_min(Q::new(1, 4));
    println!("tree edges (v,mu): {:?}", edges.iter().zip(&tree).filter(|x| *x.1).map(|x| x.0).collect::<Vec<_>>());
    println!("free edges (v,mu): {:?}", free.iter().map(|&e| edges[e]).collect::<Vec<_>>());
    println!("det Delta = {}   (ref 82944: {})", det, det == Q::i(82944));
    println!("tr Delta^-1 = {}   (ref 179/12: {})", tr, tr == Q::new(179, 12));
    println!("Delta M = 48 I: verified exactly");
    println!("min LDL pivot of Delta - I/4 = {}  => PD: {}", p14, p14.n > 0);
    // largest t with Delta - tI PD to 1/64 resolution (exact bisection on rationals)
    // float Jacobi for information only (not a certificate)
    let mut f: Vec<Vec<f64>> = del.iter().map(|r| r.iter().map(|x| x.n as f64).collect()).collect();
    for _ in 0..60 { for p in 0..n { for q in p + 1..n { if f[p][q].abs() < 1e-300 { continue; }
        let th = 0.5 * (2.0 * f[p][q]).atan2(f[q][q] - f[p][p]); let (c, s) = (th.cos(), th.sin());
        for k in 0..n { let (a, b) = (f[k][p], f[k][q]); f[k][p] = c * a - s * b; f[k][q] = s * a + c * b; }
        for k in 0..n { let (a, b) = (f[p][k], f[q][k]); f[p][k] = c * a - s * b; f[q][k] = s * a + c * b; } } } }
    let mut ev: Vec<f64> = (0..n).map(|i| f[i][i]).collect(); ev.sort_by(|a, b| a.partial_cmp(b).unwrap());
    println!("spectrum(Delta) [float, info]: {:?}", ev.iter().map(|x| format!("{:.4}", x)).collect::<Vec<_>>());
    let mut out = String::from("# Delta = D^T D (17x17), axial gauge, open hypercube {0,1}^4\n");
    for r in &del { out += &r.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" "); out += "\n"; }
    out += "# M = 48 Delta^{-1}\n";
    for r in &m { out += &r.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" "); out += "\n"; }
    out += "# D (24x17 plaquette-edge incidence)\n";
    for r in &d { out += &r.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" "); out += "\n"; }
    std::fs::write("hypercube_cov_17x17.txt", out).unwrap();
    println!("saved hypercube_cov_17x17.txt");
}
