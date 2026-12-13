// YM-T159: energy angle between coarse functions and fine fluctuations (K1').
// (A) Galerkin test of s(p) >= q(p)/(1+b^2) for NONLINEAR p (x,z independent Gaussians, y = b x + z).
// (B) Real-space check of the per-fibre formula ||B||^2 = CV_w(sigma)^2 (d=1 torus, massive).
// (C) Scalar free field, d=3, block side l: inf_K (1-theta^2), the (4/pi^2)^3 and 1/8 bounds,
//     and the owner criterion C = sup J / d_y (score covariance over conditional gap).
// (D) Transverse lattice Maxwell field, d=3, coarse = componentwise block averages restricted to T.
use std::f64::consts::PI;

// ---------- small dense real linear algebra ----------
fn jacobi(a: &[f64], n: usize) -> (Vec<f64>, Vec<f64>) {
    let mut a = a.to_vec();
    let mut v = vec![0.0; n * n];
    for i in 0..n { v[i * n + i] = 1.0; }
    for _ in 0..100 {
        let mut off = 0.0;
        for i in 0..n { for j in 0..n { if i != j { off += a[i * n + j].powi(2); } } }
        if off < 1e-26 { break; }
        for p in 0..n { for q in p + 1..n {
            let apq = a[p * n + q];
            if apq.abs() < 1e-300 { continue; }
            let th = (a[q * n + q] - a[p * n + p]) / (2.0 * apq);
            let t = th.signum() / (th.abs() + (th * th + 1.0).sqrt());
            let t = if th == 0.0 { 1.0 } else { t };
            let c = 1.0 / (t * t + 1.0).sqrt(); let s = t * c;
            for k in 0..n {
                let (akp, akq) = (a[k * n + p], a[k * n + q]);
                a[k * n + p] = c * akp - s * akq; a[k * n + q] = s * akp + c * akq;
            }
            for k in 0..n {
                let (apk, aqk) = (a[p * n + k], a[q * n + k]);
                a[p * n + k] = c * apk - s * aqk; a[q * n + k] = s * apk + c * aqk;
            }
            for k in 0..n {
                let (vkp, vkq) = (v[k * n + p], v[k * n + q]);
                v[k * n + p] = c * vkp - s * vkq; v[k * n + q] = s * vkp + c * vkq;
            }
        } }
    }
    ((0..n).map(|i| a[i * n + i]).collect(), v) // eigenvectors are columns of v
}
fn mm(a: &[f64], b: &[f64], n: usize, k: usize, m: usize) -> Vec<f64> {
    let mut c = vec![0.0; n * m];
    for i in 0..n { for l in 0..k { let x = a[i * k + l]; if x != 0.0 { for j in 0..m { c[i * m + j] += x * b[l * m + j]; } } } }
    c
}
fn tr(a: &[f64], n: usize, m: usize) -> Vec<f64> {
    let mut t = vec![0.0; n * m];
    for i in 0..n { for j in 0..m { t[j * n + i] = a[i * m + j]; } }
    t
}
fn spd_inv(a: &[f64], n: usize) -> Vec<f64> {
    let (e, v) = jacobi(a, n);
    let mut d = vec![0.0; n * n];
    for i in 0..n { d[i * n + i] = 1.0 / e[i]; }
    mm(&mm(&v, &d, n, n, n), &tr(&v, n, n), n, n, n)
}
fn lmax(a: &[f64], n: usize) -> f64 { jacobi(a, n).0.into_iter().fold(f64::MIN, f64::max) }
fn lmin(a: &[f64], n: usize) -> f64 { jacobi(a, n).0.into_iter().fold(f64::MAX, f64::min) }

