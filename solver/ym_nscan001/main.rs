// YM-NATURE-SCAN-001: lattice core copied verbatim from solver/ym_final_viz/main.rs lines 7-64.
type Q = [f64; 4];
fn qm(a: &Q, b: &Q) -> Q {
    [a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3], a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2],
     a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1], a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]]
}
fn qc(a: &Q) -> Q { [a[0], -a[1], -a[2], -a[3]] }
fn qadd(a: &mut Q, b: &Q) { for i in 0..4 { a[i] += b[i]; } }
fn qn(a: &Q) -> f64 { (a[0]*a[0]+a[1]*a[1]+a[2]*a[2]+a[3]*a[3]).sqrt() }
struct Rng(u64);
impl Rng { fn u(&mut self) -> f64 { self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15); let mut z = self.0;
    z = (z ^ (z >> 30)).wrapping_mul(0xBF58476D1CE4E5B9); z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
    ((z ^ (z >> 31)) >> 11) as f64 / (1u64 << 53) as f64 } }
struct Lat { l: usize, d: [usize; 4], v: usize, u: Vec<Q>, su2: bool, nb: Vec<usize> }
impl Lat {
    fn site(&self, c: [usize; 4]) -> usize { let d = self.d; ((c[0]*d[1] + c[1])*d[2] + c[2])*d[3] + c[3] }
    fn coord(&self, s: usize) -> [usize; 4] { let d = self.d; [s/(d[1]*d[2]*d[3]), (s/(d[2]*d[3]))%d[1], (s/d[3])%d[2], s%d[3]] }
    fn sh(&self, s: usize, mu: usize, d: isize) -> usize { self.nb[s*8 + mu*2 + if d > 0 { 0 } else { 1 }] }
    fn sh0(&self, s: usize, mu: usize, d: isize) -> usize { let mut c = self.coord(s); c[mu] = ((c[mu] as isize + d).rem_euclid(self.d[mu] as isize)) as usize; self.site(c) }
    fn lk(&self, s: usize, mu: usize) -> &Q { &self.u[s*4+mu] }
    fn staple(&self, s: usize, mu: usize) -> Q {
        let mut a = [0.0; 4]; let sp = self.sh(s, mu, 1);
        for nu in 0..4 { if nu == mu { continue; }
            let sn = self.sh(s, nu, 1); let x = qm(&qm(self.lk(sp, nu), &qc(self.lk(sn, mu))), &qc(self.lk(s, nu))); qadd(&mut a, &x);
            let sm = self.sh(s, nu, -1); let spm = self.sh(sp, nu, -1);
            let y = qm(&qm(&qc(self.lk(spm, nu)), &qc(self.lk(sm, mu))), self.lk(sm, nu)); qadd(&mut a, &y); }
        a
    }
    fn plaq(&self, s: usize, mu: usize, nu: usize) -> Q { // U_mu(x) U_nu(x+mu) U_mu(x+nu)^+ U_nu(x)^+
        let a = qm(self.lk(s, mu), self.lk(self.sh(s, mu, 1), nu)); let b = qm(&a, &qc(self.lk(self.sh(s, nu, 1), mu))); qm(&b, &qc(self.lk(s, nu)))
    }
    fn update(&mut self, beta: f64, r: &mut Rng, or: bool) {
        for s in 0..self.v { for mu in 0..4 {
            let v = self.staple(s, mu); let k = qn(&v); if k < 1e-14 { continue; }
            let vh = [v[0]/k, v[1]/k, v[2]/k, v[3]/k];
            let x: Q = if or { let t = qm(&qc(&vh), &qc(self.lk(s, mu))); qm(&t, &qc(&vh)) } else if self.su2 {
                let kk = beta * k;
                let x0 = loop { let x0 = if kk < 1e-8 { 2.0*r.u()-1.0 } else { 1.0 + (1.0 - r.u()*(1.0 - (-2.0*kk).exp())).ln()/kk };
                    if r.u() <= (1.0 - x0*x0).max(0.0).sqrt() { break x0; } };
                let ct = 2.0*r.u()-1.0; let ph = 2.0*std::f64::consts::PI*r.u(); let st = (1.0-ct*ct).sqrt(); let rr = (1.0-x0*x0).max(0.0).sqrt();
                let xx = [x0, rr*st*ph.cos(), rr*st*ph.sin(), rr*ct]; qm(&xx, &qc(&vh))
            } else {
                let kk = beta * k;
                let ph = loop { let ph = (2.0*r.u()-1.0)*std::f64::consts::PI; if r.u() <= (kk*(ph.cos()-1.0)).exp() { break ph; } };
                qm(&[ph.cos(), 0.0, 0.0, ph.sin()], &qc(&vh))
            };
            let n = qn(&x); self.u[s*4+mu] = [x[0]/n, x[1]/n, x[2]/n, x[3]/n];
        } }
    }
    fn wloop(&self, s: usize, mu: usize, nu: usize, r: usize, t: usize) -> f64 {
        let mut p = [1.0, 0.0, 0.0, 0.0]; let mut c = s;
        for _ in 0..r { p = qm(&p, self.lk(c, mu)); c = self.sh(c, mu, 1); }
        for _ in 0..t { p = qm(&p, self.lk(c, nu)); c = self.sh(c, nu, 1); }
        for _ in 0..r { c = self.sh(c, mu, -1); p = qm(&p, &qc(self.lk(c, mu))); }
        for _ in 0..t { c = self.sh(c, nu, -1); p = qm(&p, &qc(self.lk(c, nu))); }
        p[0]
    }
}
struct Run { name: String, su2: bool, beta: f64, l: usize, sweeps: usize, seed: u64 }
// ---- YM-NATURE-SCAN-001 / YM-FSCAN-001 momentum-volume scanner (2026-12-12) ----
// Diagnostic instrument only (EMPIRICAL). Measures per time slice, on APE-smeared spatial links:
//   G(t,n): sum_x sum_{ij} 1/2 tr P_ij e^{i 2 pi n x1/L}, n = 0,1,2   (scalar channel, momentum-resolved)
//   B(t,n): sum_x Im-part of P_12 e^{i 2 pi n x1/L} (U(1) only: transverse photon B_3)
//   Pol(t): sum_{x2,x3} spatial Polyakov loop along x1 (torelon = finite-volume flux state)
// plus a connected 3-point (two-pulse) function. Scale: torelon m_T(L) ~ sigma L - pi/(3L) gives sqrt(sigma) a.
// (Wilson-flow t0 dropped 2026-12-12: sqrt(8 t0) >~ L/2 in these volumes, scale not measurable here.)
impl Lat {
    fn smear(&self, c: f64) -> Vec<Q> { // spatial APE step: U' = Proj(U + c sum spatial staples), link orientation
        let mut out = self.u.clone();
        for s in 0..self.v { for i in 1..4 {
            let mut a = self.u[s*4+i]; let si = self.sh(s, i, 1);
            for j in 1..4 { if j == i { continue; }
                let sj = self.sh(s, j, 1); let x = qm(&qm(self.lk(s, j), self.lk(sj, i)), &qc(self.lk(si, j)));
                let sm = self.sh(s, j, -1); let y = qm(&qm(&qc(self.lk(sm, j)), self.lk(sm, i)), self.lk(self.sh(sm, i, 1), j));
                for k in 0..4 { a[k] += c*(x[k] + y[k]); } }
            let n = qn(&a); out[s*4+i] = [a[0]/n, a[1]/n, a[2]/n, a[3]/n];
        } }
        out
    }
    fn energy(&self) -> f64 { // E = 4 sum_{mu<nu} (1 - 1/2 tr P) per site, averaged
        let mut e = 0.0; for s in 0..self.v { for mu in 0..4 { for nu in mu+1..4 { e += 1.0 - self.plaq(s, mu, nu)[0]; } } }
        4.0 * e / self.v as f64
    }
    fn energy_sym(&self) -> f64 { // clover E_sym = sum_{mu<nu} |vec(Q_munu)|^2 / 8, Q = sum of the 4 plaquettes at x (Luescher 2010); small-field limit = energy()
        let mut e = 0.0;
        for s in 0..self.v { for mu in 0..4 { for nu in mu+1..4 {
            let sm = self.sh(s, mu, -1); let sn = self.sh(s, nu, -1); let smn = self.sh(sm, nu, -1);
            let p1 = self.plaq(s, mu, nu);
            let p2 = qm(&qm(&qm(self.lk(s, nu), &qc(self.lk(self.sh(sm, nu, 1), mu))), &qc(self.lk(sm, nu))), self.lk(sm, mu));
            let p3 = qm(&qm(&qm(&qc(self.lk(sm, mu)), &qc(self.lk(smn, nu))), self.lk(smn, mu)), self.lk(sn, nu));
            let p4 = qm(&qm(&qm(&qc(self.lk(sn, nu)), self.lk(sn, mu)), self.lk(self.sh(sn, mu, 1), nu)), &qc(self.lk(s, mu)));
            let q = [p1[1]+p2[1]+p3[1]+p4[1], p1[2]+p2[2]+p3[2]+p4[2], p1[3]+p2[3]+p3[3]+p4[3]];
            e += (q[0]*q[0]+q[1]*q[1]+q[2]*q[2]) / 8.0; } } }
        e / self.v as f64
    }
    fn flow_step(&mut self, eps: f64) { // Euler step, V <- exp(-eps Z) V, Z = (0, w), w = vec part of U*staple (g0^2 S = 2 sum_p Re tr(1-P))
        let mut nu_ = self.u.clone();
        for s in 0..self.v { for mu in 0..4 {
            let w = qm(self.lk(s, mu), &self.staple(s, mu));
            let z = if self.su2 { [-eps*w[1], -eps*w[2], -eps*w[3]] } else { [0.0, 0.0, -eps*w[3]] };
            let a = (z[0]*z[0]+z[1]*z[1]+z[2]*z[2]).sqrt(); let sa = if a > 1e-15 { a.sin()/a } else { 1.0 };
            let x = qm(&[a.cos(), sa*z[0], sa*z[1], sa*z[2]], self.lk(s, mu)); let n = qn(&x);
            nu_[s*4+mu] = [x[0]/n, x[1]/n, x[2]/n, x[3]/n];
        } }
        self.u = nu_;
    }
}
fn flow_mode(a: &[String]) { // args: flow su2|u1 beta L ncfg seed eps tmax
    let su2 = a[2] == "su2"; let beta: f64 = a[3].parse().unwrap(); let l: usize = a[4].parse().unwrap();
    let ncfg: usize = a[5].parse().unwrap(); let seed: u64 = a[6].parse().unwrap(); let eps: f64 = a[7].parse().unwrap(); let tmax: f64 = a[8].parse().unwrap();
    let v = l*l*l*l; let mut r = Rng(seed);
    let mut lat = Lat { l, d: [l; 4], v, u: vec![[1.0, 0.0, 0.0, 0.0]; v*4], su2, nb: vec![] };
    let mut nb = vec![0; v*8]; for s in 0..v { for mu in 0..4 { nb[s*8+mu*2] = lat.sh0(s, mu, 1); nb[s*8+mu*2+1] = lat.sh0(s, mu, -1); } } lat.nb = nb;
    let nor = if su2 { 3 } else { 0 };
    for _ in 0..300 { lat.update(beta, &mut r, false); for _ in 0..nor { lat.update(beta, &mut r, true); } }
    let nt = (tmax/eps).round() as usize; let mut acc = vec![vec![]; nt+1]; let mut accs = vec![vec![]; nt+1];
    for _ in 0..ncfg {
        for _ in 0..20 { lat.update(beta, &mut r, false); for _ in 0..nor { lat.update(beta, &mut r, true); } }
        let mut f = Lat { l, d: [l; 4], v, u: lat.u.clone(), su2, nb: lat.nb.clone() };
        for k in 1..=nt { f.flow_step(eps); let t = k as f64*eps; acc[k].push(t*t*f.energy()); if k % ((0.25/eps).round() as usize) == 0 { accs[k].push(t*t*f.energy_sym()); } }
    }
    println!("# flow {} beta={beta} L={l} ncfg={ncfg} eps={eps}", if su2 {"SU2"} else {"U1"});
    let stats = |x: &Vec<f64>| { let n = x.len() as f64; let m = x.iter().sum::<f64>()/n; (m, (x.iter().map(|y| (y-m).powi(2)).sum::<f64>()/(n*(n-1.0))).sqrt()) };
    let step = (0.25/eps).round() as usize;
    for k in (step..=nt).step_by(step) { let (m, e) = stats(&acc[k]); let (ms, es) = if accs[k].is_empty() { (f64::NAN, f64::NAN) } else { stats(&accs[k]) }; println!("t={:.2} t2E={m:.5}({e:.5}) t2Esym={ms:.5}({es:.5})", k as f64*eps); }
    for th in [0.03, 0.05, 0.07, 0.1] { let mut t0 = f64::NAN;
        for k in 2..=nt { let (y1, _) = stats(&acc[k-1]); let (y2, _) = stats(&acc[k]); if y1 < th && y2 >= th { t0 = (k as f64 - 1.0 + (th-y1)/(y2-y1))*eps; break; } }
        println!("t0(t2E={th}) = {t0:.4}  sqrt(8 t0)/L = {:.3}", (8.0*t0).sqrt()/l as f64); }
}
fn jack(rows: &[Vec<f64>], nb: usize, f: &dyn Fn(&[f64]) -> f64) -> (f64, f64) {
    let n = rows.len(); let k = rows[0].len(); let bs = n / nb; let n = bs * nb;
    let tot: Vec<f64> = (0..k).map(|j| rows[..n].iter().map(|r| r[j]).sum::<f64>()).collect();
    let full = f(&tot.iter().map(|x| x / n as f64).collect::<Vec<_>>());
    let mut js = vec![]; for b in 0..nb { let mut m = tot.clone();
        for r in &rows[b*bs..(b+1)*bs] { for j in 0..k { m[j] -= r[j]; } } js.push(f(&m.iter().map(|x| x / (n - bs) as f64).collect::<Vec<_>>())); }
    let jm = js.iter().sum::<f64>() / nb as f64; let var = js.iter().map(|x| (x - jm).powi(2)).sum::<f64>() * (nb - 1) as f64 / nb as f64;
    (full, var.sqrt())
}
fn coshmass(r: f64, t: usize, tt: usize) -> f64 { // solve cosh(m(t-T/2))/cosh(m(t+1-T/2)) = r
    if !(r > 1.0) || !r.is_finite() { return f64::NAN; } let h = tt as f64 / 2.0;
    let g = |m: f64| (m*(t as f64 - h)).cosh() / (m*(t as f64 + 1.0 - h)).cosh() - r;
    let (mut a, mut b) = (1e-6, 8.0); if g(b) < 0.0 { return f64::NAN; } if g(a) > 0.0 { return 0.0; }
    for _ in 0..80 { let m = 0.5*(a+b); if g(m) > 0.0 { b = m; } else { a = m; } } 0.5*(a+b)
}

