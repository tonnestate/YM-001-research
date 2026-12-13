// T164f: Satz 99/100 cluster criterion for an SU(2) (S^3) chain, general (non-collinear) boundaries, N = 2 or 3 sites.
// Chain H = -beta sum x_i0 - k sum x_i.x_{i+1}; cluster sites 0..N-1, fixed boundary unit vectors zl (left of 0), zr (right of N-1).
// Ground-state transform S = sum_i (-Lap_i) + W, W = sum_i |grad_i H|^2/4 - Lap_i H/2. For H_i = -G_i.x_i (linear):
// |grad_i H|^2 = |G_i|^2 - (G_i.x_i)^2, Lap_i H = 3 G_i.x_i, Hess_i H = (G_i.x_i) g, Ric = 2.
// V_c = 2 + G_c.x_c - deg(c) k  (deg = 2 in the chain). r = lambda0(S + V_c) - lambda0(S).
// Basis per site: chi_a = p_a(x) e^{b x0/2}, p polynomial deg <= D, orthonormalised in L^2(dvol S^3). Ritz (upper estimates).
use std::f64::consts::PI;

fn jacobi(a: &mut Vec<f64>, n: usize) -> (Vec<f64>, Vec<f64>) {
    let mut v = vec![0.0; n * n]; for i in 0..n { v[i * n + i] = 1.0; }
    for _ in 0..100 {
        let mut off = 0.0; for i in 0..n { for j in 0..n { if i != j { off += a[i * n + j].powi(2); } } }
        if off < 1e-26 { break; }
        for p in 0..n { for q in p + 1..n { let apq = a[p * n + q]; if apq.abs() < 1e-300 { continue; }
            let th = (a[q * n + q] - a[p * n + p]) / (2.0 * apq);
            let t = if th == 0.0 { 1.0 } else { th.signum() / (th.abs() + (th * th + 1.0).sqrt()) };
            let c = 1.0 / (t * t + 1.0).sqrt(); let s = t * c;
            for k in 0..n { let (x, y) = (a[k * n + p], a[k * n + q]); a[k * n + p] = c * x - s * y; a[k * n + q] = s * x + c * y; }
            for k in 0..n { let (x, y) = (a[p * n + k], a[q * n + k]); a[p * n + k] = c * x - s * y; a[q * n + k] = s * x + c * y; }
            for k in 0..n { let (x, y) = (v[k * n + p], v[k * n + q]); v[k * n + p] = c * x - s * y; v[k * n + q] = s * x + c * y; } } }
    }
    ((0..n).map(|i| a[i * n + i]).collect(), v)
}

fn gauss_legendre(n: usize) -> (Vec<f64>, Vec<f64>) {
    let mut x = vec![0.0; n]; let mut w = vec![0.0; n];
    for i in 0..n { let mut z = (PI * (i as f64 + 0.75) / (n as f64 + 0.5)).cos();
        for _ in 0..100 { let (mut p0, mut p1) = (1.0, z); for k in 2..=n { let p2 = ((2 * k - 1) as f64 * z * p1 - (k - 1) as f64 * p0) / k as f64; p0 = p1; p1 = p2; }
            let dp = n as f64 * (z * p1 - p0) / (z * z - 1.0); let dz = p1 / dp; z -= dz; if dz.abs() < 1e-15 { break; } }
        let (mut p0, mut p1) = (1.0, z); for k in 2..=n { let p2 = ((2 * k - 1) as f64 * z * p1 - (k - 1) as f64 * p0) / k as f64; p0 = p1; p1 = p2; }
        let dp = n as f64 * (z * p1 - p0) / (z * z - 1.0); x[i] = z; w[i] = 2.0 / ((1.0 - z * z) * dp * dp); }
    (x, w)
}

struct Site { m: usize, k: Vec<f64>, x: Vec<Vec<f64>>, q: Vec<Vec<f64>> } // K (grad), X_c, Q_{cd} (index c*4+d)

