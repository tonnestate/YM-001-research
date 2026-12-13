// YM-T208: Gaussian (linearised Maxwell, = each su(2) colour) block-factorisation constant K_BF for d+1=4 diagonally shifted
// spatial column covers with thin separators, conditioned on 4D box-average coarse links C.
// K_BF = 1/lambda_min(sum_i P_i) on V = ker L (+gauge), P_i = energy-orthogonal projection onto ker L ∩ {v|S_i = 0}.
// Usage: kbf l n1 nc s0 s1 s2 s3 [m] [noc]   dims = (l, n1*l, l, l) [time, x1, x2, x3]; nc = number of covers used (4); s = twist signs.
use std::thread;
const PAIRS: [(usize, usize); 6] = [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)];
fn pidx(a: usize, b: usize) -> (usize, f64) { let (m, n, o) = if a < b { (a, b, 1.0) } else { (b, a, -1.0) }; (PAIRS.iter().position(|&p| p == (m, n)).unwrap(), o) }
struct Lat { d: [usize; 4], s: [f64; 4], ns: usize, nth: usize, up: Vec<(usize, f64)>, dn: Vec<(usize, f64)> }
impl Lat {
    fn co(&self, i: usize) -> [usize; 4] { let mut r = [0; 4]; let mut k = i; for m in 0..4 { r[m] = k % self.d[m]; k /= self.d[m]; } r }
    fn id(&self, x: &[usize; 4]) -> usize { x[0] + self.d[0] * (x[1] + self.d[1] * (x[2] + self.d[2] * x[3])) }
    fn step(&self, i: usize, m: usize, up: bool) -> (usize, f64) { if !self.up.is_empty() { return if up { self.up[4 * i + m] } else { self.dn[4 * i + m] }; } let mut x = self.co(i); let mut sg = 1.0;
        if up { x[m] += 1; if x[m] == self.d[m] { x[m] = 0; sg = self.s[m]; } } else { if x[m] == 0 { x[m] = self.d[m] - 1; sg = self.s[m]; } else { x[m] -= 1; } }
        (self.id(&x), sg) }
    fn par<F: Fn(usize, &mut [f64]) + Sync>(&self, out: &mut [f64], w: usize, f: F) {
        if self.ns < 20000 { for (k, oo) in out.chunks_mut(w).enumerate() { f(k, oo); } return; }
        let ch = (self.ns + self.nth - 1) / self.nth;
        thread::scope(|sc| { for (t, o) in out.chunks_mut(ch * w).enumerate() { let f = &f; sc.spawn(move || { for (k, oo) in o.chunks_mut(w).enumerate() { f(t * ch + k, oo); } }); } });
    }
    fn kmul(&self, v: &[f64]) -> Vec<f64> { // curl^T curl v
        let mut fp = vec![0.0; self.ns * 6];
        self.par(&mut fp, 6, |i, o| { for (p, &(m, n)) in PAIRS.iter().enumerate() { let (im, sm) = self.step(i, m, true); let (inn, sn) = self.step(i, n, true);
            o[p] = v[4 * i + m] + sm * v[4 * im + n] - sn * v[4 * inn + m] - v[4 * i + n]; } });
        let mut out = vec![0.0; self.ns * 4];
        self.par(&mut out, 4, |i, o| { for m in 0..4 { let mut a = 0.0; for n in 0..4 { if n == m { continue; } let (p, or) = pidx(m, n); let (j, sg) = self.step(i, n, false);
            a += or * (fp[6 * i + p] - sg * fp[6 * j + p]); } o[m] = a; } });
        out
    }
}
fn grad(lat: &Lat, f: &[f64]) -> Vec<f64> { let mut o = vec![0.0; lat.ns * 4]; for i in 0..lat.ns { for m in 0..4 { let (j, sg) = lat.step(i, m, true); o[4 * i + m] = sg * f[j] - f[i]; } } o }
fn gradt(lat: &Lat, z: &[f64]) -> Vec<f64> { let mut o = vec![0.0; lat.ns]; for i in 0..lat.ns { let mut a = 0.0; for m in 0..4 { let (j, sg) = lat.step(i, m, false); a += sg * z[4 * j + m] - z[4 * i + m]; } o[i] = a; } o }
fn degauge(lat: &Lat, z: &mut [f64]) { // z <- z - grad phi, grad^T grad phi = grad^T z (Coulomb representative of the same class)
    let b = gradt(lat, z); let bn = dot(&b, &b).sqrt(); let zn = dot(z, z).sqrt(); if bn <= 1e-12 * zn { return; } let mut x = vec![0.0; lat.ns]; let mut r = b.clone(); let mut p = r.clone(); let mut rr = dot(&r, &r); let mut it = 0;
    while it < 5000 { it += 1; let ap = gradt(lat, &grad(lat, &p)); let pap = dot(&p, &ap); if !(pap > 0.0) { break; } let a = rr / pap; axpy(&mut x, a, &p); axpy(&mut r, -a, &ap); let rn = dot(&r, &r); if rn.sqrt() < 1e-12 * bn || rn.sqrt() < 1e-13 * zn { break; } let bt = rn / rr; rr = rn; for (pp, rv) in p.iter_mut().zip(&r) { *pp = rv + bt * *pp; } }
    let g = grad(lat, &x); axpy(z, -1.0, &g); if std::env::var("DG").is_ok() { let b2 = gradt(lat, z); eprintln!("degauge its {} |div| {:.2e} -> {:.2e}", it, bn, dot(&b2, &b2).sqrt()); } }
