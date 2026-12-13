// D215: (i) log det A - log det diag(A_GG, A_LL) = log det(I - A_LL^{-1} A_LG A_GG^{-1} A_GL)  (Eintraege von E nur mit Index in G)
// (ii) mit diag(A_GG, I_L): E_L = A - diag(A_GG,I) hat Eintraege in L x L (A_LL - I), Anteil ausserhalb G gemessen.
fn logdet(a: &Vec<Vec<f64>>) -> f64 { let n = a.len(); let mut l = vec![vec![0.0; n]; n]; let mut ld = 0.0; for i in 0..n { for j in 0..=i { let mut s = a[i][j]; for k in 0..j { s -= l[i][k]*l[j][k]; } if i == j { l[i][i] = s.sqrt(); ld += 2.0*l[i][i].ln(); } else { l[i][j] = s / l[j][j]; } } } ld }
fn inv(a: &Vec<Vec<f64>>) -> Vec<Vec<f64>> { let n = a.len(); let mut m: Vec<Vec<f64>> = (0..n).map(|i| { let mut r = a[i].clone(); r.extend((0..n).map(|j| if i == j {1.0} else {0.0})); r }).collect();
    for c in 0..n { let p = (c..n).max_by(|&x, &y| m[x][c].abs().partial_cmp(&m[y][c].abs()).unwrap()).unwrap(); m.swap(p, c); let pv = m[c][c]; for k in 0..2*n { m[c][k] /= pv; } for r in 0..n { if r != c { let f = m[r][c]; for k in 0..2*n { m[r][k] -= f*m[c][k]; } } } } m.iter().map(|r| r[n..].to_vec()).collect() }
fn mm(a: &Vec<Vec<f64>>, b: &Vec<Vec<f64>>) -> Vec<Vec<f64>> { let (n, k, p) = (a.len(), b.len(), b[0].len()); (0..n).map(|i| (0..p).map(|j| (0..k).map(|t| a[i][t]*b[t][j]).sum()).collect()).collect() }
fn main() {
    let mut seed: u64 = 9; let mut rnd = || { seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); (seed >> 11) as f64 / (1u64 << 53) as f64 * 2.0 - 1.0 };
    let (mut maxerr, mut maxout) = (0.0f64, 0.0f64);
    for _ in 0..300 { let (ng, nl) = (3usize, 12usize); let n = ng + nl;
        let mut a = vec![vec![0.0; n]; n]; for i in 0..n { for j in 0..i { if i - j <= 2 { let x = 0.3*rnd(); a[i][j] = x; a[j][i] = x; } } } for i in 0..n { let o: f64 = (0..n).filter(|&j| j != i).map(|j| a[i][j].abs()).sum(); a[i][i] = o + 0.5 + rnd().abs(); }
        let sub = |r0: usize, r1: usize, c0: usize, c1: usize| -> Vec<Vec<f64>> { (r0..r1).map(|i| (c0..c1).map(|j| a[i][j]).collect()).collect() };
        let (agg, agl, alg, all) = (sub(0,ng,0,ng), sub(0,ng,ng,n), sub(ng,n,0,ng), sub(ng,n,ng,n));
        let m = mm(&mm(&inv(&all), &alg), &mm(&inv(&agg), &agl));
        let im: Vec<Vec<f64>> = (0..nl).map(|i| (0..nl).map(|j| (if i==j {1.0} else {0.0}) - m[i][j]).collect()).collect();
        // log det einer nichtsymmetrischen Matrix via LU
        let mut u = im.clone(); let mut ld = 0.0; for c in 0..nl { let p = (c..nl).max_by(|&x, &y| u[x][c].abs().partial_cmp(&u[y][c].abs()).unwrap()).unwrap(); u.swap(p, c); ld += u[c][c].abs().ln(); for r in (c+1)..nl { let f = u[r][c]/u[c][c]; for k in c..nl { u[r][k] -= f*u[c][k]; } } }
        maxerr = maxerr.max((logdet(&a) - logdet(&agg) - logdet(&all) - ld).abs());
        let out: f64 = (ng..n).map(|i| (ng..n).map(|j| (a[i][j] - if i==j {1.0} else {0.0}).abs()).sum::<f64>()).sum(); maxout = maxout.max(out); }
    println!("(i) Entkopplung diag(A_GG,A_LL): max Fehler {maxerr:.2e}");
    println!("(ii) diag(A_GG,I_L): Summe |E_L| auf L x L (ausserhalb G) bis {maxout:.2} > 0 -> Owner-Aussage 'jeder Eintrag hat Index in G' gilt dort nicht");
}