// ---- GEVP mode (2026-12-12): basis {G_s4, G_s10, G_s20, D_s10, D_s20} at p=0, A1++-like.
// G_k = sum_x sum_{ij} 1/2 tr P_ij on k APE steps; D_k = sum_i T_i^2, T_i = sum over the transverse plane of 1/2 tr Polyakov loop along i
// (zero-momentum torelon pair). Connected correlators, GEVP C(t) v = lambda C(t0) v, t0 = 1, jackknife 20 blocks.
fn sym_gevp(a: &Vec<Vec<f64>>, b: &Vec<Vec<f64>>) -> Option<(Vec<f64>, Vec<Vec<f64>>)> { // returns eigenvalues desc, eigenvectors (columns, B-normalised)
    let n = a.len(); let mut l = vec![vec![0.0; n]; n]; // Cholesky B = L L^T
    for i in 0..n { for j in 0..=i { let mut s = b[i][j]; for k in 0..j { s -= l[i][k]*l[j][k]; }
        if i == j { if s <= 0.0 { return None; } l[i][i] = s.sqrt(); } else { l[i][j] = s / l[j][j]; } } }
    let li = { let mut m = vec![vec![0.0; n]; n]; for i in 0..n { m[i][i] = 1.0/l[i][i]; for j in 0..i { let mut s = 0.0; for k in j..i { s += l[i][k]*m[k][j]; } m[i][j] = -s/l[i][i]; } } m };
    let mut c = vec![vec![0.0; n]; n]; // C = Li A Li^T
    for i in 0..n { for j in 0..n { let mut s = 0.0; for k in 0..n { for q in 0..n { s += li[i][k]*a[k][q]*li[j][q]; } } c[i][j] = s; } }
    let mut v = vec![vec![0.0; n]; n]; for i in 0..n { v[i][i] = 1.0; }
    for _ in 0..100 { let mut off = 0.0; for i in 0..n { for j in 0..n { if i != j { off += c[i][j]*c[i][j]; } } } if off < 1e-30 { break; }
        for p in 0..n { for q in p+1..n { if c[p][q].abs() < 1e-300 { continue; }
            let th = 0.5*(2.0*c[p][q]).atan2(c[q][q]-c[p][p]); let (cs, sn) = (th.cos(), th.sin());
            for k in 0..n { let (x, y) = (c[k][p], c[k][q]); c[k][p] = cs*x - sn*y; c[k][q] = sn*x + cs*y; }
            for k in 0..n { let (x, y) = (c[p][k], c[q][k]); c[p][k] = cs*x - sn*y; c[q][k] = sn*x + cs*y; }
            for k in 0..n { let (x, y) = (v[k][p], v[k][q]); v[k][p] = cs*x - sn*y; v[k][q] = sn*x + cs*y; } } } }
    let mut idx: Vec<usize> = (0..n).collect(); idx.sort_by(|&i, &j| c[j][j].partial_cmp(&c[i][i]).unwrap());
    let ev: Vec<f64> = idx.iter().map(|&i| c[i][i]).collect();
    let vec_: Vec<Vec<f64>> = idx.iter().map(|&i| { (0..n).map(|r| { let mut s = 0.0; for k in 0..n { s += li[k][r]*v[k][i]; } s }).collect() }).collect();
    Some((ev, vec_))
}
fn gevp_mode(a: &[String]) { // args: gevp beta L nmeas seed
    let beta: f64 = a[2].parse().unwrap(); let ls: usize = a[3].parse().unwrap(); let nmeas: usize = a[4].parse().unwrap(); let seed: u64 = a[5].parse().unwrap();
    // optional geometry: T Lx Ly Lz (default L^4); x1 is the 'winding' direction whose length is scanned
    let dd: [usize; 4] = if a.len() >= 10 { [a[6].parse().unwrap(), a[7].parse().unwrap(), a[8].parse().unwrap(), a[9].parse().unwrap()] } else { [ls; 4] };
    let l = dd[0]; let v = dd[0]*dd[1]*dd[2]*dd[3]; let vs = v / l; let mut r = Rng(seed); let su2 = true;
    let mut lat = Lat { l, d: dd, v, u: vec![[1.0, 0.0, 0.0, 0.0]; v*4], su2, nb: vec![] };
    let mut nb = vec![0; v*8]; for s in 0..v { for mu in 0..4 { nb[s*8+mu*2] = lat.sh0(s, mu, 1); nb[s*8+mu*2+1] = lat.sh0(s, mu, -1); } } lat.nb = nb;
    let sweep = |lat: &mut Lat, r: &mut Rng| { lat.update(beta, r, false); for _ in 0..3 { lat.update(beta, r, true); } };
    for _ in 0..400 { sweep(&mut lat, &mut r); }
    let no = 5; let np = l/2 + 1; let t0w = std::time::Instant::now();
    let mut rows: Vec<Vec<f64>> = vec![]; let mut polt = 0.0;
    for _ in 0..nmeas {
        for _ in 0..2 { sweep(&mut lat, &mut r); }
        // temporal Polyakov loop (unsmeared): |spatial average| per config
        let mut pt = 0.0; for s in 0..v { if lat.coord(s)[0] != 0 { continue; } let mut p = [1.0, 0.0, 0.0, 0.0]; let mut x = s; for _ in 0..l { p = qm(&p, lat.lk(x, 0)); x = lat.sh(x, 0, 1); } pt += p[0]; }
        polt += (pt / vs as f64).abs();
        let mut sm = Lat { l, d: dd, v, u: lat.u.clone(), su2, nb: lat.nb.clone() };
        let mut o = vec![vec![0.0; l]; no];
        for step in 1..=20 { sm.u = sm.smear(0.5);
            let (gi, di) = match step { 4 => (Some(0), None), 10 => (Some(1), Some(3)), 20 => (Some(2), None), _ => (None, None) };
            if let Some(k) = gi { for s in 0..v { let t = sm.coord(s)[0]; for (i, j) in [(1usize, 2usize), (1, 3), (2, 3)] { o[k][t] += sm.plaq(s, i, j)[0]; } } }
            if let Some(_k) = di { for d in 1..4 { let mut tt = vec![0.0; l]; let k = if d == 1 { 3 } else { 4 };
                for s in 0..v { let c = sm.coord(s); if c[d] != 0 { continue; } let mut p = [1.0, 0.0, 0.0, 0.0]; let mut x = s; for _ in 0..dd[d] { p = qm(&p, sm.lk(x, d)); x = sm.sh(x, d, 1); } tt[c[0]] += p[0]; }
                for t in 0..l { o[k][t] += tt[t]*tt[t]; } } }
        }
        let mut row = vec![]; for i in 0..no { row.push(o[i].iter().sum::<f64>() / l as f64); }
        for i in 0..no { for j in 0..no { for dt in 0..np { let mut c = 0.0; for t in 0..l { c += o[i][(t+dt)%l]*o[j][t]; } row.push(c / l as f64); } } }
        rows.push(row);
    }
    if let Ok(path) = std::env::var("YM_DUMP") { // raw per-measurement rows for re-analysis (ana mode); header: T, no, np, nrows, Vs
        dump(&path, l, no, np, vs, &[0, 0, 0, 1, 1], &["G_s4", "G_s10", "G_s20", "Dx_s10", "Dyz_s10"], &rows); }
    let cm = |x: &[f64], dt: usize| -> Vec<Vec<f64>> { (0..no).map(|i| (0..no).map(|j| { let a = x[no + (i*no+j)*np + dt]; let b = x[no + (j*no+i)*np + dt]; 0.5*(a+b) - x[i]*x[j] }).collect()).collect() };
    let mut out = format!("# GEVP SU2 b{beta} geom T{}xX{}xY{}xZ{} nmeas", dd[0], dd[1], dd[2], dd[3]) + &format!("={nmeas} seed={seed} wall={:.0}s <|P_t|>={:.4} (L^-3/2 noise level {:.4})\n", t0w.elapsed().as_secs_f64(), polt / nmeas as f64, 1.0/(vs as f64).sqrt());
    let names = ["G_s4", "G_s10", "G_s20", "Dx_s10", "Dyz_s10"];
    // diagonal effective masses
    for i in 0..no { out += &format!("{:6} aE_eff:", names[i]); for dt in 0..np-1 {
        let (m, e) = jack(&rows, 20, &|x| { let c = cm(x, dt); let c1 = cm(x, dt+1); coshmass(c[i][i]/c1[i][i], dt, l) });
        out += &if m.is_finite() && e.is_finite() && e < 0.5*m.abs().max(0.05) { format!(" {dt}:{m:.3}({e:.3})") } else { format!(" {dt}:noise") }; } out += "\n"; }
    // GEVP with t0 = 1 (falls back to t0 = 0 if C(1) not positive)
    for (t0, tag) in [(0usize, "t0=0"), (1usize, "t0=1")] {
        for n in 0..3 { out += &format!("GEVP {tag} state {n} aE_eff:"); for dt in t0+1..np-1 {
            let (m, e) = jack(&rows, 20, &|x| { match (sym_gevp(&cm(x, dt), &cm(x, t0)), sym_gevp(&cm(x, dt+1), &cm(x, t0))) {
                (Some((a1, _)), Some((a2, _))) => coshmass(a1[n]/a2[n], dt, l), _ => f64::NAN } });
            out += &if m.is_finite() && e.is_finite() && e < 0.5*m.abs().max(0.05) { format!(" {dt}:{m:.3}({e:.3})") } else { format!(" {dt}:noise") }; } out += "\n";
            // operator fidelity |(C(t0) v_n)_i| / sqrt(C_ii(t0) * v^T C(t0) v) at dt = t0+1 : 1 = operator i is purely state n
            out += &format!("     fidelity(t={}) ", t0+1); for i in 0..no {
                let (f, e) = jack(&rows, 20, &|x| { let b = cm(x, t0); match sym_gevp(&cm(x, t0+1), &b) { Some((_, vs)) => { let w = &vs[n];
                    let z: f64 = (0..no).map(|k| b[i][k]*w[k]).sum(); let nn: f64 = (0..no).map(|p| (0..no).map(|q| w[p]*b[p][q]*w[q]).sum::<f64>()).sum(); (z*z/(b[i][i]*nn)).sqrt() } None => f64::NAN } });
                out += &format!(" {}={f:.2}({e:.2})", names[i]); } out += "\n"; }
    }
    print!("{out}");
}

