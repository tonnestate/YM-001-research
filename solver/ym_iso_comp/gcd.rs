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

fn read(path: &str, key: &str) -> Vec<u64> { let s = std::fs::read_to_string(path).unwrap();
  let l = s.lines().find(|l| l.starts_with(key)).expect("key"); trim(l.split(':').nth(1).unwrap().split_whitespace().map(|x| x.parse().unwrap()).collect()) }
fn ord(w: &[u64], f: &[u64]) -> usize { let mut a = w.to_vec(); let mut m = 0; while pmod(&a, f).iter().all(|&c| c == 0) { a = pdiv(&a, f); m += 1; } m }
// D30.5: isotropic compensation  W(2,2,2)^8 vs W(4,4,4)   (M = 2, D = 3, exponent M^3 = 8)
fn main() { let a: Vec<String> = std::env::args().skip(1).collect();
  let w1 = read(&a[0], &a[1]); let w2 = read(&a[2], &a[3]); assert!(w1[0] == 1 && w2[0] == 1);
  let g = gcd(&w1, &w2); println!("deg W_small={} deg W_large={} deg gcd={}", w1.len()-1, w2.len()-1, g.len()-1);
  println!("squarefree parts: deg gcd(W_s,W_s')={} deg gcd(W_l,W_l')={}", gcd(&w1,&deriv(&w1)).len()-1, gcd(&w2,&deriv(&w2)).len()-1);
  for (name, f) in [("1+t", vec![1u64, 1]), ("1-t", vec![1u64, P - 1]), ("1+t^2", vec![1u64, 0, 1])] { println!("ord_({name}): small {} large {}", ord(&w1,&f), ord(&w2,&f)); }
  if g.len() > 1 { println!("gcd coeffs (first 16): {:?}", &g[..g.len().min(16)]); let og1 = ord(&w1,&g); let og2 = ord(&w2,&g); println!("ord_gcd: small {og1} large {og2}  (compensation needs 8*small = large)"); } }
