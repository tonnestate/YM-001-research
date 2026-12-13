// D46: exact evaluation of A(alpha) = \int prod_{f} chi_{1/2}(U_f) dU for SU(2) (spin-1/2 faces, words in link variables).
// Method: SU(2) = S^3 c R^4, tr(U X) is linear in u. Per link with n strands: \int prod_{i<=n} <u,y_i> expands into perfect
// pairings with the positive weight W_n = 4^{n/2}/prod_{m=1}^{n/2}(2m+2) relative to independent 2-strand gluings (W_2=1,
// W_4=2/3, W_6=1/3, ...). Each full pairing glues the faces to a closed surface Sigma'; 2D YM gives per component
// d^{chi-F} nu^{k}, d=2, nu=-1 (Frobenius-Schur indicator of spin 1/2), k = 2-chi crosscaps if non-orientable, else 0.
// Validated against exact 2I (600-cell, spherical 11-design) quadrature on abstract words.
use std::collections::HashMap;
type Face = Vec<(usize, i8)>; // (link id, +1: U, -1: U^{-1})
fn find(p: &mut Vec<usize>, x: usize) -> usize { let mut r = x; while p[r] != r { r = p[r]; } let mut y = x; while p[y] != r { let n = p[y]; p[y] = r; y = n; } r }
fn wn(n: usize) -> f64 { let mut w = 1.0; for m in 1..=n / 2 { w *= 4.0 / (2.0 * m as f64 + 2.0); } w }
// value of one full gluing: pairs of (face, side)
fn surface_value(faces: &[Face], pairs: &[((usize, usize), (usize, usize))]) -> f64 {
  let nf = faces.len(); let mut off = vec![0usize; nf + 1]; for f in 0..nf { off[f + 1] = off[f] + faces[f].len(); }
  let mut pc: Vec<usize> = (0..off[nf]).collect(); // corners
  let mut pf: Vec<usize> = (0..nf).collect(); let mut par = vec![0u8; nf]; // face union-find with parity (orientation)
  let mut bad = vec![false; nf];
  let corner = |f: usize, i: usize, faces: &[Face], off: &Vec<usize>| -> (usize, usize) { // (tail corner, head corner) of side i
    let m = faces[f].len(); let a = off[f] + i; let b = off[f] + (i + 1) % m; if faces[f][i].1 > 0 { (a, b) } else { (b, a) } };
  fn findp(p: &mut Vec<usize>, par: &mut Vec<u8>, x: usize) -> (usize, u8) { if p[x] == x { return (x, 0) } let (r, q) = findp(p, par, p[x]); par[x] ^= q; p[x] = r; (r, par[x]) }
  for &((f, i), (g, j)) in pairs {
    let (t1, h1) = corner(f, i, faces, &off); let (t2, h2) = corner(g, j, faces, &off);
    let a = find(&mut pc, t1); let b = find(&mut pc, t2); pc[a] = b; let a = find(&mut pc, h1); let b = find(&mut pc, h2); pc[a] = b;
    let need = if faces[f][i].1 == faces[g][j].1 { 1u8 } else { 0u8 };
    let (rf, qf) = findp(&mut pf, &mut par, f); let (rg, qg) = findp(&mut pf, &mut par, g);
    if rf == rg { if qf ^ qg != need { bad[rf] = true; } } else { pf[rf] = rg; par[rf] = qf ^ qg ^ need; if bad[rf] { bad[rg] = true; } } }
  let mut stat: HashMap<usize, (i64, i64, i64, bool)> = HashMap::new(); // root -> (V,E,F,nonorientable)
  for f in 0..nf { let (r, _) = findp(&mut pf, &mut par, f); let e = stat.entry(r).or_insert((0, 0, 0, false)); e.2 += 1; }
  for f in 0..nf { let (r, _) = findp(&mut pf, &mut par, f); if bad[f] { stat.get_mut(&r).unwrap().3 = true; } }
  for &((f, _), _) in pairs { let (r, _) = findp(&mut pf, &mut par, f); stat.get_mut(&r).unwrap().1 += 1; }
  let mut seen = std::collections::HashSet::new();
  for f in 0..nf { for c in off[f]..off[f + 1] { let rc = find(&mut pc, c); if seen.insert(rc) { let (r, _) = findp(&mut pf, &mut par, f); stat.get_mut(&r).unwrap().0 += 1; } } }
  let mut v = 1.0; for (_, &(vv, ee, ff, no)) in &stat { let chi = vv - ee + ff; let mut x = 2f64.powi((chi - ff) as i32); if no && (2 - chi) % 2 != 0 { x = -x; } v *= x; } v }
