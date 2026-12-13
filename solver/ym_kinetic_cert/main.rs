// YM-T121: certified enclosures (IEEE +,-,*,/ only, outward rounded; no libm) of
//  - kinetic physical ratio r(beta) = I_2/I_1 (SU(2)) and I_1/I_0 (U(1)), lambda1/lambda0 = r^4 (girth 4),
//  - a*m_K = -4 log r via atanh series with rigorous tail,
//  - Doeblin exponent log(B/b) = 2 beta (N_l + N_p) = 12 beta L^3 (3 spatial dims, even L).
#[derive(Clone, Copy)] struct I { l: f64, h: f64 }
fn add(a: I, b: I) -> I { I { l: (a.l + b.l).next_down(), h: (a.h + b.h).next_up() } }
fn mulp(a: I, b: I) -> I { I { l: (a.l * b.l).next_down(), h: (a.h * b.h).next_up() } } // a,b >= 0
fn divp(a: I, b: I) -> I { I { l: (a.l / b.h).next_down(), h: (a.h / b.l).next_up() } } // a>=0, b>0
fn c(x: f64) -> I { I { l: x, h: x } }

/// I_n(beta) for beta = p/q (exact dyadic input), series with geometric tail bound
fn bessel(n: u32, beta: f64) -> I {
    let x2 = mulp(divp(c(beta), c(2.0)), divp(c(beta), c(2.0))); // (beta/2)^2
    let mut t = c(1.0);
    for _ in 0..n { t = mulp(t, divp(c(beta), c(2.0))); }
    for k in 1..=n { t = divp(t, c(k as f64)); } // (beta/2)^n / n!
    let mut s = t;
    let mut k = 0u32;
    loop {
        t = divp(mulp(t, x2), c(((k + 1) * (k + n + 1)) as f64));
        s = add(s, t);
        k += 1;
        let q = divp(x2, c(((k + 1) * (k + n + 1)) as f64)); // ratio bound for all later terms
        if q.h < 0.5 && t.h < s.l * 1e-18 {
            let tail = divp(mulp(t, q), I { l: (1.0 - q.h).next_down(), h: (1.0 - q.l).next_up() });
            return I { l: s.l, h: (s.h + tail.h).next_up() };
        }
    }
}
/// -log r for r in (0,1): log(1/r) = 2 atanh(z), z = (1-r)/(1+r); series + tail z^{2K+1}/((2K+1)(1-z^2))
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
fn pow4(r: I) -> I { let s = mulp(r, r); mulp(s, s) }
/// ln x for x > 0 (enclosure): x = m 2^k, m in [1/2,1), ln x = k ln2 - (-log m)
fn ln_pos(x: f64) -> I {
    let (mut m, mut k) = (x, 0i32);
    while m >= 1.0 { m /= 2.0; k += 1; } while m < 0.5 { m *= 2.0; k -= 1; } // exact (power-of-2 scaling)
    let l2 = neglog(c(0.5)); let lm = if m == 0.5 { l2 } else { neglog(c(m)) };
    let kl = if k >= 0 { I { l: (k as f64 * l2.l).next_down(), h: (k as f64 * l2.h).next_up() } }
             else { I { l: (k as f64 * l2.h).next_down(), h: (k as f64 * l2.l).next_up() } };
    I { l: (kl.l - lm.h).next_down(), h: (kl.h - lm.l).next_up() }
}
fn main() {
    // large-field constants C' = e^24 512^17 (170/e)^(51/2), c = 3/20; term C' exp(-c beta/4)
    let lnc = { let a = ln_pos(512.0); let b = ln_pos(170.0);
        I { l: (24.0 + (17.0 * a.l).next_down() + (25.5 * (b.l - 1.0).next_down()).next_down()).next_down(),
            h: (24.0 + (17.0 * a.h).next_up() + (25.5 * (b.h - 1.0).next_up()).next_up()).next_up() } };
    let bstar = I { l: (4.0 * lnc.l / 0.15).next_down(), h: (4.0 * lnc.h / 0.15).next_up() };
    println!("ln C' in [{:.6},{:.6}];  C' e^(-c beta/4) <= 1  iff  beta >= beta* in [{:.3},{:.3}]", lnc.l, lnc.h, bstar.l, bstar.h);
    let dbeta = 11.0 * ln_pos(2.0).h / (3.0 * 9.869604401089358); // ~ upper-ish; informational only
    println!("RG steps from beta* to 2.3 at one-loop dbeta~{dbeta:.5}: ~{:.0}", (bstar.l - 2.3) / dbeta);

    println!("beta   | SU(2) r=I2/I1           | lam1/lam0=r^4      | a*m_K=-4log r      | U(1) (I1/I0)^4     | Doeblin log(B/b), L=4");
    for &b in &[0.25f64, 0.5, 1.0, 2.0, 2.3, 4.0, 8.0, 16.0, 32.0] {
        let r = divp(bessel(2, b), bessel(1, b));
        let r4 = pow4(r);
        let m = mulp(c(4.0), neglog(r));
        let u = pow4(divp(bessel(1, b), bessel(0, b)));
        println!("{b:6} | [{:.12},{:.12}] | [{:.8},{:.8}] | [{:.8},{:.8}] | [{:.6},{:.6}] | {}",
            r.l, r.h, r4.l, r4.h, m.l, m.h, u.l, u.h, 12.0 * b * 64.0);
        assert!(r.h < 1.0 && m.l > 0.0 && r4.h < 1.0);
        // weak-coupling asymptotic check  a*m_K ~ 6/beta (not used as a proof)
        if b >= 8.0 { println!("        beta*a*m_K in [{:.6},{:.6}]  (-> 6)", b * m.l, b * m.h); }
    }
}
