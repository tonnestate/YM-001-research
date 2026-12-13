// YM-T161: verification of the uniform gauge-fibre angle bound c* (proof candidate from T161). Usage: gauge_fibre_bound 2 3 4 8 16
// YM-T159 §3 gauge fibre: verification of the analytic lower-bound chain (scratch, not project code).
use std::f64::consts::PI;
type M3 = [[(f64, f64); 3]; 3]; // complex 3x3, (re,im)

fn jacobi(a: &[f64], n: usize) -> (Vec<f64>, Vec<f64>) {
    let mut a = a.to_vec();
    let sc = a.iter().fold(0.0f64, |m, x| m.max(x.abs())).max(1e-300);
    for x in a.iter_mut() { *x /= sc; }
    let mut v = vec![0.0; n * n];
    for i in 0..n { v[i * n + i] = 1.0; }
    for _ in 0..200 {
        let mut off = 0.0;
        for i in 0..n { for j in 0..n { if i != j { off += a[i * n + j].powi(2); } } }
        if off < 1e-34 { break; }
        for p in 0..n { for q in p + 1..n {
            let apq = a[p * n + q];
            if apq.abs() < 1e-300 { continue; }
            let th = (a[q * n + q] - a[p * n + p]) / (2.0 * apq);
            let t = if th == 0.0 { 1.0 } else { th.signum() / (th.abs() + (th * th + 1.0).sqrt()) };
            let c = 1.0 / (t * t + 1.0).sqrt(); let s = t * c;
            for k in 0..n { let (x, y) = (a[k * n + p], a[k * n + q]); a[k * n + p] = c * x - s * y; a[k * n + q] = s * x + c * y; }
            for k in 0..n { let (x, y) = (a[p * n + k], a[q * n + k]); a[p * n + k] = c * x - s * y; a[q * n + k] = s * x + c * y; }
            for k in 0..n { let (x, y) = (v[k * n + p], v[k * n + q]); v[k * n + p] = c * x - s * y; v[k * n + q] = s * x + c * y; }
        } }
    }
    ((0..n).map(|i| a[i * n + i] * sc).collect(), v)
}
fn real6(h: &M3) -> Vec<f64> { // Hermitian H = X+iY -> [[X,-Y],[Y,X]]
    let mut r = vec![0.0; 36];
    for i in 0..3 { for j in 0..3 { let (x, y) = h[i][j];
        r[i * 6 + j] = x; r[(i + 3) * 6 + j + 3] = x; r[i * 6 + j + 3] = -y; r[(i + 3) * 6 + j] = y; } }
    r
}
fn mm(a: &[f64], b: &[f64], n: usize, k: usize, m: usize) -> Vec<f64> {
    let mut c = vec![0.0; n * m];
    for i in 0..n { for l in 0..k { let x = a[i * k + l]; for j in 0..m { c[i * m + j] += x * b[l * m + j]; } } } c }
fn tr(a: &[f64], n: usize, m: usize) -> Vec<f64> { let mut t = vec![0.0; n * m]; for i in 0..n { for j in 0..m { t[j * n + i] = a[i * m + j]; } } t }
// basis (6 x r) of range(B) scaled by B^{-1/2}
fn half_inv(b: &[f64], tol: f64) -> (Vec<f64>, usize) {
    let (e, v) = jacobi(b, 6);
    let emax = e.iter().cloned().fold(0.0, f64::max);
    let keep: Vec<usize> = (0..6).filter(|&i| e[i] > tol * emax).collect();
    let r = keep.len();
    let mut s = vec![0.0; 6 * r];
    for (c, &i) in keep.iter().enumerate() { for k in 0..6 { s[k * r + c] = v[k * 6 + i] / e[i].sqrt(); } }
    (s, r)
}
fn ext(a: &[f64], b: &[f64], tol: f64, want_max: bool) -> f64 { // extreme gen. eigenvalue of (a,b) on range(b)
    let (s, r) = half_inv(b, tol);
    if r == 0 { return f64::NAN; }
    let c = mm(&mm(&tr(&s, 6, r), a, r, 6, 6), &s, r, 6, r);
    let e = jacobi(&c, r).0;
    if want_max { e.into_iter().fold(f64::MIN, f64::max) } else { e.into_iter().fold(f64::MAX, f64::min) }
}
fn add(a: &mut M3, s: f64, b: &M3) { for i in 0..3 { for j in 0..3 { a[i][j].0 += s * b[i][j].0; a[i][j].1 += s * b[i][j].1; } } }
const Z: M3 = [[(0.0, 0.0); 3]; 3];