fn site_basis(d: usize, b: f64, nq: usize) -> Site {
    // quadrature: u = cos psi Gauss-Chebyshev-U, t = cos theta Gauss-Legendre, phi uniform
    let nu = nq; let (tx, tw) = gauss_legendre(nq); let nphi = 2 * nq;
    let mut pts: Vec<([f64; 4], f64)> = Vec::new();
    for iu in 1..=nu { let a = iu as f64 * PI / (nu as f64 + 1.0); let u = a.cos(); let wu = PI / (nu as f64 + 1.0) * a.sin().powi(2); let su = (1.0 - u * u).sqrt();
        for it in 0..nq { let t = tx[it]; let st = (1.0 - t * t).max(0.0).sqrt();
            for ip in 0..nphi { let ph = 2.0 * PI * ip as f64 / nphi as f64;
                pts.push(([u, su * t, su * st * ph.cos(), su * st * ph.sin()], wu * tw[it] * 2.0 * PI / nphi as f64)); } } }
    let mut mons: Vec<[usize; 4]> = Vec::new();
    for a in 0..=d { for bb in 0..=d - a { for c in 0..=d - a - bb { for e in 0..=d - a - bb - c { mons.push([a, bb, c, e]); } } } }
    let nm = mons.len(); let np = pts.len();
    // values and tangential gradients of chi = mon * e^{b x0 / 2}
    let mut val = vec![0.0; nm * np]; let mut grd = vec![[0.0f64; 4]; nm * np];
    for (pi, (x, _)) in pts.iter().enumerate() { let e = (0.5 * b * x[0]).exp();
        for (mi, m) in mons.iter().enumerate() {
            let pw = |c: usize, k: usize| if k == 0 { 1.0 } else { x[c].powi(k as i32) };
            let p = pw(0, m[0]) * pw(1, m[1]) * pw(2, m[2]) * pw(3, m[3]);
            let mut g = [0.0; 4];
            for c in 0..4 { if m[c] > 0 { let mut mm = *m; mm[c] -= 1; g[c] = m[c] as f64 * pw(0, mm[0]) * pw(1, mm[1]) * pw(2, mm[2]) * pw(3, mm[3]); } }
            g[0] += 0.5 * b * p;
            let xg: f64 = (0..4).map(|c| x[c] * g[c]).sum();
            for c in 0..4 { g[c] = (g[c] - xg * x[c]) * e; }
            val[mi * np + pi] = p * e; grd[mi * np + pi] = g; } }
    let mut gram = vec![0.0; nm * nm];
    for i in 0..nm { for j in i..nm { let s: f64 = (0..np).map(|p| pts[p].1 * val[i * np + p] * val[j * np + p]).sum(); gram[i * nm + j] = s; gram[j * nm + i] = s; } }
    let (ev, evec) = jacobi(&mut gram, nm); let emax = ev.iter().cloned().fold(0.0, f64::max);
    let keep: Vec<usize> = (0..nm).filter(|&i| ev[i] > 1e-11 * emax).collect(); let m = keep.len();
    // orthonormal basis coefficients C[a][mon] = evec[mon, keep_a] / sqrt(ev)
    let coef: Vec<Vec<f64>> = keep.iter().map(|&a| (0..nm).map(|mi| evec[mi * nm + a] / ev[a].sqrt()).collect()).collect();
    let bv: Vec<Vec<f64>> = coef.iter().map(|c| (0..np).map(|p| (0..nm).map(|mi| c[mi] * val[mi * np + p]).sum()).collect()).collect();
    let bg: Vec<Vec<[f64; 4]>> = coef.iter().map(|c| (0..np).map(|p| { let mut g = [0.0; 4]; for mi in 0..nm { for q in 0..4 { g[q] += c[mi] * grd[mi * np + p][q]; } } g }).collect()).collect();
    let mut kk = vec![0.0; m * m]; let mut xx = vec![vec![0.0; m * m]; 4]; let mut qq = vec![vec![0.0; m * m]; 16];
    for a in 0..m { for bb in a..m {
        let mut s = 0.0; let mut sx = [0.0; 4]; let mut sq = [0.0; 16];
        for p in 0..np { let w = pts[p].1; let x = pts[p].0; let vv = w * bv[a][p] * bv[bb][p];
            s += w * (0..4).map(|q| bg[a][p][q] * bg[bb][p][q]).sum::<f64>();
            for c in 0..4 { sx[c] += vv * x[c]; for e in 0..4 { sq[c * 4 + e] += vv * x[c] * x[e]; } } }
        kk[a * m + bb] = s; kk[bb * m + a] = s;
        for c in 0..4 { xx[c][a * m + bb] = sx[c]; xx[c][bb * m + a] = sx[c]; }
        for c in 0..16 { qq[c][a * m + bb] = sq[c]; qq[c][bb * m + a] = sq[c]; } } }
    Site { m, k: kk, x: xx, q: qq }
}

#[derive(Clone, Copy)] enum O { K, X(usize), Q(usize) }
type Term = (f64, Vec<(usize, O)>);

fn mat<'a>(s: &'a Site, o: O) -> &'a [f64] { match o { O::K => &s.k, O::X(c) => &s.x[c], O::Q(c) => &s.q[c] } }

