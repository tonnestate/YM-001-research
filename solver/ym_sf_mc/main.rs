// T206: nonperturbative SF-slab stiffness H_ℓ(β) for SU(2) Wilson action by Monte Carlo.
// Links pinned: U_k(x,0)=exp(iθ0σ3/2), U_k(x,T)=exp(i(θ0+ε)σ3/2); dynamic: U_0(x,t) t<T, U_k(x,t) 0<t<T.
// Observable ∂_εS = Σ_{x,k} −(β/2) Re tr(U_0(x,T−1) (iσ3/2) U_k(x,T) U_0(x+k,T−1)† U_k(x,T−1)†).
use std::f64::consts::PI;
type Q = [f64; 4]; // a0 + i a·σ
fn qm(a: &Q, b: &Q) -> Q { [a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3],
    a[0]*b[1]+b[0]*a[1]-(a[2]*b[3]-a[3]*b[2]), a[0]*b[2]+b[0]*a[2]-(a[3]*b[1]-a[1]*b[3]), a[0]*b[3]+b[0]*a[3]-(a[1]*b[2]-a[2]*b[1])] }
fn qc(a: &Q) -> Q { [a[0], -a[1], -a[2], -a[3]] }
struct Rng(u64);
impl Rng { fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; ((self.0 >> 11) as f64 + 0.5) / (1u64 << 53) as f64 } }
struct Lat { l: usize, t: usize, u: Vec<Vec<Q>>, beta: f64 }
impl Lat {
    fn action(&self) -> f64 { let mut s = 0.0; let l = self.l;
        for t in 0..=self.t { for z in 0..l { for y in 0..l { for x in 0..l { let p = [x, y, z];
            for mu in 0..4 { for nu in mu + 1..4 { if mu == 0 && t >= self.t { continue; }
                let (xm, tm) = self.nb(p, t, mu, 1); let (xn, tn) = self.nb(p, t, nu, 1);
                let q = qm(&qm(&qm(&self.get(mu, p, t), &self.get(nu, xm, tm)), &qc(&self.get(mu, xn, tn))), &qc(&self.get(nu, p, t)));
                s += 1.0 - q[0]; } } }}}} s }
    fn idx(&self, x: [usize; 3], t: usize) -> usize { ((t * self.l + x[2]) * self.l + x[1]) * self.l + x[0] }
    fn sh(&self, x: [usize; 3], d: usize, s: i64) -> [usize; 3] { let mut y = x; y[d] = ((y[d] as i64 + s).rem_euclid(self.l as i64)) as usize; y }
    // neighbour of (x,t) in direction mu (0=time) by s=±1
    fn nb(&self, x: [usize; 3], t: usize, mu: usize, s: i64) -> ([usize; 3], usize) {
        if mu == 0 { (x, (t as i64 + s) as usize) } else { (self.sh(x, mu - 1, s), t) } }
    fn get(&self, mu: usize, x: [usize; 3], t: usize) -> Q { self.u[mu][self.idx(x, t)] }
    fn staple(&self, mu: usize, x: [usize; 3], t: usize) -> Q {
        let mut a = [0.0; 4];
        for nu in 0..4 { if nu == mu { continue; }
            let (xm, tm) = self.nb(x, t, mu, 1);
            // forward: U_ν(x+μ) U_μ(x+ν)† U_ν(x)†
            let (xn, tn) = self.nb(x, t, nu, 1);
            if !(nu == 0 && t + 1 > self.t) && !(mu == 0 && false) {
                let ok = if nu == 0 { t + 1 <= self.t } else { true };
                if ok { let s = qm(&qm(&self.get(nu, xm, tm), &qc(&self.get(mu, xn, tn))), &qc(&self.get(nu, x, t))); for i in 0..4 { a[i] += s[i]; } } }
            // backward: U_ν(x+μ−ν)† U_μ(x−ν)† U_ν(x−ν)
            let ok = if nu == 0 { t >= 1 } else { true };
            if ok { let (xb, tb) = self.nb(x, t, nu, -1); let (xmb, tmb) = self.nb(xm, tm, nu, -1);
                let s = qm(&qm(&qc(&self.get(nu, xmb, tmb)), &qc(&self.get(mu, xb, tb))), &self.get(nu, xb, tb)); for i in 0..4 { a[i] += s[i]; } }
        }
        a
    }
    fn dyn_links(&self) -> Vec<(usize, [usize; 3], usize)> { let mut v = Vec::new(); let l = self.l;
        for t in 0..=self.t { for z in 0..l { for y in 0..l { for x in 0..l { let p = [x, y, z];
            if t < self.t { v.push((0, p, t)); } if t >= 1 && t < self.t { for k in 1..4 { v.push((k, p, t)); } } }}}} v }
    fn sweep_rev(&mut self, links: &[(usize, [usize; 3], usize)], rng: &mut Rng) { let r: Vec<_> = links.iter().rev().cloned().collect(); self.sweep(&r, rng, true); }
    fn sweep(&mut self, links: &[(usize, [usize; 3], usize)], rng: &mut Rng, heat: bool) {
        for &(mu, x, t) in links { let a = self.staple(mu, x, t);
            let k = (a.iter().map(|v| v * v).sum::<f64>()).sqrt(); if k < 1e-12 { continue; }
            let vh = [a[0] / k, a[1] / k, a[2] / k, a[3] / k]; let i = self.idx(x, t);
            if heat { // KP: X ∝ sqrt(1−x0²) e^{αx0}, U = X V̂†
                let al = self.beta * k; let x0 = loop { let (r1, r2, r3, r4) = (rng.u(), rng.u(), rng.u(), rng.u());
                    let c = (2.0 * PI * r2).cos(); let l2 = -(r1.ln() + c * c * r3.ln()) / (2.0 * al);
                    if r4 * r4 <= 1.0 - l2 { break 1.0 - 2.0 * l2; } };
                let r = (1.0 - x0 * x0).max(0.0).sqrt(); let ct = 2.0 * rng.u() - 1.0; let ph = 2.0 * PI * rng.u(); let st = (1.0 - ct * ct).sqrt();
                let xq = [x0, r * st * ph.cos(), r * st * ph.sin(), r * ct];
                self.u[mu][i] = qm(&xq, &qc(&vh));
            } else { let u = self.u[mu][i]; self.u[mu][i] = qm(&qm(&qc(&vh), &qc(&u)), &qc(&vh)); }
            let n = self.u[mu][i].iter().map(|v| v * v).sum::<f64>().sqrt(); for c in self.u[mu][i].iter_mut() { *c /= n; }
        }
    }
    fn ds(&self) -> f64 { // ∂_ε S, symmetric boundary θ0 ∓ ε/2
        let t = self.t - 1; let mut s = 0.0; let gen = [0.0, 0.0, 0.0, 0.5];
        for z in 0..self.l { for y in 0..self.l { for x in 0..self.l { let p = [x, y, z];
            for k in 1..4 { let pk = self.sh(p, k - 1, 1);
                let m = qm(&qm(&qm(&qm(&self.get(0, p, t), &gen), &self.get(k, p, t + 1)), &qc(&self.get(0, pk, t))), &qc(&self.get(k, p, t)));
                let m0 = qm(&qm(&qm(&qm(&self.get(0, p, 0), &self.get(k, p, 1)), &qc(&self.get(0, pk, 0))), &qc(&self.get(k, p, 0))), &gen);
                s += -self.beta * 0.5 * (m[0] + m0[0]); } }}}
        s }
}
fn run(l: usize, beta: f64, eps: f64, ntherm: usize, nmeas: usize, seed: u64) -> f64 {
    let t = l; let th0 = PI / l as f64; let n = l * l * l * (t + 1);
    let mut u = vec![vec![[1.0, 0.0, 0.0, 0.0]; n]; 4];
    let mut lat = Lat { l, t, u: Vec::new(), beta };
    for tt in 0..=t { let th = th0 - eps / 2.0 + eps * tt as f64 / t as f64; let q = [(th / 2.0).cos(), 0.0, 0.0, (th / 2.0).sin()];
        for z in 0..l { for y in 0..l { for x in 0..l { let i = ((tt * l + z) * l + y) * l + x; for k in 1..4 { u[k][i] = q; } }}} }
    lat.u = u; let links = lat.dyn_links(); let mut rng = Rng(seed.wrapping_mul(0x9E3779B97F4A7C15) | 1);
    if std::env::var("DBG").is_ok() { eprintln!("initial dS={:.4} S={:.6}", lat.ds(), lat.action()); }
    for _ in 0..ntherm { lat.sweep(&links, &mut rng, true); lat.sweep(&links, &mut rng, false); }
    if std::env::var("COOL").is_ok() { lat.beta = 1e6; for _ in 0..300 { lat.sweep(&links, &mut rng, true); } eprintln!("cooled S={:.6} classical={:.6}", lat.action(), 3.0*(l*l*l*t) as f64*(1.0-(eps/(2.0*t as f64)).cos())); lat.beta = beta; }
    let mut acc = 0.0; for _ in 0..nmeas { lat.sweep(&links, &mut rng, true); lat.sweep(&links, &mut rng, false); lat.sweep(&links, &mut rng, false); acc += lat.ds(); }
    if std::env::var("DBG").is_ok() { for tt in 0..=t { let (mut c, mut s3, mut s1) = (0.0, 0.0, 0.0);
        for z in 0..l { for y in 0..l { for x in 0..l { let q = lat.get(1, [x,y,z], tt); c += q[0]; s3 += q[3]; s1 += q[1].abs()+q[2].abs(); }}}
        let q0 = if tt < t { lat.get(0, [0,0,0], tt) } else { [0.0;4] };
        eprintln!(" t={tt} <U1>: a0={:.4} a3={:.4} |a12|={:.4}  U0(0,t)={:?}", c/(l*l*l) as f64, s3/(l*l*l) as f64, s1/(l*l*l) as f64, q0.map(|v| (v*1e3).round()/1e3)); } }
    if std::env::var("DBG").is_ok() { let mut pl = 0.0; let mut np = 0.0;
        for &(mu, x, tt) in &links { let a = lat.staple(mu, x, tt); let u = lat.get(mu, x, tt); let p = qm(&u, &a); pl += p[0]; np += 1.0; }
        eprintln!("eps={eps} <dS>={:.4} classical={:.4} plaq-ish={:.5}", acc / nmeas as f64, 3.0*(l*l*l) as f64*beta/2.0*(eps/(2.0*t as f64)).sin(), pl/np); }
    acc / nmeas as f64
}
fn elim(l: usize, beta: f64, nmeas: usize, seed: u64) -> Vec<f64> { // pure heat-bath, forward+backward double sweeps, ε = 0
    let t = l; let th0 = PI / l as f64; let n = l * l * l * (t + 1);
    let mut u = vec![vec![[1.0, 0.0, 0.0, 0.0]; n]; 4]; let q = [(th0 / 2.0).cos(), 0.0, 0.0, (th0 / 2.0).sin()];
    for i in 0..n { for k in 1..4 { u[k][i] = q; } }
    let mut lat = Lat { l, t, u, beta }; let links = lat.dyn_links(); let mut rng = Rng(seed.wrapping_mul(0x9E3779B97F4A7C15) | 1);
    for _ in 0..300 { lat.sweep(&links, &mut rng, true); lat.sweep(&links, &mut rng, false); }
    (0..nmeas).map(|_| { lat.sweep(&links, &mut rng, true); lat.sweep_rev(&links, &mut rng); lat.ds() }).collect()
}
fn main() {
    if std::env::var("ELIM").is_ok() { let a: Vec<String> = std::env::args().collect();
        let (l, beta, nmeas): (usize, f64, usize) = (a[1].parse().unwrap(), a[2].parse().unwrap(), a[3].parse().unwrap());
        let ser: Vec<Vec<f64>> = std::thread::scope(|sc| { let hs: Vec<_> = (0..8).map(|c| sc.spawn(move || elim(l, beta, nmeas, 31 + 101 * c as u64))).collect(); hs.into_iter().map(|h| h.join().unwrap()).collect() });
        let all: Vec<f64> = ser.iter().flatten().cloned().collect(); let m = all.iter().sum::<f64>() / all.len() as f64;
        let v = all.iter().map(|x| (x - m).powi(2)).sum::<f64>() / all.len() as f64;
        let cf = |k: usize| -> f64 { let mut s = 0.0; let mut c = 0.0; for sr in &ser { for i in 0..sr.len() - k { s += (sr[i] - m) * (sr[i + k] - m); c += 1.0; } } s / c / v };
        let mut tau = 0.5; let mut kmax = 0; for k in 1..nmeas / 4 { let r = cf(k); if r < 0.0 || k > 6 * (tau as usize + 1) { kmax = k; break; } tau += r; }
        let lf = l as f64; let cc = 0.75 * lf * lf;
        print!("ELIM l={l} beta={beta} n/chain={nmeas} mean={m:.3} VarJ={v:.2} VarJ/c={:.3} tau_int={tau:.2} (window {kmax}) resid C(2k)/C(0):", v / cc);
        for k in [1usize, 2, 4, 8, 16, 32] { if 2 * k < nmeas / 4 { print!(" k={k}:{:.4}", cf(2 * k)); } } println!(); return; }
    let a: Vec<String> = std::env::args().collect();
    let (l, beta, nmeas): (usize, f64, usize) = (a[1].parse().unwrap(), a[2].parse().unwrap(), a[3].parse().unwrap());
    let fac: f64 = a.get(4).map(|x| x.parse().unwrap()).unwrap_or(1.0);
    let lf = l as f64; let t = lf; let eps0 = fac * PI / lf; let nch = 8;
    let res: Vec<f64> = std::thread::scope(|sc| { let hs: Vec<_> = (0..nch).map(|c| sc.spawn(move || run(l, beta, eps0, 300, nmeas, 1000 + 7919 * c as u64 + (beta * 1000.0) as u64 + l as u64))).collect();
        hs.into_iter().map(|h| h.join().unwrap()).collect() });
    let cc = 0.75 * lf * lf * lf / t; let tree = 3.0 * lf * lf * lf * (beta / 2.0) * (eps0 / (2.0 * t)).sin() / eps0;
    let hs: Vec<f64> = res.iter().map(|d| beta + (d / eps0 - tree) / cc).collect();
    let mean = hs.iter().sum::<f64>() / nch as f64; let sd = (hs.iter().map(|h| (h - mean).powi(2)).sum::<f64>() / (nch as f64 - 1.0)).sqrt();
    println!("l={l} beta={beta} eps0={eps0:.4} nmeas/chain={nmeas} H={mean:.5} se={:.5} R=H-beta={:.5}", sd / (nch as f64).sqrt(), mean - beta);
}