fn nullfix(lat: &Lat, z: &mut [f64]) { degauge(lat, z); if lat.s.iter().all(|&x| x == 1.0) { for m in 0..4 { let mu = (0..lat.ns).map(|i| z[4 * i + m]).sum::<f64>() / lat.ns as f64; for i in 0..lat.ns { z[4 * i + m] -= mu; } } } }
fn dot(a: &[f64], b: &[f64]) -> f64 { a.iter().zip(b).map(|(x, y)| x * y).sum() }
fn axpy(y: &mut [f64], a: f64, x: &[f64]) { for (u, v) in y.iter_mut().zip(x) { *u += a * v; } }
struct Proj { free: Vec<bool>, q: Vec<Vec<f64>> }
impl Proj {
    fn new(free: Vec<bool>, rows: &[Vec<f64>]) -> Proj { let mut q: Vec<Vec<f64>> = vec![];
        for r in rows { let mut v: Vec<f64> = r.iter().zip(&free).map(|(x, &f)| if f { *x } else { 0.0 }).collect(); let n0 = dot(&v, &v).sqrt();
            for _ in 0..2 { for u in &q { let c = dot(u, &v); axpy(&mut v, -c, u); } } let n = dot(&v, &v).sqrt(); if n > 1e-9 * n0.max(1e-300) && n > 0.0 { for x in v.iter_mut() { *x /= n; } q.push(v); } }
        Proj { free, q } }
    fn ap(&self, v: &mut [f64]) { for (x, &f) in v.iter_mut().zip(&self.free) { if !f { *x = 0.0; } } for _ in 0..2 { for u in &self.q { let c = dot(u, v); axpy(v, -c, u); } } }
}
fn solve(lat: &Lat, pr: &Proj, v: &[f64], kv: &[f64]) -> (Vec<f64>, usize) { // min E(v-w), w in range(pr)
    let _ = v; let mut b = kv.to_vec(); pr.ap(&mut b); let bn = dot(&b, &b).sqrt(); let mut x = vec![0.0; b.len()]; if bn == 0.0 { return (x, 0); }
    let mut r = b.clone(); let mut p = r.clone(); let mut rr = dot(&r, &r); let mut it = 0;
    while it < 20000 { it += 1; let mut ap = lat.kmul(&p); pr.ap(&mut ap); let a = rr / dot(&p, &ap); axpy(&mut x, a, &p); axpy(&mut r, -a, &ap);
        if it % 50 == 0 { pr.ap(&mut r); } let rn = dot(&r, &r); if rn.sqrt() < 1e-11 * bn { break; } let bt = rn / rr; rr = rn; for (pp, rv) in p.iter_mut().zip(&r) { *pp = rv + bt * *pp; } }
    (x, it) }
