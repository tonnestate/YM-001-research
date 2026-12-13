// YM-RECON-001 D2: tree-level SF twist curvature under exact blocking l=4 -> 2.
// The abelian (tau3) sector only: at tree level the symmetric twist couples to nothing else.
// S = (beta/2) sum_p alpha_p^2; curvature c = beta * min_x |D x + e|^2 with eps = 1 (beta = 1).
// Build: rustc -O main.rs -o sfbt ; run: ./sfbt
type Mat = Vec<Vec<f64>>;

struct Sys { l: usize, t: usize, nfree: usize, d: Mat, e: Vec<f64> }

impl Sys {
    fn site(l: usize, x: [usize; 3]) -> usize { x[0] + l * (x[1] + l * x[2]) }
    // free index of spatial link (s,t,k), t in 1..T
    fn fs(&self, s: usize, t: usize, k: usize) -> usize { ((t - 1) * self.l.pow(3) + s) * 3 + k }
    // free index of time link (s,t), t in 0..T
    fn ft(&self, s: usize, t: usize) -> usize { 3 * self.l.pow(3) * (self.t - 1) + t * self.l.pow(3) + s }

    // w0, wt: eps-coefficient of the fixed spatial boundary links at t=0 and t=T
    fn new(l: usize, t: usize, w0: f64, wt: f64) -> Sys {
        let v = l.pow(3);
        let nfree = 3 * v * (t - 1) + v * t;
        let mut s = Sys { l, t, nfree, d: vec![], e: vec![] };
        let shift = |x: [usize; 3], k: usize| { let mut y = x; y[k] = (y[k] + 1) % l; y };
        for x2 in 0..l { for x1 in 0..l { for x0 in 0..l {
            let x = [x0, x1, x2];
            let sx = Self::site(l, x);
            // spatial link term: Some(free idx) or fixed value
            let sp = |s: &Sys, site: usize, tt: usize, k: usize, row: &mut Vec<f64>, c: f64, e: &mut f64| {
                if tt == 0 { *e += c * w0 } else if tt == t { *e += c * wt } else { row[s.fs(site, tt, k)] += c }
            };
            for k in 0..3 {
                let sxk = Self::site(l, shift(x, k));
                // time-space plaquettes: A0(x,t) + Ak(x,t+1) - A0(x+k,t) - Ak(x,t)
                for tt in 0..t {
                    let mut row = vec![0.0; nfree]; let mut e = 0.0;
                    row[s.ft(sx, tt)] += 1.0; row[s.ft(sxk, tt)] -= 1.0;
                    sp(&s, sx, tt + 1, k, &mut row, 1.0, &mut e);
                    sp(&s, sx, tt, k, &mut row, -1.0, &mut e);
                    s.d.push(row); s.e.push(e);
                }
                // space-space plaquettes k<j at interior times (boundary ones are eps-independent constants = 0)
                for j in (k + 1)..3 {
                    let sxj = Self::site(l, shift(x, j));
                    for tt in 1..t {
                        let mut row = vec![0.0; nfree];
                        row[s.fs(sx, tt, k)] += 1.0; row[s.fs(sxk, tt, j)] += 1.0;
                        row[s.fs(sxj, tt, k)] -= 1.0; row[s.fs(sx, tt, j)] -= 1.0;
                        s.d.push(row); s.e.push(0.0);
                    }
                }
            }
        }}}
        s
    }
}

fn gram(a: &Mat, ca: &[usize], b: &Mat, cb: &[usize]) -> Mat {
    // (A[:,ca])^T (B[:,cb]) for row-stored A,B with same rows
    let mut g = vec![vec![0.0; cb.len()]; ca.len()];
    for r in 0..a.len() {
        let ar = &a[r]; let br = &b[r];
        for (i, &ci) in ca.iter().enumerate() { let v = ar[ci]; if v == 0.0 { continue }
            for (j, &cj) in cb.iter().enumerate() { g[i][j] += v * br[cj] } }
    }
    g
}

