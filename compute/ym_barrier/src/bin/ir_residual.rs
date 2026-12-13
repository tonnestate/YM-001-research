// T147: (1) Maxwell negative control, exact oscillator purity (rigorous upper bound on P):
//     P <= prod_k (1-q_k)/(1+q_k), q_k = e^{-l w_k}, 2 polarizations, k != 0; zero/flux sectors only lower P.
// (2) SU(2) spectral MODEL (evidence only, literature values, not a bound): torelons + glueballs,
//     R_i = sum e^{-l E}, S_i = sum e^{-lE}(lE+1); geometries: time extent l, spatial boxes
//     P1:(1,1,1) P2:(2,1,1) P3:(2,2,1) P4:(2,2,2) in units of l. Target -log Q <= ln(450/449).
use std::f64::consts::PI;
const BOXES: [[f64; 3]; 4] = [[1.0, 1.0, 1.0], [2.0, 1.0, 1.0], [2.0, 2.0, 1.0], [2.0, 2.0, 2.0]];
const W: [f64; 4] = [8.0, 4.0, 2.0, 1.0];
fn modes(b: &[f64; 3], nmax: i32, mut f: impl FnMut(f64)) {
    // f(|p| * l) over p = 2 pi n_j / (b_j l), n != 0
    for a in -nmax..=nmax { for c in -nmax..=nmax { for d in -nmax..=nmax {
        if a == 0 && c == 0 && d == 0 { continue; }
        let s = (a as f64 / b[0]).powi(2) + (c as f64 / b[1]).powi(2) + (d as f64 / b[2]).powi(2);
        f(2.0 * PI * s.sqrt());
    }}}
}
fn main() {
    let target = (450.0f64 / 449.0).ln();
    println!("target -log Q <= {target:.7e}");
    // (1) Maxwell: scale invariant (l w = 2 pi |n|/b), independent of l and a.
    let mut neglogq = 0.0;
    for (i, b) in BOXES.iter().enumerate() {
        let mut lp = 0.0;
        modes(b, 12, |lw| { let q = (-lw).exp(); lp += 2.0 * ((1.0 + q) / (1.0 - q)).ln(); });
        println!("Maxwell P{}: -log P >= {lp:.5e}", i + 1);
        neglogq += W[i] * lp;
    }
    println!("Maxwell: -log Q >= {neglogq:.5e}  vs target {target:.3e}: certificate impossible for every l ({}x)", (neglogq / target).round());
    // (2) SU(2) model. EXTERN literature values (from memory, not read): m0++/sqrt(sigma)=3.78, m2++=5.45 (mult 5).
    let gb = [(3.78f64, 1.0f64), (5.45, 5.0)];
    let est = |x: f64, ent: bool| -> f64 {
        let mut tot = 0.0;
        for (i, b) in BOXES.iter().enumerate() {
            let mut r = 0.0;
            let mut add = |le: f64, mult: f64| { r += mult * (-le).exp() * if ent { le + 1.0 } else { 1.0 }; };
            for &(m, mult) in &gb {
                let lm = m * x;
                add(lm, mult);
                modes(b, 6, |lp| add((lm * lm + lp * lp).sqrt(), mult));
            }
            // torelons: Z2 flux winding spatial dir j of length L=b_j l; NG ground energy; momentum along other dirs
            for j in 0..3 {
                let s_l2 = (x * b[j]).powi(2); // sigma L^2
                if s_l2 <= 2.0 * PI / 3.0 { return f64::INFINITY; }
                let le0 = (s_l2 / b[j]) * (1.0 - 2.0 * PI / (3.0 * s_l2)).sqrt(); // D=4 Nambu-Goto: (D-2)pi/3; l*E0 = sigma L l sqrt(.) ; sigma L l = s_l2 / b_j
                add(le0, 1.0);
                for a in -6i32..=6 { for c in -6i32..=6 {
                    if a == 0 && c == 0 { continue; }
                    let (k1, k2) = ((j + 1) % 3, (j + 2) % 3);
                    let lp = 2.0 * PI * ((a as f64 / b[k1]).powi(2) + (c as f64 / b[k2]).powi(2)).sqrt();
                    add((le0 * le0 + lp * lp).sqrt(), 1.0);
                }}
            }
            tot += W[i] * if ent { r } else { 2.0 * r };
        }
        tot
    };
    println!("SU(2) MODEL (evidence): x = sqrt(sigma) l");
    for &x in &[2.5f64, 3.0, 3.25, 3.5, 3.75, 4.0] {
        let (r, s) = (est(x, false), est(x, true));
        println!("  x={x:.2}  residual route 2*sum w R={r:.3e} ok={}  entropy route sum w S={s:.3e} ok={}", r <= target, s <= target);
    }
    let solve = |ent: bool| { let (mut lo, mut hi) = (2.0, 6.0); for _ in 0..60 { let m = 0.5 * (lo + hi); if est(m, ent) <= target { hi = m } else { lo = m } } hi };
    println!("  threshold x*: residual {:.4}, entropy {:.4}", solve(false), solve(true));
}
