// D263 final: invariant tensors / P_inv for SU(2), SU(3), G2; Haar moments v_G.
use std::f64::consts::PI;
fn gram(v: &Vec<Vec<f64>>) -> Vec<Vec<f64>> { let k = v.len(); (0..k).map(|i| (0..k).map(|j| v[i].iter().zip(&v[j]).map(|(a, b)| a * b).sum()).collect()).collect() }
// symmetric eigenvalues by Jacobi
fn eig(mut a: Vec<Vec<f64>>) -> Vec<f64> { let n = a.len(); for _ in 0..200 { for p in 0..n { for q in p + 1..n { if a[p][q].abs() < 1e-14 { continue; }
    let th = 0.5 * (2.0 * a[p][q]).atan2(a[q][q] - a[p][p]); let (c, s) = (th.cos(), th.sin());
    for k in 0..n { let (akp, akq) = (a[k][p], a[k][q]); a[k][p] = c * akp - s * akq; a[k][q] = s * akp + c * akq; }
    for k in 0..n { let (apk, aqk) = (a[p][k], a[q][k]); a[p][k] = c * apk - s * aqk; a[q][k] = s * apk + c * aqk; } } } }
    let mut e: Vec<f64> = (0..n).map(|i| a[i][i]).collect(); e.sort_by(|x, y| y.partial_cmp(x).unwrap()); e }
fn rank(g: &Vec<Vec<f64>>) -> usize { let e = eig(g.clone()); let m = e[0].abs(); e.iter().filter(|x| x.abs() > 1e-9 * m).count() }
fn inv2(g: &Vec<Vec<f64>>) -> [f64; 3] { let d = g[0][0] * g[1][1] - g[0][1] * g[1][0]; [g[1][1] / d, -g[0][1] / d, g[0][0] / d] }
struct R(u64);
impl R { fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; (self.0 >> 11) as f64 / (1u64 << 53) as f64 }
         fn g(&mut self) -> f64 { (-2.0 * self.u().max(1e-300).ln()).sqrt() * (2.0 * PI * self.u()).cos() } }
