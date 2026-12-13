// YM-001: certified Feshbach-Schur on ORTHONORMAL spin networks |m1,m2,k> (m=2j, k = conjugation spin),
// SU(2) KS Hamiltonian 2+1D L=1: H=(g^2/2)(C1+C2)+W/g^2, W = 4 - t1^2 - t2^2 - t3^2 + t1 t2 t3, t3 = t1 t2/2 + (sqrt3/2) psi_{1/2,1/2,1}.
// t1,t2: closed form gamma(m->m+1,k)^2 = (m+1-k)(m+k+2)/((m+1)(m+2)); psi_{1/2 1/2 1}: irreducible tensor operators + CG, interval arithmetic.
use std::collections::HashMap;
#[derive(Clone, Copy, Debug)]
struct I { l: f64, h: f64 }
fn dn(x: f64) -> f64 { x.next_down() } fn up(x: f64) -> f64 { x.next_up() }
impl I {
    fn p(x: f64) -> I { I { l: x, h: x } }
    fn add(self, o: I) -> I { I { l: dn(self.l + o.l), h: up(self.h + o.h) } }
    fn sub(self, o: I) -> I { I { l: dn(self.l - o.h), h: up(self.h - o.l) } }
    fn mul(self, o: I) -> I { let c = [self.l * o.l, self.l * o.h, self.h * o.l, self.h * o.h];
        I { l: dn(c.iter().cloned().fold(f64::INFINITY, f64::min)), h: up(c.iter().cloned().fold(f64::NEG_INFINITY, f64::max)) } }
    fn div(self, o: I) -> I { assert!(o.l > 0.0 || o.h < 0.0); let c = [self.l / o.l, self.l / o.h, self.h / o.l, self.h / o.h];
        I { l: dn(c.iter().cloned().fold(f64::INFINITY, f64::min)), h: up(c.iter().cloned().fold(f64::NEG_INFINITY, f64::max)) } }
    fn sqrt(self) -> I { I { l: dn(self.l.max(0.0).sqrt()), h: up(self.h.sqrt()) } }
    fn m(self) -> f64 { 0.5 * (self.l + self.h) }
}
fn jacobi(mut a: Vec<Vec<f64>>) -> (Vec<f64>, Vec<Vec<f64>>) { let n = a.len(); let mut v: Vec<Vec<f64>> = (0..n).map(|i| (0..n).map(|j| (i == j) as i32 as f64).collect()).collect();
    for _ in 0..100 { let mut off = 0.0; for p in 0..n { for q in p + 1..n { off += a[p][q] * a[p][q]; } } if off < 1e-26 { break; }
        for p in 0..n { for q in p + 1..n { if a[p][q].abs() < 1e-300 { continue; }
            let th = (a[q][q] - a[p][p]) / (2.0 * a[p][q]); let t = th.signum() / (th.abs() + (th * th + 1.0).sqrt()); let t = if th == 0.0 { 1.0 } else { t };
            let c = 1.0 / (t * t + 1.0).sqrt(); let s = t * c;
            for k in 0..n { let (x, y) = (a[k][p], a[k][q]); a[k][p] = c * x - s * y; a[k][q] = s * x + c * y; }
            for k in 0..n { let (x, y) = (a[p][k], a[q][k]); a[p][k] = c * x - s * y; a[q][k] = s * x + c * y; }
            for k in 0..n { let (x, y) = (v[k][p], v[k][q]); v[k][p] = c * x - s * y; v[k][q] = s * x + c * y; } } } }
    let mut idx: Vec<usize> = (0..n).collect(); idx.sort_by(|&i, &j| a[i][i].partial_cmp(&a[j][j]).unwrap());
    (idx.iter().map(|&i| a[i][i]).collect(), (0..n).map(|r| idx.iter().map(|&i| v[r][i]).collect()).collect()) }
// interval Cholesky: true => every symmetric matrix in the box is positive definite
fn pd(a: &Mat) -> bool { let n = a.len(); let mut l = vec![vec![I::p(0.0); n]; n];
    for j in 0..n { let mut s = a[j][j]; for k in 0..j { s = s.sub(l[j][k].mul(l[j][k])); } if s.l <= 0.0 { return false; }
        let d = I { l: dn(s.l.sqrt()), h: up(s.h.sqrt()) }; l[j][j] = d;
        for i in j + 1..n { let mut s = a[i][j]; for k in 0..j { s = s.sub(l[i][k].mul(l[j][k])); } l[i][j] = s.div(d); } } true }

