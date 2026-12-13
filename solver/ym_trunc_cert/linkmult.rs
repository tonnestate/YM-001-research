// D44: exact Haar link projectors for the truncated 4D SU(2) network. A link lies in 6 plaquettes; the Haar integral
// of prod_p D^{j_p}(U) is the orthogonal projector onto Inv(V_{j_1} x ... x V_{j_6}); its rank m(j) is computed exactly
// by iterated Clebsch-Gordan fusion (integer multiplicity vectors, twice-spin labels). Channel count C(J) = sum_j m(j).
fn fuse(v: &Vec<u128>, j: usize) -> Vec<u128> { // v[t] = multiplicity of twice-spin t; tensor with twice-spin j
  let mut w = vec![0u128; v.len() + j + 1]; for (t, &c) in v.iter().enumerate() { if c == 0 { continue }
    let mut s = if t > j { t - j } else { j - t }; while s <= t + j { w[s] += c; s += 2; } } w }
fn main() {
  for jmax2 in 1..=6usize { // twice-spin cutoff: K = jmax2 + 1 representations
    let mut total: u128 = 0; let mut maxm: u128 = 0; let mut nonzero: u128 = 0; let mut configs: u128 = 0;
    let mut idx = [0usize; 6];
    loop { let mut v = vec![1u128]; for &j in &idx { v = fuse(&v, j); } let m = v[0]; total += m; if m > maxm { maxm = m } if m > 0 { nonzero += 1 } configs += 1;
      let mut p = 0; loop { if p == 6 { break } idx[p] += 1; if idx[p] <= jmax2 { break } idx[p] = 0; p += 1; } if p == 6 { break } }
    // per-link operator space dimension sum_j prod d_j^2 (for comparison: what a dense link tensor would need)
    let mut dense: u128 = 0; let mut idx2 = [0usize; 6];
    loop { let mut pr: u128 = 1; for &j in &idx2 { pr *= ((j + 1) * (j + 1)) as u128; } dense += pr;
      let mut p = 0; loop { if p == 6 { break } idx2[p] += 1; if idx2[p] <= jmax2 { break } idx2[p] = 0; p += 1; } if p == 6 { break } }
    println!("K={:2} (2j<= {}): label configs {:>10}, admissible {:>10}, channels C = {:>12}, max m = {:>6}, dense link dim {:>16}, log2 C = {:.2}",
      jmax2 + 1, jmax2, configs, nonzero, total, maxm, dense, (total as f64).log2()); } }