fn main() {
    // ---- G2 structure constants
    let trip = [(1, 2, 7), (1, 5, 4), (1, 6, 3), (2, 3, 5), (2, 6, 4), (3, 7, 4), (5, 7, 6)];
    let mut t = vec![vec![vec![0.0f64; 7]; 7]; 7];
    for &(a, b, c) in &trip { let (a, b, c) = (a - 1, b - 1, c - 1);
        for &(i, j, k, s) in &[(a, b, c, 1.0), (b, c, a, 1.0), (c, a, b, 1.0), (b, a, c, -1.0), (a, c, b, -1.0), (c, b, a, -1.0)] { t[i][j][k] = s; } }
    let mut pairs = vec![vec![0; 7]; 7]; for &(a, b, c) in &trip { for &(i, j) in &[(a, b), (b, c), (a, c)] { pairs[i - 1][j - 1] += 1; pairs[j - 1][i - 1] += 1; } }
    let fano = (0..7).all(|i| (0..7).all(|j| i == j || pairs[i][j] == 1));
    let mut c6: f64 = 0.0; for e in 0..7 { for f in 0..7 { let s: f64 = (0..7).flat_map(|a| (0..7).map(move |b| (a, b))).map(|(a, b)| t[a][b][e] * t[a][b][f]).sum(); c6 = c6.max((s - if e == f { 6.0 } else { 0.0 }).abs()); } }
    // derivation algebra: X antisymmetric 7x7 (21 params) with X·T = 0 (linear map 21 -> 343)
    let mut basis = vec![]; for i in 0..7 { for j in i + 1..7 { let mut x = vec![vec![0.0; 7]; 7]; x[i][j] = 1.0; x[j][i] = -1.0; basis.push(x); } }
    let act = |x: &Vec<Vec<f64>>| -> Vec<f64> { let mut o = vec![]; for a in 0..7 { for b in 0..7 { for c in 0..7 {
        let mut s = 0.0; for d in 0..7 { s += x[a][d] * t[d][b][c] + x[b][d] * t[a][d][c] + x[c][d] * t[a][b][d]; } o.push(s); } } } o };
    let cols: Vec<Vec<f64>> = basis.iter().map(|x| act(x)).collect(); let gm = gram(&cols); let rk = rank(&gm);
    println!("F1 Fano pairs each once: {}; max|sum T T - 6 delta| = {:.1e}; dim so(7)=21, rank of X->X.T = {} -> dim g2 = {}", fano, c6, rk, 21 - rk);
    // nullspace basis of gm (eigenvectors with ~0 eigenvalue): compute by Gram-Schmidt on kernel via solving — use power: build generators by projecting basis onto kernel
    // kernel projector K = I - G^+ G ; simple approach: iterative orthogonalisation of act-images
    let n = 21; let mut kern: Vec<Vec<f64>> = vec![];
    // solve via SVD-free: Gaussian elimination on gm (21x21) to get nullspace
    let mut m = gm.clone(); let mut piv = vec![usize::MAX; n]; let mut r = 0;
    for c in 0..n { let mut best = r; for i in r..n { if m[i][c].abs() > m[best][c].abs() { best = i; } } if r >= n || m[best][c].abs() < 1e-9 { continue; }
        m.swap(r, best); let p = m[r][c]; for j in 0..n { m[r][j] /= p; } for i in 0..n { if i != r { let f = m[i][c]; if f != 0.0 { for j in 0..n { m[i][j] -= f * m[r][j]; } } } } piv[c] = r; r += 1; }
    for c in 0..n { if piv[c] == usize::MAX { let mut v = vec![0.0; n]; v[c] = 1.0; for c2 in 0..n { if piv[c2] != usize::MAX { v[c2] = -m[piv[c2]][c]; } } kern.push(v); } }
    let gens: Vec<Vec<Vec<f64>>> = kern.iter().map(|k| { let mut x = vec![vec![0.0; 7]; 7]; for (idx, b) in basis.iter().enumerate() { for i in 0..7 { for j in 0..7 { x[i][j] += k[idx] * b[i][j]; } } } x }).collect();
    // ---- candidate invariants in 7^4
    let d = |a: usize, b: usize| if a == b { 1.0 } else { 0.0 };
    let mut cand: Vec<Vec<f64>> = vec![vec![]; 6];
    for a in 0..7 { for b in 0..7 { for c in 0..7 { for e in 0..7 {
        let tt = |p: usize, q: usize, r2: usize, s: usize| -> f64 { (0..7).map(|f| t[p][q][f] * t[r2][s][f]).sum() };
        let vals = [d(a, b) * d(c, e), d(a, c) * d(b, e), d(a, e) * d(b, c), tt(a, b, c, e), tt(a, c, b, e), tt(a, e, b, c)];
        for k in 0..6 { cand[k].push(vals[k]); } } } } }
    let mut maxinv: f64 = 0.0;
    for x in &gens { for v in &cand { // X acting on 4-tensor
        let mut o: f64 = 0.0; for a in 0..7 { for b in 0..7 { for c in 0..7 { for e in 0..7 { let mut s = 0.0;
            for f in 0..7 { s += x[a][f] * v[((f * 7 + b) * 7 + c) * 7 + e] + x[b][f] * v[((a * 7 + f) * 7 + c) * 7 + e] + x[c][f] * v[((a * 7 + b) * 7 + f) * 7 + e] + x[e][f] * v[((a * 7 + b) * 7 + c) * 7 + f]; }
            o = o.max(s.abs()); } } } } maxinv = maxinv.max(o); } }
    let g6 = gram(&cand); let ev = eig(g6.clone());
    println!("F2 G2: {} generators; max |X.v| over 6 candidates = {:.1e}; Gram eigenvalues {:?}; rank {}", gens.len(), maxinv, ev.iter().map(|x| (x * 1000.0).round() / 1000.0).collect::<Vec<_>>(), rank(&g6));
    // independent subset {3 deltas + TT(ab,ce)}: absolute-value vs exact (|W| sums in normalized basis)
    let sub = vec![cand[0].clone(), cand[1].clone(), cand[2].clone(), cand[3].clone()]; let gs = gram(&sub);
    println!("   G2 4x4 Gram (basis δδ x3, T_abf T_cef): {:?}", gs);
    // ---- SU(2) eps pairings (pseudo-real 2^4), SU(3) delta pairings 3x3b x3x3b
    let eps = |a: usize, b: usize| -> f64 { if a == 0 && b == 1 { 1.0 } else if a == 1 && b == 0 { -1.0 } else { 0.0 } };
    let mut s2 = vec![vec![]; 3]; for a in 0..2 { for b in 0..2 { for c in 0..2 { for e in 0..2 { s2[0].push(eps(a, b) * eps(c, e)); s2[1].push(eps(a, c) * eps(b, e)); s2[2].push(eps(a, e) * eps(b, c)); } } } }
    let g2 = gram(&s2); println!("F3 SU(2) eps pairings Gram {:?} rank {}", g2, rank(&g2));
    let gsu2 = vec![vec![1.0, 0.5], vec![0.5, 1.0]]; let w2 = inv2(&gsu2);
    let gsu3 = vec![vec![1.0, 1.0 / 3.0], vec![1.0 / 3.0, 1.0]]; let w3 = inv2(&gsu3);
    println!("   P_inv normalized-pairing coefficients: SU(2) [{:.4},{:.4}], SU(3) [{:.4},{:.4}]", w2[0], w2[1], w3[0], w3[1]);
    for (nm, w, ov) in [("SU(2)", w2, 0.5), ("SU(3)", w3, 1.0 / 3.0)] { // abs-value bound sum|W_ij||<vi|vj>| ... operator norm bound sum|W_ij| vs exact 1
        let absb = 2.0 * w[0].abs() + 2.0 * w[1].abs(); println!("   {} cancellation: sum|W_ij| = {:.4} vs ||P_inv|| = 1 (ratio {:.3}); overlap {:.3}", nm, absb, absb, ov); }
    println!("   Haar-projected weight of a random vector: SU(2) 2/16={:.4}, SU(3) 2/81={:.4}, G2 4/2401={:.5}", 2.0 / 16.0, 2.0 / 81.0, 4.0 / 2401.0);
    // ---- F4 Haar moments
    let mut r = R(42); let nn = 200000;
    let (mut m2, mut l2) = (0.0, 0.0); for _ in 0..nn { let q: Vec<f64> = (0..4).map(|_| r.g()).collect(); let nr = q.iter().map(|x| x * x).sum::<f64>().sqrt(); let tr = 2.0 * q[0] / nr; m2 += tr * tr; l2 += q[0] / nr; }
    println!("F4 SU(2): E[(tr U)^2] = {:.4} (exact 1), E[U_11 real] = {:.4}", m2 / nn as f64, l2 / nn as f64);
    // SU(3) via QR of complex Gaussian (Gram-Schmidt), det phase fixed
    let mut m3 = 0.0; for _ in 0..nn { let mut z: Vec<[f64; 6]> = (0..3).map(|_| [r.g(), r.g(), r.g(), r.g(), r.g(), r.g()]).collect();
        for i in 0..3 { for j in 0..i { let (mut pr, mut pi) = (0.0, 0.0); for k in 0..3 { let (ar, ai, br, bi) = (z[j][2 * k], z[j][2 * k + 1], z[i][2 * k], z[i][2 * k + 1]); pr += ar * br + ai * bi; pi += ar * bi - ai * br; }
            for k in 0..3 { let (ar, ai) = (z[j][2 * k], z[j][2 * k + 1]); z[i][2 * k] -= pr * ar - pi * ai; z[i][2 * k + 1] -= pr * ai + pi * ar; } }
            let nrm = (0..6).map(|k| z[i][k] * z[i][k]).sum::<f64>().sqrt(); for k in 0..6 { z[i][k] /= nrm; } }
        // U(3) Haar; Re tr U for U(3) vs SU(3): E[(Re tr)^2] = 1/2 for both (|tr|^2 mean 1, phase-symmetric)
        let trr = z[0][0] + z[1][2] + z[2][4]; m3 += trr * trr; }
    println!("   SU(3)/U(3) Haar: E[(Re tr U)^2] = {:.4} (exact 1/2; U(3) sample, identical second moment)", m3 / nn as f64);
    println!("   G2: E[(tr U)^2] = 1 exactly (7 real irreducible: number of invariants in 7x7 = 1)");
}
