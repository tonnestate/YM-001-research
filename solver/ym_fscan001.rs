// YM-FSCAN-001 core: certified bounds on low-energy spectral weight W(m) = mu((0,m]) from
// Euclidean correlator intervals lo_k <= C(t_k) = int e^{-E t_k} dmu(E) <= hi_k, mu >= 0 (reflection positivity).
// Method: dual LP (Mutzel–Tilloy 2606.09791 idea, LP instead of SDP). Any dual-feasible y gives a rigorous bound;
// feasibility on the continuum E in [0,inf) is checked with a Lipschitz bound and repaired via the t=0 constant term.
// DIAGNOSTIC instrument, not a proof. Single file by design (ponytail: one LP, no module tree).
const T: usize = 12; // t = 0..T-1 (lattice units)

// ---------- dense two-phase simplex: maximize c.x s.t. a x <= b, x >= 0 (Bland's rule) ----------
fn simplex(c: &[f64], a: &[Vec<f64>], b: &[f64]) -> Option<(f64, Vec<f64>)> {
    let (m, n) = (a.len(), c.len());
    let neg: Vec<usize> = (0..m).filter(|&i| b[i] < 0.0).collect();
    let na = neg.len();
    let nc = n + m + na;
    let mut tab = vec![vec![0.0; nc + 1]; m];
    let mut basis = vec![0usize; m];
    let mut ai = 0;
    for i in 0..m {
        let s = if b[i] < 0.0 { -1.0 } else { 1.0 };
        for j in 0..n { tab[i][j] = s * a[i][j]; }
        tab[i][n + i] = s;
        tab[i][nc] = s * b[i];
        if b[i] < 0.0 { tab[i][n + m + ai] = 1.0; basis[i] = n + m + ai; ai += 1; } else { basis[i] = n + i; }
    }
    let eps = 1e-11;
    let run = |tab: &mut Vec<Vec<f64>>, basis: &mut Vec<usize>, obj: &mut Vec<f64>, allowed: usize| -> bool {
        for _ in 0..200000 {
            let Some(j) = (0..allowed).find(|&j| obj[j] < -eps) else { return true };
            let mut best: Option<(f64, usize)> = None;
            for i in 0..tab.len() {
                if tab[i][j] > 1e-9 {
                    let r = tab[i][nc] / tab[i][j];
                    if best.map_or(true, |(br, bi)| r < br - 1e-15 || (r <= br + 1e-15 && basis[i] < basis[bi])) { best = Some((r, i)); }
                }
            }
            let Some((_, p)) = best else { return false }; // unbounded
            let pv = tab[p][j];
            for x in tab[p].iter_mut() { *x /= pv; }
            for i in 0..tab.len() { if i != p { let f = tab[i][j]; if f != 0.0 { for k in 0..=nc { tab[i][k] -= f * tab[p][k]; } } } }
            let f = obj[j]; for k in 0..=nc { obj[k] -= f * tab[p][k]; }
            basis[p] = j;
        }
        false
    };
    if na > 0 {
        let mut obj = vec![0.0; nc + 1];
        for k in 0..na { obj[n + m + k] = 1.0; }
        for i in 0..m { if basis[i] >= n + m { for k in 0..=nc { obj[k] -= tab[i][k]; } } }
        run(&mut tab, &mut basis, &mut obj, nc); // phase-I max is 0; a spurious "unbounded" on a tiny column is harmless
        if obj[nc] < -1e-8 { return None; }
        for i in 0..m { if basis[i] >= n + m {
            if let Some(j) = (0..n + m).find(|&j| tab[i][j].abs() > 1e-9) {
                let pv = tab[i][j]; for x in tab[i].iter_mut() { *x /= pv; }
                for r in 0..m { if r != i { let f = tab[r][j]; if f != 0.0 { for k in 0..=nc { tab[r][k] -= f * tab[i][k]; } } } }
                basis[i] = j;
            }
        } }
    }
    let mut obj = vec![0.0; nc + 1];
    for j in 0..n { obj[j] = -c[j]; }
    for i in 0..m { let bc = basis[i]; if bc < n + m { let f = obj[bc]; if f != 0.0 { for k in 0..=nc { obj[k] -= f * tab[i][k]; } } } }
    if !run(&mut tab, &mut basis, &mut obj, n + m) { return None; }
    let mut x = vec![0.0; n];
    for i in 0..m { if basis[i] < n { x[basis[i]] = tab[i][nc]; } }
    Some((obj[nc], x))
}

