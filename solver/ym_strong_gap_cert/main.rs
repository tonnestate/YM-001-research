// YM-T196: certified strong-coupling mass-gap table for the Wilson theory (any compact G in a unitary rep, d=4).
// Dobrushin coefficient alpha(beta) <= 18 tanh(beta) <= 18 beta (T196 Satz 207); gap a*m >= -ln alpha >= ln(1/(18 beta)).
// Interval arithmetic: IEEE +,-,*,/ with next_up/next_down, log via atanh series with rigorous tail (copied from ym_kinetic_cert). No libm.
#[derive(Clone, Copy)] struct I { l: f64, h: f64 }
fn add(a: I, b: I) -> I { I { l: (a.l + b.l).next_down(), h: (a.h + b.h).next_up() } }
fn mulp(a: I, b: I) -> I { I { l: (a.l * b.l).next_down(), h: (a.h * b.h).next_up() } } // a,b >= 0
fn divp(a: I, b: I) -> I { I { l: (a.l / b.h).next_down(), h: (a.h / b.l).next_up() } } // a>=0, b>0
fn c(x: f64) -> I { I { l: x, h: x } }
fn neglog(r: I) -> I {
    let zl = ((1.0 - r.h).next_down() / (1.0 + r.h).next_up()).next_down();
    let zh = ((1.0 - r.l).next_up() / (1.0 + r.l).next_down()).next_up();
    let f = |z: f64, up: bool| -> f64 {
        let rd = |x: f64| if up { x.next_up() } else { x.next_down() };
        let (mut s, mut p, z2) = (0.0f64, z, rd(z * z));
        for k in 0..400u32 { s = rd(s + rd(p / (2 * k + 1) as f64)); p = rd(p * z2); }
        if up { s = rd(s + rd(p / rd(801.0 * (1.0 - z2).next_down()))); }
        rd(2.0 * s)
    };
    I { l: f(zl, false), h: f(zh, true) }
}
fn main() {
    // threshold of 18 tanh(beta) < 1 : beta* = atanh(1/18) = (1/2) ln(19/17)
    let l = neglog(divp(c(17.0), c(19.0)));
    let bs = I { l: (l.l / 2.0).next_down(), h: (l.h / 2.0).next_up() };
    println!("beta* = atanh(1/18) in [{:.12},{:.12}]  (tanh route);  1/18 = {:.12} (beta route)", bs.l, bs.h, 1.0 / 18.0);
    assert!(bs.l > 1.0 / 18.0);
    println!("beta    | alpha_up = 18 beta | a*m >= ln(1/(18 beta)) (certified lower end)");
    for &b in &[0.001f64, 0.005, 0.01, 0.02, 0.03, 0.04, 0.05, 0.055] {
        let alpha = (18.0 * b).next_up();
        let m = neglog(c(alpha)); // -ln(alpha) enclosure for alpha in (0,1)
        println!("{b:7} | {alpha:.10}       | [{:.10},{:.10}]", m.l, m.h);
        assert!(alpha < 1.0 && m.l > 0.0);
    }
}
