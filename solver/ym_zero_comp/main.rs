// D30.4a: exact zero-compensation test across scales for D=3 Z2 gauge theory.
// W(a,b,L) = sum_{closed Z2 2-chains} t^{|S|} as a FULL polynomial over F_p (p = 2^61-1), via dual Ising transfer
// along z with all 8 twist sectors. Then gcd over F_p of W(a,b,n) and W(a,b,2n), squarefreeness, and multiplicities.
// Usage: zc a b n
const P: u64 = (1u64 << 61) - 1;
fn add(a: u64, b: u64) -> u64 { let s = a + b; if s >= P { s - P } else { s } }
fn mul(a: u64, b: u64) -> u64 { let r = (a as u128) * (b as u128); let lo = (r as u64) & P; let hi = (r >> 61) as u64; let s = lo + hi; if s >= P { s - P } else { s } }
fn pw(mut a: u64, mut e: u64) -> u64 { let mut r = 1; while e > 0 { if e & 1 == 1 { r = mul(r, a) } a = mul(a, a); e >>= 1; } r }
fn inv(a: u64) -> u64 { pw(a, P - 2) }
fn trim(mut v: Vec<u64>) -> Vec<u64> { while v.len() > 1 && *v.last().unwrap() == 0 { v.pop(); } v }
fn pmod(a: &[u64], b: &[u64]) -> Vec<u64> { let mut r = a.to_vec(); let db = b.len() - 1; let il = inv(b[db]);
  while r.len() > db && !(r.len() == 1 && r[0] == 0) { let dr = r.len() - 1; if dr < db { break } let c = mul(r[dr], il);
    for i in 0..=db { r[dr - db + i] = add(r[dr - db + i], P - mul(c, b[i])); } r = trim(r); if r.len() - 1 < db || (r.len()==1 && r[0]==0) { break } } r }
fn gcd(a: &[u64], b: &[u64]) -> Vec<u64> { let (mut x, mut y) = (trim(a.to_vec()), trim(b.to_vec()));
  while !(y.len() == 1 && y[0] == 0) { let r = pmod(&x, &y); x = y; y = r; } let il = inv(*x.last().unwrap()); x.iter().map(|&c| mul(c, il)).collect() }
fn deriv(a: &[u64]) -> Vec<u64> { if a.len() < 2 { return vec![0] } trim((1..a.len()).map(|i| mul(a[i], i as u64 % P)).collect()) }
fn pdiv(a: &[u64], b: &[u64]) -> Vec<u64> { // exact division a / b
  let mut r = a.to_vec(); let db = b.len() - 1; let da = a.len() - 1; let il = inv(b[db]); let mut q = vec![0u64; da - db + 1];
  for k in (0..=da - db).rev() { let c = mul(r[k + db], il); q[k] = c; for i in 0..=db { r[k + i] = add(r[k + i], P - mul(c, b[i])); } }
  assert!(r.iter().all(|&c| c == 0), "not divisible"); trim(q) }
fn w_pair(nx: usize, ny: usize, n: usize) -> (Vec<u64>, Vec<u64>) { let nb = nx * ny; let ns = 1usize << nb; let full = ns - 1;
  let deg = 3 * nb * 2 * n + 1; let mut wn = vec![0u64; deg]; let mut w2 = vec![0u64; deg];
  for hx in 0..2 { for hy in 0..2 {
    let intra: Vec<usize> = (0..ns).map(|s| { let mut c = 0; for y in 0..ny { for x in 0..nx { let i = x + nx * y; let bi = (s >> i) & 1;
      let j = (x + 1) % nx + nx * y; if (bi ^ ((s >> j) & 1) ^ (hx & (x == nx - 1) as usize)) == 1 { c += 1 }
      let j = x + nx * ((y + 1) % ny); if (bi ^ ((s >> j) & 1) ^ (hy & (y == ny - 1) as usize)) == 1 { c += 1 } } } c }).collect();
    for s0 in 0..ns { if s0 & 1 == 1 { continue }
      let mut v = vec![vec![0u64; deg]; ns]; v[s0][0] = 1; let mut top = 0;
      for step in 1..=2 * n { top += nb + 2 * nb; for b in 0..nb { let m = 1usize << b; for s in 0..ns { if s & m == 0 { let (p, q) = (v[s].clone(), v[s | m].clone());
            for k in (1..=top.min(deg - 1)).rev() { v[s][k] = add(v[s][k], q[k - 1]); v[s | m][k] = add(v[s | m][k], p[k - 1]); } } } }
        for s in 0..ns { let c = intra[s]; if c > 0 { let p = &mut v[s]; for k in (0..=top.min(deg - 1)).rev() { p[k] = if k >= c { p[k - c] } else { 0 }; } } }
        if step == n || step == 2 * n { let tgt = if step == n { &mut wn } else { &mut w2 };
          for k in 0..deg { tgt[k] = add(tgt[k], add(v[s0][k], v[s0 ^ full][k])); } } } } } }
  (trim(wn), trim(w2)) } // flip symmetry factor 2 and the 1/2 in W cancel