fn tri_eigs(a: &[f64], b: &[f64]) -> (f64, f64) { // min,max eigenvalue of symmetric tridiagonal via Sturm bisection
    let n = a.len(); let cnt = |x: f64| { let mut c = 0; let mut d = 1.0; for i in 0..n { d = a[i] - x - if i > 0 { b[i - 1] * b[i - 1] / d } else { 0.0 }; if d == 0.0 { d = 1e-300; } if d < 0.0 { c += 1; } } c };
    let lo0 = a.iter().zip(0..).map(|(x, i)| x - (if i > 0 { b[i - 1].abs() } else { 0.0 }) - (if i + 1 < n { b[i].abs() } else { 0.0 })).fold(f64::MAX, f64::min) - 1.0;
    let hi0 = a.iter().zip(0..).map(|(x, i)| x + (if i > 0 { b[i - 1].abs() } else { 0.0 }) + (if i + 1 < n { b[i].abs() } else { 0.0 })).fold(f64::MIN, f64::max) + 1.0;
    let bis = |k: usize| { let (mut lo, mut hi) = (lo0, hi0); for _ in 0..200 { let m = 0.5 * (lo + hi); if cnt(m) > k { hi = m; } else { lo = m; } } 0.5 * (lo + hi) };
    (bis(0), bis(n - 1)) }
