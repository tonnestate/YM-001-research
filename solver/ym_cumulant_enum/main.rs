// D26: enumerate sets of k distinct mixed plaquettes (orientations 02,03,12,13) on an L^4 torus containing a fixed one,
// such that every site is a corner of an even number of them (necessary for a nonzero Haar/centre average, SU(2)).
use std::collections::{BTreeSet, HashMap};
const L: i32 = 6;
const OR: [(usize, usize); 4] = [(0, 2), (0, 3), (1, 2), (1, 3)];
type P = (i32, i32, i32, i32, usize); // base site + orientation index
fn site(x: [i32; 4]) -> [i32; 4] { x.map(|v| v.rem_euclid(L)) }
fn corners(p: P) -> [[i32; 4]; 4] { let b = [p.0, p.1, p.2, p.3]; let (m, n) = OR[p.4];
    let mut e = |d: usize, b: [i32; 4]| { let mut y = b; y[d] += 1; site(y) };
    let c1 = e(m, b); let c2 = e(n, b); let c3 = e(n, c1); [site(b), c1, c2, c3] }
fn plaqs_at(x: [i32; 4]) -> Vec<P> { let mut v = vec![]; for o in 0..4 { let (m, n) = OR[o];
    for dm in 0..2 { for dn in 0..2 { let mut b = x; b[m] -= dm; b[n] -= dn; let b = site(b); v.push((b[0], b[1], b[2], b[3], o)); } } } v }
fn odd(set: &BTreeSet<P>) -> Vec<[i32; 4]> { let mut c: HashMap<[i32; 4], i32> = HashMap::new();
    for &p in set { for x in corners(p) { *c.entry(x).or_default() += 1; } }
    let mut o: Vec<_> = c.into_iter().filter(|(_, n)| n % 2 == 1).map(|(x, _)| x).collect(); o.sort(); o }
fn dfs(set: &mut BTreeSet<P>, k: usize, found: &mut BTreeSet<BTreeSet<P>>) {
    let od = odd(set);
    if od.is_empty() { if set.len() == k { found.insert(set.clone()); } return; } // ponytail: minimal even sets only; unions of even pieces (k>=8, e.g. tube+tube) not enumerated
    if set.len() >= k { return; }
    for q in plaqs_at(od[0]) { if set.insert(q) { dfs(set, k, found); set.remove(&q); } }
}
fn main() {
    for o0 in 0..4 { let p0: P = (2 % L, 2 % L, 2 % L, 2 % L, o0);
        for k in 2..=6 { let mut found = BTreeSet::new(); let mut s = BTreeSet::from([p0]); dfs(&mut s, k, &mut found);
            let shapes: BTreeSet<Vec<usize>> = found.iter().map(|c| { let mut v: Vec<usize> = c.iter().map(|p| p.4).collect(); v.sort(); v }).collect();
            println!("p0 orient {:?} k={k}: {} even configurations, orientation multisets {:?}", OR[o0], found.len(), shapes); } }
}
