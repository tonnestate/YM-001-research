// YM-T120: certified lower bounds for the single-link Dobrushin row sum of the SU(2) Wilson
// fluctuation specification (4D, 18 plaquette neighbours), with and without one vMF kernel factor.
// Outward rounding: every basic op widened by next_up/next_down; exp widened by 2 ulp (libm < 1 ulp).
fn lo(x: f64) -> f64 { x.next_down() }
fn hi(x: f64) -> f64 { x.next_up() }
fn elo(x: f64) -> f64 { lo(lo(x.exp())) }
fn ehi(x: f64) -> f64 { hi(hi(x.exp())) }
fn s_lo(t: f64) -> f64 { let v = lo(1.0 - hi(t * t)); if v <= 0.0 { 0.0 } else { lo(v.sqrt()) } }
fn s_hi(t: f64) -> f64 { hi(hi(1.0 - lo(t * t)).min(1.0).sqrt()) }

/// enclosure [wl, wh] of sqrt(1-t^2) e^{kappa t} on t in [t0,t1], kappa in [k0,k1], k0 >= 0
fn wenc(t0: f64, t1: f64, k0: f64, k1: f64) -> (f64, f64) {
    let smin = s_lo(t0).min(s_lo(t1));
    let smax = if t0 <= 0.0 && t1 >= 0.0 { 1.0 } else { s_hi(t0).max(s_hi(t1)) };
    let pmin = if t0 >= 0.0 { lo(k0 * t0) } else { lo(k1 * t0) };
    let pmax = if t1 >= 0.0 { hi(k1 * t1) } else { hi(k0 * t1) };
    (lo(smin * elo(pmin)), hi(smax * ehi(pmax)))
}
const N: usize = 4096; // dyadic cells on [-1,1]; t_i = -1 + 2i/N exact
fn tt(i: usize) -> f64 { -1.0 + 2.0 * (i as f64) / (N as f64) }
const DT: f64 = 2.0 / N as f64;

/// lower bound of c1(kappa) = 2 P_kappa(t>0) - 1 (TV lower bound, antipodal mean flip)
fn c1_lo(k: f64) -> f64 {
    let (mut nl, mut mh) = (0.0f64, 0.0f64);
    for i in 0..N {
        let (wl, wh) = wenc(tt(i), tt(i + 1), k, k);
        if tt(i) >= 0.0 { nl = lo(nl + lo(wl * DT)); } else { mh = hi(mh + hi(wh * DT)); }
    }
    lo(1.0 - hi(hi(2.0 * mh) / lo(nl + mh)))
}
fn c1_hi(k: f64) -> f64 {
    let (mut nh, mut ml) = (0.0f64, 0.0f64);
    for i in 0..N {
        let (wl, wh) = wenc(tt(i), tt(i + 1), k, k);
        if tt(i) >= 0.0 { nh = hi(nh + hi(wh * DT)); } else { ml = lo(ml + lo(wl * DT)); }
    }
    hi(1.0 - lo(lo(2.0 * ml) / hi(nh + ml)))
}

/// lower bound of g = E_kappa[clamp(t b/(r sqrt(1-t^2)), -1, 1)], kappa = sqrt(r^2+b^2),
/// uniformly over b in [b0,b1], r in [r0,r1] (r1 > 0)
fn g_lo(b0: f64, b1: f64, r0: f64, r1: f64) -> f64 {
    let k0 = lo(lo(lo(r0 * r0) + lo(b0 * b0)).sqrt());
    let k1 = hi(hi(hi(r1 * r1) + hi(b1 * b1)).sqrt());
    let (mut num, mut dl, mut dh) = (0.0f64, 0.0f64, 0.0f64);
    for i in 0..N {
        let (t0, t1) = (tt(i), tt(i + 1));
        let (wl, wh) = wenc(t0, t1, k0, k1);
        let (il, ih) = (lo(wl * DT), hi(wh * DT));
        dl = lo(dl + il); dh = hi(dh + ih);
        let h = if t0 >= 0.0 {
            let d = hi(r1 * s_hi(t0));
            lo(lo(t0 * b0) / d).min(1.0)
        } else {
            let d = lo(r0 * s_lo(t0));
            if d <= 0.0 { -1.0 } else { (-hi(hi(-t0 * b1) / d)).max(-1.0) }
        };
        num = if h >= 0.0 { lo(num + lo(h * il)) } else { lo(num - hi(-h * ih)) };
    }
    if num >= 0.0 { lo(num / dh) } else { -hi(-num / dl) }
}

