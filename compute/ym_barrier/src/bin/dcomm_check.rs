//! T154: check ⟨∇_e F_p, ∇_e F_q⟩ for two SU(2) plaquettes sharing edge e.
//! E_a f(U) = d/dt f(exp(i t σ_a/2) U) (left-invariant frame, Casimir 3/4 in spin 1/2).
//! Same orientation  (F_q = ½Tr(U B)):    Σ_a E_aF_p E_aF_q = +¼ (F_X F_Y − F_{XY}),   X=UA, Y=UB.
//! Opposite orientation (F_q = ½Tr(U⁻¹B)): Σ_a E_aF_p E_aF_q = −¼ (F_X F_Z − F_{XZ}),  Z=BU⁻¹, F_{XZ}=½Tr(AB) (rectangle).
//! Also: SU(2) form F_XF_Y − F_XY = sinα sinβ (n_X·n_Y).
type C = (f64, f64);
type M = [[C; 2]; 2];
fn cm(a: C, b: C) -> C { (a.0 * b.0 - a.1 * b.1, a.0 * b.1 + a.1 * b.0) }
fn ca(a: C, b: C) -> C { (a.0 + b.0, a.1 + b.1) }
fn mm(a: &M, b: &M) -> M {
    let mut r = [[(0.0, 0.0); 2]; 2];
    for i in 0..2 { for j in 0..2 { for k in 0..2 { r[i][j] = ca(r[i][j], cm(a[i][k], b[k][j])); } } }
    r
}
fn su2(a0: f64, a: [f64; 3]) -> M { // a0 + i a·σ, normalised
    let n = (a0 * a0 + a.iter().map(|x| x * x).sum::<f64>()).sqrt();
    let (a0, a1, a2, a3) = (a0 / n, a[0] / n, a[1] / n, a[2] / n);
    [[(a0, a3), (a2, a1)], [(-a2, a1), (a0, -a3)]]
}
fn inv(u: &M) -> M { [[(u[0][0].0, -u[0][0].1), (u[1][0].0, -u[1][0].1)], [(u[0][1].0, -u[0][1].1), (u[1][1].0, -u[1][1].1)]] }
fn ht(u: &M) -> f64 { 0.5 * (u[0][0].0 + u[1][1].0) }
fn quat(u: &M) -> (f64, [f64; 3]) { (u[0][0].0, [u[0][1].1, u[0][1].0, u[0][0].1]) }
fn expg(a: usize, t: f64) -> M { let mut v = [0.0; 3]; v[a] = (t / 2.0).sin(); su2((t / 2.0).cos(), v) }
struct Rng(u64);
impl Rng { fn n(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; (self.0 >> 11) as f64 / (1u64 << 53) as f64 * 2.0 - 1.0 } }
fn main() {
    let mut r = Rng(0x9E3779B97F4A7C15);
    let h = 1e-5;
    let (mut e_same, mut e_opp, mut e_nm, mut e_diag) = (0f64, 0f64, 0f64, 0f64);
    for _ in 0..20000 {
        let mut g = || su2(r.n(), [r.n(), r.n(), r.n()]);
        let (u, a, b) = (g(), g(), g());
        let fp = |u: &M| ht(&mm(u, &a));
        let fs = |u: &M| ht(&mm(u, &b));
        let fo = |u: &M| ht(&mm(&inv(u), &b));
        let d = |f: &dyn Fn(&M) -> f64, k: usize| (f(&mm(&expg(k, h), &u)) - f(&mm(&expg(k, -h), &u))) / (2.0 * h);
        let (mut s_same, mut s_opp, mut s_diag) = (0.0, 0.0, 0.0);
        for k in 0..3 {
            let gp = d(&fp, k);
            s_same += gp * d(&fs, k); s_opp += gp * d(&fo, k); s_diag += gp * gp;
        }
        let x = mm(&u, &a); let y = mm(&u, &b); let z = mm(&b, &inv(&u));
        let same = 0.25 * (ht(&x) * ht(&y) - ht(&mm(&x, &y)));
        let opp = -0.25 * (ht(&x) * ht(&z) - ht(&mm(&a, &b)));
        let diag = 0.25 * (1.0 - ht(&x) * ht(&x));
        let (x0, xv) = quat(&x); let (y0, yv) = quat(&y);
        let nm = x0 * y0 - ht(&mm(&x, &y)); // = sinα sinβ n·m  =  x⃗·y⃗
        let dot = xv[0] * yv[0] + xv[1] * yv[1] + xv[2] * yv[2];
        e_same = e_same.max((s_same - same).abs()); e_opp = e_opp.max((s_opp - opp).abs());
        e_diag = e_diag.max((s_diag - diag).abs()); e_nm = e_nm.max((nm - dot).abs());
    }
    println!("max err same-orient {e_same:.2e}  opp-orient(rectangle) {e_opp:.2e}  diag {e_diag:.2e}  nm-form {e_nm:.2e}");
    assert!(e_same < 1e-8 && e_opp < 1e-8 && e_diag < 1e-8 && e_nm < 1e-12, "identity violated");
    println!("OK (20000 random SU(2) triples)");
}