// A(faces) = sum over pairings at every link of prod W_n * surface value
fn eval(faces: &[Face]) -> f64 {
  let mut slots: HashMap<usize, Vec<(usize, usize)>> = HashMap::new();
  for (f, w) in faces.iter().enumerate() { for (i, &(l, _)) in w.iter().enumerate() { slots.entry(l).or_default().push((f, i)); } }
  let mut links: Vec<Vec<(usize, usize)>> = slots.into_values().collect(); links.sort_by_key(|v| v.len());
  let mut wt = 1.0; for s in &links { if s.len() % 2 == 1 { return 0.0 } wt *= wn(s.len()); }
  let mut total = 0.0; let mut pairs = Vec::new();
  fn rec(k: usize, links: &Vec<Vec<(usize, usize)>>, rest: Vec<(usize, usize)>, pairs: &mut Vec<((usize, usize), (usize, usize))>, faces: &[Face], total: &mut f64) {
    if rest.is_empty() { if k + 1 == links.len() || links.is_empty() { *total += surface_value(faces, pairs); return } return rec(k + 1, links, links[k + 1].clone(), pairs, faces, total) }
    let a = rest[0]; for t in 1..rest.len() { let b = rest[t]; let mut r2 = rest.clone(); r2.remove(t); r2.remove(0); pairs.push((a, b)); rec(k, links, r2, pairs, faces, total); pairs.pop(); } }
  if links.is_empty() { return 1.0 }
  rec(0, &links, links[0].clone(), &mut pairs, faces, &mut total); wt * total }
// ---------- 2I quadrature ----------
type Q = [f64; 4];
fn qm(a: Q, b: Q) -> Q { [a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3], a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2], a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1], a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]] }
fn qc(a: Q) -> Q { [a[0], -a[1], -a[2], -a[3]] }
fn icosians() -> Vec<Q> { let mut v = Vec::new(); let p = (1.0 + 5f64.sqrt()) / 2.0;
  for i in 0..4 { for s in [1.0, -1.0] { let mut q = [0.0; 4]; q[i] = s; v.push(q); } }
  for m in 0..16 { let mut q = [0.5; 4]; for i in 0..4 { if m >> i & 1 == 1 { q[i] = -0.5; } } v.push(q); }
  let base = [0.0, 0.5, p / 2.0, 0.5 / p]; let ev = [[0,1,2,3],[0,2,3,1],[0,3,1,2],[1,0,3,2],[1,2,0,3],[1,3,2,0],[2,0,1,3],[2,1,3,0],[2,3,0,1],[3,0,2,1],[3,1,0,2],[3,2,1,0]];
  for pm in ev { for m in 0..8 { let mut q = [0.0; 4]; for i in 0..4 { q[pm[i]] = base[i]; } let mut b = 0; for i in 0..4 { if q[i] != 0.0 { if m >> b & 1 == 1 { q[i] = -q[i]; } b += 1; } } v.push(q); } } v }
fn quad(faces: &[Face], nl: usize, g: &Vec<Q>) -> f64 { let n = g.len(); let mut idx = vec![0usize; nl]; let mut s = 0.0; let tot = n.pow(nl as u32);
  for _ in 0..tot { let mut pr = 1.0; for f in faces { let mut q = [1.0, 0.0, 0.0, 0.0]; for &(l, sg) in f { let u = g[idx[l]]; q = qm(q, if sg > 0 { u } else { qc(u) }); } pr *= 2.0 * q[0]; } s += pr;
    let mut k = 0; while k < nl { idx[k] += 1; if idx[k] < n { break } idx[k] = 0; k += 1; } } s / tot as f64 }