type Mat = Vec<Vec<I>>;
fn zero(r: usize, c: usize) -> Mat { vec![vec![I::p(0.0); c]; r] }
fn mm(a: &Mat, b: &Mat) -> Mat { let (n, k, m) = (a.len(), b.len(), b[0].len()); let mut r = zero(n, m);
    for i in 0..n { for l in 0..k { if a[i][l].l == 0.0 && a[i][l].h == 0.0 { continue; } for j in 0..m { r[i][j] = r[i][j].add(a[i][l].mul(b[l][j])); } } } r }
fn tr_t(a: &Mat) -> Mat { (0..a[0].len()).map(|j| (0..a.len()).map(|i| a[i][j]).collect()).collect() }
fn sub(a: &Mat, b: &Mat) -> Mat { a.iter().zip(b).map(|(x, y)| x.iter().zip(y).map(|(p, q)| p.sub(*q)).collect()).collect() }
fn scal(a: &Mat, c: I) -> Mat { a.iter().map(|r| r.iter().map(|x| x.mul(c)).collect()).collect() }
fn hs(a: &Mat, b: &Mat) -> I { let mut s = I::p(0.0); for i in 0..a.len() { for j in 0..a[0].len() { s = s.add(a[i][j].mul(b[i][j])); } } s }
fn kron(a: &Mat, b: &Mat) -> Mat { let (n, m) = (a.len(), b.len()); let mut r = zero(n * m, n * m);
    for i in 0..n { for j in 0..n { for k in 0..m { for l in 0..m { r[i * m + k][j * m + l] = a[i][j].mul(b[k][l]); } } } } r }
fn sq(x: f64) -> I { I::p(x).sqrt() }
// spin j = m/2, basis index i <-> M = -j + i
fn jplus(m: usize) -> Mat { let d = m + 1; let mut r = zero(d, d); let j = m as f64 / 2.0;
    for i in 0..m { let mm_ = -j + i as f64; r[i + 1][i] = sq((j - mm_) * (j + mm_ + 1.0)); } r }
// irreducible tensor operators T[k][q+k], HS-normalised, from J_+^k and lowering by [J_-, .]
fn tensors(m: usize) -> Vec<Vec<Mat>> { let jp = jplus(m); let jm = tr_t(&jp); let d = m + 1;
    let mut out = vec![]; let mut pw: Mat = (0..d).map(|i| (0..d).map(|j| I::p((i == j) as i32 as f64)).collect()).collect();
    for k in 0..=m { if k > 0 { pw = mm(&jp, &pw); }
        let nrm = hs(&pw, &pw).sqrt(); let top = scal(&pw, I::p(1.0).div(nrm));
        let mut ts = vec![top]; // q = k, k-1, ..., -k
        for s in 0..2 * k { let q = k as f64 - s as f64; let cur = ts.last().unwrap().clone();
            let com = sub(&mm(&jm, &cur), &mm(&cur, &jm)); ts.push(scal(&com, I::p(1.0).div(sq((k as f64 + q) * (k as f64 - q + 1.0))))); }
        ts.reverse(); out.push(ts); } out }
// isometry V_{j'} -> V_j (x) V_{1/2}, j' = j +/- 1/2 ; product index (i, s), s=0 down(-1/2), s=1 up(+1/2)
fn iota(m: usize, up_: bool) -> Mat { let j = m as f64 / 2.0; let mp = if up_ { m + 1 } else { m - 1 }; let jp = mp as f64 / 2.0;
    let mut r = zero(2 * (m + 1), mp + 1);
    for ip in 0..=mp { let mm_ = -jp + ip as f64;
        // component |j, M-1/2>|up> and |j, M+1/2>|down>
        let a = mm_ - 0.5; let b = mm_ + 0.5; let ia = a + j; let ib = b + j;
        let (ca, cb) = if up_ { (sq((j + mm_ + 0.5) / (2.0 * j + 1.0)), sq((j - mm_ + 0.5) / (2.0 * j + 1.0))) }
                       else { (I::p(0.0).sub(sq((j - mm_ + 0.5) / (2.0 * j + 1.0))), sq((j + mm_ + 0.5) / (2.0 * j + 1.0))) };
        if ia >= -1e-9 && ia <= m as f64 + 1e-9 { r[ia.round() as usize * 2 + 1][ip] = ca; }
        if ib >= -1e-9 && ib <= m as f64 + 1e-9 { r[ib.round() as usize * 2][ip] = cb; } }
    r }