// ---------- (A) Galerkin, nonlinear functions ----------
fn gmom(k: usize, s: f64) -> f64 { if k % 2 == 1 { 0.0 } else { (1..k).step_by(2).map(|j| j as f64).product::<f64>() * s.powi(k as i32 / 2) } }
type Poly = Vec<Vec<f64>>; // c[i][j] x^i z^j
fn ex(p: &Poly, q: &Poly, sx: f64, sz: f64) -> f64 {
    let mut s = 0.0;
    for (i, r) in p.iter().enumerate() { for (j, &a) in r.iter().enumerate() { if a == 0.0 { continue; }
        for (i2, r2) in q.iter().enumerate() { for (j2, &b) in r2.iter().enumerate() { if b != 0.0 {
            s += a * b * gmom(i + i2, sx) * gmom(j + j2, sz); } } } } }
    s
}
fn galerkin(b: f64, sx: f64, sz: f64, dp: usize, du: usize) -> (f64, Vec<f64>) {
    let n = du + 2;
    let zero = || vec![vec![0.0; n]; n];
    let mut basis: Vec<Poly> = vec![];
    for i in 1..=dp { let mut p = zero(); p[i][0] = 1.0; basis.push(p); }
    let na = basis.len();
    for i in 0..=du { for j in 1..=du - i { let mut p = zero(); p[i][j] = 1.0; p[i][0] -= gmom(j, sz); basis.push(p); } }
    let nb = basis.len();
    // gradient components (g_x - b g_z, g_z)
    let grads: Vec<(Poly, Poly)> = basis.iter().map(|p| {
        let (mut gx, mut gz) = (zero(), zero());
        for i in 0..n { for j in 0..n { let c = p[i][j]; if c == 0.0 { continue; }
            if i > 0 { gx[i - 1][j] += i as f64 * c; }
            if j > 0 { gz[i][j - 1] += j as f64 * c; gx[i][j - 1] -= b * j as f64 * c; } } }
        (gx, gz)
    }).collect();
    let mut q = vec![0.0; nb * nb];
    for a in 0..nb { for c in a..nb {
        let v = ex(&grads[a].0, &grads[c].0, sx, sz) + ex(&grads[a].1, &grads[c].1, sx, sz);
        q[a * nb + c] = v; q[c * nb + a] = v; } }
    let nu = nb - na;
    let blk = |r0: usize, r1: usize, c0: usize, c1: usize| -> Vec<f64> {
        let mut o = vec![]; for i in r0..r1 { for j in c0..c1 { o.push(q[i * nb + j]); } } o };
    let (qaa, qau, quu) = (blk(0, na, 0, na), blk(0, na, na, nb), blk(na, nb, na, nb));
    let s = { let t = mm(&mm(&qau, &spd_inv(&quu, nu), na, nu, nu), &tr(&qau, na, nu), na, nu, na);
        qaa.iter().zip(&t).map(|(a, b)| a - b).collect::<Vec<_>>() };
    // per-degree ratios s/q for p = x^n
    let per: Vec<f64> = (0..na).map(|i| s[i * na + i] / qaa[i * na + i]).collect();
    // min over span: qaa^{-1/2} s qaa^{-1/2}
    let (e, v) = jacobi(&qaa, na);
    let mut h = vec![0.0; na * na]; for i in 0..na { h[i * na + i] = 1.0 / e[i].sqrt(); }
    let w = mm(&v, &h, na, na, na);
    (lmin(&mm(&mm(&tr(&w, na, na), &s, na, na, na), &w, na, na, na), na), per)
}

// ---------- block fibre helpers ----------
fn dk2(l: usize, k: f64) -> f64 { // |sum_{m<l} e^{ikm}|^2
    let s = (k / 2.0).sin();
    if s.abs() < 1e-12 { (l * l) as f64 } else { ((l as f64) * k / 2.0).sin().powi(2) / (s * s) }
}
fn modes(l: usize, kk: [f64; 3]) -> Vec<[f64; 3]> {
    let mut v = vec![];
    for a in 0..l { for b in 0..l { for c in 0..l {
        v.push([kk[0] + 2.0 * PI * a as f64 / l as f64, kk[1] + 2.0 * PI * b as f64 / l as f64, kk[2] + 2.0 * PI * c as f64 / l as f64]); } } }
    v
}
fn om(k: &[f64; 3], m: f64) -> f64 { (m * m + k.iter().map(|x| 4.0 * (x / 2.0).sin().powi(2)).sum::<f64>()).sqrt() }

