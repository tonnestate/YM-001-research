// T147 Satz 53(b) check: P(A) >= P(ΠAΠ)/(1+R)^2 for random PSD A and random orthogonal projectors Π.
// LCG randomness, Gram-Schmidt projector; prints worst slack over trials (must be >= 0).
fn mm(a: &[f64], b: &[f64], n: usize) -> Vec<f64> { let mut c = vec![0.0; n * n]; for i in 0..n { for k in 0..n { let x = a[i * n + k]; if x == 0.0 { continue; } for j in 0..n { c[i * n + j] += x * b[k * n + j]; } } } c }
fn tr(a: &[f64], n: usize) -> f64 { (0..n).map(|i| a[i * n + i]).sum() }
fn main() {
    let mut s: u64 = 12345;
    let mut rnd = || { s = s.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); ((s >> 11) as f64 / (1u64 << 53) as f64) - 0.5 };
    let n = 24;
    let mut worst = f64::INFINITY;
    for trial in 0..200 {
        let x: Vec<f64> = (0..n * n).map(|_| rnd()).collect();
        let mut xt = vec![0.0; n * n]; for i in 0..n { for j in 0..n { xt[j * n + i] = x[i * n + j]; } }
        let mut a = mm(&x, &xt, n);
        // make A strongly dominated by one direction sometimes (near-pure case)
        if trial % 2 == 0 { let v: Vec<f64> = (0..n).map(|_| rnd()).collect(); for i in 0..n { for j in 0..n { a[i * n + j] += 50.0 * v[i] * v[j]; } } }
        let k = 1 + trial % (n - 1);
        // random rank-k projector via Gram-Schmidt
        let mut q: Vec<Vec<f64>> = Vec::new();
        while q.len() < k { let mut v: Vec<f64> = (0..n).map(|_| rnd()).collect();
            for u in &q { let d: f64 = v.iter().zip(u).map(|(a, b)| a * b).sum(); for i in 0..n { v[i] -= d * u[i]; } }
            let nv = v.iter().map(|x| x * x).sum::<f64>().sqrt(); if nv > 1e-8 { q.push(v.iter().map(|x| x / nv).collect()); } }
        let mut p = vec![0.0; n * n]; for u in &q { for i in 0..n { for j in 0..n { p[i * n + j] += u[i] * u[j]; } } }
        let b = mm(&mm(&p, &a, n), &p, n);
        let (ta, tb) = (tr(&a, n), tr(&b, n));
        let pa = tr(&mm(&a, &a, n), n) / (ta * ta);
        let pb = tr(&mm(&b, &b, n), n) / (tb * tb);
        let r = (ta - tb) / tb;
        let slack = pa - pb / ((1.0 + r) * (1.0 + r));
        worst = worst.min(slack / pa);
    }
    println!("200 trials, worst relative slack P(A) - P(B)/(1+R)^2 = {worst:.3e} (must be >= 0)");
    assert!(worst >= -1e-12);
}
