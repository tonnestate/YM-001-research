// D203: Eintrittsschwellen mit verstaerkten Majoranten (13.8) und Neurechnung D190-D193.
use std::f64::consts::{LN_2, LOG2_E};
fn bb(x: f64) -> f64 { ((x * LN_2).powi(2)).ceil() }
// f(x) = m log2(2B(x)+1) + (w+eta)/ln2 - a x - log2 eta  (<=0 gefordert)
fn f(x: f64, m: f64, w: f64, a: f64, eta: f64) -> f64 { m * (2.0 * bb(x) + 1.0).log2() + (w + eta) * LOG2_E - a * x - eta.log2() }
// obere Huelle (B <= (x ln2)^2 + 1): G(x) = m log2(2(x ln2)^2 + 3) + ... ; G' <= 2m/(x ln2) <= a fuer x >= 2m/(a ln2)
fn g(x: f64, m: f64, w: f64, a: f64, eta: f64) -> f64 { m * (2.0 * (x * LN_2).powi(2) + 3.0).log2() + (w + eta) * LOG2_E - a * x - eta.log2() }
fn root(h: &dyn Fn(f64) -> f64, lo: f64, hi: f64) -> f64 { let (mut l, mut r) = (lo, hi); assert!(h(l) > 0.0 && h(r) <= 0.0); for _ in 0..200 { let c = 0.5 * (l + r); if h(c) > 0.0 { l = c } else { r = c } } r }
fn first_cross(m: f64, w: f64, a: f64, eta: f64) -> f64 { let mut x = 10.0; while f(x, m, w, a, eta) > 0.0 { x += 1e-4; } x }
fn main() {
    let eta = 99.0 / 194481.0;
    println!("eta = {eta:.13}");
    println!("m  w    a      erster Nulldurchgang  Huellen-Wurzel  Monotonie ab  B(Wurzel)");
    for &(m, w, a) in &[(8.0, 103.0, 7.0 / 16.0), (8.0, 103.0, 1.0 / 16.0), (8.0, 104.0, 1.0 / 16.0),
                         (4.0, 103.0, 1.0 / 16.0), (4.0, 104.0, 1.0 / 16.0), (8.0, 104.0, 1.0 / 8.0), (8.0, 104.0, 7.0 / 16.0)] {
        let fc = first_cross(m, w, a, eta);
        let x0 = 2.0 * m / (a * LN_2);
        let gr = root(&|x| g(x, m, w, a, eta), x0.max(10.0), 1e6);
        // Kontrolle: f <= g ueberall (Stichprobe) und f <= 0 auf [gr, 1e5] (Gitter)
        let mut viol = 0; let mut x = gr; while x < 1e5 { if f(x, m, w, a, eta) > 0.0 { viol += 1 } if f(x, m, w, a, eta) > g(x, m, w, a, eta) + 1e-9 { viol += 1 } x += 0.37; }
        println!("{m} {w} {a:.4}  {fc:>12.4}  {gr:>14.4}  {x0:>10.1}  {:>10}  Verl.={viol}", bb(gr));
    }
    // gemeinsame Testschwelle: ceil der Huellenwurzel (8,104,1/16)
    let xj = root(&|x| g(x, 8.0, 104.0, 1.0 / 16.0, eta), 400.0, 1e6).ceil();
    for &x in &[513.0f64, 710.0, xj] {
        let b = bb(x); let l = x * LN_2; // L = ln b
        let wb = (4.0 * b + 1.0).powi(4);
        let lnl2 = l.ln().powi(2);
        // D190/D192 optimierter Chernoff (Faktor 16 bzw. 8, p0=1): xi^2/(M0 m0) >= k W_B (2L + ln(2 W_B)) / e^{2(ln L)^2}
        let rhs = (wb.ln() + (2.0 * l + (2.0 * wb).ln()).ln() - 2.0 * lnl2) / std::f64::consts::LN_10;
        let c0 = 10.0 * (b + 1.0) / (2.0 * b + 3.0);
        let ffus = (-c0 / 2.0).exp() / 512.0;
        // D192 E/b_min = beta^{-1/10-31/32} e^{-3 c0} / (64(1-e^{-3c0(sqrt3-1)}))  (log10)
        let e_l10 = -(0.1 + 31.0 / 32.0) * x * 2f64.log10() + (-3.0 * c0 / (1.0 - (-3.0 * c0 * (3f64.sqrt() - 1.0)).exp()).recip().ln().neg_helper()) ;
        let _ = e_l10;
        let e_ratio_l10 = -(0.1 + 31.0 / 32.0) * x * 2f64.log10() - 3.0 * c0 * std::f64::consts::LOG10_E - (64.0 * (1.0 - (-3.0 * c0 * (3f64.sqrt() - 1.0)).exp())).log10();
        let reset_l10 = -103.0 * c0 * std::f64::consts::LOG10_E - 512f64.log10();
        let u = 10f64.powf(e_ratio_l10) + 34.0 / 75.0 * ffus;
        // D191 Vakuum-Tail (log10, ordinaer): 28.667 + 4 log10(B/61715) - 103 c0 log10 e - (7/16) x log10 2
        let vac = 28.667 + 4.0 * (b / 61715.0).log10() - 103.0 * c0 * std::f64::consts::LOG10_E - 7.0 / 16.0 * x * 2f64.log10();
        let nfrac = 2f64.powf(x / 256.0) / 4.0;
        println!("x={x}: B={b}, W_B={wb:.3e}, Chernoff log10(xi^2/(M0m0) >=) = {:.2} (Fakt.16) / {:.2} (Fakt.8), N/4={nfrac:.4e}, c0={c0:.9}, F_fus/b_min={ffus:.6e}, Rest 1.7e-4-F={:.6e}, log10 E/b_min={e_ratio_l10:.2}, log10 Reset={reset_l10:.2}, U/b_min={u:.6e}, |s_q|<= {:.7}, log10 Vakuum/C_j={vac:.2}",
                 rhs + 16f64.log10(), rhs + 8f64.log10(), 1.7e-4 - ffus, 96.0 * u);
    }
    // D190-Nachtrag: linearer Chernoff des Manuskripts, alle unbekannten Konstanten = 1: e^{(lnL)^2}/2 >= 1/2 + W_B(2L + ln(2W_B)), L = ln b
    let lin = |l: f64| { let b = (l * l).ceil(); let wb = (4.0 * b + 1.0).powi(4); (wb.ln() + (2.0 * l + (2.0 * wb).ln()).ln()) - (l.ln().powi(2) - 2f64.ln()) };
    let mut l = 100.0; while lin(l) > 0.0 { l += 1.0; }
    println!("linearer Chernoff (Konst.=1): L = ln b >= {l}, log2 b >= {:.0}", l * LOG2_E);
}
trait Neg { fn neg_helper(self) -> f64; } impl Neg for f64 { fn neg_helper(self) -> f64 { -self } }
