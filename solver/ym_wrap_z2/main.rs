// D29: exact low-order series of the finite-volume defect for D=3 Z2 lattice gauge theory.
// W(a,b,L) = sum over closed Z2 2-chains S of t^{|S|} = (1/2) sum_{twists hx,hy,hz} sum_{dual Ising spins} t^{#unsat bonds}.
// Transfer along z with slice a x b; polynomials in t truncated at degree K (exact u128 counts).
// Usage: wrap a b n K   -> prints coefficients of Delta_z = 2 log W(a,b,n) - log W(a,b,2n) (exact rationals).
type P = Vec<u128>;
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
#[derive(Clone, Copy, Debug, PartialEq)] struct Q(i128, i128);
impl Q { fn n(a: i128, b: i128) -> Q { let g = gcd(a, b).max(1); let s = if b < 0 { -1 } else { 1 }; Q(s * a / g, s * b / g) }
  fn add(self, o: Q) -> Q { let g = gcd(self.1, o.1); Q::n(self.0.checked_mul(o.1 / g).unwrap().checked_add(o.0.checked_mul(self.1 / g).unwrap()).unwrap(), (self.1 / g).checked_mul(o.1).unwrap()) }
  fn mul(self, o: Q) -> Q { let g1 = gcd(self.0, o.1).max(1); let g2 = gcd(o.0, self.1).max(1); Q::n((self.0 / g1).checked_mul(o.0 / g2).unwrap(), (self.1 / g2).checked_mul(o.1 / g1).unwrap()) } }
// log of power series z (z0 = 1): k L_k = k z_k - sum_{j=1}^{k-1} j L_j z_{k-j}
fn log_series(z: &[i128]) -> Vec<Q> { let k_max = z.len(); let mut l = vec![Q(0, 1); k_max];
  for k in 1..k_max { let mut acc = Q(k as i128 * z[k], 1); for j in 1..k { acc = acc.add(Q(-(j as i128), 1).mul(l[j]).mul(Q(z[k - j], 1))); } l[k] = acc.mul(Q(1, k as i128)); } l }
fn main() { let a: Vec<usize> = std::env::args().skip(1).map(|s| s.parse().unwrap()).collect();
  let (nx, ny, n, kmax) = (a[0], a[1], a[2], a[3]); let nb = nx * ny; let ns = 1usize << nb; let deg = kmax + 1;
  let mut w_n = vec![0u128; deg]; let mut w_2n = vec![0u128; deg];
  for hx in 0..2 { for hy in 0..2 {
    let intra: Vec<usize> = (0..ns).map(|s| { let mut c = 0; for y in 0..ny { for x in 0..nx { let i = x + nx * y; let bi = (s >> i) & 1;
      let j = (x + 1) % nx + nx * y; let tw = if hx == 1 && x == nx - 1 { 1 } else { 0 }; if (bi ^ ((s >> j) & 1) ^ tw) == 1 { c += 1 }
      let j = x + nx * ((y + 1) % ny); let tw = if hy == 1 && y == ny - 1 { 1 } else { 0 }; if (bi ^ ((s >> j) & 1) ^ tw) == 1 { c += 1 } } } c }).collect();
    let full = ns - 1;
    for s0 in 0..ns { if s0 & 1 == 1 { continue } // global flip symmetry: diag(s0) = diag(!s0), factor 2 below
      let mut v: Vec<P> = vec![vec![0u128; deg]; ns]; v[s0][0] = 1;
      for step in 1..=2 * n { for b in 0..nb { let m = 1usize << b; for s in 0..ns { if s & m == 0 { let (p, q) = (v[s].clone(), v[s | m].clone());
            for k in (1..deg).rev() { v[s][k] += q[k - 1]; v[s | m][k] += p[k - 1]; } } } }
        for s in 0..ns { let c = intra[s]; if c > 0 { let p = &mut v[s]; for k in (0..deg).rev() { p[k] = if k >= c { p[k - c] } else { 0 }; } } }
        if step == n || step == 2 * n { let tgt = if step == n { &mut w_n } else { &mut w_2n };
          for k in 0..deg { tgt[k] += 2 * (v[s0][k] + v[s0 ^ full][k]); } } } } } }
  // W = (1/2) sum_h sum_sigma ; the factor 2 from flip symmetry is included above, so divide by 2 here
  let zn: Vec<i128> = w_n.iter().map(|&c| { assert!(c % 2 == 0); (c / 2) as i128 }).collect(); let z2n: Vec<i128> = w_2n.iter().map(|&c| (c / 2) as i128).collect();
  assert!(zn[0] == 1 && z2n[0] == 1, "normalisation {} {}", zn[0], z2n[0]);
  let (ln, l2n) = (log_series(&zn), log_series(&z2n)); println!("slice {nx}x{ny}, n={n}, K={kmax}");
  for k in 1..deg { let d = Q(2, 1).mul(ln[k]).add(Q(-1, 1).mul(l2n[k])); if d.0 != 0 { println!("t^{k}: Delta_z = {}/{}   (W_n coef {}, logW_n/vol coef {}/{})", d.0, d.1, zn[k], ln[k].0, ln[k].1 * (nb * n) as i128); } } }