fn apply_site(a: &[f64], m: usize, site: usize, n: usize, v: &[f64], out: &mut [f64]) {
    let inner = m.pow((n - 1 - site) as u32); let outer = m.pow(site as u32);
    for o in 0..outer { for i in 0..inner { for r in 0..m { let mut s = 0.0;
        for c in 0..m { s += a[r * m + c] * v[(o * m + c) * inner + i]; } out[(o * m + r) * inner + i] = s; } } }
}

fn apply(terms: &[Term], s: &Site, n: usize, v: &[f64], out: &mut [f64]) {
    let dim = v.len(); out.iter_mut().for_each(|x| *x = 0.0);
    let mut t1 = vec![0.0; dim]; let mut t2 = vec![0.0; dim];
    for (cf, ops) in terms { t1.copy_from_slice(v);
        for &(site, o) in ops { apply_site(mat(s, o), s.m, site, n, &t1, &mut t2); std::mem::swap(&mut t1, &mut t2); }
        for i in 0..dim { out[i] += cf * t1[i]; } }
}

fn tri_lowest(d: &[f64], e: &[f64]) -> f64 {
    let n = d.len(); let count = |x: f64| { let mut c = 0; let mut q = 1.0; for i in 0..n { q = d[i] - x - if i > 0 { e[i - 1] * e[i - 1] / q } else { 0.0 }; if q == 0.0 { q = 1e-300; } if q < 0.0 { c += 1; } } c };
    let (mut lo, mut hi) = (-1e6, 1e6); for _ in 0..200 { let m = 0.5 * (lo + hi); if count(m) > 0 { hi = m } else { lo = m } } 0.5 * (lo + hi)
}

fn lanczos(terms: &[Term], s: &Site, n: usize, steps: usize) -> f64 {
    let dim = s.m.pow(n as u32);
    let mut q: Vec<f64> = vec![0.0; dim]; q[0] = 1.0; for i in 1..dim { q[i] = 1e-3 * (((i * 7919) % 97) as f64 / 97.0 - 0.5); }
    let nr = q.iter().map(|x| x * x).sum::<f64>().sqrt(); q.iter_mut().for_each(|x| *x /= nr);
    let mut vs: Vec<Vec<f64>> = Vec::new(); let (mut al, mut be) = (Vec::new(), Vec::new()); let mut w = vec![0.0; dim];
    let mut last = f64::MAX;
    for it in 0..steps { vs.push(q.clone()); apply(terms, s, n, &q, &mut w);
        let a: f64 = w.iter().zip(&q).map(|(x, y)| x * y).sum(); al.push(a);
        for _ in 0..2 { for v in &vs { let c: f64 = w.iter().zip(v).map(|(x, y)| x * y).sum(); for i in 0..dim { w[i] -= c * v[i]; } } }
        let b = w.iter().map(|x| x * x).sum::<f64>().sqrt();
        if it % 10 == 9 { let l = tri_lowest(&al, &be); if (l - last).abs() < 1e-9 { return l; } last = l; }
        if b < 1e-12 { break; } be.push(b); q = w.iter().map(|x| x / b).collect(); }
    let e = &be[..al.len() - 1]; tri_lowest(&al, e)
}