// smallest eigenvalue of diag(d) compressed to v-perp, weights w=|v|^2 (sum 1)
fn compressed_min(d: &[f64], w: &[f64]) -> f64 {
    let mut idx: Vec<usize> = (0..d.len()).collect();
    idx.sort_by(|&a, &b| d[a].partial_cmp(&d[b]).unwrap());
    let d1 = d[idx[0]];
    let grp: Vec<usize> = idx.iter().cloned().filter(|&i| (d[i] - d1).abs() <= 1e-13 * d1.abs()).collect();
    if grp.len() >= 2 || w[idx[0]] < 1e-300 { return d1; }
    let d2 = d[idx[1]];
    let f = |lam: f64| -> f64 { (0..d.len()).map(|i| w[i] / (d[i] - lam)).sum() };
    let w2: f64 = idx.iter().filter(|&&i| (d[i] - d2).abs() <= 1e-13 * d2).map(|&i| w[i]).sum();
    if w2 < 1e-300 && f(d2 - 1e-15 * d2) <= 0.0 { return d2; }
    let (mut lo, mut hi) = (d1, d2);
    for _ in 0..200 { let mid = 0.5 * (lo + hi); if f(mid) < 0.0 { lo = mid } else { hi = mid } }
    0.5 * (lo + hi)
}

struct Scal { omt: f64, w0: f64, cb2: f64, j: f64, dy: f64 }
fn scalar_fibre(l: usize, kk: [f64; 3], m: f64) -> Scal {
    let ks = modes(l, kk);
    let w: Vec<f64> = ks.iter().map(|k| k.iter().map(|&x| dk2(l, x)).product::<f64>() / ((l * l) as f64).powi(3)).collect();
    let sig: Vec<f64> = ks.iter().map(|k| 0.5 / om(k, m)).collect();
    let e1: f64 = w.iter().zip(&sig).map(|(a, s)| a * s).sum();
    let e2: f64 = w.iter().zip(&sig).map(|(a, s)| a * s * s).sum();
    let ei: f64 = w.iter().zip(&sig).map(|(a, s)| a / s).sum();
    let dinv: Vec<f64> = sig.iter().map(|s| 1.0 / s).collect();
    Scal { omt: e1 * e1 / e2, w0: w[0], cb2: e2 / (e1 * e1) - 1.0, j: ei - 1.0 / e1, dy: compressed_min(&dinv, &w) }
}

