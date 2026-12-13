// T180: exact SU(2) commutator contraction Γ_j(s) for all spins via M = exp(-2 s C) on V_j ⊗ conj(V_j).
#[derive(Clone, Copy)] struct C64 { re: f64, im: f64 }
fn cm(a: C64, b: C64) -> C64 { C64 { re: a.re * b.re - a.im * b.im, im: a.re * b.im + a.im * b.re } }
fn spin(j2: usize) -> [Vec<Vec<C64>>; 3] { // j2 = 2j; basis m = j, j-1, ..., -j
    let d = j2 + 1; let j = j2 as f64 / 2.0;
    let z = C64 { re: 0.0, im: 0.0 };
    let (mut jx, mut jy, mut jz) = (vec![vec![z; d]; d], vec![vec![z; d]; d], vec![vec![z; d]; d]);
    for a in 0..d { let m = j - a as f64; jz[a][a].re = m;
        if a + 1 < d { // <m|J+|m-1> at (a, a+1)
            let mm = m - 1.0; let c = ((j - mm) * (j + mm + 1.0)).sqrt();
            // J+ = Jx + iJy, J- = Jx - iJy ⇒ Jx=(J+ + J-)/2, Jy=(J+ - J-)/(2i)
            jx[a][a + 1].re += c / 2.0; jx[a + 1][a].re += c / 2.0;
            jy[a][a + 1].im += -c / 2.0; jy[a + 1][a].im += c / 2.0;
        } }
    [jx, jy, jz]
}
fn main() {
    for j2 in 1..=10usize {
        let d = j2 + 1; let n = d * d; let js = spin(j2);
        // Jtot_k = J_k ⊗ 1 - 1 ⊗ conj(J_k); index (a,b) -> a*d+b
        let z = C64 { re: 0.0, im: 0.0 };
        let mut cas = vec![vec![z; n]; n];
        for k in 0..3 {
            let mut t = vec![vec![z; n]; n];
            for a in 0..d { for b in 0..d { for c in 0..d {
                // (J⊗1): (a,b)->(c,b) coefficient J[c][a]... matrix element T[(c,b)][(a,b)] = J[c][a]
                let v = js[k][c][a]; t[c * d + b][a * d + b].re += v.re; t[c * d + b][a * d + b].im += v.im;
                // -(1⊗J*): T[(a,c)][(a,b)] -= conj(J[c][b])
                let w = js[k][c][b]; t[a * d + c][a * d + b].re -= w.re; t[a * d + c][a * d + b].im -= -w.im;
            }}}
            for p in 0..n { for q in 0..n { let mut s = z; for r in 0..n { let x = cm(t[p][r], t[r][q]); s.re += x.re; s.im += x.im; } cas[p][q].re += s.re; cas[p][q].im += s.im; } }
        }
        // T_{LL'} = Σ P_L[(ad),(bc)] P_{L'}[(ba),(cd)], P_L Casimir eigenprojectors (C real symmetric here)
        {
            let lmax = j2; let cl = |l: usize| (l * (l + 1)) as f64;
            let cr: Vec<Vec<f64>> = (0..n).map(|p| (0..n).map(|q| cas[p][q].re).collect()).collect();
            let im_max = cas.iter().flat_map(|r| r.iter().map(|x| x.im.abs())).fold(0.0, f64::max);
            assert!(im_max < 1e-12, "Casimir not real: {im_max}");
            let mut proj: Vec<Vec<Vec<f64>>> = Vec::new();
            for l in 0..=lmax {
                let mut pm: Vec<Vec<f64>> = (0..n).map(|p| (0..n).map(|q| if p == q { 1.0 } else { 0.0 }).collect()).collect();
                for l2 in 0..=lmax { if l2 == l { continue; }
                    let den = cl(l) - cl(l2);
                    let mut nm = vec![vec![0.0; n]; n];
                    for p in 0..n { for r in 0..n { let x = pm[p][r]; if x == 0.0 { continue; }
                        for q in 0..n { let cq = cr[r][q] - if r == q { cl(l2) } else { 0.0 }; nm[p][q] += x * cq / den; } } }
                    pm = nm; }
                let tr: f64 = (0..n).map(|p| pm[p][p]).sum();
                assert!((tr - (2 * l + 1) as f64).abs() < 1e-6, "trace P_{l} = {tr}");
                proj.push(pm);
            }
            let idx = |a: usize, b: usize| a * d + b;
            let mut maxpos = f64::NEG_INFINITY; let mut tot = 0.0;
            for l in 1..=lmax { for l2 in 1..=lmax {
                let mut t = 0.0;
                for a_ in 0..d { for b in 0..d { for c in 0..d { for dd in 0..d {
                    t += proj[l][idx(a_, dd)][idx(b, c)] * proj[l2][idx(b, a_)][idx(c, dd)]; }}}}
                if t > maxpos { maxpos = t; } tot += -t / d as f64;
            }}
            println!("j={:.1}: max_{{L,L'>=1}} T = {maxpos:+.3e} (need <= 0); Σ(-T/d) = {tot:.6} vs 1-1/d^2 = {:.6}", j2 as f64 / 2.0, 1.0 - 1.0 / (d * d) as f64);
        }
        // check Casimir hermitian real (it is real symmetric in this basis)
        let mut worst = f64::INFINITY; let mut worst_s = 0.0;
        for si in 1..=400 { let s = si as f64 * 0.005;
            // M = exp(-2 s C) by scaling and squaring of Taylor (C real symmetric up to rounding)
            let mut a: Vec<Vec<f64>> = (0..n).map(|p| (0..n).map(|q| -2.0 * s * cas[p][q].re).collect()).collect();
            let norm: f64 = a.iter().map(|r| r.iter().map(|x| x.abs()).sum::<f64>()).fold(0.0, f64::max);
            let sq = (norm.log2().ceil().max(0.0) as i32) + 4; let sc = 2f64.powi(sq);
            for r in a.iter_mut() { for x in r.iter_mut() { *x /= sc; } }
            let mut m = vec![vec![0.0; n]; n]; let mut term = vec![vec![0.0; n]; n];
            for p in 0..n { m[p][p] = 1.0; term[p][p] = 1.0; }
            for k in 1..20 { let mut nt = vec![vec![0.0; n]; n];
                for p in 0..n { for r in 0..n { if term[p][r] == 0.0 { continue; } for q in 0..n { nt[p][q] += term[p][r] * a[r][q]; } } }
                for p in 0..n { for q in 0..n { nt[p][q] /= k as f64; m[p][q] += nt[p][q]; } } term = nt; }
            for _ in 0..sq { let mut m2 = vec![vec![0.0; n]; n];
                for p in 0..n { for r in 0..n { let x = m[p][r]; if x == 0.0 { continue; } for q in 0..n { m2[p][q] += x * m[r][q]; } } } m = m2; }
            let idx = |a: usize, b: usize| a * d + b;
            let mut e = 0.0;
            for a_ in 0..d { for b in 0..d { for c in 0..d { for dd in 0..d {
                e += m[idx(a_, dd)][idx(b, c)] * m[idx(b, a_)][idx(c, dd)]; }}}}
            let gam = 1.0 - e / d as f64;
            if si == 1 && j2 == 1 { let ex = 0.75 * (1.0 - (-4.0 * s).exp()).powi(2); assert!((gam - ex).abs() < 1e-10, "j=1/2 check {gam} {ex}"); }
            let rhs = (1.0 - 1.0 / (d * d) as f64) * (1.0 - (-4.0 * s).exp()).powi(2);
            let ratio = gam / rhs; if ratio < worst { worst = ratio; worst_s = s; }
            if j2 == 1 { let ex = 0.75 * (1.0 - (-4.0 * s).exp()).powi(2); assert!((gam - ex).abs() < 1e-9); }
        }
        println!("j={:.1} d={d}: min_s Γ/RHS = {worst:.6} at s={worst_s:.3}", j2 as f64 / 2.0);
    }
}