fn main() {
    let args: Vec<String> = std::env::args().collect();
    let n: usize = args.get(1).map(|x| x.parse().unwrap()).unwrap_or(8);
    let g2s: Vec<f64> = args.get(2).map(|x| x.split(',').map(|y| y.parse().unwrap()).collect()).unwrap_or(vec![1.0]);
    let big = n + 4;
    let ts: Vec<Vec<Vec<Mat>>> = (0..=big + 1).map(|m| tensors(m)).collect();
    // checks: HS orthonormality of tensors for a few m
    let mut worst = 0.0f64; for m in [1usize, 4, 7] { for k1 in 0..=m { for q1 in 0..2 * k1 + 1 { for k2 in 0..=m { for q2 in 0..2 * k2 + 1 {
        let v = hs(&ts[m][k1][q1], &ts[m][k2][q2]); let e = if k1 == k2 && q1 == q2 { 1.0 } else { 0.0 }; worst = worst.max((v.m() - e).abs()); } } } } }
    println!("tensor operator orthonormality defect: {:.2e}", worst);
    // a-arrays: A[(m, up, k, kp)] -> vec over (q, sigma, qp) ; and gamma via T^{1/2}_{00}
    let mut aarr: HashMap<(usize, bool, usize, usize), Vec<I>> = HashMap::new();
    let mut gam: HashMap<(usize, bool, usize), I> = HashMap::new();
    for m in 0..=big { for &u in &[true, false] { if !u && m == 0 { continue; } let mp = if u { m + 1 } else { m - 1 }; if mp > big { continue; }
        let io = iota(m, u); let iot = tr_t(&io); let f = sq(2.0 * (m as f64 + 1.0) / (mp as f64 + 1.0));
        for k in 0..=m { for q in 0..2 * k + 1 {
            for sg in 0..4 { // sg 0..2 : T^{1/2}_{1,sigma}; sg 3: T^{1/2}_{0,0}
                let b = if sg < 3 { &ts[1][1][sg] } else { &ts[1][0][0] };
                let x = mm(&iot, &mm(&kron(&ts[m][k][q], b), &io));
                if sg == 3 { if k <= mp { let v = f.mul(hs(&ts[mp][k][q], &x)); if q == 0 { gam.insert((m, u, k), v); } } continue; }
                for kp in k.saturating_sub(1)..=k + 1 { if kp > mp || (k == 0 && kp == 0) { continue; }
                    let e = aarr.entry((m, u, k, kp)).or_insert(vec![I::p(0.0); (2 * k + 1) * 3 * (2 * kp + 1)]);
                    for qp in 0..2 * kp + 1 { e[(q * 3 + sg) * (2 * kp + 1) + qp] = f.mul(hs(&ts[mp][kp][qp], &x)); } } } } } } }
    // check closed-form gamma
    let mut gd = 0.0f64; for (&(m, u, k), v) in &gam { let (a, b) = if u { (m, m + 1) } else { (m - 1, m) }; if k > a { continue; }
        let cf = (((a + 1 - k) * (a + k + 2)) as f64 / (((a + 1) * (a + 2)) as f64)).sqrt(); gd = gd.max((v.m().abs() - cf).abs()); }
    println!("t1 multiplication: |numeric - closed-form gamma| <= {:.2e}", gd);
    // states
    let mut st: Vec<(usize, usize, usize)> = vec![]; for m1 in 0..=big { for m2 in 0..=big { for k in 0..=m1.min(m2) { st.push((m1, m2, k)); } } }
    let sid: HashMap<(usize, usize, usize), usize> = st.iter().enumerate().map(|(i, &s)| (s, i)).collect();
    type Sv = HashMap<usize, I>;
    let gamma = |a: usize, k: usize| -> I { sq(((a + 1 - k) * (a + k + 2)) as f64 / (((a + 1) * (a + 2)) as f64)) }; // a->a+1, needs k<=a
    let app_t = |which: usize, v: &Sv| -> Sv { let mut r = Sv::new();
        for (&i, &c) in v { let (m1, m2, k) = st[i];
            let mut push = |s: (usize, usize, usize), x: I| { if let Some(&j) = sid.get(&s) { let e = r.entry(j).or_insert(I::p(0.0)); *e = e.add(c.mul(x)); } else { panic!("out of big space {:?}", s); } };
            match which {
                1 => { push((m1 + 1, m2, k), gamma(m1, k)); if m1 >= 1 && k <= m1 - 1 { push((m1 - 1, m2, k), gamma(m1 - 1, k)); } }
                2 => { push((m1, m2 + 1, k), gamma(m2, k)); if m2 >= 1 && k <= m2 - 1 { push((m1, m2 - 1, k), gamma(m2 - 1, k)); } }
                _ => { // psi_{1/2 1/2 1} multiplication
                    for &u1 in &[true, false] { for &u2 in &[true, false] { if (!u1 && m1 == 0) || (!u2 && m2 == 0) { continue; }
                        let m1p = if u1 { m1 + 1 } else { m1 - 1 }; let m2p = if u2 { m2 + 1 } else { m2 - 1 };
                        for kp in k.saturating_sub(1)..=k + 1 { if kp > m1p.min(m2p) { continue; }
                            let (Some(a1), Some(a2)) = (aarr.get(&(m1, u1, k, kp)), aarr.get(&(m2, u2, k, kp))) else { continue };
                            let mut s = I::p(0.0); for idx in 0..a1.len() { s = s.add(a1[idx].mul(a2[idx])); }
                            let pref = I::p(1.0).div(sq(3.0 * (2 * k + 1) as f64 * (2 * kp + 1) as f64));
                            push((m1p, m2p, kp), s.mul(pref)); } } } } } }
        r };
    let half = I::p(0.5); let a3 = sq(3.0).mul(half);
    let app_t3 = |v: &Sv| -> Sv { let mut r = app_t(2, &app_t(1, v)); for (_, x) in r.iter_mut() { *x = x.mul(half); }
        for (j, x) in app_t(3, v) { let e = r.entry(j).or_insert(I::p(0.0)); *e = e.add(x.mul(a3)); } r };
    let addv = |r: &mut Sv, v: &Sv, c: f64| { for (&j, &x) in v { let e = r.entry(j).or_insert(I::p(0.0)); *e = e.add(x.mul(I::p(c))); } };
    let app_w = |v: &Sv| -> Sv { let mut r = Sv::new(); addv(&mut r, v, 4.0);
        let t1 = app_t(1, v); addv(&mut r, &app_t(1, &t1), -1.0); let t2 = app_t(2, v); addv(&mut r, &app_t(2, &t2), -1.0);
        let t3 = app_t3(v); addv(&mut r, &app_t3(&t3), -1.0); addv(&mut r, &app_t(1, &app_t(2, &t3)), 1.0); r };
    // symmetry checks of t3 on small states
    let mut asym = 0.0f64; let small: Vec<usize> = (0..st.len()).filter(|&i| st[i].0 <= 4 && st[i].1 <= 4).collect();
    for &i in &small { let vi: Sv = [(i, I::p(1.0))].into_iter().collect(); let ti = app_t3(&vi);
        for &j in &small { let vj: Sv = [(j, I::p(1.0))].into_iter().collect(); let tj = app_t3(&vj);
            let a = ti.get(&j).map_or(0.0, |x| x.m()); let b = tj.get(&i).map_or(0.0, |x| x.m()); asym = asym.max((a - b).abs()); } }
    println!("t3 symmetry defect (m<=4): {:.2e}", asym);
    // ||t3 . 1||^2 must be 1, <1,W 1> must be 3/2
    let one: Sv = [(sid[&(0, 0, 0)], I::p(1.0))].into_iter().collect();
    let t31 = app_t3(&one); let nn = t31.values().fold(I::p(0.0), |s, x| s.add(x.mul(*x)));
    let w1 = app_w(&one); println!("||t3||^2 = [{:.15}, {:.15}] (exact 1); <1|W|1> = {:.15} (exact 3/2)", nn.l, nn.h, w1[&sid[&(0, 0, 0)]].m());
    let ecut = ((n + 1) * (n + 3)) as f64 / 4.0;
    for sec in 0..4usize {
        let bas: Vec<usize> = (0..st.len()).filter(|&i| { let (m1, m2, _) = st[i]; m1 <= n && m2 <= n && m1 % 2 == sec / 2 && m2 % 2 == sec % 2 }).collect();
        let nb = bas.len(); let pos: HashMap<usize, usize> = bas.iter().enumerate().map(|(a, &b)| (b, a)).collect();
        let wv: Vec<Sv> = bas.iter().map(|&i| app_w(&[(i, I::p(1.0))].into_iter().collect())).collect();
        let mut wp = zero(nb, nb); let mut bb = zero(nb, nb);
        for b in 0..nb { for (&j, &x) in &wv[b] { if let Some(&a) = pos.get(&j) { wp[a][b] = x; } } }
        // BB* = P W Q W P : sum over states outside P
        let outs: Vec<Vec<(usize, I)>> = wv.iter().map(|v| v.iter().filter(|(j, _)| !pos.contains_key(j)).map(|(&j, &x)| (j, x)).collect()).collect();
        for a in 0..nb { let ma: HashMap<usize, I> = outs[a].iter().cloned().collect(); for b in a..nb { let mut s = I::p(0.0);
            for (j, x) in &outs[b] { if let Some(y) = ma.get(j) { s = s.add(x.mul(*y)); } } bb[a][b] = s; bb[b][a] = s; } }
        let kd: Vec<f64> = bas.iter().map(|&i| { let (m1, m2, _) = st[i]; ((m1 * (m1 + 2) + m2 * (m2 + 2)) as f64) / 4.0 }).collect();
        let mut wsym = 0.0f64; for a in 0..nb { for b in 0..nb { wsym = wsym.max((wp[a][b].m() - wp[b][a].m()).abs()); } }
        println!("sector {} (flux {:?}): dim {}, W symmetry defect {:.1e}", sec, (sec / 2, sec % 2), nb, wsym);
        for &g2 in &g2s {
            let d = g2 / 2.0 * ecut;
            let a: Mat = (0..nb).map(|i| (0..nb).map(|j| { let w = wp[i][j].mul(I::p(1.0).div(I::p(g2))); if i == j { w.add(I::p(g2 / 2.0).mul(I::p(kd[i]))) } else { w } }).collect()).collect();
            let am: Vec<Vec<f64>> = a.iter().map(|r| r.iter().map(|x| x.m()).collect()).collect();
            let (ev, x) = jacobi(am);
            let xm: Mat = x.iter().map(|r| r.iter().map(|&v| I::p(v)).collect()).collect(); let xt = tr_t(&xm);
            let xax = mm(&xt, &mm(&a, &xm)); let xx = mm(&xt, &xm); let xbx = mm(&xt, &mm(&bb, &xm));
            // Ritz upper bound for lowest: Rayleigh quotient of column 0
            let up0 = xax[0][0].div(xx[0][0]).h;
            let cert = |e: f64, skip: usize| -> bool { if e >= d { return false; } let f = I::p(1.0).div(I::p(g2 * g2).mul(I::p(d).sub(I::p(e))));
                let s: Mat = (skip..nb).map(|i| (skip..nb).map(|j| xax[i][j].sub(xx[i][j].mul(I::p(e))).sub(xbx[i][j].mul(f))).collect()).collect(); pd(&s) };
            let bis = |skip: usize, hi0: f64| -> f64 { let (mut lo, mut hi) = (0.0f64, hi0.min(d)); if !cert(lo, skip) { return f64::NAN; } for _ in 0..34 { let mid = 0.5 * (lo + hi); if cert(mid, skip) { lo = mid } else { hi = mid } } lo };
            let l0 = bis(0, ev[0] + 0.5); let l1 = bis(1, ev[1] + 0.5);
            println!("  g^2={:<6} E0 in [{:.7}, {:.7}]  E1 >= {:.7} (Ritz E1 {:.7})", g2, l0, up0, l1, ev[1]);
        }
    }
}