// ---------- complex helpers for gauge fibre ----------
#[derive(Clone, Copy)] struct C(f64, f64);
impl C { fn mul(self, o: C) -> C { C(self.0 * o.0 - self.1 * o.1, self.0 * o.1 + self.1 * o.0) } fn conj(self) -> C { C(self.0, -self.1) } }
fn dcx(l: usize, k: f64) -> C { // sum_{m<l} e^{ikm}
    let (mut re, mut im) = (0.0, 0.0);
    for m in 0..l { re += (k * m as f64).cos(); im += (k * m as f64).sin(); }
    C(re, im)
}
// 1 - theta^2 for the fibre; ncomp=3 with/without transversality, or ncomp=1 scalar (control)
fn gauge_fibre(l: usize, kk: [f64; 3], transverse: bool) -> f64 {
    // explicit W-vectors in C^{3N}, double modified Gram-Schmidt (robust for small |K|)
    let ks = modes(l, kk);
    let d1: Vec<Vec<C>> = (0..3).map(|i| (0..l).map(|a| dcx(l, kk[i] + 2.0 * PI * a as f64 / l as f64)).collect()).collect();
    let nn = ks.len();
    let mut sig = vec![0.0; nn];
    let mut w: Vec<Vec<C>> = vec![vec![C(0.0, 0.0); 3 * nn]; 3];
    for (idx, k) in ks.iter().enumerate() {
        let (a, b, c) = (idx / (l * l), (idx / l) % l, idx % l);
        let dd = d1[0][a].mul(d1[1][b]).mul(d1[2][c]);
        sig[idx] = 0.5 / om(k, 0.0);
        let s: [f64; 3] = [(k[0] / 2.0).sin(), (k[1] / 2.0).sin(), (k[2] / 2.0).sin()];
        let ns: f64 = s.iter().map(|x| x * x).sum();
        for j in 0..3 {
            let ph = dd.mul(C((k[j] / 2.0).cos(), (k[j] / 2.0).sin()));
            for r in 0..3 {
                let pt = (if r == j { 1.0 } else { 0.0 }) - if transverse && ns > 1e-300 { s[r] * s[j] / ns } else { 0.0 };
                w[j][3 * idx + r] = C(ph.0 * pt, ph.1 * pt);
            }
        }
    }
    let dot = |x: &[C], y: &[C], f: &dyn Fn(usize) -> f64| -> C {
        let mut z = C(0.0, 0.0);
        for i in 0..x.len() { let t = x[i].conj().mul(y[i]); let g = f(i / 3); z = C(z.0 + g * t.0, z.1 + g * t.1); } z };
    let scale = (l as f64).powi(3);
    let mut q: Vec<Vec<C>> = vec![];
    for mut v in w {
        for _ in 0..2 { for u in &q { let c = dot(u, &v, &|_| 1.0);
            for i in 0..v.len() { let t = c.mul(u[i]); v[i] = C(v[i].0 - t.0, v[i].1 - t.1); } } }
        let nv = dot(&v, &v, &|_| 1.0).0.sqrt();
        if nv > 1e-12 * scale { q.push(v.iter().map(|z| C(z.0 / nv, z.1 / nv)).collect()); }
    }
    let r = q.len();
    let herm = |f: &dyn Fn(usize) -> f64| -> Vec<f64> { let mut m = vec![0.0; 4 * r * r];
        for i in 0..r { for j in 0..r { let z = dot(&q[i], &q[j], f);
            m[i * 2 * r + j] = z.0; m[(i + r) * 2 * r + j + r] = z.0; m[i * 2 * r + j + r] = -z.1; m[(i + r) * 2 * r + j] = z.1; } } m };
    let g = herm(&|n| sig[n]);
    let h = herm(&|n| sig[n] * sig[n]);
    let gi = spd_inv(&g, 2 * r);
    1.0 / lmax(&mm(&mm(&gi, &h, 2 * r, 2 * r, 2 * r), &gi, 2 * r, 2 * r, 2 * r), 2 * r)
}

fn kgrid(l: usize, g: usize) -> Vec<[f64; 3]> {
    let h = PI / l as f64;
    let mut v = vec![];
    for a in 0..=g { for b in a..=g { for c in b..=g {
        if a + b + c == 0 { continue; }
        v.push([h * a as f64 / g as f64, h * b as f64 / g as f64, h * c as f64 / g as f64]); } } }
    v.push([1e-4 * h, 0.0, 0.0]); v.push([1e-4 * h, 1e-4 * h, 1e-4 * h]);
    v
}

fn kgrid_signed(l: usize, g: usize) -> Vec<[f64; 3]> {
    let mut v = vec![];
    for k in kgrid(l, g) { for sg in 0..8 { let f = |b: usize, x: f64| if sg >> b & 1 == 1 { -x } else { x };
        v.push([f(0, k[0]), f(1, k[1]), f(2, k[2])]); } }
    v
}