fn main() {
    // (A) free fine links (no kernel factor): row >= 18 c1(beta); c1 increasing in kappa.
    let mut bd = None;
    for j in 1..=4096 { let b = j as f64 / 4096.0; if lo(18.0 * c1_lo(b)) >= 1.0 { bd = Some(b); break; } }
    let bd = bd.expect("no beta_D");
    let bprev = bd - 1.0 / 4096.0;
    println!("(A) beta_D = {bd:.6}: 18*c1_lo = {:.6} >= 1; at {bprev:.6}: 18*c1_hi = {:.6}", 18.0 * c1_lo(bd), 18.0 * c1_hi(bprev));
    for &b in &[0.0556f64, 0.25, 1.0, 2.3] { println!("    beta={b}: c1 in [{:.6},{:.6}], row_lo={:.4}", c1_lo(b), c1_hi(b), 18.0 * c1_lo(b)); }
    // (B) one vMF kernel factor of strength a > 5 beta: row >= c1(r+5beta) + 18 g(beta, r), r = a - 5 beta.
    let (bmax, rmax) = (4.0f64, 40.0f64);
    let mut stack = vec![(bd, bmax, 0.0f64, rmax, 0u32)];
    let (mut ok, mut minrow, mut maxdepth) = (0u64, f64::INFINITY, 0u32);
    while let Some((b0, b1, r0, r1, dep)) = stack.pop() {
        let row = lo(c1_lo(lo(r0 + lo(5.0 * b0))) + lo(18.0 * g_lo(b0, b1, r0, r1)));
        if row >= 1.0 { ok += 1; minrow = minrow.min(row); maxdepth = maxdepth.max(dep); continue; }
        assert!(dep < 40, "FAIL {}", format!(" cell b=[{b0},{b1}] r=[{r0},{r1}] row_lo={row}"));
        if (b1 - b0) / b0 > (r1 - r0) / (r1 + 0.05) { let m = 0.5 * (b0 + b1); stack.push((b0, m, r0, r1, dep + 1)); stack.push((m, b1, r0, r1, dep + 1)); }
        else { let m = 0.5 * (r0 + r1); stack.push((b0, b1, r0, m, dep + 1)); stack.push((b0, b1, m, r1, dep + 1)); }
    }
    println!("(B) beta in [{bd:.6},{bmax}], r in [0,{rmax}]: {ok} cells certified, min row_lo = {minrow:.6}, max depth {maxdepth}");
    // tail r >= R: need 9 beta_D (1 - 1.5e R^.5 e^{-R/2}) >= 30 e R^1.5 e^{-R}  (both sides monotone, see T120 §4)
    let e = ehi(1.0);
    let l = lo(9.0 * bd * lo(1.0 - hi(1.5 * e * hi(rmax.sqrt()) * ehi(-rmax / 2.0))));
    let r = hi(30.0 * e * hi(rmax * rmax.sqrt()) * ehi(-rmax));
    println!("(B) tail r >= {rmax}: lhs {l:.3e} >= rhs {r:.3e}: {}", l >= r);
    assert!(l >= r);
}
#[cfg(test)] mod t { use super::*; #[test] fn g_points(){ for &(b,r) in &[(1.0,2.0),(0.2,0.5),(2.3,10.0)] { println!("b={b} r={r}: g_lo={:.4}", g_lo(b,b,r,r)); } } }