fn g(y: &[f64], e: f64) -> f64 { (0..T).map(|k| y[k] * (-e * k as f64).exp()).sum() }

// rigorous (mod float) min/max of g on [e0,e1] via grid + Lipschitz L = sum |y_k| k
fn range(y: &[f64], e0: f64, e1: f64) -> (f64, f64) {
    let lip: f64 = (0..T).map(|k| y[k].abs() * k as f64).sum();
    let n = 20000; let h = (e1 - e0) / n as f64;
    let (mut lo, mut hi) = (f64::MAX, f64::MIN);
    for i in 0..=n { let v = g(y, e0 + i as f64 * h); lo = lo.min(v); hi = hi.max(v); }
    (lo - lip * h / 2.0, hi + lip * h / 2.0)
}

// certified W_max(m) (upper) and W_min(m) (lower) from intervals
fn bounds(lo: &[f64], hi: &[f64], m: f64) -> (f64, f64) {
    let emax = 12.0;
    let grid: Vec<f64> = (0..=700).map(|i| emax * (i as f64 / 700.0).powi(2)).chain([m]).collect();
    let row = |e: f64| -> Vec<f64> { (0..2 * T).map(|j| if j < T { (-e * j as f64).exp() } else { -(-e * (j - T) as f64).exp() }).collect() };
    // box sum |y| <= YMAX: without it the grid LP is unbounded (huge oscillating y negative between grid points)
    let ybox: Vec<f64> = vec![1.0; 2 * T];
    const YMAX: f64 = 300.0;
    let tail = |y: &[f64]| -> f64 { (1..T).map(|k| y[k].abs() * (-emax * k as f64).exp()).sum() };
    // upper: min sum hi y+ - lo y-  s.t. g(E) >= 1 on [0,m], >= 0 on (m,inf)
    let mut a = vec![]; let mut b = vec![];
    for &e in &grid { a.push(row(e).iter().map(|v| -v).collect()); b.push(if e <= m { -1.0 } else { 0.0 }); }
    a.push(ybox.clone()); b.push(YMAX);
    let c: Vec<f64> = (0..2 * T).map(|j| if j < T { -hi[j] } else { lo[j - T] }).collect();
    let wmax = match simplex(&c, &a, &b) {
        None => f64::NAN,
        Some((_, x)) => {
            let y: Vec<f64> = (0..T).map(|k| x[k] - x[T + k]).collect();
            let (l1, _) = range(&y, 0.0, m);
            let (l2, _) = range(&y, m, emax);
            let l3 = y[0] - tail(&y);
            let e = (-l2.min(l3)).max(0.0); // shift by e via y+_0
            let d = 1.0 - l1;              // g >= 1-d on [0,m]
            let val: f64 = (0..T).map(|k| if y[k] > 0.0 { y[k] * hi[k] } else { y[k] * lo[k] }).sum();
            let den = 1.0 - d + e; // certificate g' = (g+e)/den needs den > 0
            if den > 1e-3 { (val + e * hi[0]) / den.min(1.0) } else { f64::INFINITY }
        }
    };
    // always-valid single-term duals: W <= e^{t m} hi_t
    let simple = (0..T).map(|t| (t as f64 * m).exp() * hi[t]).fold(f64::INFINITY, f64::min);
    let wmax = if wmax.is_nan() { simple } else { wmax.min(simple) };
    // lower: max sum lo y+ - hi y-  s.t. g(E) <= 1 on (0,m], <= 0 on (m,inf)
    let mut a = vec![]; let mut b = vec![];
    for &e in grid.iter().filter(|&&e| e > 0.0) { a.push(row(e)); b.push(if e <= m { 1.0 } else { 0.0 }); }
    a.push(ybox.clone()); b.push(YMAX);
    let c: Vec<f64> = (0..2 * T).map(|j| if j < T { lo[j] } else { -hi[j - T] }).collect();
    let wmin = match simplex(&c, &a, &b) {
        None => f64::NAN,
        Some((_, x)) => {
            let y: Vec<f64> = (0..T).map(|k| x[k] - x[T + k]).collect();
            let (_, u1) = range(&y, 1e-12, m);
            let (_, u2) = range(&y, m, emax);
            let u3 = y[0] + tail(&y);
            let e = u2.max(u3).max(0.0);
            let d = (u1 - 1.0).max(0.0);
            let val: f64 = (0..T).map(|k| if y[k] > 0.0 { y[k] * lo[k] } else { y[k] * hi[k] }).sum();
            ((val - e * hi[0]) / (1.0 + d)).max(0.0)
        }
    };
    let wmin = if wmin.is_nan() { 0.0 } else { wmin };
    (wmax, wmin)
}

