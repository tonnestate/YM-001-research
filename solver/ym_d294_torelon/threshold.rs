// D294 analysis — Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
// (1) one-parameter fit aE(L) = s L - pi/(3L), s = sigma a^2, weighted LS; chi2/dof.
// (2) D141 purity model (units sqrt(sigma)=1) with threshold 1/160 (Lean R3entry), flux energies either
//     additive (D141: sum over wound directions) or diagonal (string length sqrt(k) * l, conservative).
// usage: threshold L1 E1 dE1 L2 E2 dE2 ...   (all from one beta)
use std::env;
fn eng(len: f64) -> f64 { (len*len - std::f64::consts::PI/3.0).max(0.0).sqrt() }
fn purity(l: [f64; 3], t: f64, m0: f64, m2: f64, diag: bool) -> f64 {
    let pi = std::f64::consts::PI; let mut lev: Vec<(f64, f64)> = vec![(0.0, 1.0)];
    for e in 1..8u32 { let mut en = 0.0; let mut s2 = 0.0;
        for d in 0..3 { if e >> d & 1 == 1 { en += eng(l[d]); s2 += l[d]*l[d]; } }
        if diag { en = eng(s2.sqrt()); } lev.push((en, 1.0)); }
    lev.push((m0, 1.0)); lev.push((m2, 5.0));
    for d in 0..3 { let p = 2.0*pi/l[d]; lev.push(((m0*m0 + p*p).sqrt(), 2.0)); }
    let z = |s: f64| lev.iter().map(|(e, g)| g * (-s*e).exp()).sum::<f64>();
    z(2.0*t) / (z(t)*z(t))
}
fn d4(x: f64, m0: f64, m2: f64, diag: bool) -> f64 {
    let sh = [[x, x, x], [2.0*x, x, x], [2.0*x, 2.0*x, x], [2.0*x, 2.0*x, 2.0*x]]; let w = [8.0, 4.0, 2.0, 1.0];
    (0..4).map(|k| -w[k] * purity(sh[k], x, m0, m2, diag).ln()).sum()
}
fn main() {
    let v: Vec<f64> = env::args().skip(1).map(|s| s.parse().unwrap()).collect();
    let pts: Vec<(f64, f64, f64)> = v.chunks(3).map(|c| (c[0], c[1], c[2])).collect();
    let pi = std::f64::consts::PI;
    if !pts.is_empty() {
        let (mut num, mut den) = (0.0, 0.0);
        for &(l, e, de) in &pts { let y = e + pi/(3.0*l); num += l*y/(de*de); den += l*l/(de*de); }
        let s = num/den; let ds = (1.0/den).sqrt();
        let chi: f64 = pts.iter().map(|&(l, e, de)| ((e - (s*l - pi/(3.0*l)))/de).powi(2)).sum();
        println!("sigma a^2 = {s:.5}({ds:.5}), a sqrt(sigma) = {:.4}, chi2/dof = {:.2}", s.sqrt(), chi / (pts.len() as f64 - 1.0).max(1.0));
        for &(l, e, de) in &pts { println!("  L={l}: aE={e:.4}({de:.4})  fit={:.4}  l*sqrt(s)={:.3}", s*l - pi/(3.0*l), l*s.sqrt()); }
    }
    let thr = 1.0/160.0; assert!((d4(50.0, 3.7, 5.5, false)).abs() < 1e-12); // control: huge box is pure
    for diag in [false, true] { for (m0, m2) in [(3.5, 5.2), (3.7, 5.5), (4.0, 6.0)] {
        let mut x = 1.2; while d4(x, m0, m2, diag) > thr { x += 0.001; }
        println!("model diag={diag} M0={m0}: x* = l*sqrt(sigma) at D4=1/160: {x:.3}"); } }
}
