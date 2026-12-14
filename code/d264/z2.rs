// D264: exact enumeration check of KL identity, Z2 gauge theory 2D, S=L=2 doubling in x.
const S: usize = 2; const L: usize = 2; const X: usize = 2 * L;
fn main() {
    let nb = 2 * S * X + 2 * S; // hx, vs, wa, wb
    // histogram over (e_int, nw, nc) shifted by 8
    let mut h = vec![0u64; 17 * 17 * 17];
    for c in 0u64..(1u64 << nb) {
        let b = |i: usize| if (c >> i) & 1 == 1 { -1i32 } else { 1 };
        let hx = |s: usize, x: usize| b(s % S * X + x % X);
        let vs = |s: usize, x: usize| b(S * X + s % S * X + x % X);
        let wa = |s: usize| b(2 * S * X + s % S);
        let wb = |s: usize| b(2 * S * X + S + s % S);
        let (mut e, mut nw, mut nc) = (0i32, 0i32, 0i32);
        for s in 0..S { for x in 0..X {
            let p = hx(s, x) * vs(s, x + 1) * hx(s + 1, x) * vs(s, x);
            if x == L - 1 || x == X - 1 { nc += p } else { e += p }
        }
            nw += wa(s) * vs(s, 0) * wa(s + 1) * vs(s, L - 1);
            nw += wb(s) * vs(s, L) * wb(s + 1) * vs(s, X - 1);
        }
        h[((e + 8) * 289 + (nw + 8) * 17 + (nc + 8)) as usize] += 1;
    }
    let tot = (1u64 << nb) as f64;
    for &beta in &[0.1f64, 0.5, 1.0, 2.0] {
        let bins: Vec<(f64, f64, f64, f64)> = (0..h.len()).filter(|&i| h[i] > 0).map(|i| {
            ((i / 289) as f64 - 8.0, (i / 17 % 17) as f64 - 8.0, (i % 17) as f64 - 8.0, h[i] as f64 / tot)
        }).collect();
        // J = S_glue - S_sep = beta*(nw - nc)
        let stats = |t: f64| {
            let (mut z, mut m1, mut m2) = (0.0, 0.0, 0.0);
            for &(e, nw, nc, w) in &bins {
                let g = w * (beta * (e + (1.0 - t) * nw + t * nc)).exp();
                let j = beta * (nw - nc);
                z += g; m1 += g * j; m2 += g * j * j;
            }
            (z, m1 / z, m2 / z - (m1 / z).powi(2))
        };
        let (z0, ej0, _) = stats(0.0); let (z1, _, _) = stats(1.0);
        let d = z0.ln() - z1.ln();
        let mut kl = 0.0;
        for &(e, nw, nc, w) in &bins {
            let p = w * (beta * (e + nw)).exp() / z0; let q = w * (beta * (e + nc)).exp() / z1;
            kl += p * (p / q).ln();
        }
        // Simpson for int (1-t) Var_t
        let n = 2000; let mut si = 0.0;
        for k in 0..=n { let t = k as f64 / n as f64;
            let wgt = if k == 0 || k == n { 1.0 } else if k % 2 == 1 { 4.0 } else { 2.0 };
            si += wgt * (1.0 - t) * stats(t).2; }
        si /= 3.0 * n as f64;
        let a = (S * L) as i32; let (ch, sh) = (beta.cosh(), beta.sinh());
        let z0f = (ch.powi(a) + sh.powi(a)).powi(2); let z1f = ch.powi(2 * a) + sh.powi(2 * a);
        let p = z1f / z0f; let zx = beta.tanh().powi(a);
        println!("beta={beta}: E0J={ej0:.12} D={d:.12} KL={kl:.12} |KL-(E0J-D)|={:.2e} int(1-t)Var={si:.12} |int-KL|={:.2e}",
            (kl - (ej0 - d)).abs(), (si - kl).abs());
        println!("   Z0 rel err={:.2e} Z1 rel err={:.2e} |D+logP|={:.2e} sandwich {:.6} <= {:.6} <= {:.6} : {}",
            (z0 / z0f - 1.0).abs(), (z1 / z1f - 1.0).abs(), (d + p.ln()).abs(),
            zx.ln_1p(), d, 2.0 * zx.ln_1p(), zx.ln_1p() <= d + 1e-15 && d <= 2.0 * zx.ln_1p() + 1e-15);
    }
}