// terms of S (= sum -Lap + W) and of V_c for chain cluster with fixed boundaries
fn build_terms(n: usize, beta: f64, k: f64, zl: [f64; 4], zr: [f64; 4], cidx: usize) -> (Vec<Term>, Vec<Term>) {
    let mut t: Vec<Term> = Vec::new();
    for i in 0..n {
        t.push((1.0, vec![(i, O::K)]));
        let mut f = [beta, 0.0, 0.0, 0.0];
        if i == 0 { for c in 0..4 { f[c] += k * zl[c]; } }
        if i == n - 1 { for c in 0..4 { f[c] += k * zr[c]; } }
        let nb: Vec<usize> = [i.wrapping_sub(1), i + 1].iter().cloned().filter(|&j| j < n).collect();
        // |G|^2 / 4
        let f2: f64 = f.iter().map(|x| x * x).sum::<f64>() + k * k * nb.len() as f64;
        t.push((0.25 * f2, vec![]));
        for &j in &nb { for c in 0..4 { if f[c] != 0.0 { t.push((0.25 * 2.0 * k * f[c], vec![(j, O::X(c))])); } } }
        for &j in &nb { for &j2 in &nb { if j != j2 { for c in 0..4 { t.push((0.25 * k * k, vec![(j, O::X(c)), (j2, O::X(c))])); } } } }
        // -(G.x_i)^2 / 4
        for c in 0..4 { for d in 0..4 { let cd = c * 4 + d;
            if f[c] * f[d] != 0.0 { t.push((-0.25 * f[c] * f[d], vec![(i, O::Q(cd))])); }
            for &j in &nb { if f[c] != 0.0 { t.push((-0.25 * 2.0 * k * f[c], vec![(j, O::X(d)), (i, O::Q(cd))])); } }
            for &j in &nb { for &j2 in &nb { let ops = if j == j2 { vec![(j, O::Q(cd)), (i, O::Q(cd))] } else { vec![(j, O::X(c)), (j2, O::X(d)), (i, O::Q(cd))] };
                t.push((-0.25 * k * k, ops)); } } } }
        // -(3/2) G.x_i
        for c in 0..4 { if f[c] != 0.0 { t.push((-1.5 * f[c], vec![(i, O::X(c))])); }
            for &j in &nb { t.push((-1.5 * k, vec![(j, O::X(c)), (i, O::X(c))])); } }
    }
    // V_c = 2 + G_c.x_c - 2k
    let i = cidx; let mut v: Vec<Term> = vec![(2.0 - 2.0 * k, vec![])];
    let mut f = [beta, 0.0, 0.0, 0.0];
    if i == 0 { for c in 0..4 { f[c] += k * zl[c]; } }
    if i == n - 1 { for c in 0..4 { f[c] += k * zr[c]; } }
    for c in 0..4 { if f[c] != 0.0 { v.push((f[c], vec![(i, O::X(c))])); }
        for j in [i.wrapping_sub(1), i + 1] { if j < n { v.push((k, vec![(j, O::X(c)), (i, O::X(c))])); } } }
    (t, v)
}

fn main() {
    let a: Vec<String> = std::env::args().collect();
    let n: usize = a.get(1).and_then(|s| s.parse().ok()).unwrap_or(2);
    let d: usize = a.get(2).and_then(|s| s.parse().ok()).unwrap_or(4);
    let beta: f64 = a.get(3).and_then(|s| s.parse().ok()).unwrap_or(4.0);
    let k: f64 = a.get(4).and_then(|s| s.parse().ok()).unwrap_or(1.0);
    let mode = a.get(5).cloned().unwrap_or("coll".into());
    let b = beta; // site weight e^{b x0/2}
    let s = site_basis(d, b, 2 * d + 10);
    let cidx = if n == 2 { 0 } else { n / 2 };
    let run = |zl: [f64; 4], zr: [f64; 4]| -> (f64, f64) {
        let (t, v) = build_terms(n, beta, k, zl, zr, cidx);
        let e0 = lanczos(&t, &s, n, 300); let mut tv = t.clone(); tv.extend(v); let ev = lanczos(&tv, &s, n, 300); (e0, ev - e0) };
    println!("su2_cluster N={n} D={d} m={} beta={beta} k={k} mode={mode}", s.m);
    if mode == "coll" {
        let mut rmin = f64::MAX;
        for &sl in &[1.0, -1.0] { for &sr in &[1.0, -1.0] {
            let (e0, r) = run([sl, 0.0, 0.0, 0.0], [sr, 0.0, 0.0, 0.0]);
            println!("  s_L={sl:+} s_R={sr:+}: e0={e0:.2e} r={r:.5}"); rmin = rmin.min(r); } }
        println!("  r_cluster(collinear) = {rmin:.5}");
    } else {
        // random non-collinear boundaries (deterministic LCG), plus the collinear worst case
        let mut seed: u64 = 12345; let mut rnd = || { seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); ((seed >> 11) as f64 / (1u64 << 53) as f64) * 2.0 - 1.0 };
        let mut unit = |rnd: &mut dyn FnMut() -> f64| { loop { let v = [rnd(), rnd(), rnd(), rnd()]; let nn: f64 = v.iter().map(|x| x * x).sum::<f64>(); if nn > 1e-3 && nn < 1.0 { let r = nn.sqrt(); return [v[0] / r, v[1] / r, v[2] / r, v[3] / r]; } } };
        let samples: usize = a.get(6).and_then(|s| s.parse().ok()).unwrap_or(12);
        let (_, rc) = run([-1.0, 0.0, 0.0, 0.0], [-1.0, 0.0, 0.0, 0.0]);
        let mut rmin = rc;
        for it in 0..samples { let zl = unit(&mut rnd); let zr = unit(&mut rnd); let (e0, r) = run(zl, zr);
            println!("  sample {it}: zl0={:+.2} zr0={:+.2} e0={e0:.2e} r={r:.5}", zl[0], zr[0]); rmin = rmin.min(r); }
        println!("  collinear(-,-) r={rc:.5}; min over random = {rmin:.5}");
    }
}