// dense real-space transverse Maxwell control: torus L^3, links at x+e_j/2, constants removed
fn gauge_dense(ll: usize, l: usize) -> (f64, f64) {
    let n = ll * ll * ll; let dim = 3 * n;
    let pos = |x: usize, j: usize| -> [f64; 3] { let mut p = [(x / (ll * ll)) as f64, ((x / ll) % ll) as f64, (x % ll) as f64]; p[j] += 0.5; p };
    let mut sig = vec![0.0; dim * dim]; let mut pi = vec![0.0; dim * dim];
    for q in 1..n { let k = [2.0 * PI * (q / (ll * ll)) as f64 / ll as f64, 2.0 * PI * ((q / ll) % ll) as f64 / ll as f64, 2.0 * PI * (q % ll) as f64 / ll as f64];
        let sv = [(k[0] / 2.0).sin(), (k[1] / 2.0).sin(), (k[2] / 2.0).sin()]; let ns: f64 = sv.iter().map(|x| x * x).sum();
        let sg = 0.5 / om(&k, 0.0);
        for a in 0..dim { let (x, i) = (a / 3, a % 3); let pa = pos(x, i);
            for b in 0..dim { let (y, j) = (b / 3, b % 3); let pb = pos(y, j);
                let pt = (if i == j { 1.0 } else { 0.0 }) - sv[i] * sv[j] / ns;
                let c = pt * (k[0] * (pa[0] - pb[0]) + k[1] * (pa[1] - pb[1]) + k[2] * (pa[2] - pb[2])).cos() / n as f64;
                sig[a * dim + b] += sg * c; pi[a * dim + b] += c; } } }
    // coarse functionals, projected to T without constants, MGS
    let nb = ll / l; let mut qv: Vec<Vec<f64>> = vec![];
    for blk in 0..nb * nb * nb { for j in 0..3 {
        let mut b = vec![0.0; dim];
        for x in 0..n { let (a, bb, c) = (x / (ll * ll), (x / ll) % ll, x % ll);
            if (a / l) * nb * nb + (bb / l) * nb + c / l == blk { b[3 * x + j] = 1.0; } }
        let mut v = mm(&pi, &b, dim, dim, 1);
        for _ in 0..2 { for u in &qv { let d: f64 = u.iter().zip(&v).map(|(p, q)| p * q).sum(); for i in 0..dim { v[i] -= d * u[i]; } } }
        let nv = v.iter().map(|x| x * x).sum::<f64>().sqrt();
        if nv > 1e-9 { qv.push(v.iter().map(|x| x / nv).collect()); } } }
    let r = qv.len(); let mut qm = vec![0.0; dim * r];
    for (c, u) in qv.iter().enumerate() { for i in 0..dim { qm[i * r + c] = u[i]; } }
    let sq = mm(&sig, &qm, dim, dim, r);
    let g = mm(&tr(&qm, dim, r), &sq, r, dim, r); let h = mm(&tr(&sq, dim, r), &sq, r, dim, r);
    let gi = spd_inv(&g, r);
    let dense = lmax(&mm(&mm(&gi, &h, r, r, r), &gi, r, r, r), r) - 1.0;
    let mut fib = 0.0f64;
    for q in 0..nb * nb * nb { if q == 0 { continue; }
        let kk = [2.0 * PI * (q / (nb * nb)) as f64 / ll as f64, 2.0 * PI * ((q / nb) % nb) as f64 / ll as f64, 2.0 * PI * (q % nb) as f64 / ll as f64];
        fib = fib.max(1.0 / gauge_fibre(l, kk, true) - 1.0); }
    (dense, fib)
}