struct Mode { n: [i64; 3], w: f64, sig: f64, m: M3, z: [(f64, f64); 3] }
fn rep(l: usize) -> Vec<i64> { let l = l as i64; ((-(l - 1) / 2)..=(l / 2)).collect() }
fn wax(l: usize, kk: f64, k: f64) -> f64 { // |D(k)|^2/l^2 = sin^2(l K/2)/(l^2 sin^2(k/2))
    let s = (k / 2.0).sin(); let lf = l as f64;
    if s.abs() < 1e-14 { 1.0 } else { (lf * kk / 2.0).sin().powi(2) / (lf * lf * s * s) } }
fn modes(l: usize, kk: [f64; 3]) -> Vec<Mode> {
    let r = rep(l); let mut v = vec![];
    for &a in &r { for &b in &r { for &c in &r {
        let n = [a, b, c];
        let k: Vec<f64> = (0..3).map(|j| kk[j] + 2.0 * PI * n[j] as f64 / l as f64).collect();
        let w: f64 = (0..3).map(|j| wax(l, kk[j], k[j])).product();
        let z: Vec<(f64, f64)> = k.iter().map(|&x| (1.0 - x.cos(), x.sin())).collect(); // 1 - e^{-ik}
        let nz2: f64 = z.iter().map(|q| q.0 * q.0 + q.1 * q.1).sum();
        let sig = 0.5 / nz2.sqrt();
        // u = z/|z|, M = I - u u^H ; u u^H_{ij} = z_i conj(z_j) / |z|^2
        let mut m = Z;
        for i in 0..3 { for j in 0..3 {
            let (a1, b1) = (z[i].0, z[i].1); let (a2, b2) = (z[j].0, -z[j].1);
            let p = ((a1 * a2 - b1 * b2) / nz2, (a1 * b2 + b1 * a2) / nz2);
            m[i][j] = ((if i == j { 1.0 } else { 0.0 }) - p.0, -p.1);
        } }
        v.push(Mode { n, w, sig, m, z: [z[0], z[1], z[2]] });
    } } }
    v
}
// check M = Phi^H P Phi with P = I - s s^T/|s|^2, Phi = diag(e^{ik/2})
fn check_m(l: usize, kk: [f64; 3]) -> f64 {
    let mut err: f64 = 0.0;
    for md in modes(l, kk) {
        let k: Vec<f64> = (0..3).map(|j| kk[j] + 2.0 * PI * md.n[j] as f64 / l as f64).collect();
        let s: Vec<f64> = k.iter().map(|x| (x / 2.0).sin()).collect(); let ns: f64 = s.iter().map(|x| x * x).sum();
        for i in 0..3 { for j in 0..3 {
            let p = (if i == j { 1.0 } else { 0.0 }) - s[i] * s[j] / ns;
            let ph = (k[j] - k[i]) / 2.0;
            err = err.max((p * ph.cos() - md.m[i][j].0).abs()).max((p * ph.sin() - md.m[i][j].1).abs());
        } }
    }
    err
}
fn far(n: &[i64; 3]) -> Vec<usize> { (0..3).filter(|&j| n[j].abs() >= 2).collect() }
fn tm(m: i64) -> f64 { (3.0 * PI / (2.0 * (2 * m.abs() - 1) as f64)).sin().min(1.0) }
fn rho_bd(m: i64) -> f64 { let t = tm(m); ((m.abs() + 1) as f64).powi(2) * 3.0 * t.powi(4) / (2.0 * t * t + 1.0) }