fn main() { let a: Vec<usize> = std::env::args().skip(1).map(|s| s.parse().unwrap()).collect(); let (nx, ny, n) = (a[0], a[1], a[2]);
  let (wn, w2) = w_pair(nx, ny, n); assert!(wn[0] == 1 && w2[0] == 1);
  let g = gcd(&wn, &w2); let sq_n = gcd(&wn, &deriv(&wn)); let sq_2 = gcd(&w2, &deriv(&w2));
  println!("slice {nx}x{ny} n={n}: deg W_n={} deg W_2n={} | deg gcd(W_n,W_2n)={} | deg gcd(W_n,W_n')={} deg gcd(W_2n,W_2n')={}",
    wn.len() - 1, w2.len() - 1, g.len() - 1, sq_n.len() - 1, sq_2.len() - 1);
  if g.len() > 1 { // multiplicity of the common factor in W_n and W_2n
    let (mut a1, mut m1) = (wn.clone(), 0); while gcd(&a1, &g).len() > 1 { a1 = pdiv(&a1, &gcd(&a1, &g)); m1 += 1; if m1 > 64 { break } }
    let (mut a2, mut m2) = (w2.clone(), 0); while gcd(&a2, &g).len() > 1 { a2 = pdiv(&a2, &gcd(&a2, &g)); m2 += 1; if m2 > 64 { break } }
    println!("  common factor g (deg {}): coeffs {:?}", g.len() - 1, &g[..g.len().min(12)]); println!("  peel counts: W_n {m1}, W_2n {m2}"); }
  // exact multiplicities of the cyclotomic-type factors (1+t), (1-t), (1+t^2) in W_n and W_2n
  for (name, f) in [("1+t", vec![1u64, 1]), ("1-t", vec![1u64, P - 1]), ("1+t^2", vec![1u64, 0, 1])] {
    let mult = |w: &Vec<u64>| { let mut a = w.clone(); let mut m = 0; while pmod(&a, &f).iter().all(|&c| c == 0) { a = pdiv(&a, &f); m += 1; } m };
    println!("  ord_({name}) : W_n {}  W_2n {}", mult(&wn), mult(&w2)); }
  let rest_n = { let mut a = wn.clone(); for f in [vec![1u64,1], vec![1u64,P-1], vec![1u64,0,1]] { while pmod(&a,&f).iter().all(|&c| c==0) { a = pdiv(&a,&f); } } a };
  let rest_2 = { let mut a = w2.clone(); for f in [vec![1u64,1], vec![1u64,P-1], vec![1u64,0,1]] { while pmod(&a,&f).iter().all(|&c| c==0) { a = pdiv(&a,&f); } } a };
  println!("  after removing (1+-t),(1+t^2): deg gcd(rest_n,rest_2n)={} deg gcd(rest_n,rest_n')={} deg gcd(rest_2n,rest_2n')={}",
    gcd(&rest_n,&rest_2).len()-1, gcd(&rest_n,&deriv(&rest_n)).len()-1, gcd(&rest_2,&deriv(&rest_2)).len()-1);
  if sq_n.len() > 1 { println!("  repeated factor of W_n (deg {}): {:?}", sq_n.len() - 1, &sq_n[..sq_n.len().min(12)]); } }
