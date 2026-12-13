// D263 extension: 16-state Boolean space, zero mode, registers, SWAP, sandwich, bits, controls.
struct R(u64);
impl R { fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; (self.0 >> 11) as f64 / (1u64 << 53) as f64 }
         fn i(&mut self, m: i64) -> i64 { (self.u() * (2 * m + 1) as f64) as i64 - m } }
fn pc(x: usize) -> u32 { x.count_ones() }
fn f(s: f64) -> f64 { -(-(s.exp_m1()).powi(2) / 2.0).ln_1p() }
// weighted majorant for n directions, worst case x=(0,..,0,D)
fn g(n: usize, d: f64) -> f64 {
    let w: Vec<f64> = (0..n).map(|k| (1u64 << (n - 1 - k)) as f64).collect();
    let mut x = vec![0.0; n]; x[n - 1] = d; let mut y = vec![0.0; n];
    for k in 0..n { let mut s = 0.0; for j in 0..n { let idx = k + j; let v = if idx < n { x[idx] } else { y[idx - n] }; s += w[j] * v; } y[k] = f(s); }
    (0..n).map(|k| w[k] * y[k]).sum()
}
fn main() {
    let mut r = R(0xDEADBEEFCAFEF00D);
    // Z1 exact integer Walsh
    let mut ok = true;
    for _ in 0..10000 {
        let fv: Vec<i64> = (0..16).map(|_| r.i(1000)).collect();
        let fh: Vec<i64> = (0..16).map(|k| (0..16).map(|s| if pc(k & s) % 2 == 0 { fv[s] } else { -fv[s] }).sum()).collect(); // 16*F̂
        let d4 = fv[0] - fv[15];
        let odd: i64 = (0..16).filter(|&k| pc(k) % 2 == 1).map(|k| fh[k]).sum();
        if 16 * d4 != 2 * odd { ok = false; }
        // add arbitrary even-mode function
        let mut fv2 = fv.clone(); for k in (0..16).filter(|&k| pc(k) % 2 == 0) { let c = r.i(50); for s in 0..16 { fv2[s] += if pc(k & s) % 2 == 0 { c } else { -c }; } }
        if fv2[0] - fv2[15] != d4 { ok = false; }
    }
    println!("Z1 D4 = 2 sum_odd F^ exact and invariant under zero/even modes (1e4 integer trials): {}", ok);
    // Walsh zero sector = even momenta on 2L torus: translation by L multiplies e^{i pi m}
    println!("   zero Walsh sector <-> momenta p=pi m/L with all m_i even (strictly larger than p=0 sector)");
    // Z2
    let mut mn: f64 = 1.0; let mut mx: f64 = 0.0; let mut mnrp: f64 = 1.0;
    for _ in 0..200000 {
        let lam: Vec<f64> = (0..16).map(|_| r.u()).collect();
        let c0 = lam.iter().sum::<f64>() / 16.0; let phi = lam[0] / (16.0 * c0); mn = mn.min(phi); mx = mx.max(phi);
        // RP-monotone: λ_k nonincreasing along each coordinate -> sample by weight-ordered
        let mut lw: Vec<f64> = (0..5).map(|_| r.u()).collect(); lw.sort_by(|a, b| b.partial_cmp(a).unwrap());
        let lrp: Vec<f64> = (0..16).map(|k| lw[pc(k) as usize]).collect(); let c0r = lrp.iter().sum::<f64>() / 16.0; mnrp = mnrp.min(lrp[0] / (16.0 * c0r));
    }
    println!("Z2 zero-mode fraction phi=lambda0/(16 c0): unordered range [{:.4},{:.4}]; RP-monotone min {:.4} (bound 1/16={:.4})", mn, mx, mnrp, 1.0 / 16.0);
    // check identity lambda0 - c0 = (15d0+11d1+5d2+d3)/16 under symmetry
    let lw = [0.9, 0.5, 0.3, 0.2, 0.05]; let c0: f64 = (0..16).map(|k| lw[pc(k) as usize]).sum::<f64>() / 16.0;
    let dj: Vec<f64> = (0..4).map(|j| lw[j] - lw[j + 1]).collect();
    println!("   lambda0-c0={:.6} vs (15d0+11d1+5d2+d3)/16={:.6}", lw[0] - c0, (15.0 * dj[0] + 11.0 * dj[1] + 5.0 * dj[2] + dj[3]) / 16.0);
    // Z3 registers
    let m = [8u32, 4, 2, 1]; let mut maxe: f64 = 0.0; let mut bound_ok = true;
    for _ in 0..100000 {
        let p: Vec<f64> = (0..4).map(|_| 1.0 - 0.01 * r.u()).collect();
        let acc: Vec<f64> = (0..4).map(|i| p[i].powi(m[i] as i32)).collect();
        let q: f64 = acc.iter().product();
        let mut pr = [0.0f64; 16]; for s in 0..16 { pr[s] = (0..4).map(|i| if s >> i & 1 == 0 { acc[i] } else { 1.0 - acc[i] }).product(); }
        let rej: f64 = pr[1..].iter().sum(); maxe = maxe.max((pr[0] - q).abs()).max((rej - (1.0 - q)).abs());
        let d4 = -q.ln(); let lin: f64 = (0..4).map(|i| m[i] as f64 * (1.0 - p[i])).sum();
        if !(rej <= lin + 1e-15 && lin <= d4 + 1e-15) { bound_ok = false; }
    }
    println!("Z3 Pr(0000)=Q, sum_(s!=0)=1-Q max err {:.1e}; 1-Q <= sum m_i(1-P_i) <= D4: {}", maxe, bound_ok);
    // Z4 SWAP on random density matrices (real symmetric for simplicity), dim n
    let n = 6; let mut a = vec![vec![0.0; n]; n]; for i in 0..n { for j in 0..n { a[i][j] = r.u() - 0.5; } }
    let mut rho = vec![vec![0.0; n]; n]; for i in 0..n { for j in 0..n { rho[i][j] = (0..n).map(|k| a[i][k] * a[j][k]).sum(); } }
    let tr: f64 = (0..n).map(|i| rho[i][i]).sum(); for i in 0..n { for j in 0..n { rho[i][j] /= tr; } }
    let p2: f64 = (0..n).flat_map(|i| (0..n).map(move |j| (i, j))).map(|(i, j)| rho[i][j] * rho[j][i]).sum();
    // Tr((rho⊗rho) SWAP) = sum_{ij,kl} rho_{ik} rho_{jl} SWAP_{(kl),(ij)}, SWAP|k l> = |l k>
    let mut sw = 0.0; for i in 0..n { for j in 0..n { sw += rho[i][j] * rho[j][i]; } }
    let anti = (1.0 - sw) / 2.0;
    println!("Z4 Tr(rho⊗rho SWAP)={:.12} Tr rho^2={:.12} Pr(antisym)={:.6}=(1-P)/2", sw, p2, anti);
    // sector and edge-mode decompositions
    let q = [0.7, 0.2, 0.1]; let pe = [0.9, 0.6, 0.4]; let dr = [1.0, 2.0, 3.0];
    let ps: f64 = (0..3).map(|e| q[e] * q[e] * pe[e]).sum(); let pd: f64 = (0..3).map(|e| q[e] * q[e] * pe[e] / dr[e]).sum();
    println!("   sectors: P=sum q^2 P_e={:.6} (1-P >= 1-sum q^2 = {:.4}); edge modes (Donnelly 1109.0036 form) P=sum p_R^2 P(s_R)/d_R={:.6}", ps, 1.0 - q.iter().map(|x| x * x).sum::<f64>(), pd);
    // Z5 sandwich
    let mut ok5 = true;
    for _ in 0..100000 { let k = 2 + (r.u() * 20.0) as usize; let mut w: Vec<f64> = (0..k).map(|_| r.u().powi(3)).collect(); let s: f64 = w.iter().sum(); for x in w.iter_mut() { *x /= s; }
        let p: f64 = w.iter().map(|x| x * x).sum(); let wm = w.iter().cloned().fold(0.0, f64::max); if !(wm * wm <= p + 1e-15 && p <= wm + 1e-15) { ok5 = false; } }
    println!("Z5 w_max^2 <= P <= w_max (1e5 random spectra): {}  => E <= D4 <= 2E, E = sum m_i log(1+Z_exc,i)", ok5);
    // Z6 bits
    for (nm, d0) in [("ln(450/449)", (450.0f64 / 449.0).ln()), ("1/160", 1.0 / 160.0), ("D*=1/68.063", 1.0 / 68.063), ("ln(3/2) (one bit)", 1.5f64.ln())] {
        let u = 1.0 - (-d0).exp(); println!("Z6 D0={:<18} u={:.6} necessary attenuation at entry: e^(-L Delta) <= u/(1-u)={:.5}  = {:.3} bits", nm, u, u / (1.0 - u), ((1.0 - u) / u).log2());
    }
    for b in [1.0f64, 2.0, 3.0] { println!("   bits/beta0 = {}: Lean majorant needs D0 <= 2^-b/75 = 1/{:.0}; Grover form needs u0 <= 2^-b/225 = 1/{:.0}", b, 75.0 * 2f64.powf(b), 225.0 * 2f64.powf(b)); }
    println!("   rate at D0=1/160 (K=75): {:.4} bits/beta0", (32.0f64 / 15.0).log2());
    // Z7 leading coefficients
    for nn in 2..=6usize { let d = 1e-7; let lc = g(nn, d) / (d * d); let a = ((1u64 << nn) - 1) as f64;
        println!("Z7 n={} directions: lim G/D^2 = {:.4}; 2^(n-2)(2^n-1) = {:.4}; Grover a^2 = {:.0}; ratio a^2/lc = {:.3}", nn, lc, 2f64.powi(nn as i32 - 2) * a, a * a, a * a / lc); }
    // Z8 Maxwell control
    let x = 12.0 * (-2.0 * std::f64::consts::PI).exp(); let rej = x / (1.0 + x);
    println!("Z8 free lattice Maxwell: rejection per purity >= 12e^-2pi/(1+12e^-2pi) = {:.5} (1/450={:.5}, 1/160={:.5}, D*={:.5}) -> fails at every L", rej, 1.0 / 450.0, 1.0 - (-1.0f64 / 160.0).exp(), 1.0 - (-1.0f64 / 68.063).exp());
    for l in [4.0f64, 8.0, 32.0, 1024.0] { let om = 2.0 * (std::f64::consts::PI / l).sin().asinh(); println!("   L={}: L*omega_min={:.5} < 2pi", l, l * om); }
    // flux-sector necessary condition (conditional on flux energy sigma*L per unit flux; EXTERN sqrt(sigma)=440 MeV)
    for (gname, nmin) in [("SU(2)", 3.0f64), ("SU(3)", 6.0), ("G2", 0.0)] {
        for (nm, d0) in [("1/450", (450.0f64 / 449.0).ln()), ("1/160", 1.0 / 160.0)] { let u = 1.0 - (-d0).exp();
            if nmin == 0.0 { println!("   flux {} {}: no center flux sectors -> no flux condition", gname, nm); continue; }
            let s = (nmin * (1.0 - u) / u).ln(); println!("   flux {} {}: sigma L^2 >= {:.3} -> L >= {:.3}/sqrt(sigma) = {:.2} fm", gname, nm, s, s.sqrt(), s.sqrt() * 0.19733 / 0.440); }
    }
}
