// D143: N-uniform bound Phi = sum_i 4*phibar_i/(1.7*b_{i+1}) for the endpoint-to-bare map.
// phibar_i <= betahat_i^{-1/10}/8192 (eta_par<=g*/2, theta c<=1/64, Mcut>=1), b = betahat^{31/32},
// betahat_i >= betabar + i*kappa*ln3. Sum first K terms, then integral tail bound.
fn phi(betabar: f64, c: f64, k: u64) -> f64 {
    let pref = 4.0 / (1.7 * 8192.0);
    let mut s = 0.0;
    for i in 0..k {
        let bi = betabar + c * i as f64;
        let bi1 = bi + c;
        s += bi.powf(-0.1) * bi1.powf(-31.0 / 32.0);
    }
    // tail: sum_{i>=k} (betabar+c i)^{-1.06875} <= int_{k-1}^inf = (betabar+c(k-1))^{-0.06875}/(0.06875 c)
    let e = 0.1 + 31.0 / 32.0 - 1.0;
    let tail = (betabar + c * (k as f64 - 1.0)).powf(-e) / (e * c);
    pref * (s + tail)
}
fn main() {
    let betabar = 2f64.powi(224);
    let kmin = 11.0 / (12.0 * std::f64::consts::PI.powi(2)); // smallest kappa_G (n=1)
    let c = kmin * 3f64.ln();
    let p = phi(betabar, c, 1_000_000);
    println!("Phi <= {:.3e}  (kappa_G>={:.4}, c={:.4})", p, kmin, c);
    assert!(p < 1e-3);
    let lower = 1.0 - p / (1.0 - p);
    println!("width factor |dbeta_N| >= {:.9} |delta|", lower);
    // negative control: no running (c->0): partial sums grow without bound
    let pref = 4.0 / (1.7 * 8192.0);
    let t = betabar.powf(-0.1) * betabar.powf(-31.0 / 32.0) * pref;
    println!("control c=0: per-term {:.3e}, diverges linearly in N (no uniform bound)", t);
    // monotonicity check: larger betabar -> smaller Phi
    assert!(phi(2f64.powi(240), c, 1000) < phi(betabar, c, 1000));
    // D144 O1 gap: g <= sum_m (beta_m^{-1/10}/64) e^{-3 R_m} / (1-Phi), conservative R_m >= r0*3^m, r0=1
    let mut g = 0.0;
    for m in 0..200u32 {
        let bm = betabar + c * m as f64;
        let r = 3f64.powi(m as i32);
        g += bm.powf(-0.1) / 64.0 * (-3.0 * r).exp();
    }
    g /= 1.0 - p;
    let wtun = betabar.powf(31.0 / 32.0) / 64.0;
    println!("O1 gap <= {:.3e}, w_tun >= {:.3e}, ratio {:.3e}", g, wtun, g / wtun);
    assert!(g < 1e-3 * wtun);
    println!("ok");
}