// ---- ana mode (2026-12-12): re-analysis of dumped GEVP rows with background filters (arXiv:2504.09120 idea).
// raw : C(t)                       E from cosh(M(t-h)) ratio            (h = T/2)
// mid : C(t) - C(h)                E from (cosh(M(t-h)) - 1) ratio      (removes any t-independent constant B)
// diff: -(C(t+1) - C(t-1))/2       E from sinh(M(t-h)) ratio            (removes B)
// States are labelled by fidelity (G-like vs D-like), not by eigenvalue order. Unfiltered output is always printed first.
fn solve_m(r: f64, f: &dyn Fn(f64) -> f64) -> f64 { // f(M) - r, increasing in M; bisection on (1e-6, 8)
    if !r.is_finite() { return f64::NAN; } let (mut a, mut b) = (1e-6, 8.0);
    if (f(a) - r) > 0.0 || (f(b) - r) < 0.0 { return f64::NAN; }
    for _ in 0..80 { let m = 0.5*(a+b); if f(m) - r > 0.0 { b = m; } else { a = m; } } 0.5*(a+b)
}

// ---- spec mode (2026-12-12): geometry-resolved spectroscopy, symmetry-separated basis. args: spec beta nmeas seed T Lx Ly Lz
// neutral: G_s4,G_s10,G_s20 (contractible), Dx_r0/1/2 (torelon pair along x, transverse separation r in y and z, averaged),
// Dx_all = (sum P_x)^2, Dyz_all = (sum P_y)^2 + (sum P_z)^2, GG = (G_s10 - g_ref)^2 (two-glueball); charged (separate sector): Qx, Qy, Qz = sum P_d.
fn spec_mode(a: &[String]) {
    let beta: f64 = a[2].parse().unwrap(); let nmeas: usize = a[3].parse().unwrap(); let seed: u64 = a[4].parse().unwrap();
    let dd: [usize; 4] = [a[5].parse().unwrap(), a[6].parse().unwrap(), a[7].parse().unwrap(), a[8].parse().unwrap()];
    let l = dd[0]; let v = dd[0]*dd[1]*dd[2]*dd[3]; let vs = v / l; let mut r = Rng(seed); let su2 = true;
    let mut lat = Lat { l, d: dd, v, u: vec![[1.0, 0.0, 0.0, 0.0]; v*4], su2, nb: vec![] };
    let mut nb = vec![0; v*8]; for s in 0..v { for mu in 0..4 { nb[s*8+mu*2] = lat.sh0(s, mu, 1); nb[s*8+mu*2+1] = lat.sh0(s, mu, -1); } } lat.nb = nb;
    let sweep = |lat: &mut Lat, r: &mut Rng| { lat.update(beta, r, false); for _ in 0..3 { lat.update(beta, r, true); } };
    for _ in 0..400 { sweep(&mut lat, &mut r); }
    let names = ["G_s4", "G_s10", "G_s20", "Dx_r0", "Dx_r1", "Dx_r2", "Dx_all", "Dyz_all", "GG_s10", "Qx", "Qy", "Qz"];
    let cls = [0usize, 0, 0, 1, 1, 1, 1, 1, 2, 3, 3, 3]; let no = names.len(); let np = l/2 + 1;
    let t0w = std::time::Instant::now(); let mut rows: Vec<Vec<f64>> = vec![]; let mut polt = 0.0; let mut gref = f64::NAN;
    for _ in 0..nmeas {
        for _ in 0..2 { sweep(&mut lat, &mut r); }
        let mut pt = 0.0; for s in 0..v { if lat.coord(s)[0] != 0 { continue; } let mut p = [1.0, 0.0, 0.0, 0.0]; let mut x = s; for _ in 0..l { p = qm(&p, lat.lk(x, 0)); x = lat.sh(x, 0, 1); } pt += p[0]; }
        polt += (pt / vs as f64).abs();
        let mut sm = Lat { l, d: dd, v, u: lat.u.clone(), su2, nb: lat.nb.clone() };
        let mut o = vec![vec![0.0; l]; no];
        for step in 1..=20 { sm.u = sm.smear(0.5);
            let gi = match step { 4 => Some(0), 10 => Some(1), 20 => Some(2), _ => None };
            if let Some(k) = gi { for s in 0..v { let t = sm.coord(s)[0]; for (i, j) in [(1usize, 2usize), (1, 3), (2, 3)] { o[k][t] += sm.plaq(s, i, j)[0]; } } }
            if step == 10 { for d in 1..4 {
                // Polyakov loop field along d on each (t, transverse) point: store by site with c[d]==0
                let mut pf = vec![0.0; v];
                for s in 0..v { let c = sm.coord(s); if c[d] != 0 { continue; } let mut p = [1.0, 0.0, 0.0, 0.0]; let mut x = s; for _ in 0..dd[d] { p = qm(&p, sm.lk(x, d)); x = sm.sh(x, d, 1); } pf[s] = p[0]; }
                let mut tot = vec![0.0; l];
                for s in 0..v { let c = sm.coord(s); if c[d] != 0 { continue; } tot[c[0]] += pf[s];
                    if d == 1 { for rr in 0..3usize { let mut acc = 0.0; let mut cnt = 0.0;
                        for e in [2usize, 3] { let mut y = s; for _ in 0..rr { y = sm.sh(y, e, 1); } acc += pf[s]*pf[y]; cnt += 1.0; }
                        o[3+rr][c[0]] += acc / cnt; } } }
                for t in 0..l { if d == 1 { o[6][t] += tot[t]*tot[t]; } else { o[7][t] += tot[t]*tot[t]; } o[8+d][t] += tot[t]; }
            } }
        }
        if gref.is_nan() { gref = o[1].iter().sum::<f64>() / l as f64; }
        for t in 0..l { o[8][t] = (o[1][t] - gref).powi(2); }
        let mut row = vec![]; for i in 0..no { row.push(o[i].iter().sum::<f64>() / l as f64); }
        for i in 0..no { for j in 0..no { for dt in 0..np { let mut c = 0.0; for t in 0..l { c += o[i][(t+dt)%l]*o[j][t]; } row.push(c / l as f64); } } }
        rows.push(row);
    }
    println!("# SPEC SU2 b{beta} geom T{}xX{}xY{}xZ{} nmeas={nmeas} seed={seed} wall={:.0}s <|P_t|>={:.4} (noise level Vs^-1/2 = {:.4})",
        dd[0], dd[1], dd[2], dd[3], t0w.elapsed().as_secs_f64(), polt / nmeas as f64, 1.0/(vs as f64).sqrt());
    if let Ok(path) = std::env::var("YM_DUMP") { dump(&path, l, no, np, vs, &cls, &names, &rows); }
    let nm: Vec<String> = names.iter().map(|x| x.to_string()).collect();
    ana_core(&rows, l, no, np, vs, &cls, &nm);
}
fn dump(path: &str, l: usize, no: usize, np: usize, vs: usize, cls: &[usize], names: &[&str], rows: &Vec<Vec<f64>>) {
    // format v2: u64 [2, T, no, np, nrows, Vs], u64 class[no] (0 G, 1 neutral torelon pair, 2 two-glueball, 3 charged single torelon),
    // names as one '|'-separated line prefixed by its u64 length, then f64 rows (no slice means, no*no*np correlator sums)
    let mut b: Vec<u8> = vec![]; for h in [2, l, no, np, rows.len(), vs] { b.extend_from_slice(&(h as u64).to_le_bytes()); }
    for c in cls { b.extend_from_slice(&(*c as u64).to_le_bytes()); }
    let nm = names.join("|"); b.extend_from_slice(&(nm.len() as u64).to_le_bytes()); b.extend_from_slice(nm.as_bytes());
    for r in rows { for x in r { b.extend_from_slice(&x.to_le_bytes()); } } std::fs::write(path, b).unwrap();
}
fn ana_mode(a: &[String]) {
    let b = std::fs::read(&a[2]).unwrap(); let u = |k: usize| u64::from_le_bytes(b[k*8..k*8+8].try_into().unwrap()) as usize;
    assert_eq!(u(0), 2, "dump format v2 expected");
    let (l, no, np, nr, vs) = (u(1), u(2), u(3), u(4), u(5)); let cls: Vec<usize> = (0..no).map(|i| u(6+i)).collect();
    let nl = u(6+no); let o0 = 8*(7+no); let names: Vec<String> = std::str::from_utf8(&b[o0..o0+nl]).unwrap().split('|').map(|x| x.to_string()).collect();
    let w = no + no*no*np; let base = o0 + nl;
    let rows: Vec<Vec<f64>> = (0..nr).map(|r| (0..w).map(|k| { let o = base + (r*w + k)*8; f64::from_le_bytes(b[o..o+8].try_into().unwrap()) }).collect()).collect();
    println!("# ana {} rows={nr} T={l} ops={no} Vs={vs} jackknife=20 blocks (identical blocks for every method)", a[2]);
    ana_core(&rows, l, no, np, vs, &cls, &names);
}
fn ana_core(rows: &Vec<Vec<f64>>, l: usize, no: usize, np: usize, vs: usize, cls: &[usize], names: &[String]) {
    let h = l / 2; let hf = h as f64;
    let inj: f64 = std::env::var("YM_INJECT_B").ok().and_then(|v| v.parse().ok()).unwrap_or(0.0);
    let cm = |x: &[f64], dt: usize| -> Vec<Vec<f64>> { let dt = if dt > h { l - dt } else { dt };
        let c0 = |i: usize| x[no+(i*no+i)*np] - x[i]*x[i];
        (0..no).map(|i| (0..no).map(|j| 0.5*(x[no+(i*no+j)*np+dt] + x[no+(j*no+i)*np+dt]) - x[i]*x[j] + inj*(c0(i)*c0(j)).sqrt()).collect()).collect() };
    let neu: Vec<usize> = (0..no).filter(|&i| cls[i] != 3).collect(); let nn = neu.len();
    let sub = |m: Vec<Vec<f64>>| -> Vec<Vec<f64>> { neu.iter().map(|&i| neu.iter().map(|&j| m[i][j]).collect()).collect() };
    let filt = |x: &[f64], f: usize, t: usize| -> Vec<Vec<f64>> { sub(match f {
        0 => cm(x, t),
        1 => { let (c, m) = (cm(x, t), cm(x, h)); (0..no).map(|i| (0..no).map(|j| c[i][j] - m[i][j]).collect()).collect() }
        _ => { let (p, q) = (cm(x, t+1), cm(x, t-1)); (0..no).map(|i| (0..no).map(|j| -(p[i][j] - q[i][j])/2.0).collect()).collect() } }) };
    // single-state response of each filter, normalised to the raw correlator at t=0
    let resp = |f: usize, e: f64, t: usize| -> f64 { let sfn = |t: f64| (e*(t-hf)).cosh() / (e*hf).cosh(); let tt = t as f64;
        match f { 0 => sfn(tt), 1 => sfn(tt) - sfn(hf), _ => -(sfn(tt+1.0) - sfn(tt-1.0))/2.0 } };
    let emass = |f: usize, r: f64, t: usize| -> f64 { let tt = t as f64; solve_m(r, &|m: f64| resp(f, m, t) / resp(f, m, t+1)) };
    let fmt = |m: f64, e: f64| if m.is_finite() && e.is_finite() && e < 0.5*m.abs().max(0.05) { format!("{m:.3}({e:.3})") } else { "noise".to_string() };
    let clsname = ["G", "D", "GG", "Q"];
    for (f, tag, t0) in [(0usize, "raw ", 0usize), (1, "mid ", 0), (2, "diff", 1)] {
        let tmax = if f == 0 { h } else { h - 1 };
        let fid = |x: &[f64], n: usize, k: usize| -> f64 { let bm = filt(x, f, t0); match sym_gevp(&filt(x, f, t0+1), &bm) { Some((_, vs_)) => { let v = &vs_[n];
            let z: f64 = (0..nn).map(|q| bm[k][q]*v[q]).sum(); let nrm: f64 = (0..nn).map(|p| (0..nn).map(|q| v[p]*bm[p][q]*v[q]).sum::<f64>()).sum(); (z*z/(bm[k][k]*nrm)).sqrt() } None => f64::NAN } };
        for n in 0..3.min(nn) {
            let fv: Vec<(f64, f64)> = (0..nn).map(|k| jack(rows, 20, &|x| fid(x, n, k))).collect();
            let mut best = [0.0f64; 3]; for k in 0..nn { let c = cls[neu[k]]; if fv[k].0.is_finite() && fv[k].0 > best[c] { best[c] = fv[k].0; } }
            let top = (0..3).max_by(|&p, &q| best[p].partial_cmp(&best[q]).unwrap()).unwrap();
            let second = (0..3).filter(|&c| c != top).map(|c| best[c]).fold(0.0, f64::max);
            let lab = if best[top] > second + 0.2 { format!("{}-like", clsname[top]) } else { "mixed".to_string() };
            let mut line = format!("{tag} state {n} [{lab:7}] fid G={:.2} D={:.2} GG={:.2} aE:", best[0], best[1], best[2]);
            for t in t0+1..tmax { let (m, e) = jack(rows, 20, &|x| { match (sym_gevp(&filt(x, f, t), &filt(x, f, t0)), sym_gevp(&filt(x, f, t+1), &filt(x, f, t0))) {
                (Some((a1, _)), Some((a2, _))) => emass(f, a1[n]/a2[n], t), _ => f64::NAN } }); line += &format!(" {t}:{}", fmt(m, e)); }
            if f == 0 { // weight per spatial volume |Z_kn|^2/Vs at t0=0 for the first G and first D operator
                let zw = |k: usize| jack(rows, 20, &|x| { let bm = sub(cm(x, 0)); match sym_gevp(&sub(cm(x, 1)), &bm) { Some((_, vs_)) => { let v = &vs_[n];
                    let z: f64 = (0..nn).map(|q| bm[k][q]*v[q]).sum(); let nrm: f64 = (0..nn).map(|p| (0..nn).map(|q| v[p]*bm[p][q]*v[q]).sum::<f64>()).sum(); z*z/nrm/vs as f64 } None => f64::NAN } });
                let kg = (0..nn).find(|&k| cls[neu[k]] == 0).unwrap(); let kd = (0..nn).find(|&k| cls[neu[k]] == 1).unwrap();
                let (zg, eg) = zw(kg); let (zd, ed) = zw(kd); line += &format!("  |Z|^2/Vs: {}={zg:.3e}({eg:.1e}) {}={zd:.3e}({ed:.1e})", names[neu[kg]], names[neu[kd]]); }
            println!("{line}");
        }
    }
    // charged sector (single torelons), separate: diagonal cosh effective masses
    for i in (0..no).filter(|&i| cls[i] == 3) { let mut line = format!("charged {:8} aE:", names[i]);
        for t in 0..h { let (m, e) = jack(rows, 20, &|x| { let c = cm(x, t); let c1 = cm(x, t+1); coshmass(c[i][i]/c1[i][i], t, l) }); line += &format!(" {t}:{}", fmt(m, e)); }
        println!("{line}"); }
    // constant-background estimate per diagonal neutral operator
    for &i in &neu { let (bf, be) = jack(rows, 20, &|x| { let c = |t: usize| cm(x, t)[i][i];
        let m = emass(1, (c(h-2) - c(h)) / (c(h-1) - c(h)), h-2); let aa = (c(h-1) - c(h)) / ((m*1.0).cosh() - 1.0); (c(h) - aa) / c(0) });
        println!("background B/C(0) {:8} = {bf:.4} ({be:.4})", names[i]); }
    // filter-response audit and detection limits: smallest relative weight w (of C(0)) of a single state at energy E
    // that would exceed 2 sigma of the filtered diagonal correlator at some t (best t), per filter, for the first G operator
    let k0 = neu[0]; println!("detection limit w_min(E) for {} (2 sigma, best t; response factor at t=1 in brackets):", names[k0]);
    for e in [0.001, 0.01, 0.1, 0.5, 0.93] { let mut line = format!("  E={e:<5}");
        for (f, tag) in [(0usize, "raw"), (1, "mid"), (2, "diff")] { let mut wmin = f64::INFINITY;
            for t in (if f == 2 { 1 } else { 0 })..(if f == 0 { h + 1 } else { h }) {
                let (_, sg) = jack(rows, 20, &|x| { let m = match f { 0 => cm(x, t), 1 => { let (c, mm) = (cm(x, t), cm(x, h)); (0..no).map(|i| (0..no).map(|j| c[i][j]-mm[i][j]).collect()).collect() },
                    _ => { let (p, q) = (cm(x, t+1), cm(x, t-1)); (0..no).map(|i| (0..no).map(|j| -(p[i][j]-q[i][j])/2.0).collect()).collect() } }; m[k0][k0] });
                let c0 = jack(rows, 20, &|x| cm(x, 0)[k0][k0]).0; let r = resp(f, e, t).abs(); if r > 0.0 { wmin = wmin.min(2.0*sg/(c0*r)); } }
            line += &format!("  {tag}: w_min={wmin:.2e} [H={:.2e}]", resp(f, e, 1).abs()); }
        println!("{line}"); }
    println!("note: a t-independent constant and an E->0 state have identical shape on a periodic lattice; mid/diff remove both. Only T-variation separates them.");
}
fn main() {
    let a: Vec<String> = std::env::args().collect();
    if a[1] == "flow" { flow_mode(&a); return; }
    if a[1] == "gevp" { gevp_mode(&a); return; }
    if a[1] == "ana" { ana_mode(&a); return; }
    if a[1] == "spec" { spec_mode(&a); return; }
    if a[1] == "emt" { emt_mode(&a); return; }
    let su2 = a[1] == "su2"; let beta: f64 = a[2].parse().unwrap(); let l: usize = a[3].parse().unwrap();
    let nmeas: usize = a[4].parse().unwrap(); let seed: u64 = a[5].parse().unwrap(); 
    let v = l*l*l*l; let mut r = Rng(seed);
    let mut lat = Lat { l, d: [l; 4], v, u: vec![[1.0, 0.0, 0.0, 0.0]; v*4], su2, nb: vec![] };
    let mut nb = vec![0; v*8]; for s in 0..v { for mu in 0..4 { nb[s*8+mu*2] = lat.sh0(s, mu, 1); nb[s*8+mu*2+1] = lat.sh0(s, mu, -1); } } lat.nb = nb;
    let nor = if su2 { 3 } else { 0 }; let skip = if su2 { 2 } else { 5 };
    let sweep = |lat: &mut Lat, r: &mut Rng| { lat.update(beta, r, false); for _ in 0..nor { lat.update(beta, r, true); } };
    for _ in 0..400 { sweep(&mut lat, &mut r); }
    let kp = 2.0*std::f64::consts::PI / l as f64; let t0w = std::time::Instant::now();
    // row layout per measurement: G re/im n=0..2 (6L), B re/im n=0..2 (6L), Pol re/im (2L)
    let mut rows: Vec<Vec<f64>> = vec![]; let mut plaq = 0.0;
    for m in 0..nmeas {
        for _ in 0..skip { sweep(&mut lat, &mut r); }
        let mut sm = Lat { l, d: [l; 4], v, u: lat.u.clone(), su2, nb: lat.nb.clone() };
        for _ in 0..10 { sm.u = sm.smear(0.5); }
        let mut row = vec![0.0; 14*l];
        for s in 0..v { let c = lat.coord(s); let t = c[0];
            for (i, j) in [(1usize, 2usize), (1, 3), (2, 3)] { let p = sm.plaq(s, i, j);
                for n in 0..3 { let ph = kp*(n*c[1]) as f64; row[(2*n)*l+t] += p[0]*ph.cos(); row[(2*n+1)*l+t] += p[0]*ph.sin();
                    if i == 1 && j == 2 { row[(6+2*n)*l+t] += p[3]*ph.cos(); row[(7+2*n)*l+t] += p[3]*ph.sin(); } } }
            if c[1] == 0 { let mut p = [1.0, 0.0, 0.0, 0.0]; let mut x = s; for _ in 0..l { p = qm(&p, sm.lk(x, 1)); x = sm.sh(x, 1, 1); }
                row[12*l+t] += p[0]; if !su2 { row[13*l+t] += p[3]; } } }
        plaq += lat.energy() / 24.0;
        rows.push(row);
    }
    let name = format!("{}_b{}_L{}", if su2 { "SU2" } else { "U1" }, beta, l);
    let mut out = format!("# {name} nmeas={nmeas} skip={skip} seed={seed} wall={:.0}s plaq_defect={:.5}\n", t0w.elapsed().as_secs_f64(), plaq / nmeas as f64);
    // correlators: channel ch at offset blocks (re, im); C(dt) = 1/L sum_t0 [re re + im im] - |mean|^2 (only n=0 subtracted)
    // second moments need product rows: extend rows by products for the jackknife
    let chans: Vec<(&str, usize, bool)> = vec![("G n=0", 0, true), ("G n=1", 2*l, false), ("G n=2", 4*l, false),
        ("B n=1", 8*l, false), ("B n=2", 10*l, false), ("Pol", 12*l, true)];
    let ext: Vec<Vec<f64>> = rows.iter().map(|m| { let mut e = m.clone();
        for &(_, off, _) in &chans { for dt in 0..=l/2 { let mut c = 0.0; for t in 0..l { let t2 = (t+dt)%l; c += m[off+t2]*m[off+t] + m[off+l+t2]*m[off+l+t]; } e.push(c / l as f64); } }
        // 3-point on G n=0: <dG(t0+t1+t2) dG(t0+t1) dG(t0)> raw sums (centred later via means of row block), t1=1, t2=0..L/2
        for t2 in 0..=l/2 { let mut c = 0.0; for t in 0..l { c += m[(t+1+t2)%l]*m[(t+1)%l]*m[t]; } e.push(c / l as f64); }
        e }).collect();
    let np = l/2 + 1; let base = 14*l;
    for (ci, &(nm, off, sub)) in chans.iter().enumerate() {
        if nm.starts_with('B') && su2 { continue; }
        let cf = |x: &[f64], dt: usize| -> f64 { let mut c = x[base + ci*np + dt];
            if sub { let (mut mr, mut mi) = (0.0, 0.0); for t in 0..l { mr += x[off+t]; mi += x[off+l+t]; } c -= (mr*mr + mi*mi) / (l*l) as f64; } c };
        out += &format!("{nm:6} C(t):"); for dt in 0..np { let (c, e) = jack(&ext, 20, &|x| cf(x, dt)); out += &format!(" {c:.4e}({e:.1e})"); } out += "\n";
        out += &format!("{nm:6} aE_eff(t):"); for dt in 0..np-1 {
            let (mm, e) = jack(&ext, 20, &|x| coshmass(cf(x, dt) / cf(x, dt+1), dt, l));
            if mm.is_finite() && e.is_finite() && e < 0.5*mm.abs().max(0.05) { out += &format!(" {dt}:{mm:.3}({e:.3})"); } else { out += &format!(" {dt}:noise"); } }
        out += "\n";
    }
    // 3-point connected: k3 = <abc> - <a><bc> - ... ; time-translation averaged with slice means mu = mean G n=0 per slice
    let c3 = |x: &[f64], t2: usize| -> f64 { let mu = (0..l).map(|t| x[t]).sum::<f64>() / l as f64;
        let c2 = |d: usize| x[base + d.min(l - d)]; // G n=0 unsubtracted two-point, symmetric
        x[base + chans.len()*np + t2] - mu*(c2(t2) + c2(1) + c2(1+t2)) + 2.0*mu*mu*mu };
    out += "G3pt(t1=1,t2) aE_eff(t2):"; for t2 in 0..np-1 {
        let (mm, e) = jack(&ext, 20, &|x| { let q = c3(x, t2) / c3(x, t2+1); if q > 1.0 { q.ln() } else { f64::NAN } });
        if mm.is_finite() && e.is_finite() && e < 0.5*mm.abs().max(0.05) { out += &format!(" {t2}:{mm:.3}({e:.3})"); } else { out += &format!(" {t2}:noise"); } }
    out += "\n";
    print!("{out}");
}

