// D30.5: isotropic zero-compensation test for D=3 Z2 gauge theory: W(2,2,2) vs W(4,4,4) over F_p (p = 2^61-1).
// W(a,b,L) = (1/2) sum_{hx,hy,hz} sum_{dual Ising} t^{#unsat}. Trace over ALL 2^{ab} slice states, reduced exactly by
// orbits of the (twisted) translation group <U_x, U_y> and global flip F: (T^L)(s,s) and (T^L)(s,Fs) are constant on
// orbits, so sum_s = sum_orbits |orbit| * value (= sum over all momentum sectors). Threads: 4.
// Usage: iso a b L   (prints W coefficients to stdout as "W a b L: c0 c1 ...")
use std::sync::Arc;
const P: u64 = (1u64 << 61) - 1;
#[inline] fn add(a: u64, b: u64) -> u64 { let s = a + b; if s >= P { s - P } else { s } }
fn mul(a: u64, b: u64) -> u64 { let r = (a as u128) * (b as u128); let lo = (r as u64) & P; let hi = (r >> 61) as u64; let s = lo + hi; if s >= P { s - P } else { s } }
fn w(nx: usize, ny: usize, l: usize) -> Vec<u64> {
  let nb = nx * ny; let ns = 1usize << nb; let full = ns - 1; let deg = 3 * nb * l + 1; let mut total = vec![0u64; deg];
  let bit = |x: usize, y: usize| x + nx * y;
  for hx in 0..2usize { for hy in 0..2usize {
    let intra: Arc<Vec<usize>> = Arc::new((0..ns).map(|s| { let mut c = 0; for y in 0..ny { for x in 0..nx { let bi = (s >> bit(x, y)) & 1;
      if (bi ^ ((s >> bit((x + 1) % nx, y)) & 1) ^ (hx & (x == nx - 1) as usize)) == 1 { c += 1 }
      if (bi ^ ((s >> bit(x, (y + 1) % ny)) & 1) ^ (hy & (y == ny - 1) as usize)) == 1 { c += 1 } } } c }).collect());
    // twisted translations
    let ux = |s: usize| { let mut r = 0; for y in 0..ny { for x in 0..nx { let src = if x == 0 { ((s >> bit(nx - 1, y)) & 1) ^ hx } else { (s >> bit(x - 1, y)) & 1 }; r |= src << bit(x, y); } } r };
    let uy = |s: usize| { let mut r = 0; for y in 0..ny { for x in 0..nx { let src = if y == 0 { ((s >> bit(x, ny - 1)) & 1) ^ hy } else { (s >> bit(x, y - 1)) & 1 }; r |= src << bit(x, y); } } r };
    let mut seen = vec![false; ns]; let mut reps: Vec<(usize, u64)> = vec![];
    for s in 0..ns { if seen[s] { continue } let mut st = vec![s]; seen[s] = true; let mut cnt = 0u64;
      while let Some(u) = st.pop() { cnt += 1; for v in [ux(u), uy(u), u ^ full] { if !seen[v] { seen[v] = true; st.push(v); } } } reps.push((s, cnt)); }
    eprintln!("twist ({hx},{hy}): {} orbits", reps.len());
    let reps = Arc::new(reps); let nth = 4; let mut hs = vec![];
    for th in 0..nth { let reps = reps.clone(); let intra = intra.clone();
      hs.push(std::thread::spawn(move || { let mut acc = vec![0u64; deg]; let mut v = vec![0u64; ns * deg];
        for (idx, &(s0, cnt)) in reps.iter().enumerate() { if idx % nth != th { continue }
          for x in v.iter_mut() { *x = 0 } v[s0 * deg] = 1; let mut top = 0usize;
          for _step in 0..l { top = (top + 3 * nb).min(deg - 1);
            for b in 0..nb { let m = 1usize << b; for s in 0..ns { if s & m == 0 { let (i, j) = (s * deg, (s | m) * deg);
                  for k in (1..=top).rev() { let a = v[j + k - 1]; let c = v[i + k - 1]; v[i + k] = add(v[i + k], a); v[j + k] = add(v[j + k], c); } } } }
            for s in 0..ns { let c = intra[s]; if c > 0 { let i = s * deg; for k in (0..=top).rev() { v[i + k] = if k >= c { v[i + k - c] } else { 0 }; } } } }
          let (i, j) = (s0 * deg, (s0 ^ full) * deg); let c = cnt % P;
          for k in 0..deg { acc[k] = add(acc[k], mul(c, add(v[i + k], v[j + k]))); } } acc })); }
    for h in hs { let a = h.join().unwrap(); for k in 0..deg { total[k] = add(total[k], a[k]); } } } }
  let inv2 = (P + 1) / 2; let r: Vec<u64> = total.iter().map(|&c| mul(c, inv2)).collect(); let mut r = r; while r.len() > 1 && *r.last().unwrap() == 0 { r.pop(); } r }
fn main() { let a: Vec<usize> = std::env::args().skip(1).map(|s| s.parse().unwrap()).collect();
  let r = w(a[0], a[1], a[2]); assert_eq!(r[0], 1);
  println!("W {} {} {}: {}", a[0], a[1], a[2], r.iter().map(|c| c.to_string()).collect::<Vec<_>>().join(" ")); }