// ---------- lattice ----------
struct Lat { d: usize, b: usize }
impl Lat { fn site(&self, x: &[usize]) -> usize { let mut s = 0; for i in 0..self.d { s = s * (self.b + 1) + x[i]; } s }
  fn link(&self, x: &[usize], mu: usize) -> usize { self.site(x) * self.d + mu }
  fn plaq(&self, x: &[usize], mu: usize, nu: usize) -> Face { let mut xm = x.to_vec(); xm[mu] += 1; let mut xn = x.to_vec(); xn[nu] += 1;
    vec![(self.link(x, mu), 1), (self.link(&xm, nu), 1), (self.link(&xn, mu), -1), (self.link(x, nu), -1)] }
  fn pid(&self, x: &[usize], mu: usize, nu: usize) -> usize { (self.site(x) * self.d + mu) * self.d + nu }
  fn cubes(&self) -> Vec<Vec<(usize, Vec<usize>, usize, usize)>> { // each cube: 6 plaquettes (pid, base, mu, nu)
    let mut out = Vec::new(); let d = self.d; let n = (self.b + 1).pow(d as u32);
    for s in 0..n { let mut x = vec![0; d]; let mut t = s; for i in (0..d).rev() { x[i] = t % (self.b + 1); t /= self.b + 1; }
      for a in 0..d { for bb in a + 1..d { for c in bb + 1..d { let dirs = [a, bb, c]; if dirs.iter().any(|&m| x[m] + 1 > self.b) { continue }
        let mut ps = Vec::new(); for (i, j, k) in [(a, bb, c), (a, c, bb), (bb, c, a)] { for sh in 0..2 { let mut y = x.clone(); y[k] += sh; ps.push((self.pid(&y, i, j), y, i, j)); } }
        out.push(ps); } } } }
    out } }
