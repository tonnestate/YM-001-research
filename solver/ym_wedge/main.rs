// D47 control: Z(n)^2 - Z(2n) = 2 ||wedge^2 A||_HS^2 for A = T^{n/2}, T symmetric positive; R in [2rho/(1+rho)^2, 2rho],
// rho = sum_{i>=1} (t_i/t_0)^n; rank-one HS error eta: R <= 2eta^2 - eta^4. Random positive matrices, Jacobi eigenvalues.
fn jacobi(mut a: Vec<Vec<f64>>) -> Vec<f64> { let n = a.len(); for _ in 0..200 { let mut off = 0.0; for i in 0..n { for j in 0..n { if i != j { off += a[i][j] * a[i][j]; } } } if off < 1e-28 { break }
  for p in 0..n { for q in p + 1..n { if a[p][q].abs() < 1e-300 { continue } let th = (a[q][q] - a[p][p]) / (2.0 * a[p][q]); let t = th.signum() / (th.abs() + (th * th + 1.0).sqrt()); let t = if th == 0.0 { 1.0 } else { t };
    let c = 1.0 / (t * t + 1.0).sqrt(); let s = t * c; for k in 0..n { let akp = a[k][p]; let akq = a[k][q]; a[k][p] = c * akp - s * akq; a[k][q] = s * akp + c * akq; }
    for k in 0..n { let apk = a[p][k]; let aqk = a[q][k]; a[p][k] = c * apk - s * aqk; a[q][k] = s * apk + c * aqk; } } } } (0..n).map(|i| a[i][i]).collect() }
fn main() { let mut seed: u64 = 12345; let mut rnd = || { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; (seed >> 11) as f64 / (1u64 << 53) as f64 };
  let mut worst = 0.0f64;
  for trial in 0..20 { let n = 6; let m: Vec<Vec<f64>> = (0..n).map(|_| (0..n).map(|_| rnd()).collect()).collect();
    // T = M M^T + positive kernel (entrywise positive, PSD)
    let t: Vec<Vec<f64>> = (0..n).map(|i| (0..n).map(|j| (0..n).map(|k| m[i][k] * m[j][k]).sum::<f64>()).collect()).collect();
    let mut ev = jacobi(t.clone()); ev.sort_by(|a, b| b.partial_cmp(a).unwrap()); let steps = 2 + trial % 5; // n_time = 2*steps, A = T^steps
    let a2: Vec<f64> = ev.iter().map(|l| l.powi(2 * steps as i32)).collect(); // eigenvalues of A^2
    let zn: f64 = a2.iter().sum(); let z2n: f64 = a2.iter().map(|x| x * x).sum();
    // wedge^2 HS norm directly from the matrix A (minors), A = T^steps
    let mut a = t.clone(); for _ in 1..steps { a = (0..n).map(|i| (0..n).map(|j| (0..n).map(|k| a[i][k] * t[k][j]).sum()).collect()).collect(); }
    let mut w = 0.0; for x in 0..n { for xp in x + 1..n { for y in 0..n { for yp in y + 1..n { let mnr = a[x][y] * a[xp][yp] - a[x][yp] * a[xp][y]; w += mnr * mnr; } } } }
    let lhs = zn * zn - z2n; let rhs = 2.0 * w; let r = lhs / (zn * zn); let rho: f64 = a2[1..].iter().sum::<f64>() / a2[0];
    let eta2 = a2[1..].iter().sum::<f64>() / zn; let ok = r >= 2.0 * rho / (1.0 + rho).powi(2) - 1e-12 && r <= 2.0 * rho + 1e-12 && r <= 2.0 * eta2 - eta2 * eta2 + 1e-12;
    worst = worst.max(((lhs - rhs) / lhs).abs()); if trial < 5 || !ok { println!("trial {trial}: Z^2-Z2n {lhs:.6e} 2||w2A||^2 {rhs:.6e} R {r:.3e} rho {rho:.3e} bounds ok {ok}"); } }
  println!("max relative deviation of identity over 20 trials: {worst:.1e}");
  let thr = 1.0 - (-1.0f64 / 7680.0).exp(); let eta = (1.0 - (1.0 - thr).sqrt()).sqrt(); println!("R threshold 1-e^(-1/7680) = {thr:.6e}; rank-one eta = {:.4}%  (rho threshold {:.4e})", 100.0 * eta, thr / 2.0);
  // Maxwell control with multiplicity: 12 single-photon states with |k| = 2 pi / L (lattice energy 2 sin(pi/L) <= 2 pi / L)
  let x = 12.0 * (-2.0 * std::f64::consts::PI).exp(); println!("Maxwell: rho >= 12 e^(-2pi) = {x:.4e}, R >= 2rho/(1+rho)^2 = {:.4e} (owner single-mode bound 1.864e-3)", 2.0 * x / (1.0 + x).powi(2));
  for &(lab, c) in &[("ln(1/rho_thr)", 0.0), ("+ln 3 (3 single-flux sectors)", 3f64.ln()), ("+ln 12", 12f64.ln())] { println!("required n0*E_min >= {:.3} {lab}", (2.0 / thr).ln() + c); } }