fn main() {
    let a: Vec<String> = std::env::args().collect(); let l: usize = a[1].parse().unwrap(); let n1: usize = a[2].parse().unwrap(); let nc: usize = a[3].parse().unwrap();
    let s = [a[4].parse::<f64>().unwrap(), a[5].parse().unwrap(), a[6].parse().unwrap(), a[7].parse().unwrap()];
    let mmax: usize = a.get(8).map(|x| x.parse().unwrap()).unwrap_or(40); let noc = a.get(9).map(|x| x == "noc").unwrap_or(false);
    let mut lat = Lat { d: [l, n1 * l, l, l], s, ns: l * n1 * l * l * l, nth: 8, up: vec![], dn: vec![] }; let nl = lat.ns * 4;
    let mut up = vec![]; let mut dn = vec![]; for i in 0..lat.ns { for m in 0..4 { up.push(lat.step(i, m, true)); dn.push(lat.step(i, m, false)); } } lat.up = up; lat.dn = dn; let lat = lat;
    // coarse rows: L_{c,mu} = sum_{y in box c} sum_{t<l} v_mu(y + t e_mu) (with Bloch signs)
    let mut rows = vec![]; if !noc { for c1 in 0..n1 { for mu in 0..4 { let mut r = vec![0.0; nl];
        for y in 0..lat.ns { let x = lat.co(y); if x[1] / l != c1 { continue; } let (mut j, mut sg) = (y, 1.0); for _ in 0..l { r[4 * j + mu] += sg; let (j2, s2) = lat.step(j, mu, true); j = j2; sg *= s2; } }
        rows.push(r); } } }
    let p0 = Proj::new(vec![true; nl], &rows);
    let mut ps = vec![]; for i in 0..nc { let sh = i * l / 4; let mut free = vec![true; nl];
        for y in 0..lat.ns { let x = lat.co(y); for mu in 0..4 { // separator: link lies inside a hyperplane x_k ≡ sh (mod l), k=1,2,3
            for k in 1..4 { if k != mu && x[k] % l == sh { free[4 * y + mu] = false; } } } }
        if nc == 1 && a.get(10).map(|x| x == "id").unwrap_or(false) { free = vec![true; nl]; }
        let nf = free.iter().filter(|&&f| !f).count(); eprintln!("cover {} shift {} separator links {}", i, sh, nf); ps.push(Proj::new(free, &rows)); }
    if std::env::var("RW").is_ok() { let mut sd: u64 = 777; let mut r2 = || { sd ^= sd << 13; sd ^= sd >> 7; sd ^= sd << 17; (sd >> 11) as f64 / (1u64 << 53) as f64 - 0.5 };
        let f = |v: &[f64]| rows.iter().map(|r| format!("{:.1e}", dot(r, v))).collect::<Vec<_>>().join(",");
        let mut u: Vec<f64> = (0..nl).map(|_| r2()).collect(); p0.ap(&mut u); println!("p0 u: {}", f(&u)); let ku = lat.kmul(&u);
        let mut z = vec![0.0; nl]; for p in &ps { let (w, _) = solve(&lat, p, &u, &ku); println!("w: {}", f(&w)); axpy(&mut z, 1.0, &w); }
        degauge(&lat, &mut z); println!("degauged z: {}", f(&z)); let mut g: Vec<f64> = (0..lat.ns).map(|_| r2()).collect(); let gg = grad(&lat, &mut g); println!("grad: {}", f(&gg)); return; }
    if std::env::var("SA").is_ok() { let mut sd: u64 = 12345; let mut r2 = || { sd ^= sd << 13; sd ^= sd >> 7; sd ^= sd << 17; (sd >> 11) as f64 / (1u64 << 53) as f64 - 0.5 };
        let mut u: Vec<f64> = (0..nl).map(|_| r2()).collect(); p0.ap(&mut u); let mut v: Vec<f64> = (0..nl).map(|_| r2()).collect(); p0.ap(&mut v);
        let ku = lat.kmul(&u); let kv = lat.kmul(&v);
        for p in &ps { let (pu, i1) = solve(&lat, p, &u, &ku); let (pv, _) = solve(&lat, p, &v, &kv); let kpu = lat.kmul(&pu); let (ppu, _) = solve(&lat, p, &pu, &kpu);
            let d: Vec<f64> = ppu.iter().zip(&pu).map(|(a, b)| a - b).collect(); let kd = lat.kmul(&d);
            println!("its {} <u,Pv>={:.10e} <Pu,v>={:.10e} E(PPu-Pu)={:.3e} E(Pu)={:.4e} E(u)={:.4e} |Pu|2={:.3e}", i1, dot(&ku, &pv), dot(&kpu, &v), dot(&d, &kd), dot(&pu, &kpu), dot(&u, &ku), dot(&pu,&pu)); }
        return; }
    if std::env::var("POINC").is_ok() { // P_l = 1/lambda_min(K) on Coulomb representatives of V: (G + R_inv)^perp
        let gs: Vec<Vec<f64>> = rows.iter().map(|r| { let mut c = r.clone(); degauge(&lat, &mut c); r.iter().zip(&c).map(|(a, b)| a - b).collect() }).collect();
        let n = gs.len(); let mut m = vec![vec![0.0; n]; n]; for i in 0..n { for j in 0..n { m[i][j] = dot(&gs[i], &gs[j]); } }
        let mut ev = vec![vec![0.0; n]; n]; for i in 0..n { ev[i][i] = 1.0; }
        for _ in 0..100 { for p in 0..n { for q in p + 1..n { if m[p][q].abs() < 1e-300 { continue; } let th = 0.5 * (m[q][q] - m[p][p]) / m[p][q]; let t = th.signum() / (th.abs() + (th * th + 1.0).sqrt()); let t = if th == 0.0 { 1.0 } else { t };
            let c = 1.0 / (t * t + 1.0).sqrt(); let sn = t * c; for k in 0..n { let (a, b) = (m[k][p], m[k][q]); m[k][p] = c * a - sn * b; m[k][q] = sn * a + c * b; } for k in 0..n { let (a, b) = (m[p][k], m[q][k]); m[p][k] = c * a - sn * b; m[q][k] = sn * a + c * b; }
            for k in 0..n { let (a, b) = (ev[k][p], ev[k][q]); ev[k][p] = c * a - sn * b; ev[k][q] = sn * a + c * b; } } } }
        let mx = (0..n).map(|i| m[i][i].abs()).fold(0.0, f64::max); let mut rin: Vec<Vec<f64>> = vec![];
        for j in 0..n { if m[j][j].abs() <= 1e-9 * mx.max(1e-300) || mx == 0.0 { let mut v = vec![0.0; nl]; for k in 0..n { axpy(&mut v, ev[k][j], &rows[k]); }
            for _ in 0..2 { for u in &rin { let c = dot(u, &v); axpy(&mut v, -c, u); } } let nv = dot(&v, &v).sqrt(); if nv > 1e-9 { rin.push(v.iter().map(|x| x / nv).collect()); } } }
        let pr = |z: &mut Vec<f64>| { nullfix(&lat, z); for _ in 0..2 { for u in &rin { let c = dot(u, z); axpy(z, -c, u); } } };
        let mut sd: u64 = 0x2545F4914F6CDD1D; let mut q: Vec<f64> = (0..nl).map(|_| { sd ^= sd << 13; sd ^= sd >> 7; sd ^= sd << 17; (sd >> 11) as f64 / (1u64 << 53) as f64 - 0.5 }).collect(); pr(&mut q); let nq = dot(&q, &q).sqrt(); for x in q.iter_mut() { *x /= nq; }
        let mut qs = vec![q]; let (mut al, mut be) = (vec![], vec![]);
        for j in 0..mmax { let mut z = lat.kmul(&qs[j]); pr(&mut z); let a2 = dot(&qs[j], &z); al.push(a2); for _ in 0..2 { for k in 0..qs.len() { let c = dot(&qs[k], &z); axpy(&mut z, -c, &qs[k]); } } pr(&mut z);
            let b2 = dot(&z, &z).sqrt(); if (j + 1) % 20 == 0 || j + 1 == mmax || b2 < 1e-10 { let (lmin, lmax) = tri_eigs(&al, &be); println!("POINC l={} n1={} s={:?} noc={} rinv={} m={} lam_min={:.6e} lam_max={:.4} P={:.4} P/l^2={:.5}", l, n1, s, noc, rin.len(), j + 1, lmin, lmax, 1.0 / lmin, 1.0 / (lmin * (l * l) as f64)); }
            if b2 < 1e-10 { break; } be.push(b2); qs.push(z.iter().map(|x| x / b2).collect()); }
        return; }
    // Lanczos on curl(V) with Euclidean product of F = curl v (= E inner product); preimages v_j kept, null part (G+H) removed each step
    let curl = |v: &[f64]| { let mut fp = vec![0.0; lat.ns * 6]; lat.par(&mut fp, 6, |i, o| { for (p, &(m, n)) in PAIRS.iter().enumerate() { let (im, sm) = lat.step(i, m, true); let (inn, sn) = lat.step(i, n, true);
            o[p] = v[4 * i + m] + sm * v[4 * im + n] - sn * v[4 * inn + m] - v[4 * i + n]; } }); fp };
    let mut seed: u64 = 0x9E3779B97F4A7C15; let mut rnd = || { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; (seed >> 11) as f64 / (1u64 << 53) as f64 - 0.5 };
    // V^perp_E in F-space: f_k = curl K^+ r_k (constraint rows); removed from every Lanczos vector
    let pall = Proj::new(vec![true; nl], &[]); let (mut us, mut vf): (Vec<Vec<f64>>, Vec<Vec<f64>>) = (vec![], vec![]);
    for r in &rows { let mut rr = r.clone(); nullfix(&lat, &mut rr); let (mut u, _) = solve(&lat, &pall, &vec![0.0; nl], &rr); let mut f = curl(&u);
        for _ in 0..2 { for k in 0..vf.len() { let c = dot(&vf[k], &f); axpy(&mut f, -c, &vf[k]); axpy(&mut u, -c, &us[k]); } }
        let n = dot(&f, &f).sqrt(); if n > 1e-8 * dot(r, r).sqrt() { us.push(u.iter().map(|x| x / n).collect()); vf.push(f.iter().map(|x| x / n).collect()); } }
    eprintln!("V-perp dimension {}", vf.len());
    let vperp = |z: &mut Vec<f64>, fz: &mut Vec<f64>| { for k in 0..vf.len() { let c = dot(&vf[k], fz); axpy(fz, -c, &vf[k]); axpy(z, -c, &us[k]); } };
    let mut q: Vec<f64> = (0..nl).map(|_| rnd()).collect(); p0.ap(&mut q); nullfix(&lat, &mut q); let fq = curl(&q); let nq = dot(&fq, &fq).sqrt();
    let mut qs: Vec<Vec<f64>> = vec![q.iter().map(|x| x / nq).collect()]; let mut fs: Vec<Vec<f64>> = vec![fq.iter().map(|x| x / nq).collect()];
    let (mut al, mut be): (Vec<f64>, Vec<f64>) = (vec![], vec![]); let mut its = 0usize;
    for j in 0..mmax { let qj = qs[j].clone(); let kqj = lat.kmul(&qj); let mut z = vec![0.0; nl];
        for p in &ps { let (w, it) = solve(&lat, p, &qj, &kqj); its += it; axpy(&mut z, 1.0, &w); }
        let mut fz = curl(&z); let alpha = dot(&fs[j], &fz); al.push(alpha);
        for _ in 0..2 { for k in 0..qs.len() { let c = dot(&fs[k], &fz); axpy(&mut fz, -c, &fs[k]); axpy(&mut z, -c, &qs[k]); } }
        nullfix(&lat, &mut z); fz = curl(&z); for k in 0..qs.len() { let c = dot(&fs[k], &fz); axpy(&mut fz, -c, &fs[k]); axpy(&mut z, -c, &qs[k]); } vperp(&mut z, &mut fz); nullfix(&lat, &mut z); fz = curl(&z); let bt = dot(&fz, &fz).sqrt();
        let (lmin, lmax) = tri_eigs(&al, &be);
        if std::env::var("DBG").is_ok() { let fz2 = curl(&z); let dd: f64 = fz2.iter().zip(&fz).map(|(a, b)| (a - b) * (a - b)).sum::<f64>().sqrt() / bt; eprintln!("j={} alpha={:.6e} beta={:.6e} |curl z - fz|/b={:.2e} |z|2={:.3e}", j, alpha, bt, dd, dot(&z, &z) / (bt * bt)); }
        if (j + 1) % 5 == 0 || j + 1 == mmax || bt < 1e-8 { println!("l={} n1={} s={:?} noc={} m={} ritz_min={:.6} ritz_max={:.6} K>={:.4} cg_its={}", l, n1, s, noc, j + 1, lmin, lmax, 1.0 / lmin, its); }
        if bt < 1e-8 { break; } be.push(bt); qs.push(z.iter().map(|x| x / bt).collect()); fs.push(fz.iter().map(|x| x / bt).collect()); }
    // independent check of the minimal Ritz vector
    let n = al.len(); let (th, _) = tri_eigs(&al, &be[..n - 1]); let mut x = vec![1.0; n];
    for _ in 0..30 { // inverse iteration (T - th + eps) y = x via Thomas
        let sh = th - 1e-9 * (1.0 + th.abs()); let mut c = vec![0.0; n]; let mut d = vec![0.0; n]; let mut den = al[0] - sh; c[0] = if n > 1 { be[0] / den } else { 0.0 }; d[0] = x[0] / den;
        for i in 1..n { den = al[i] - sh - be[i - 1] * c[i - 1]; if i + 1 < n { c[i] = be[i] / den; } d[i] = (x[i] - be[i - 1] * d[i - 1]) / den; }
        let mut y = vec![0.0; n]; y[n - 1] = d[n - 1]; for i in (0..n - 1).rev() { y[i] = d[i] - c[i] * y[i + 1]; } let nn = dot(&y, &y).sqrt(); x = y.iter().map(|v| v / nn).collect(); }
    let mut y = vec![0.0; nl]; for k in 0..n { axpy(&mut y, x[k], &qs[k]); } let ky = lat.kmul(&y); let ey = dot(&y, &ky); let _ = &fs;
    let mut ay = vec![0.0; nl]; for p in &ps { let (w, _) = solve(&lat, p, &y, &ky); axpy(&mut ay, 1.0, &w); }
    let inv: Vec<f64> = rows.iter().map(|r| dot(r, &y)).collect(); let mean: Vec<f64> = (0..4).map(|m| (0..lat.ns).map(|i| y[4 * i + m]).sum::<f64>() / lat.ns as f64).collect();
    println!("check: theta={:.6e} rayleigh={:.6e} E(y)={:.4e} |y|2={:.4e} Lrows={:?} means={:?}", th, dot(&ky, &ay) / ey, ey, dot(&y, &y), inv.iter().map(|v| format!("{:.2e}", v)).collect::<Vec<_>>(), mean.iter().map(|v| format!("{:.2e}", v)).collect::<Vec<_>>());
}