// Solve A X = B for PSD singular A, B in range(A): pivoted Cholesky, null pivots dropped.
fn psd_solve(a: &Mat, b: &Mat) -> (Mat, usize) {
    let n = a.len(); let m = if n > 0 { b[0].len() } else { 0 };
    let mut l = a.clone(); let mut perm: Vec<usize> = (0..n).collect();
    let tol = 1e-10 * (0..n).map(|i| a[i][i]).fold(0.0, f64::max);
    let mut r = 0;
    while r < n {
        let (mut p, mut best) = (r, l[r][r]);
        for i in r..n { if l[i][i] > best { best = l[i][i]; p = i } }
        if best <= tol { break }
        l.swap(r, p); for row in l.iter_mut() { row.swap(r, p) } perm.swap(r, p);
        let piv = l[r][r].sqrt(); l[r][r] = piv;
        for i in (r + 1)..n { l[i][r] /= piv }
        for j in (r + 1)..n { let ljr = l[j][r]; if ljr == 0.0 { continue }
            for i in j..n { let v = l[i][r] * ljr; l[i][j] -= v; } }
        // keep symmetric lower part only: mirror for diagonal-pivot lookup
        for j in (r + 1)..n { for i in (j + 1)..n { l[j][i] = l[i][j] } }
        r += 1;
    }
    let mut x = vec![vec![0.0; m]; n];
    for c in 0..m {
        let mut y = vec![0.0; r];
        for i in 0..r { let mut s = b[perm[i]][c]; for k in 0..i { s -= l[i][k] * y[k] } y[i] = s / l[i][i] }
        for i in (0..r).rev() { let mut s = y[i]; for k in (i + 1)..r { s -= l[k][i] * y[k] } y[i] = s / l[i][i] }
        for i in 0..r { x[perm[i]][c] = y[i] }
    }
    (x, r)
}

fn col(v: &[f64]) -> Mat { v.iter().map(|&a| vec![a]).collect() }
fn ete(e: &[f64]) -> f64 { e.iter().map(|a| a * a).sum() }

// min_x |D x + e|^2
fn curvature(s: &Sys) -> (f64, usize) {
    let all: Vec<usize> = (0..s.nfree).collect();
    let g = gram(&s.d, &all, &s.d, &all);
    let b: Vec<f64> = (0..s.nfree).map(|j| s.d.iter().zip(&s.e).map(|(r, e)| r[j] * e).sum()).collect();
    let (x, rk) = psd_solve(&g, &col(&b));
    (ete(&s.e) + (0..s.nfree).map(|j| b[j] * x[j][0]).sum::<f64>() * -1.0, rk)
}