fn corr(spec: &[(f64, f64)], cont: Option<fn(f64) -> f64>) -> Vec<f64> {
    (0..T).map(|t| { let tf = t as f64;
        spec.iter().map(|(w, e)| w * (-e * tf).exp()).sum::<f64>() + cont.map_or(0.0, |f| f(tf)) }).collect()
}
fn gapless(t: f64) -> f64 { if t == 0.0 { 1.0 } else { 2.0 * (1.0 - (1.0 + t) * (-t).exp()) / (t * t) } } // rho = 2E on (0,1)

fn main() {
    println!("# YM-FSCAN-001 calibration. T={T} times, normalized total weight 1. Bounds certified mod floating point.");
    let massive = vec![(0.7, 1.0), (0.3, 2.5)];
    let mut cases: Vec<(String, Vec<f64>, f64, f64)> = vec![]; // name, C, true W(0.2), true W(0.5)
    cases.push(("massive M=1".into(), corr(&massive, None), 0.0, 0.0));
    cases.push(("gapless rho=2E (T011/Maxwell-like)".into(), corr(&[], Some(gapless)), 0.04, 0.25));
    for eps in [1e-2, 1e-3, 1e-6] {
        let s: Vec<(f64, f64)> = massive.iter().map(|(w, e)| (w * (1.0 - eps), *e)).chain([(eps, 0.05)]).collect();
        cases.push((format!("hidden eps={eps:e} at E=0.05"), corr(&s, None), eps, eps));
    }
    for (label, abs, rel) in [("absolute noise 1e-3 (MC-like)", 1e-3, 0.0), ("relative noise 1e-6 (high precision)", 0.0, 1e-6)] {
        println!("\n## {label}");
        for (name, cc, w2, w5) in &cases {
            let lo: Vec<f64> = cc.iter().enumerate().map(|(k, v)| if k == 0 { *v } else { v - abs - rel * v }).collect();
            let hi: Vec<f64> = cc.iter().enumerate().map(|(k, v)| if k == 0 { *v } else { v + abs + rel * v }).collect();
            let (a2, b2) = bounds(&lo, &hi, 0.2);
            let (a5, b5) = bounds(&lo, &hi, 0.5);
            println!("{name:40} m=0.2: true {w2:.1e} in [{b2:.3e}, {a2:.3e}]   m=0.5: true {w5:.1e} in [{b5:.3e}, {a5:.3e}]");
        }
    }
    // existing EMPIRICAL data: results/ym_final_viz/maxwell_control.txt, channel p=2pi/L, L=10 (free photon a*E=0.618)
    println!("\n## existing Maxwell-control data (L=10, p=2pi/L), intervals from a*E_eff +- 2 sigma, C(0)=1");
    for (name, me) in [("SU(2) b=2.4", vec![(2.863f64, 0.046f64), (1.739, 0.323)]),
                       ("U(1) b=1.5", vec![(0.639f64, 0.017f64), (0.536, 0.029), (0.464, 0.041), (0.337, 0.063), (0.128, 0.036)])] {
        let k = me.len() + 1;
        let (mut lo, mut hi) = (vec![1.0; T], vec![1.0; T]);
        for t in 1..T {
            if t < k { let (m_, s) = me[t - 1]; lo[t] = lo[t - 1] * (-(m_ + 2.0 * s)).exp(); hi[t] = hi[t - 1] * (-(m_ - 2.0 * s)).exp(); }
            else { lo[t] = 0.0; hi[t] = hi[t - 1]; } // no data: only positivity + monotonicity
        }
        let (a, b) = bounds(&lo, &hi, 0.7);
        println!("{name:12} W(0.7) in [{b:.3e}, {a:.3e}]  (times with data: {})", k);
    }
}
