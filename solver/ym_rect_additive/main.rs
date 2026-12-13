// YM-RECON-001 D13 control: additive rectangular merging on the 4D periodic free lattice scalar.
// log Z(b) = -1/2 sum_k log(m^2 + sum_i 4 sin^2(pi k_i/b_i))  (per-site constants cancel in defects)
// Binary path m_{k+1} in {2m_k, 2m_k+1}; level-k boxes have sides in {m_k, m_k+1}.
// E_{k+1} = max over 16 shapes of [sum_{16 pieces} log Z(piece) - log Z(box)]; check E_{k+1} <= B_2(E_k).
use std::collections::HashMap;
fn eig(n: usize) -> Vec<f64> { (0..n).map(|k| { let s = (std::f64::consts::PI * k as f64 / n as f64).sin(); 4.0 * s * s }).collect() }
fn logz(mut b: [usize; 4], m2: f64, cache: &mut HashMap<[usize; 4], f64>) -> f64 {
    b.sort(); if let Some(v) = cache.get(&b) { return *v }
    let e: Vec<Vec<f64>> = b.iter().map(|&n| eig(n)).collect();
    let e0 = e[0].clone(); let (e1, e2, e3) = (e[1].clone(), e[2].clone(), e[3].clone());
    let hs: Vec<_> = (0..b[0]).map(|i| { let (e1, e2, e3) = (e1.clone(), e2.clone(), e3.clone()); let a = e0[i] + m2;
        std::thread::spawn(move || { let mut s = 0.0; for x in &e1 { for y in &e2 { for z in &e3 { s += (a + x + y + z).ln() } } } s }) }).collect();
    let v = -0.5 * hs.into_iter().map(|h| h.join().unwrap()).sum::<f64>();
    cache.insert(b, v); v
}
fn q2(x: f64) -> f64 { 2.0 * x.exp_m1().powi(2) }
fn b2(d: f64) -> f64 { let mut a: Vec<f64> = vec![]; for k in 1..=4 { let mut x = 2f64.powi(k - 1) * d;
    for (i, ai) in a.iter().enumerate() { x += 2f64.powi(k - 2 - i as i32) * ai } a.push(q2(x)) }
    (1..=4).map(|k| 2f64.powi(4 - k) * a[k as usize - 1]).sum() }
fn split(y: usize, m: usize) -> (usize, usize) { match y - 2 * m { 0 => (m, m), 1 => (m, m + 1), _ => (m + 1, m + 1) } }
// Stable defect: q_i(c;y,y') = -sum_{k perp i}[ln(1-e^{-y th})+ln(1-e^{-y' th})-ln(1-e^{-(y+y')th})], cosh th = 1 + A/2
// (closed form prod_k (2cosh th - 2cos(2pi k/n)) = 2cosh(n th) - 2; the bulk n*th cancels exactly).
fn l1m(x: f64) -> f64 { (-(-x).exp()).ln_1p() }
fn qdir(cs: [usize; 3], y: usize, yp: usize, m2: f64) -> f64 {
    let e: Vec<Vec<f64>> = cs.iter().map(|&n| eig(n)).collect();
    let mut tot = 0.0;
    for a in &e[0] { for b in &e[1] { let mut c0 = 0.0; for c in &e[2] {
        let aa = m2 + a + b + c; let th = (1.0 + aa / 2.0).acosh();
        c0 += -(l1m(y as f64 * th) + l1m(yp as f64 * th) - l1m((y + yp) as f64 * th)); } tot += c0; } }
    tot
}
fn delta(side: [usize; 4], parts: &[(usize, usize)], m2: f64) -> f64 {
    // telescoping with order 0,1,2,3; merged dims use full side, unmerged iterate over both pieces
    let mut tot = 0.0;
    for i in 0..4 {
        let others: Vec<usize> = (0..4).filter(|&d| d != i).collect();
        let n_unmerged: Vec<usize> = others.iter().cloned().filter(|&d| d > i).collect();
        for c in 0..(1u32 << n_unmerged.len()) {
            let cs: [usize; 3] = std::array::from_fn(|t| { let d = others[t];
                if d < i { side[d] } else { let bit = n_unmerged.iter().position(|&x| x == d).unwrap(); if (c >> bit) & 1 == 0 { parts[d].0 } else { parts[d].1 } } });
            tot += qdir(cs, parts[i].0, parts[i].1, m2);
        }
    }
    tot
}
fn main() {
    let args: Vec<String> = std::env::args().collect();
    let m2: f64 = args[1].parse::<f64>().unwrap().powi(2);
    let path: Vec<usize> = args[2..].iter().map(|s| s.parse().unwrap()).collect();
    let mut prev: Option<f64> = None;
    for w in path.windows(2) {
        let (m, mn) = (w[0], w[1]); assert!(mn == 2 * m || mn == 2 * m + 1);
        let mut emax: f64 = 0.0; let mut naive_chk = String::new();
        for shape in 0..16u32 {
            let side: [usize; 4] = std::array::from_fn(|i| mn + ((shape >> i) & 1) as usize);
            let parts: Vec<(usize, usize)> = side.iter().map(|&y| split(y, m)).collect();
            emax = emax.max(delta(side, &parts, m2));
            if shape == 0 && mn <= 18 { // cross-check against naive log Z at small sizes
                let mut cache = HashMap::new(); let mut s = 0.0;
                for c in 0..16u32 { let pb: [usize; 4] = std::array::from_fn(|i| if (c >> i) & 1 == 0 { parts[i].0 } else { parts[i].1 }); s += logz(pb, m2, &mut cache) }
                naive_chk = format!(" [naive shape0 {:.6e} vs stable {:.6e}]", s - logz(side, m2, &mut cache), delta(side, &parts, m2));
            }
        }
        let chk = match prev { Some(p) => format!("B2(E_prev)={:.4e}  ok={}", b2(p), emax <= b2(p)), None => "start".into() };
        println!("m={} level {m}->{mn}: E={emax:.6e}  {chk}{naive_chk}", m2.sqrt());
        prev = Some(emax);
    }
}