fn main() {
    let a: Vec<usize> = std::env::args().skip(1).map(|x| x.parse().unwrap()).collect();
    let (l, t) = if a.len() == 2 { (a[0], a[1]) } else { (4usize, 4usize) };
    let fine = Sys::new(l, t, -0.5, 0.5);
    let (c_fine, rk_f) = curvature(&fine);
    let coarse = Sys::new(l / 2, t / 2, -1.0, 1.0); // eps' = 2 eps (Satz 246)
    let (c_w, rk_c) = curvature(&coarse);

    // exact blocking: coarse free link -> (pivot, partner) fine free links (straight path product)
    let lc = l / 2; let vc = lc.pow(3);
    let mut pivot = vec![0usize; coarse.nfree]; let mut partner = vec![0usize; coarse.nfree];
    for x2 in 0..lc { for x1 in 0..lc { for x0 in 0..lc {
        let xc = [x0, x1, x2]; let sc = Sys::site(lc, xc);
        let xf = [2 * x0, 2 * x1, 2 * x2]; let sf = Sys::site(l, xf);
        for tc in 1..(t / 2) { for k in 0..3 { // coarse spatial at coarse t' -> fine t=2t'
            let mut y = xf; y[k] = (y[k] + 1) % l;
            let ci = coarse.fs(sc, tc, k);
            pivot[ci] = fine.fs(sf, 2 * tc, k); partner[ci] = fine.fs(Sys::site(l, y), 2 * tc, k);
        }}
        for tau in 0..(t / 2) {
            let ci = coarse.ft(sc, tau);
            pivot[ci] = fine.ft(sf, 2 * tau); partner[ci] = fine.ft(sf, 2 * tau + 1);
        }
    }}}
    let _ = vc;
    // x = P y + Q z ; z = non-pivot fine free vars
    let is_piv: std::collections::HashMap<usize, usize> = pivot.iter().enumerate().map(|(c, &p)| (p, c)).collect();
    let part_of: std::collections::HashMap<usize, usize> = partner.iter().enumerate().map(|(c, &p)| (p, c)).collect();
    let zvars: Vec<usize> = (0..fine.nfree).filter(|j| !is_piv.contains_key(j)).collect();
    let rows = fine.d.len();
    let mut dq: Mat = vec![vec![0.0; zvars.len()]; rows];
    let mut dp: Mat = vec![vec![0.0; coarse.nfree]; rows];
    for r in 0..rows {
        for (zi, &j) in zvars.iter().enumerate() {
            let mut v = fine.d[r][j];
            if let Some(&c) = part_of.get(&j) { v -= fine.d[r][pivot[c]] }
            dq[r][zi] = v;
        }
        for c in 0..coarse.nfree { dp[r][c] = fine.d[r][pivot[c]] }
    }
    let zi: Vec<usize> = (0..zvars.len()).collect(); let yi: Vec<usize> = (0..coarse.nfree).collect();
    let g = gram(&dq, &zi, &dq, &zi);
    let qa = gram(&dq, &zi, &dp, &yi);
    let ecol: Mat = fine.e.iter().map(|&v| vec![v]).collect();
    let qe = gram(&dq, &zi, &ecol, &[0]);
    let mut rhs = qa.clone(); for i in 0..zvars.len() { rhs[i].push(qe[i][0]) }
    let (sol, rk_z) = psd_solve(&g, &rhs);
    let aa = gram(&dp, &yi, &dp, &yi);
    let ae = gram(&dp, &yi, &ecol, &[0]);
    let nc = coarse.nfree;
    let mut meff = aa.clone(); let mut lin = vec![0.0; nc];
    for i in 0..nc {
        for j in 0..nc { meff[i][j] -= (0..zvars.len()).map(|k| qa[k][i] * sol[k][j]).sum::<f64>() }
        lin[i] = ae[i][0] - (0..zvars.len()).map(|k| qa[k][i] * sol[k][nc]).sum::<f64>();
    }
    let c0 = ete(&fine.e) - (0..zvars.len()).map(|k| qe[k][0] * sol[k][nc]).sum::<f64>();
    let (ysol, rk_y) = psd_solve(&meff, &col(&lin));
    let c_eff = c0 - (0..nc).map(|i| lin[i] * ysol[i][0]).sum::<f64>();

    // Wilson coarse form and linear term, same coarse variables
    let call: Vec<usize> = (0..nc).collect();
    let mw = gram(&coarse.d, &call, &coarse.d, &call);
    let ce: Mat = coarse.e.iter().map(|&v| vec![v]).collect();
    let lw = gram(&coarse.d, &call, &ce, &[0]);
    let (mut dn, mut wn, mut ln) = (0.0f64, 0.0f64, 0.0f64);
    for i in 0..nc { for j in 0..nc { dn += (meff[i][j] - mw[i][j]).powi(2); wn += mw[i][j].powi(2) }
        ln += (lin[i] - lw[i][0]).powi(2) }
    // Twist response direction on the coarse lattice: y* (coarse minimiser of A_eff); compare forms on it
    let ys: Vec<f64> = (0..nc).map(|i| ysol[i][0]).collect();
    let q = |m: &Mat| -> f64 { (0..nc).map(|i| (0..nc).map(|j| ys[i] * m[i][j] * ys[j]).sum::<f64>()).sum() };
    let dl: f64 = (0..nc).map(|i| (lin[i] - lw[i][0]) * ys[i]).sum();

    println!("tree-level SF twist curvature, symmetric family, beta=1, l={l} T={t} -> {} {}", l / 2, t / 2);
    println!("fine   c_l      = {c_fine:.12}   (analytic 3 l^3/T = {})  rank {rk_f}/{}", 3 * l.pow(3) / t, fine.nfree);
    println!("Wilson c_W(l/2) = {c_w:.12}   (eps'=2eps)  rank {rk_c}/{}", coarse.nfree);
    println!("blocked c_eff   = {c_eff:.12}   (Schur: z-rank {rk_z}/{}, y-rank {rk_y}/{nc})", zvars.len());
    println!("residual (c_eff - c_l)/c_l = {:.3e} ; (c_W - c_l)/c_l = {:.3e}", (c_eff - c_fine) / c_fine, (c_w - c_fine) / c_fine);
    println!("|M_eff - M_W|_F / |M_W|_F = {:.6} ; |l_eff - l_W| = {:.6}", (dn / wn).sqrt(), ln.sqrt());
    println!("on twist response y*: y*.(M_eff-M_W).y* = {:.3e} ; (l_eff-l_W).y* = {:.3e}", q(&meff) - q(&mw), dl);
    println!("y* range: min {:.6} max {:.6}", ys.iter().cloned().fold(f64::MAX, f64::min), ys.iter().cloned().fold(f64::MIN, f64::max));
}
