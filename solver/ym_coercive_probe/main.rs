// Falsification probe (NOT a certificate): min over Y (|Y_e|<=2pi, axial gauge, 17 free links) of
// r(Y) = 2 s(Y) / |Y|^2,  s(Y) = 4 sum_p (1 - Re U_p),  U_e = exp(Y_e . (i,j,k)/2).  Claimed bound: r >= 2/(51 pi^2) = 0.003973.
fn qm(a: [f64; 4], b: [f64; 4]) -> [f64; 4] { [a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3], a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2], a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1], a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]] }
fn qe(y: &[f64]) -> [f64; 4] { let n = (y[0]*y[0]+y[1]*y[1]+y[2]*y[2]).sqrt(); let h = n / 2.0; if n < 1e-300 { return [1.0, 0.0, 0.0, 0.0]; } let s = h.sin() / n; [h.cos(), y[0]*s, y[1]*s, y[2]*s] }
fn main() {
    let mut edges = vec![]; for v in 0..16u32 { for mu in 0..4 { if v >> mu & 1 == 0 { edges.push((v, mu)); } } }
    let eid = |v: u32, mu: u32| edges.iter().position(|&e| e == (v, mu)).unwrap();
    let free: Vec<usize> = (0..32).filter(|&e| { let (v, mu) = edges[e]; v & ((1 << mu) - 1) != 0 }).collect();
    let mut plaq = vec![]; for v in 0..16u32 { for mu in 0..4u32 { for nu in mu + 1..4 { if v >> mu & 1 == 0 && v >> nu & 1 == 0 {
        plaq.push([(eid(v, mu), 1.0), (eid(v | 1 << mu, nu), 1.0), (eid(v | 1 << nu, mu), -1.0), (eid(v, nu), -1.0)]); } } } }
    let ratio = |y: &Vec<f64>| -> f64 { let mut s = 0.0; for p in &plaq { let mut u = [1.0, 0.0, 0.0, 0.0];
        for &(e, sg) in p { if let Some(k) = free.iter().position(|&f| f == e) { let v: Vec<f64> = y[3*k..3*k+3].iter().map(|x| x * sg).collect(); u = qm(u, qe(&v)); } }
        s += 4.0 * (1.0 - u[0]); } 2.0 * s / y.iter().map(|x| x * x).sum::<f64>() };
    let mut seed = 88172645463325252u64; let mut rnd = || { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; (seed >> 11) as f64 / (1u64 << 53) as f64 };
    let clamp = |y: &mut Vec<f64>| { for k in 0..17 { let n = (y[3*k]*y[3*k]+y[3*k+1]*y[3*k+1]+y[3*k+2]*y[3*k+2]).sqrt(); if n > 2.0 * std::f64::consts::PI { for a in 0..3 { y[3*k+a] *= 2.0 * std::f64::consts::PI / n; } } } };
    let mut best = f64::INFINITY; let mut bestscale = 0.0;
    for trial in 0..4000 { let sc = [0.01, 0.5, 2.0, 4.0, 6.28][trial % 5];
        let mut y: Vec<f64> = (0..51).map(|_| (2.0 * rnd() - 1.0) * sc).collect(); clamp(&mut y);
        let mut r = ratio(&y); let mut step = 0.3 * sc.max(0.05);
        for _ in 0..3000 { let mut z = y.clone(); let i = (rnd() * 51.0) as usize % 51; z[i] += (2.0 * rnd() - 1.0) * step; clamp(&mut z); let rz = ratio(&z); if rz < r { y = z; r = rz; } else { step *= 0.999; } }
        if r < best { best = r; bestscale = y.iter().map(|x| x * x).sum::<f64>().sqrt(); } }
    println!("probe: min r found = {:.6} at |Y| = {:.3}; claimed constant 2/(51 pi^2) = {:.6}; Hessian floor lambda_min(Delta) = 0.2589", best, bestscale, 2.0 / (51.0 * std::f64::consts::PI.powi(2)));
}