fn main() {
  let args: Vec<String> = std::env::args().collect(); let mode = args.get(1).map(|s| s.as_str()).unwrap_or("selftest");
  if mode == "selftest" { let g = icosians(); assert_eq!(g.len(), 120);
    // closure test
    let mut ok = 0; for a in &g { let p = qm(*a, g[37]); if g.iter().any(|b| (0..4).all(|i| (b[i] - p[i]).abs() < 1e-9)) { ok += 1 } } println!("2I closure {ok}/120");
    let tests: Vec<(&str, Vec<Face>, usize)> = vec![
      ("(tr a)^4", vec![vec![(0,1)];4], 1), ("(tr a)^6", vec![vec![(0,1)];6], 1), ("tr(aa) RP2", vec![vec![(0,1),(0,1)]], 1),
      ("torus tr(a b a^-1 b^-1)", vec![vec![(0,1),(1,1),(0,-1),(1,-1)]], 2), ("Klein tr(a b a b^-1)", vec![vec![(0,1),(1,1),(0,1),(1,-1)]], 2),
      ("tr(ab)tr(ab)tr(a)tr(b)", vec![vec![(0,1),(1,1)],vec![(0,1),(1,1)],vec![(0,1)],vec![(1,1)]], 2),
      ("tr(ab)tr(a b^-1)tr(a)tr(b)", vec![vec![(0,1),(1,1)],vec![(0,1),(1,-1)],vec![(0,1)],vec![(1,1)]], 2),
      ("tr(abc)tr(a c b)tr(a)tr(b)tr(c)^...", vec![vec![(0,1),(1,1),(2,1)],vec![(0,1),(2,1),(1,1)],vec![(0,1),(1,-1)],vec![(1,1),(2,-1)],vec![(2,1),(0,1)]], 3),
      ("tr(aab)tr(b)", vec![vec![(0,1),(0,1),(1,1)],vec![(1,1)]], 2),
      ("tr(abab)tr(ab^-1)tr(a^-1 b)", vec![vec![(0,1),(1,1),(0,1),(1,1)],vec![(0,1),(1,-1)],vec![(0,-1),(1,1)]], 2),
      ("6-strand mix", vec![vec![(0,1),(1,1)],vec![(0,1),(1,-1)],vec![(0,-1),(1,1)],vec![(0,1),(2,1)],vec![(0,1),(2,-1)],vec![(0,1),(1,1),(2,1)],vec![(1,1),(2,1)],vec![(2,1),(1,-1)]], 3),
    ];
    for (name, f, nl) in tests { let e = eval(&f); let q = quad(&f, nl, &g); println!("{:40} pairing-surface {:+.10}  2I-exact {:+.10}  diff {:.1e}", name, e, q, (e - q).abs()); }
    return }
  if mode == "search" { // D, B, kmax: Z2-sums of k elementary 3-cubes in an open box; report minimal negative A
    let d: usize = args[2].parse().unwrap(); let b: usize = args[3].parse().unwrap(); let kmax: usize = args[4].parse().unwrap();
    let lat = Lat { d, b }; let cubes = lat.cubes(); let nc = cubes.len(); println!("D={d} box={b}: {nc} elementary 3-cubes");
    let mut cnt = vec![[0u64; 3]; 64]; let mut first_neg: Option<(usize, Vec<usize>, f64)> = None;
    let mut sel: Vec<usize> = Vec::new();
    fn go(k: usize, kmax: usize, start: usize, sel: &mut Vec<usize>, cubes: &Vec<Vec<(usize, Vec<usize>, usize, usize)>>, lat: &Lat, cnt: &mut Vec<[u64; 3]>, fne: &mut Option<(usize, Vec<usize>, f64)>) {
      if k > 0 { let mut m: HashMap<usize, (Vec<usize>, usize, usize)> = HashMap::new();
        for &c in sel.iter() { for (pid, y, i, j) in &cubes[c] { if m.remove(pid).is_none() { m.insert(*pid, (y.clone(), *i, *j)); } } }
        // connectivity via shared links
        let faces: Vec<Face> = m.values().map(|(y, i, j)| lat.plaq(y, *i, *j)).collect();
        if !faces.is_empty() { let nf = faces.len(); let mut p: Vec<usize> = (0..nf).collect(); let mut byl: HashMap<usize, usize> = HashMap::new();
          for (f, w) in faces.iter().enumerate() { for &(l, _) in w { if let Some(&g) = byl.get(&l) { let a = find(&mut p, f); let bb = find(&mut p, g); p[a] = bb; } else { byl.insert(l, f); } } }
          let r0 = find(&mut p, 0); let conn = (0..nf).all(|f| find(&mut p, f) == r0);
          if conn { let a = eval(&faces); let cls = if a > 1e-15 { 0 } else if a < -1e-15 { 2 } else { 1 }; cnt[nf][cls] += 1;
            if cls == 2 && fne.as_ref().map_or(true, |x| nf < x.0) { *fne = Some((nf, sel.clone(), a)); } } } }
      if k == kmax { return } for c in start..cubes.len() { sel.push(c); go(k + 1, kmax, c + 1, sel, cubes, lat, cnt, fne); sel.pop(); } }
    go(0, kmax, 0, &mut sel, &cubes, &lat, &mut cnt, &mut first_neg);
    for f in 0..64 { let c = cnt[f]; if c.iter().sum::<u64>() > 0 { println!("|alpha|={f:3}: positive {:8} zero {:8} negative {:8}", c[0], c[1], c[2]); } }
    match first_neg { Some((nf, s, a)) => { println!("smallest negative: |alpha|={nf}, A={a:+.6e}, cubes:"); for c in s { let (_, y, i, j) = &cubes[c][0]; println!("   cube with first plaquette base {:?} dirs ({},{})", y, i, j); } }, None => println!("no negative A found") }
    return }
}
