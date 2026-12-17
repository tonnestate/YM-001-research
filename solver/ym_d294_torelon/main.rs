// D294 (2026-12-17) — Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
// Torelon (electric-flux sector) energies on L^3 x T, Wilson action. EMPIRISCH.
// group: su2 (Kennedy–Pendleton heatbath) or u1 (Metropolis), both + overrelaxation, links stored as quaternions
// a0 + i a.sigma (U(1) = {a1 = a2 = 0}). Observable: zero-momentum spatial Polyakov loops (APE-smeared),
// correlator in t, averaged over the 3 winding directions; cosh effective energies with jackknife errors.
// usage: torelon su2|u1 beta L T n_therm n_meas seed
use std::env;
type Q = [f64; 4];
fn mul(a: &Q, b: &Q) -> Q {
    [a[0]*b[0] - a[1]*b[1] - a[2]*b[2] - a[3]*b[3],
     a[0]*b[1] + b[0]*a[1] - (a[2]*b[3] - a[3]*b[2]),
     a[0]*b[2] + b[0]*a[2] - (a[3]*b[1] - a[1]*b[3]),
     a[0]*b[3] + b[0]*a[3] - (a[1]*b[2] - a[2]*b[1])]
}
fn dag(a: &Q) -> Q { [a[0], -a[1], -a[2], -a[3]] }
fn add(a: &mut Q, b: &Q) { for k in 0..4 { a[k] += b[k]; } }
fn norm(a: &Q) -> f64 { (a[0]*a[0] + a[1]*a[1] + a[2]*a[2] + a[3]*a[3]).sqrt() }
struct Rng(u64);
impl Rng { fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17;
    ((self.0 >> 11) as f64 + 0.5) / (1u64 << 53) as f64 } }