fn main() {
    let mode = std::env::args().nth(1).unwrap_or_default();
    if mode.is_empty() || mode == "galerkin" {
        println!("(A) Galerkin nonlinear test: min_p s(p)/q(p) vs 1/(1+b^2)");
        for &(b, sx, sz) in &[(0.5, 1.0, 1.0), (1.0, 1.0, 1.0), (2.0, 1.0, 0.3), (1.0, 2.0, 3.0), (3.0, 0.5, 1.0)] {
            for &(dp, du) in &[(3usize, 5usize), (4, 6)] {
                let (mn, per) = galerkin(b, sx, sz, dp, du);
                let pred = 1.0 / (1.0 + b * b);
                println!("  b={b} sx={sx} sz={sz} deg p<={dp} u<={du}: min={mn:.12} pred={pred:.12} diff={:.1e} per-degree={:?}",
                    mn - pred, per.iter().map(|x| format!("{x:.4}")).collect::<Vec<_>>());
                assert!(mn >= pred - 1e-8, "nonlinear p beats linear bound");
                assert!((mn - pred).abs() < 1e-8, "linear optimum not attained");
            }
        }
    }
    if mode.is_empty() || mode == "realspace" {
        println!("(B) real-space d=1 torus vs fibre formula");
        for &(ll, l, m) in &[(16usize, 2usize, 0.3), (24, 4, 0.2), (24, 3, 0.05)] {
            // Sigma = (2 omega)^-1 dense via DFT
            let n = ll;
            let mut sig = vec![0.0; n * n];
            for x in 0..n { for y in 0..n { let mut s = 0.0;
                for q in 0..n { let k = 2.0 * PI * q as f64 / n as f64;
                    s += (k * (x as f64 - y as f64)).cos() * 0.5 / (m * m + 4.0 * (k / 2.0).sin().powi(2)).sqrt(); }
                sig[x * n + y] = s / n as f64; } }
            let nc = n / l;
            let mut xm = vec![0.0; n * nc]; // columns: normalized block indicators
            for x in 0..n { xm[x * nc + x / l] = 1.0 / (l as f64).sqrt(); }
            let sx = mm(&sig, &xm, n, n, nc);
            let sxx = mm(&tr(&xm, n, nc), &sx, nc, n, nc);
            let ip = spd_inv(&sxx, nc);
            // P_perp Sigma X
            let pr = mm(&xm, &tr(&xm, n, nc), n, nc, n);
            let mut pp = vec![0.0; n * n];
            for i in 0..n { for j in 0..n { pp[i * n + j] = if i == j { 1.0 } else { 0.0 } - pr[i * n + j]; } }
            let bm = mm(&mm(&pp, &sx, n, n, nc), &ip, n, nc, nc);
            let b2 = lmax(&mm(&tr(&bm, n, nc), &bm, nc, n, nc), nc);
            // fibre formula over discrete K = 2 pi j / n, |K| <= pi/l
            let mut f = 0.0f64;
            for j in 0..n { let kk = 2.0 * PI * j as f64 / n as f64; if kk > 2.0 * PI / l as f64 - 1e-12 { continue; }
                let (mut e1, mut e2) = (0.0, 0.0);
                for a in 0..l { let k = kk + 2.0 * PI * a as f64 / l as f64;
                    let w = dk2(l, k) / (l * l) as f64; let s = 0.5 / (m * m + 4.0 * (k / 2.0).sin().powi(2)).sqrt();
                    e1 += w * s; e2 += w * s * s; }
                f = f.max(e2 / (e1 * e1) - 1.0); }
            println!("  L={ll} l={l} m={m}: ||B||^2 dense={b2:.12} fibre={f:.12} diff={:.1e}", b2 - f);
            assert!((b2 - f).abs() < 1e-9 * (1.0 + f));
        }
    }
    if mode.is_empty() || mode == "scalar" {
        println!("(C) scalar free field d=3: inf_K (1-theta^2), bound (4/pi^2)^3={:.5}; owner C = sup J/d_y", (4.0 / PI / PI).powi(3));
        for &l in &[2usize, 3, 4, 8, 16, 24] {
            for &mm_ in &(if l == 2 { vec![0.0, 0.5] } else { vec![0.0, 1.0 / l as f64, 0.5] }) {
                let g = if l >= 16 { 6 } else { 10 };
                let (mut omt, mut w0min, mut cb2, mut jmax, mut dy) = (1.0f64, 1.0f64, 0.0f64, 0.0f64, f64::MAX);
                for kk in kgrid(l, g) {
                    let s = scalar_fibre(l, kk, mm_);
                    assert!(s.omt >= s.w0 - 1e-12, "1-theta^2 < w0");
                    omt = omt.min(s.omt); w0min = w0min.min(s.w0); cb2 = cb2.max(s.cb2); jmax = jmax.max(s.j); dy = dy.min(s.dy);
                }
                assert!(omt >= (4.0 / PI / PI).powi(3) - 1e-12);
                if l == 2 { assert!(omt >= 0.125 - 1e-12); }
                println!("  l={l:2} m={mm_:.4}: inf(1-th^2)={omt:.5} min w0={w0min:.5} sup||B||^2={cb2:.4} | sup J={jmax:.4e} d_y={dy:.4e} C=J/d_y={:.4}",
                    jmax / dy);
            }
        }
    }
    if mode == "gpoint" {
        let a: Vec<f64> = std::env::args().skip(2).map(|x| x.parse().unwrap()).collect();
        let l = a[0] as usize; let h = PI / l as f64;
        println!("  l={l} K*l/pi=({},{},{}): gauge 1-th^2 = {:.6}", a[1], a[2], a[3], gauge_fibre(l, [a[1] * h, a[2] * h, a[3] * h], true));
    }
    if mode == "gfine" {
        let l: usize = std::env::args().nth(2).unwrap().parse().unwrap();
        let g: usize = std::env::args().nth(3).unwrap().parse().unwrap();
        let (mut sc, mut ga, mut arg) = (1.0f64, 1.0f64, [0.0; 3]);
        for kk in kgrid_signed(l, g) { let v = gauge_fibre(l, kk, true); if v < ga { ga = v; arg = kk; } sc = sc.min(scalar_fibre(l, kk, 0.0).omt); }
        println!("  l={l} g={g}: gauge inf={ga:.5} at K*l/pi=({:.3},{:.3},{:.3}); scalar inf={sc:.5}", arg[0] * l as f64 / PI, arg[1] * l as f64 / PI, arg[2] * l as f64 / PI);
    }
    if mode == "pf" {
        // T160: H^-1 Poincare-Fisher bound a <= sqrt(C1 * C1') for the time-tau kernel, fine fibre given block data.
        // per fibre K (phases absorbed, v_n = sqrt(w_n)): C1 = ||E P||^2, C1' = ||P R_Y||^2, E = diag(e^{-tau w}),
        // R_Y = E + (E u - Sigma v)(Sigma^-1 u)^T / gamma, u = E Sigma v, gamma = vSv - u^T Sigma^-1 u.
        let pw = |f: &dyn Fn(&[f64]) -> Vec<f64>, n: usize| -> f64 { // power iteration for ||M||^2, f = M^T M matvec
            let mut x: Vec<f64> = (0..n).map(|i| 1.0 + (i as f64 * 0.7).sin()).collect(); let mut lam = 0.0;
            for _ in 0..400 { let y = f(&x); let ny = y.iter().map(|t| t * t).sum::<f64>().sqrt(); lam = ny / x.iter().map(|t| t * t).sum::<f64>().sqrt();
                x = y.iter().map(|t| t / ny).collect(); } lam };
        for &c in &[0.25, 0.5, 1.0] {
            for &l in &[2usize, 4, 8, 16, 24] {
                let mut best = (0.0f64, 0.0f64, 0.0f64);
                for kk in kgrid(l, if l >= 16 { 4 } else { 6 }) {
                    let ks = modes(l, kk); let n = ks.len(); let tau = c * l as f64;
                    let v: Vec<f64> = ks.iter().map(|k| (k.iter().map(|&x| dk2(l, x)).product::<f64>() / ((l * l) as f64).powi(3)).sqrt()).collect();
                    let sg: Vec<f64> = ks.iter().map(|k| 0.5 / om(k, 0.0)).collect();
                    let e: Vec<f64> = ks.iter().map(|k| (-tau * om(k, 0.0)).exp()).collect();
                    let pr = |x: &[f64]| -> Vec<f64> { let d: f64 = x.iter().zip(&v).map(|(a, b)| a * b).sum(); x.iter().zip(&v).map(|(a, b)| a - d * b).collect() };
                    let c1 = pw(&|x: &[f64]| { let y = pr(x); let z: Vec<f64> = y.iter().zip(&e).map(|(a, b)| a * b * b).collect(); pr(&z) }, n);
                    let u: Vec<f64> = (0..n).map(|i| e[i] * sg[i] * v[i]).collect();
                    let svv: f64 = (0..n).map(|i| sg[i] * v[i] * v[i]).sum();
                    let gam = svv - (0..n).map(|i| u[i] * u[i] / sg[i]).sum::<f64>();
                    let a1: Vec<f64> = (0..n).map(|i| e[i] * u[i] - sg[i] * v[i]).collect();
                    let a2: Vec<f64> = (0..n).map(|i| u[i] / sg[i]).collect();
                    let ry = |x: &[f64]| -> Vec<f64> { let d: f64 = a2.iter().zip(x).map(|(a, b)| a * b).sum::<f64>() / gam; (0..n).map(|i| e[i] * x[i] + a1[i] * d).collect() };
                    let ryt = |x: &[f64]| -> Vec<f64> { let d: f64 = a1.iter().zip(x).map(|(a, b)| a * b).sum::<f64>() / gam; (0..n).map(|i| e[i] * x[i] + a2[i] * d).collect() };
                    let c2 = if gam > 1e-14 * svv { pw(&|x: &[f64]| ryt(&pr(&ry(x))), n) } else { 0.0 };
                    let a = (c1 * c2).sqrt();
                    if a > best.0 { best = (a, c1, c2); }
                }
                println!("  tau={c}*l l={l:2}: sup_K a-bound={:.4e} (C1={:.3e}, C1'={:.3e})", best.0, best.1, best.2);
            }
        }
    }
    if mode == "dense" {
        for &(ll, l) in &[(4usize, 2usize), (6, 2), (6, 3)] {
            let (d, f) = gauge_dense(ll, l);
            println!("  gauge dense L={ll} l={l}: ||B||^2 dense={d:.12} fibre={f:.12} diff={:.1e}", d - f);
            assert!((d - f).abs() < 1e-8 * (1.0 + f));
        }
    }
    if mode == "big" {
        for &l in &[24usize, 32, 48] {
            let g = 6;
            let (mut sc, mut ga, mut cmax) = (1.0f64, 1.0f64, (0.0f64, f64::MAX));
            for kk in kgrid(l, g) { let s = scalar_fibre(l, kk, 0.0); sc = sc.min(s.omt); cmax.0 = cmax.0.max(s.j); cmax.1 = cmax.1.min(s.dy);
                }
            for kk in kgrid_signed(l, if l >= 48 { 3 } else { 4 }) { ga = ga.min(gauge_fibre(l, kk, true)); }
            println!("  l={l:2}: scalar inf(1-th^2)={sc:.5}  gauge inf(1-th^2)={ga:.5}  owner C={:.4}  C/l={:.4}", cmax.0 / cmax.1, cmax.0 / cmax.1 / l as f64);
        }
    }
    if mode == "kzero" {
        println!("(D') gauge 1-theta^2 along rays K = t*dir*pi/l");
        for &l in &[2usize, 4, 8, 16, 24] {
            for dir in [[1.0, 0.0, 0.0], [1.0, 1.0, 0.0], [1.0, 1.0, 1.0], [1.0, 0.37, 0.11]] {
                let mut row = String::new(); let mut mn = 1.0f64;
                for &t in &[1e-5, 1e-4, 1e-3, 1e-2, 0.2, 0.5, 0.8, 1.0] {
                    let h = PI / l as f64 * t; let v = gauge_fibre(l, [dir[0] * h, dir[1] * h, dir[2] * h], true);
                    mn = mn.min(v); row += &format!(" {v:.4}"); }
                println!("  l={l:2} dir={dir:?}:{row}  min={mn:.4}");
            }
        }
    }
    if mode.is_empty() || mode == "gauge" {
        println!("(D) transverse Maxwell d=3, coarse = componentwise block averages projected to T");
        // controls: no transversality == scalar formula
        for kk in [[0.3, 0.1, 0.05], [0.7, 0.7, 0.2]] {
            let a = gauge_fibre(2, kk, false); let b = scalar_fibre(2, kk, 0.0).omt;
            println!("  control l=2 K={kk:?}: 3-comp untransverse={a:.12} scalar={b:.12}");
            assert!((a - b).abs() < 1e-9);
        }
        // K=0: non-constant fine modes have D=0 -> B=0
        let z: f64 = modes(4, [0.0; 3]).iter().skip(1).map(|k| k.iter().map(|&x| dk2(4, x)).product::<f64>()).sum();
        println!("  K=0 fibre: sum_n!=0 |D|^2 = {z:.1e} (zero/constant modes decouple, B=0)");
        for &l in &[2usize, 3, 4, 8, 16] {
            let g = if l >= 16 { 5 } else if l >= 8 { 7 } else { 10 };
            let mut omt = 1.0f64; let mut arg = [0.0; 3];
            for kk in kgrid_signed(l, g) { let v = gauge_fibre(l, kk, true); if v < omt { omt = v; arg = kk; } }
            println!("  l={l:2}: inf_K (1-theta^2) = {omt:.5}  (argmin K*l/pi = {:.3},{:.3},{:.3}); sup||B||^2 = {:.4}",
                arg[0] * l as f64 / PI, arg[1] * l as f64 / PI, arg[2] * l as f64 / PI, 1.0 / omt - 1.0);
        }
    }
}