// analytic constants
fn consts() -> (f64, f64, f64, f64, f64, f64) {
    let a0 = (4.0 / (PI * PI)).powi(3);
    let c1: f64 = 2.0 * (2..2_000_000i64).map(rho_bd).sum::<f64>();
    let c1 = c1 + 2.0 * 100.0 / 2_000_000.0; // tail bound: rho_bd(m) <= 3(m+1)^2 t^4 <= 3*(3pi/2)^4 (m+1)^2/(2m-1)^4 ~ 92.5/(4 m^2)... generous
    let c2: f64 = 2.0 * (2..2_000_000i64).map(|m| tm(m).powi(2)).sum::<f64>() + 2.0 * 6.0 / 2_000_000.0;
    let r: f64 = 18.0; let g0 = 1.0 - ((r * r + 1.0).sqrt() / (r + 1.0)).max(((1.0f64 / 81.0) + 1.0).sqrt() / (1.0 / 9.0 + 1.0));
    let cb = 3.0 * c1 + (3.0 * c2 * c2 + c2.powi(3)) / g0;
    let rho2 = 1.0 / (3.0 * 3f64.sqrt() * (1.0 + cb));
    (a0, c1, c2, g0, cb, rho2)
}
fn final_c(al: f64, rho2: f64) -> f64 { // min_k max(A,B)
    let fa = |k: f64| { let x = al.sqrt() * k - (1.0 - al).sqrt(); if x <= 0.0 { 0.0 } else { x * x / (k * k + 1.0) } };
    let fb = |k: f64| rho2 / (1.0 + k * k).powi(2);
    let (mut lo, mut hi) = (0.0, 1e6);
    for _ in 0..300 { let mid = 0.5 * (lo + hi); if fa(mid) < fb(mid) { lo = mid } else { hi = mid } }
    fb(hi).min(fa(hi).max(fb(hi))).max(fa(lo).min(fb(lo)))
}

#[derive(Default, Clone, Copy)]
struct Stat { exact: f64, alpha: f64, sigr: f64, rho2: f64, cb: f64, line: f64, pair: f64, wr: f64, lemma: f64, chk: f64, n: usize }
fn analyse(l: usize, kk: [f64; 3], st: &mut Stat, g0: f64) {
    let ms = modes(l, kk);
    let mut a = [Z; 3]; let mut r = [Z; 3]; let mut rn = Z; let mut rf = Z;
    let (mut s0, mut al, mut sstar, mut smin_near) = (0.0, 0.0, 0.0f64, f64::MAX);
    for md in &ms {
        for p in 0..3 { add(&mut a[p], md.w * md.sig.powi(p as i32), &md.m); }
        if md.n == [0, 0, 0] { s0 = md.sig; al = md.w; continue; }
        for p in 0..3 { add(&mut r[p], md.w * md.sig.powi(p as i32), &md.m); }
        if md.w > 0.0 { sstar = sstar.max(md.sig); }
        if far(&md.n).is_empty() { add(&mut rn, md.w, &md.m); smin_near = smin_near.min(md.sig); } else { add(&mut rf, md.w, &md.m); }
        let j = far(&md.n);
        let lo = -((l as i64 - 1) / 2); let li = l as i64; let get = |n: [i64; 3]| &ms[(((n[0] - lo) * li + (n[1] - lo)) * li + (n[2] - lo)) as usize];
        if j.len() == 1 && md.w > 0.0 {
            let j = j[0]; let m = md.n[j];
            let mut np = md.n; np[j] = 1; let mut nm = md.n; nm[j] = -1;
            let (p, q) = (get(np), get(nm));
            let mut d = Z; add(&mut d, rho_bd(m) * p.w, &p.m); add(&mut d, rho_bd(m) * q.w, &q.m); add(&mut d, -md.w, &md.m);
            let e = jacobi(&real6(&d), 6).0.into_iter().fold(f64::MAX, f64::min) / md.w; // normalised slack
            if e < 1e-12 && std::env::var("DBG2").is_ok() { println!("line e={e:e} n={:?} w={:e} wp={:e} wm={:e} K={:?}", md.n, md.w, p.w, q.w, kk); }
            st.line = st.line.min(e);
        }
        if j.len() >= 2 && md.w > 0.0 {
            let j0 = j[0]; let mut np = md.n; let mut nm = md.n;
            for &jj in &j { np[jj] = 1; nm[jj] = 1; } nm[j0] = -1;
            let (p, q) = (get(np), get(nm));
            let mut s = Z; add(&mut s, 1.0, &p.m); add(&mut s, 1.0, &q.m);
            let e = jacobi(&real6(&s), 6).0.into_iter().fold(f64::MAX, f64::min);
            st.pair = st.pair.min(e - g0);
            let bd: f64 = j.iter().map(|&jj| tm(md.n[jj]).powi(2)).product();
            st.wr = st.wr.min(bd - md.w / p.w.min(q.w));
            let _ = &md.z;
        }
    }
    let a6: Vec<Vec<f64>> = a.iter().map(real6).collect();
    // exact: lambda_min(A1 A0^-1 A1, A2) on range(A0)
    let (s, rk) = half_inv(&a6[0], 1e-13);
    let b1 = mm(&mm(&tr(&s, 6, rk), &a6[1], rk, 6, 6), &s, rk, 6, rk); // S^T A1 S
    let b2 = mm(&mm(&tr(&s, 6, rk), &a6[2], rk, 6, 6), &s, rk, 6, rk);
    let x = mm(&b1, &b1, rk, rk, rk); // in A0-whitened coords: A1A0^{-1}A1 -> B1^2
    // lambda_min(X, B2)
    let (e2, v2) = jacobi(&b2, rk);
    let e2m = e2.iter().cloned().fold(0.0, f64::max);
    let keep: Vec<usize> = (0..rk).filter(|&i| e2[i] > 1e-14 * e2m).collect();
    let rr = keep.len(); let mut t = vec![0.0; rk * rr];
    for (c, &i) in keep.iter().enumerate() { for k in 0..rk { t[k * rr + c] = v2[k * rk + i] / e2[i].sqrt(); } }
    let ex = jacobi(&mm(&mm(&tr(&t, rk, rr), &x, rr, rk, rk), &t, rr, rk, rr), rr).0.into_iter().fold(f64::MAX, f64::min);
    let r6: Vec<Vec<f64>> = r.iter().map(real6).collect();
    let rho2 = ext(&r6[1], &r6[0], 1e-13, false) / sstar;
    let cb = if far_exists(l) { ext(&real6(&rf), &real6(&rn), 1e-13, true) } else { 0.0 };
    let sigr = if smin_near < f64::MAX { smin_near / sstar } else { 1.0 };
    if ex < 0.78 && std::env::var("DBG").is_ok() { println!("  low K/h={:?} ex={ex:.4} rk={rk} rr={rr}", kk.iter().map(|x| x*l as f64/PI).collect::<Vec<_>>()); }
    st.exact = st.exact.min(ex); st.alpha = st.alpha.min(al); st.sigr = st.sigr.min(sigr);
    st.rho2 = st.rho2.min(rho2); st.cb = st.cb.max(cb);
    st.lemma = st.lemma.min(ex - final_c(al, rho2.min(1.0)));
    st.chk = st.chk.max(check_m(l, kk)); st.n += 1;
    let _ = s0;
}
fn far_exists(l: usize) -> bool { l >= 4 }

