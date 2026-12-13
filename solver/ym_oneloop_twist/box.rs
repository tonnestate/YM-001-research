// T204b: fully pinned 4D box (Dirichlet on all faces), same background θ(t)=εt/T on spatial links (boundary faces
// included, pinned). Exact sine eigenbasis of the free Dirichlet Laplacian; Δ' = Σ_k τ1 ⊗ A_k, Δ'' = Σ_k τ2 ⊗ C_k.
// F1'' = 2[tr GΔ'' − tr GΔ'GΔ'] − (24/T²) tr G².  E-part = 2 tr GΔ'' ; V-part (Var J2) = 2 tr GΔ'GΔ' + (24/T²) tr G².
use std::f64::consts::PI;
fn main() {
    let mut prev: Option<(f64, f64, f64)> = None;
    let ls: Vec<usize> = std::env::args().skip(1).map(|a| a.parse().unwrap()).collect();
    for &l in &ls {
        let n = l - 1; let lf = l as f64;
        let psi = |m: usize, x: usize| (2.0 / lf).sqrt() * (m as f64 * PI * x as f64 / lf).sin();
        let lam: Vec<f64> = (1..=n).map(|m| 2.0 - 2.0 * (m as f64 * PI / lf).cos()).collect();
        let mut tau1 = vec![vec![0.0; n]; n]; let mut tau2 = vec![0.0; n]; let mut amat = vec![vec![0.0; n]; n];
        for a in 0..n { for b in 0..n {
            let mut s1 = 0.0; let mut sa = 0.0;
            for x in 1..l {
                s1 += psi(a + 1, x) * psi(b + 1, x) * x as f64 / lf;
                let up = if x + 1 < l { psi(b + 1, x + 1) } else { 0.0 };
                let dn = if x > 1 { psi(b + 1, x - 1) } else { 0.0 };
                sa += psi(a + 1, x) * (up - dn);
            }
            tau1[a][b] = s1; amat[a][b] = sa;
            if a == b { tau2[a] = (1..l).map(|x| psi(a + 1, x).powi(2) * (x as f64 / lf).powi(2)).sum(); }
        }}
        let rs: Vec<f64> = { let mut v = Vec::with_capacity(n * n); for i in 0..n { for j in 0..n { v.push(lam[i] + lam[j]); } } v };
        // g(u) = Σ_R 1/(u+R), h(u) = Σ_R 1/(u+R)² for u = lam[a0]+lam[ak]
        let rows: Vec<(Vec<f64>, Vec<f64>)> = std::thread::scope(|sc| {
            let hs: Vec<_> = (0..n).map(|a| { let lam = &lam; let rs = &rs; sc.spawn(move || {
                let mut gr = vec![0.0; n]; let mut hr = vec![0.0; n];
                for b in 0..n { let u = lam[a] + lam[b]; let (mut sg, mut sh) = (0.0, 0.0);
                    for &r in rs { let q = 1.0 / (u + r); sg += q; sh += q * q; } gr[b] = sg; hr[b] = sh; }
                (gr, hr) }) }).collect();
            hs.into_iter().map(|h| h.join().unwrap()).collect() });
        let g: Vec<Vec<f64>> = rows.iter().map(|r| r.0.clone()).collect();
        let h: Vec<Vec<f64>> = rows.iter().map(|r| r.1.clone()).collect();
        // tr G Δ'' (one k, ×3): Σ tau2[a0] 2cos(ak π/l) g(a0,ak)
        let mut tgd2 = 0.0;
        for a0 in 0..n { for ak in 0..n { tgd2 += tau2[a0] * 2.0 * ((ak + 1) as f64 * PI / lf).cos() * g[a0][ak]; } }
        tgd2 *= 3.0;
        // tr GΔ'GΔ' (one k, ×3): Σ τ1² A² f(u,v)
        let parts: Vec<f64> = std::thread::scope(|sc| { let hs: Vec<_> = (0..8).map(|w| { let (tau1, amat, lam, g, h, rs) = (&tau1, &amat, &lam, &g, &h, &rs); sc.spawn(move || { let mut tgg = 0.0;
        for a0 in (w..n).step_by(8) { for b0 in 0..n { let t2 = tau1[a0][b0].powi(2); if t2 < 1e-30 { continue; }
            for ak in 0..n { for bk in 0..n { let a2 = amat[ak][bk].powi(2); if a2 < 1e-30 { continue; }
                let u = lam[a0] + lam[ak]; let v = lam[b0] + lam[bk];
                let f = if (u - v).abs() > 1e-6 { (g[a0][ak] - g[b0][bk]) / (v - u) }
                        else if (u - v).abs() == 0.0 { h[a0][ak] }
                        else { rs.iter().map(|&r| 1.0 / ((u + r) * (v + r))).sum() };
                tgg += t2 * a2 * f; }}}}
        tgg }) }).collect(); hs.into_iter().map(|h| h.join().unwrap()).collect() });
        let tgg = 3.0 * parts.iter().sum::<f64>();
        // tr G² = Σ_{a0,ak} h(a0,ak) over 4 indices: Σ_{a0,a1} Σ_R 1/(λ+R)²
        let trg2: f64 = (0..n).flat_map(|a| (0..n).map(move |b| (a, b))).map(|(a, b)| h[a][b]).sum();
        let t = lf; let c = 0.75 * lf * (lf + 1.0).powi(2) / t;
        let e_part = 2.0 * tgd2 / c; let v_part = (2.0 * tgg + 24.0 / (t * t) * trg2) / c;
        let r = e_part - v_part;
        let d = prev.map(|(a, b, cc)| ((r - a) / 2f64.ln(), (e_part - b) / 2f64.ln(), (v_part - cc) / 2f64.ln()));
        println!("l={l:3} R={r:+.6} E={e_part:+.6} V(J2)={v_part:+.6} {}", d.map(|(x, y, z)|
            format!("slope R {x:+.5}  E {y:+.5}  V {z:+.5}   (target R −0.37150)")).unwrap_or_default());
        prev = Some((r, e_part, v_part));
    }
}