// ---- YM-MECH-001 EMT mode (2026-12-12). Diagnostic only (EMPIRICAL). args: emt su2|u1 beta nmeas seed T Lx Ly Lz
// Gauge-invariant clover EMT T_mn = sum_a [sum_al f_mal f_nal - 1/4 d_mn sum f_ab^2], f = vec(clover)/4, on links after
// YM_EMT_SM (default 2) 4D APE steps (c=0.15). Index 0 = Euclidean time. Feynman-Hellmann: rho_i = R_ii/R_00 = dlnE/dlnL_i.
// Forward 3pt (cumulant, vacuum-subtracted) for G (p=0, 10 spatial APE) and charged torelon Qx; off-forward G(0)->G(e_k)
// with T at Delta=e_k: rho_T = R_trans/(-R_00) = (t D/2)/(2P0^2 A + |Delta|^2 D/2)  =>  D/A = 4 rho P0^2/(t - rho |Delta|^2).
impl Lat {
    fn smear4(&self, c: f64) -> Vec<Q> { let mut out = self.u.clone();
        for s in 0..self.v { for mu in 0..4 { let st = qc(&self.staple(s, mu)); let mut a = self.u[s*4+mu];
            for k in 0..4 { a[k] += c*st[k]; } let n = qn(&a); out[s*4+mu] = [a[0]/n, a[1]/n, a[2]/n, a[3]/n]; } } out }
    fn clov(&self, s: usize, mu: usize, nu: usize) -> [f64; 3] { // vec part of the 4 CCW leaves / 4
        let sm = self.sh(s, mu, -1); let sn = self.sh(s, nu, -1); let smn = self.sh(sm, nu, -1);
        let p1 = self.plaq(s, mu, nu);
        let p2 = qm(&qm(&qm(self.lk(s, nu), &qc(self.lk(self.sh(sm, nu, 1), mu))), &qc(self.lk(sm, nu))), self.lk(sm, mu));
        let p3 = qm(&qm(&qm(&qc(self.lk(sm, mu)), &qc(self.lk(smn, nu))), self.lk(smn, mu)), self.lk(sn, nu));
        let p4 = qm(&qm(&qm(&qc(self.lk(sn, nu)), self.lk(sn, mu)), self.lk(self.sh(sn, mu, 1), nu)), &qc(self.lk(s, mu)));
        [(p1[1]+p2[1]+p3[1]+p4[1])/4.0, (p1[2]+p2[2]+p3[2]+p4[2])/4.0, (p1[3]+p2[3]+p3[3]+p4[3])/4.0]
    }
    fn tdiag(&self, s: usize) -> [f64; 4] { // T_00, T_11, T_22, T_33 at site s
        let mut f = [[[0.0; 3]; 4]; 4];
        for mu in 0..4 { for nu in mu+1..4 { let c = self.clov(s, mu, nu); f[mu][nu] = c; f[nu][mu] = [-c[0], -c[1], -c[2]]; } }
        let mut tot = 0.0; for m in 0..4 { for n in 0..4 { for a in 0..3 { tot += f[m][n][a]*f[m][n][a]; } } }
        let mut t = [0.0; 4]; for m in 0..4 { let mut x = 0.0; for al in 0..4 { for a in 0..3 { x += f[m][al][a]*f[m][al][a]; } } t[m] = x - 0.25*tot; } t
    }
}
fn emt_mode(a: &[String]) {
    let su2 = a[2] == "su2"; let beta: f64 = a[3].parse().unwrap(); let nmeas: usize = a[4].parse().unwrap(); let seed: u64 = a[5].parse().unwrap();
    let dd: [usize; 4] = [a[6].parse().unwrap(), a[7].parse().unwrap(), a[8].parse().unwrap(), a[9].parse().unwrap()];
    let nsm: usize = std::env::var("YM_EMT_SM").ok().and_then(|v| v.parse().ok()).unwrap_or(2);
    let l = dd[0]; let v = dd[0]*dd[1]*dd[2]*dd[3]; let mut r = Rng(seed); let h = l/2;
    let mut lat = Lat { l, d: dd, v, u: vec![[1.0, 0.0, 0.0, 0.0]; v*4], su2, nb: vec![] };
    let mut nb = vec![0; v*8]; for s in 0..v { for mu in 0..4 { nb[s*8+mu*2] = lat.sh0(s, mu, 1); nb[s*8+mu*2+1] = lat.sh0(s, mu, -1); } } lat.nb = nb;
    let nor = if su2 { 3 } else { 0 }; let skip = if su2 { 2 } else { 5 };
    let sweep = |lat: &mut Lat, r: &mut Rng| { lat.update(beta, r, false); for _ in 0..nor { lat.update(beta, r, true); } };
    for _ in 0..400 { sweep(&mut lat, &mut r); }
    // row layout
    let nd = l; let n3 = (h+1)*(h+1);
    let o_m = 0; /* mG, mQ, mT[4] */ let o_c2 = 6; /* C2 G0, Gp, Q : 3*nd */ let o_x = o_c2 + 3*nd; /* XG[4][nd], XQ[4][nd] */
    let o_t = o_x + 8*nd; /* TG[4][n3], TQ[4][n3] */ let o_y = o_t + 8*n3; /* YP[3][nd] */ let o_f = o_y + 3*nd; /* OF[3][n3] */
    let w = o_f + 3*n3; let ix = |ts: usize, tau: usize| ts*(h+1) + tau;
    let mut rows: Vec<Vec<f64>> = vec![]; let t0w = std::time::Instant::now();
    let tp = 2.0*std::f64::consts::PI;
    for _ in 0..nmeas {
        for _ in 0..skip { sweep(&mut lat, &mut r); }
        // EMT on 4D-smeared links
        let mut sm4 = Lat { l, d: dd, v, u: lat.u.clone(), su2, nb: lat.nb.clone() };
        for _ in 0..nsm { sm4.u = sm4.smear4(0.15); }
        let mut tf = vec![[0.0f64; 4]; l]; // Delta=0
        let mut tq = vec![[[(0.0f64, 0.0f64); 3]; 3]; l]; // [t][k][comp: 00, kk, trans]
        for s in 0..v { let c = sm4.coord(s); let td = sm4.tdiag(s); let t = c[0];
            for m in 0..4 { tf[t][m] += td[m]; }
            for k in 0..3 { let ph = tp * c[k+1] as f64 / dd[k+1] as f64; let (cs, sn) = (ph.cos(), ph.sin());
                let tr = 0.5*(td[1] + td[2] + td[3] - td[k+1]);
                for (j, val) in [td[0], td[k+1], tr].iter().enumerate() { tq[t][k][j].0 += val*cs; tq[t][k][j].1 += val*sn; } } }
        // G ops and Qx on spatially smeared links (10 APE steps)
        let mut sm = Lat { l, d: dd, v, u: lat.u.clone(), su2, nb: lat.nb.clone() };
        for _ in 0..10 { sm.u = sm.smear(0.5); }
        let mut g0 = vec![0.0; l]; let mut gp = vec![[(0.0f64, 0.0f64); 3]; l]; let mut q = vec![0.0; l];
        for s in 0..v { let c = sm.coord(s); let t = c[0];
            let g = sm.plaq(s, 1, 2)[0] + sm.plaq(s, 1, 3)[0] + sm.plaq(s, 2, 3)[0]; g0[t] += g;
            for k in 0..3 { let ph = tp * c[k+1] as f64 / dd[k+1] as f64; gp[t][k].0 += g*ph.cos(); gp[t][k].1 += g*ph.sin(); }
            if c[1] == 0 { let mut p = [1.0, 0.0, 0.0, 0.0]; let mut x = s; for _ in 0..dd[1] { p = qm(&p, sm.lk(x, 1)); x = sm.sh(x, 1, 1); } q[t] += p[0]; } }
        let mut row = vec![0.0; w]; let lf = l as f64;
        row[o_m] = g0.iter().sum::<f64>()/lf; row[o_m+1] = q.iter().sum::<f64>()/lf;
        for m in 0..4 { row[o_m+2+m] = tf.iter().map(|x| x[m]).sum::<f64>()/lf; }
        for t0 in 0..l { for d in 0..nd { let t1 = (t0+d)%l;
            row[o_c2+d] += g0[t1]*g0[t0]/lf; row[o_c2+2*nd+d] += q[t1]*q[t0]/lf;
            for k in 0..3 { row[o_c2+nd+d] += (gp[t1][k].0*gp[t0][k].0 + gp[t1][k].1*gp[t0][k].1)/(3.0*lf);
                for j in 0..3 { // Re(conj(gp(t1)) * tq(t0))
                    row[o_y+j*nd+d] += (gp[t1][k].0*tq[t0][k][j].0 + gp[t1][k].1*tq[t0][k][j].1)/(3.0*lf); } }
            for m in 0..4 { row[o_x+m*nd+d] += 0.5*(g0[t1]*tf[t0][m] + tf[t1][m]*g0[t0])/lf;
                row[o_x+(4+m)*nd+d] += 0.5*(q[t1]*tf[t0][m] + tf[t1][m]*q[t0])/lf; } }
            for ts in 1..=h { let t1 = (t0+ts)%l; for tau in 0..=ts { let t2 = (t0+tau)%l;
                for m in 0..4 { row[o_t+m*n3+ix(ts, tau)] += g0[t1]*tf[t2][m]*g0[t0]/lf; row[o_t+(4+m)*n3+ix(ts, tau)] += q[t1]*tf[t2][m]*q[t0]/lf; }
                for j in 0..3 { let mut acc = 0.0; for k in 0..3 { acc += gp[t1][k].0*tq[t2][k][j].0 + gp[t1][k].1*tq[t2][k][j].1; }
                    row[o_f+j*n3+ix(ts, tau)] += acc*g0[t0]/(3.0*lf); } } } }
        rows.push(row);
    }
    let vs = v / l; let mut pr = 0.0; let _ = &mut pr;
    println!("# EMT {} b{beta} T{}xX{}xY{}xZ{} nmeas={nmeas} seed={seed} smear4={nsm} wall={:.0}s Vs={vs}", if su2 { "SU2" } else { "U1" },
        dd[0], dd[1], dd[2], dd[3], t0w.elapsed().as_secs_f64());
    // analysis (identical 20 jackknife blocks for every quantity)
    let c2c = |m: &[f64], op: usize, d: usize| -> f64 { let mean = match op { 0 => m[o_m], 2 => m[o_m+1], _ => 0.0 }; m[o_c2+op*nd+d] - mean*mean };
    let kap = |m: &[f64], sec: usize, c: usize, ts: usize, tau: usize| -> f64 { // forward cumulant, sec 0 = G, 1 = Q
        let mo = m[o_m+sec]; let mt = m[o_m+2+c]; let xo = o_x+(4*sec+c)*nd; let c2raw = m[o_c2+2*sec*nd+ts];
        m[o_t+(4*sec+c)*n3+ix(ts, tau)] - m[xo+ts-tau]*mo - m[xo+tau]*mo - c2raw*mt + 2.0*mo*mo*mt };
    let rf = |m: &[f64], sec: usize, c: usize, ts: usize, tau: usize| kap(m, sec, c, ts, tau) / c2c(m, 2*sec, ts);
    for (sec, nm) in [(0usize, "G (p=0, scalar)"), (1, "Qx (charged torelon, p=0)")] {
        let op = 2*sec; let mut line = String::new();
        for t in 1..4.min(h) { let (e, de) = jack(&rows, 20, &|m| (c2c(m, op, t)/c2c(m, op, t+1)).ln()); line += &format!(" t{t}:{e:.3}({de:.3})"); }
        println!("{nm}: aE_eff(log){line}");
        for ts in 2..=5.min(h) { let mut s = format!("  ts={ts}");
            let taus: Vec<usize> = (1..ts).collect();
            let (r0, d0) = jack(&rows, 20, &|m| taus.iter().map(|&tau| rf(m, sec, 0, ts, tau)).sum::<f64>()/taus.len() as f64);
            s += &format!(" R00={r0:.4}({d0:.4})");
            for i in 1..4 { let (x, dx) = jack(&rows, 20, &|m| { let a: f64 = taus.iter().map(|&tau| rf(m, sec, i, ts, tau)).sum(); let b: f64 = taus.iter().map(|&tau| rf(m, sec, 0, ts, tau)).sum(); a/b });
                s += &format!(" rho{i}={x:.3}({dx:.3})"); }
            let (x, dx) = jack(&rows, 20, &|m| { let a: f64 = taus.iter().map(|&tau| (1..4).map(|i| rf(m, sec, i, ts, tau)).sum::<f64>()).sum(); let b: f64 = taus.iter().map(|&tau| rf(m, sec, 0, ts, tau)).sum(); a/b });
            s += &format!(" sum_rho={x:.3}({dx:.3})"); println!("{s}"); } }
    // off-forward G(0) -> G(e_k), T at Delta = e_k
    let dl = { let mut x = 0.0; for k in 1..4 { x += (2.0*(std::f64::consts::PI/dd[k] as f64).sin()).powi(2); } x/3.0 }; // lattice |Delta|^2 (avg)
    let rof = |m: &[f64], j: usize, ts: usize, tau: usize| -> f64 {
        let k3 = m[o_f+j*n3+ix(ts, tau)] - m[o_y+j*nd+ts-tau]*m[o_m];
        let c0 = |d: usize| c2c(m, 0, d); let cp = |d: usize| c2c(m, 1, d);
        k3/cp(ts) * (c0(ts-tau)*cp(tau)*cp(ts)/(cp(ts-tau)*c0(tau)*c0(ts))).abs().sqrt() };
    println!("off-forward G(0)->G(e_k), Delta^2_lat={dl:.4}; rho_T = R_trans/(-R_00), D/A = 4 rho P0^2/(t - rho Delta^2), t=(E'-m)^2-Delta^2");
    for ts in 2..=4.min(h) { let taus: Vec<usize> = (1..ts).collect(); let mut s = format!("  ts={ts}");
        for (j, nm) in [(0usize, "R00"), (1, "Rlong"), (2, "Rtrans")] { let (x, dx) = jack(&rows, 20, &|m| taus.iter().map(|&tau| rof(m, j, ts, tau)).sum::<f64>()/taus.len() as f64);
            s += &format!(" {nm}={x:.4}({dx:.4})"); }
        let (x, dx) = jack(&rows, 20, &|m| { let a: f64 = taus.iter().map(|&tau| rof(m, 2, ts, tau)).sum(); let b: f64 = taus.iter().map(|&tau| rof(m, 0, ts, tau)).sum(); -a/b });
        let (da, dda) = jack(&rows, 20, &|m| { let a: f64 = taus.iter().map(|&tau| rof(m, 2, ts, tau)).sum(); let b: f64 = taus.iter().map(|&tau| rof(m, 0, ts, tau)).sum(); let rho = -a/b;
            let mm = (c2c(m, 0, 1)/c2c(m, 0, 2)).ln(); let ep = (mm*mm + dl).sqrt(); let p0 = 0.5*(mm+ep); let tt = (ep-mm).powi(2) - dl; 4.0*rho*p0*p0/(tt - rho*dl) });
        s += &format!(" rho_T={x:.3}({dx:.3}) D/A={da:.2}({dda:.2}) |D/A|_2sigma<={:.2}", da.abs()+2.0*dda); println!("{s}"); }
}