fn kset(l: usize, g: usize) -> Vec<[f64; 3]> {
    let h = PI / l as f64; let mut v = vec![];
    let gi = g as i64;
    for a in -gi..=gi { for b in -gi..=gi { for c in -gi..=gi {
        if a == 0 && b == 0 && c == 0 { continue; }
        v.push([h * a as f64 / g as f64, h * b as f64 / g as f64, h * c as f64 / g as f64]); } } }
    for &t in &[1e-1, 1e-2, 1e-3] { for d in [[1.0, 0.0, 0.0], [1.0, 0.3, 0.0], [1.0, 0.3, 0.1], [1.0, 1.0, 1.0], [-1.0, 0.05, 0.0], [0.7, -0.2, 0.4]] {
        v.push([t * h * d[0], t * h * d[1], t * h * d[2]]);
        if t > 2e-3 { v.push([t * h * d[0], t * h * (t * l as f64).sqrt() * d[1], 0.0]); } } }
    v
}
fn main() {
    let (a0, c1, c2, g0, cb, rho2) = consts();
    let cfin = final_c(a0, rho2);
    println!("alpha0={a0:.5} C1={c1:.3} C2={c2:.4} gamma0={g0:.5} C_B={cb:.1} rho0^2={rho2:.4e} c*={cfin:.4e}");
    let args: Vec<usize> = std::env::args().skip(1).map(|s| s.parse().unwrap()).collect();
    for &l in &args {
        let g = if l <= 8 { 4 } else if l <= 16 { 2 } else { 1 };
        let mut st = Stat { exact: 9.0, alpha: 9.0, sigr: 9.0, rho2: 9.0, cb: 0.0, line: 9.0, pair: 9.0, wr: 9.0, lemma: 9.0, chk: 0.0, n: 0 };
        for kk in kset(l, g) { analyse(l, kk, &mut st, g0); }
        println!("l={l:3} g={g} nK={:5} exact_min={:.4} alpha_min={:.4} sig_ratio_min={:.4} rho2_min={:.4} CB_act_max={:.3} line_slack_min={:.3e} pair_slack_min={:.4} wratio_slack_min={:.3e} lemma_slack_min={:.4} Mcheck={:.1e}",
            st.n, st.exact, st.alpha, st.sigr, st.rho2, st.cb, st.line, st.pair, st.wr, st.lemma, st.chk);
    }
}
