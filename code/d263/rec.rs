// D263 Part 0: independent check of the weighted Grover recursion (d=3 space + Euclidean time, weights 8,4,2,1).
fn f(s: f64) -> f64 { let y = (s.exp_m1()).powi(2) / 2.0; assert!(y < 1.0); -(-y).ln_1p() }
// exact image of the four-defect map with inequalities taken as equalities (monotone majorant)
fn step(x: [f64; 4]) -> [f64; 4] {
    let a = f(8.0 * x[0] + 4.0 * x[1] + 2.0 * x[2] + x[3]);
    let b = f(8.0 * x[1] + 4.0 * x[2] + 2.0 * x[3] + a);
    let c = f(8.0 * x[2] + 4.0 * x[3] + 2.0 * a + b);
    let d = f(8.0 * x[3] + 4.0 * a + 2.0 * b + c);
    [a, b, c, d]
}
fn dd(x: [f64; 4]) -> f64 { 8.0 * x[0] + 4.0 * x[1] + 2.0 * x[2] + x[3] }
fn g(d: f64) -> f64 { dd(step([0.0, 0.0, 0.0, d])) }
struct R(u64);
impl R { fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; (self.0 >> 11) as f64 / (1u64 << 53) as f64 } }
fn main() {
    // Q3
    let mut m: f64 = 0.0; let mut s = 1e-6; while s <= 0.06 { m = m.max(f(s) / (s * s)); s += 1e-6; }
    println!("Q3 sup_(0,0.06] f(s)/s^2 = {:.6} (claim <= 0.6)", m);
    // Q1: random search over simplex Σw x = D for D'(x) > G(D)
    let mut r = R(0x1234_5678_9abc_def1); let d0 = 1.0 / 160.0; let gd = g(d0); let mut worst: f64 = 0.0;
    for _ in 0..2_000_000 { let w: Vec<f64> = (0..4).map(|_| r.u()).collect(); let t = 8.0 * w[0] + 4.0 * w[1] + 2.0 * w[2] + w[3];
        let x = [w[0] * d0 / t, w[1] * d0 / t, w[2] * d0 / t, w[3] * d0 / t]; worst = worst.max(dd(step(x))); }
    for k in 0..4 { let mut x = [0.0; 4]; x[k] = d0 / [8.0, 4.0, 2.0, 1.0][k]; worst = worst.max(dd(step(x))); }
    println!("Q1 D=1/160: G(D)={:.6e}, max over 2e6 random x + vertices = {:.6e}, ratio {:.9}", gd, worst, worst / gd);
    // Q2
    let mut k: f64 = 0.0; let mut d = 1e-7; while d <= d0 { k = k.max(g(d) / (d * d)); d *= 1.001; }
    println!("Q2 sup_(0,1/160] G(D)/D^2 = {:.4} (owner 75; leading coefficient 60); G(1/160)/(1/160)^2 = {:.4}", k, gd / (d0 * d0));
    // Q4 fixed point G(D)=D by bisection
    let (mut lo, mut hi) = (1e-4, 0.1); for _ in 0..200 { let mid = 0.5 * (lo + hi); if g(mid) < mid { lo = mid } else { hi = mid } }
    println!("Q4 D* (G(D*)=D*) = {:.9} = 1/{:.3}; ln(450/449)={:.9}; 1/160={:.6}", lo, 1.0 / lo, (450.0f64 / 449.0).ln(), d0);
    // iterate from 0.99 D* and from 1/160
    for &start in &[d0, 0.9 * lo, 0.99 * lo] { let mut x = [0.0, 0.0, 0.0, start]; print!("   iter D0={:.6}:", start);
        for _ in 0..7 { x = step(x); print!(" {:.3e}", dd(x)); } println!(); }
    // doubly-exponential: K_eff and rate after entry from 1/160 with K=75: D_j <= (1/75)(75 D0)^(2^j)
    println!("   owner majorant D_j <= (1/75)(15/32)^(2^j); gap rate ln(32/15)={:.4}/beta0", (32.0f64 / 15.0).ln());
}