struct Lat { l: usize, t: usize, u: Vec<Q> }
impl Lat {
    fn dims(&self, mu: usize) -> usize { if mu == 3 { self.t } else { self.l } }
    fn co(&self, i: usize) -> [usize; 4] { let l = self.l; [i % l, (i / l) % l, (i / (l*l)) % l, i / (l*l*l)] }
    fn id(&self, c: [usize; 4]) -> usize { c[0] + self.l * (c[1] + self.l * (c[2] + self.l * c[3])) }
    fn sh(&self, i: usize, mu: usize, s: isize) -> usize { let mut c = self.co(i); let n = self.dims(mu) as isize;
        c[mu] = ((c[mu] as isize + s).rem_euclid(n)) as usize; self.id(c) }
    fn staple(&self, u: &[Q], i: usize, mu: usize, nus: &[usize]) -> Q {
        let mut a = [0.0; 4]; let ip = self.sh(i, mu, 1);
        for &nu in nus { if nu == mu { continue; }
            let inu = self.sh(i, nu, 1); let imn = self.sh(i, nu, -1); let ipmn = self.sh(ip, nu, -1);
            let up = mul(&mul(&u[ip*4+nu], &dag(&u[inu*4+mu])), &dag(&u[i*4+nu]));
            let dn = mul(&mul(&dag(&u[ipmn*4+nu]), &dag(&u[imn*4+mu])), &u[imn*4+nu]);
            add(&mut a, &up); add(&mut a, &dn); }
        a }
}
fn main() {
    let a: Vec<String> = env::args().collect();
    let su2 = a[1] == "su2"; let beta: f64 = a[2].parse().unwrap(); let l: usize = a[3].parse().unwrap();
    let t: usize = a[4].parse().unwrap(); let nth: usize = a[5].parse().unwrap(); let nme: usize = a[6].parse().unwrap();
    let mut r = Rng(a[7].parse::<u64>().unwrap() * 2654435761 + 88172645463325252);
    let vol = l*l*l*t; let mut lat = Lat { l, t, u: vec![[1.0, 0.0, 0.0, 0.0]; vol*4] };
    let all = [0usize, 1, 2, 3]; let pi = std::f64::consts::PI;
    let mut sweep = |lat: &mut Lat, r: &mut Rng, heat: bool| {
        for i in 0..vol { for mu in 0..4 {
            let st = lat.staple(&lat.u, i, mu, &all); let k = norm(&st); if k < 1e-12 { continue; }
            let v = [st[0]/k, st[1]/k, st[2]/k, st[3]/k];
            if !heat { lat.u[i*4+mu] = dag(&mul(&mul(&v, &lat.u[i*4+mu]), &v)); continue; }
            if su2 { let al = beta * k; let x0 = loop { let (r1, r2, r3, r4) = (r.u(), r.u(), r.u(), r.u());
                    let c = (2.0*pi*r2).cos(); let l2 = -(r1.ln() + c*c*r3.ln()) / (2.0*al);
                    if r4*r4 <= 1.0 - l2 { break 1.0 - 2.0*l2; } };
                let ct = 2.0*r.u() - 1.0; let ph = 2.0*pi*r.u(); let s = (1.0 - x0*x0).max(0.0).sqrt(); let st2 = (1.0 - ct*ct).sqrt();
                let x = [x0, s*st2*ph.cos(), s*st2*ph.sin(), s*ct]; lat.u[i*4+mu] = mul(&x, &dag(&v));
            } else { for _ in 0..4 { let o = &lat.u[i*4+mu]; let th = o[3].atan2(o[0]) + (2.0*r.u() - 1.0) * 1.0;
                    let nw = [th.cos(), 0.0, 0.0, th.sin()];
                    let de = beta * (mul(&nw, &st)[0] - mul(o, &st)[0]);
                    if de >= 0.0 || r.u() < de.exp() { lat.u[i*4+mu] = nw; } } }
        } }
    };
    let plaq = |lat: &Lat| { let mut s = 0.0; for i in 0..vol { for mu in 0..4 { for nu in mu+1..4 {
        let p = mul(&mul(&lat.u[i*4+mu], &lat.u[lat.sh(i, mu, 1)*4+nu]), &mul(&dag(&lat.u[lat.sh(i, nu, 1)*4+mu]), &dag(&lat.u[i*4+nu])));
        s += p[0]; } } } s / (6.0 * vol as f64) };
    let spat = [0usize, 1, 2]; let nape = [4usize, 12]; let alpha = 0.5;
    // phi[level][dir][t]
    let measure = |lat: &Lat| -> Vec<Vec<Vec<f64>>> {
        let mut u = lat.u.clone(); let mut out = vec![vec![vec![0.0; t]; 3]; 2]; let mut done = 0;
        for lev in 0..2 { while done < nape[lev] {
            let mut nu_ = u.clone();
            for i in 0..vol { for &mu in &spat { let st = dag(&lat.staple(&u, i, mu, &spat)); let mut q = u[i*4+mu];
                for k in 0..4 { q[k] += alpha * st[k]; } let n = norm(&q); nu_[i*4+mu] = [q[0]/n, q[1]/n, q[2]/n, q[3]/n]; } }
            u = nu_; done += 1; }
            for d in 0..3 { for i in 0..vol { if lat.co(i)[d] != 0 { continue; }
                let mut p = [1.0, 0.0, 0.0, 0.0]; let mut j = i; for _ in 0..l { p = mul(&p, &u[j*4+d]); j = lat.sh(j, d, 1); }
                out[lev][d][lat.co(i)[3]] += p[0]; } } }
        out };
    for _ in 0..nth { sweep(&mut lat, &mut r, true); for _ in 0..3 { sweep(&mut lat, &mut r, false); } }
    let nb = 20; let per = nme / nb; let th = t/2 + 1;
    let mut cb = vec![vec![vec![0.0; th]; 2]; nb]; let mut pl = 0.0; let mut pol = 0.0;
    for m in 0..nb*per { for _ in 0..2 { sweep(&mut lat, &mut r, true); for _ in 0..3 { sweep(&mut lat, &mut r, false); } }
        pl += plaq(&lat); let ph = measure(&lat);
        for lev in 0..2 { for d in 0..3 { for dt in 0..th { let mut c = 0.0;
            for t0 in 0..t { c += ph[lev][d][t0] * ph[lev][d][(t0+dt) % t]; } cb[m/per][lev][dt] += c / (3.0 * t as f64 * per as f64); }
            pol += ph[0][d].iter().sum::<f64>() / (3.0 * 2.0 * (l*l*t) as f64); } } }
    let n = (nb*per) as f64;
    println!("# group={} beta={beta} L={l} T={t} therm={nth} meas={} plaq={:.5} <P>={:.4}", a[1], nb*per, pl/n, pol/n);
    // cosh effective energy from C(dt)/C(dt+1), jackknife over blocks
    let eff = |c: &Vec<f64>, dt: usize| -> f64 { let ra = c[dt] / c[dt+1]; let mut lo = 0.0; let mut hi = 5.0;
        let f = |e: f64| ((e*((t as f64)/2.0 - dt as f64)).cosh()) / ((e*((t as f64)/2.0 - dt as f64 - 1.0)).cosh());
        if !(ra > 1.0) { return f64::NAN; } for _ in 0..100 { let mid = 0.5*(lo+hi); if f(mid) < ra { lo = mid } else { hi = mid } } 0.5*(lo+hi) };
    for lev in 0..2 { let full: Vec<f64> = (0..th).map(|dt| cb.iter().map(|b| b[lev][dt]).sum::<f64>() / nb as f64).collect();
        eprintln!("C[{lev}] = {:?}", full);
        print!("apeN={:2} aE(dt):", nape[lev]);
        for dt in 0..th.min(t/2) { let e = eff(&full, dt);
            let jk: Vec<f64> = (0..nb).map(|b| { let c: Vec<f64> = (0..th).map(|k| (full[k]*nb as f64 - cb[b][lev][k]) / (nb as f64 - 1.0)).collect(); eff(&c, dt) }).collect();
            let mj = jk.iter().sum::<f64>() / nb as f64; let er = ((nb as f64 - 1.0) / nb as f64 * jk.iter().map(|x| (x-mj)*(x-mj)).sum::<f64>()).sqrt();
            print!(" {dt}:{e:.4}({er:.4})"); } println!(); }
}
