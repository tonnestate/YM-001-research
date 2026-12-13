// D260: Gaussian (one-loop) bilinear score variance in the T204 background geometry, lattice Brillouin zone.
// Per-dimension heat-kernel moments via periodic trapezoid (spectrally accurate):
//   G(s)=∫dk/2π e^{-s k̂²}, S(s)=∫ sin²k e^{-s k̂²}, C(s)=∫ cos k e^{-s k̂²}, k̂²=4sin²(k/2).
// Quantities (complex charged field, unit charge; IR mass m, UV = lattice):
//   Ward  : seagull − Var(0) = ∫ds e^{-sm²}[2 C G³ − 4 s S G³]          (exactly 0 by ∂_k-identity)
//   c_orb : ∫ds e^{-sm²}[2 s² S C G² − (8/3) s³ S² G²]   (F²-coeff of seagull−Var(q), per complex scalar)
//   c_spin: −8 ∫ds e^{-sm²} s G⁴                          (F²-coeff of −Var of spin bilinear, per complex vector)
//   5D control: −8 ∫ ds e^{-sm²} s G⁵
use std::f64::consts::PI;
fn mom(s: f64, n: usize) -> (f64, f64, f64) {
    let (mut g, mut sn, mut c) = (0.0, 0.0, 0.0);
    for i in 0..n {
        let k = -PI + 2.0 * PI * (i as f64) / (n as f64);
        let w = (-s * 4.0 * (k / 2.0).sin().powi(2)).exp();
        g += w; sn += k.sin().powi(2) * w; c += k.cos() * w;
    }
    let nf = n as f64; (g / nf, sn / nf, c / nf)
}
fn main() {
    let nk = 8192usize;
    let (u0, u1, nu) = ((1e-7f64).ln(), (4e6f64).ln(), 6000usize);
    let h = (u1 - u0) / nu as f64;
    // precompute per-s integrands
    let mut tab = Vec::with_capacity(nu + 1);
    for j in 0..=nu {
        let s = (u0 + h * j as f64).exp();
        let (g, sn, c) = mom(s, nk);
        tab.push((s, g, sn, c));
    }
    let simpson = |f: &dyn Fn(f64, f64, f64, f64) -> f64, m2: f64| -> f64 {
        let mut acc = 0.0;
        for (j, &(s, g, sn, c)) in tab.iter().enumerate() {
            let wt = if j == 0 || j == nu { 1.0 } else if j % 2 == 1 { 4.0 } else { 2.0 };
            acc += wt * f(s, g, sn, c) * (-s * m2).exp() * s; // ds = s du
        }
        acc * h / 3.0
    };
    println!("# large-s band density s*f(s) (continuum prediction: orb +1/(48π²)={:.6e}, spin −1/(2π²)={:.6e})", 1.0/(48.0*PI*PI), -0.5/(PI*PI));
    for &s in &[10.0, 100.0, 1000.0, 10000.0, 100000.0] {
        let (g, sn, c) = mom(s, nk);
        let orb = 2.0*s*s*sn*c*g*g - 8.0/3.0*s*s*s*sn*sn*g*g;
        println!("s={:>8.0}  s*f_orb={:.6e}  s*f_spin={:.6e}  s*f_spin5D={:.6e}", s, s*orb, s*(-8.0*s*g.powi(4)), s*(-8.0*s*g.powi(5)));
    }
    println!("# m-scan (K/M = π/m). slopes per ln(1/m): predicted orb +1/(24π²)={:.6e}, spin −1/π²={:.6e}", 1.0/(24.0*PI*PI), -1.0/(PI*PI));
    let ms = [0.4, 0.2, 0.1, 0.05, 0.025, 0.0125, 0.00625];
    let mut prev: Option<(f64, f64, f64, f64)> = None;
    for &m in &ms {
        let m2 = m * m;
        let ward = simpson(&|s, g, sn, c| 2.0*c*g*g*g - 4.0*s*sn*g*g*g, m2);
        let sea = simpson(&|_s, g, _sn, c| 2.0*c*g*g*g, m2);
        let orb = simpson(&|s, g, sn, c| 2.0*s*s*sn*c*g*g - 8.0/3.0*s*s*s*sn*sn*g*g, m2);
        let spin = simpson(&|s, g, _sn, _c| -8.0*s*g.powi(4), m2);
        let spin5 = simpson(&|s, g, _sn, _c| -8.0*s*g.powi(5), m2);
        let net = spin + 2.0*orb; // SU(2) W±: one complex vector, orbital 4 − 2 ghosts = 2 complex scalars
        let l = (1.0/m).ln();
        if let Some((pl, po, ps, pn)) = prev {
            let d = l - pl;
            println!("m={:<8} ward/seagull={:+.2e} c_orb={:+.6e} c_spin={:+.6e} net={:+.6e} spin5D={:+.6e} | slopes orb={:+.6e} spin={:+.6e} net={:+.6e}",
                m, ward/sea, orb, spin, net, spin5, (orb-po)/d, (spin-ps)/d, (net-pn)/d);
        } else {
            println!("m={:<8} ward/seagull={:+.2e} c_orb={:+.6e} c_spin={:+.6e} net={:+.6e} spin5D={:+.6e}", m, ward/sea, orb, spin, net, spin5);
        }
        prev = Some((l, orb, spin, net));
    }
    println!("# predicted net slope −11/(12π²)={:.6e}", -11.0/(12.0*PI*PI));
}
