// T169: Monte-Carlo check of the nested HS identity (Lemma 107) for one plaquette.
// target: exp(beta <X,Y>), X=U1U2, Y=U4U3. estimator: e^{-beta} E_phi[ e^{-2|phi|} E_psi E_psi' e^{<psi,U1>+<psi^+ phihat,U2>+<psi',U4>+<psi'^+ phihat,U3>} ]
// usage: hs_check beta samples seed
type Q = [f64; 4];
fn mul(a: Q, b: Q) -> Q { [a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3], a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2],
    a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1], a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]] }
fn conj(a: Q) -> Q { [a[0], -a[1], -a[2], -a[3]] }
fn dot(a: Q, b: Q) -> f64 { a.iter().zip(b.iter()).map(|(x, y)| x * y).sum() }
struct Rng(u64);
impl Rng { fn u(&mut self) -> f64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; (self.0 >> 11) as f64 / (1u64 << 53) as f64 }
    fn n(&mut self) -> f64 { let (a, b) = (self.u().max(1e-300), self.u()); (-2.0 * a.ln()).sqrt() * (2.0 * std::f64::consts::PI * b).cos() }
    fn unit(&mut self) -> Q { let mut q = [self.n(), self.n(), self.n(), self.n()]; let r = dot(q, q).sqrt(); for x in q.iter_mut() { *x /= r; } q } }
fn main() {
    let a: Vec<String> = std::env::args().skip(1).collect();
    let beta: f64 = a[0].parse().unwrap(); let ns: usize = a[1].parse().unwrap(); let mut r = Rng(a[2].parse::<u64>().unwrap() | 1);
    // deterministic algebra checks (heavy-tailed MC below is only indicative)
    let mut maxerr: f64 = 0.0;
    for _ in 0..100000 {
        let (u1, u2) = (r.unit(), r.unit()); let ph = r.unit(); let psi = [r.n(), r.n(), r.n(), r.n()];
        let l1 = dot(psi, mul(ph, conj(u2))); let r1 = dot(mul(conj(psi), ph), u2);
        let l2 = dot(u1, mul(ph, conj(u2))); let r2 = dot(mul(u1, u2), ph);
        let a = u1; let b = mul(ph, conj(u2)); let ab = [a[0]+b[0], a[1]+b[1], a[2]+b[2], a[3]+b[3]];
        let r3 = (dot(ab, ab) - 2.0) / 2.0;
        maxerr = maxerr.max((l1 - r1).abs()).max((l2 - r2).abs()).max((l2 - r3).abs());
    }
    println!("algebra: max |<psi,ph U2^+> - <psi^+ ph,U2>|, |<U1,ph U2^+> - <U1U2,ph>|, unit-quaternion polarisation = {maxerr:.2e}");
    for trial in 0..4 {
        let (u1, u2, u3, u4) = (r.unit(), r.unit(), r.unit(), r.unit());
        let target = (beta * dot(mul(u1, u2), mul(u4, u3))).exp();
        let (mut s, mut s2) = (0.0, 0.0);
        for _ in 0..ns {
            let sb = beta.sqrt(); let phi = [sb * r.n(), sb * r.n(), sb * r.n(), sb * r.n()];
            let m = dot(phi, phi).sqrt(); let ph = [phi[0] / m, phi[1] / m, phi[2] / m, phi[3] / m]; let sm = m.sqrt();
            let psi = [sm * r.n(), sm * r.n(), sm * r.n(), sm * r.n()]; let psp = [sm * r.n(), sm * r.n(), sm * r.n(), sm * r.n()];
            let e = -beta - 2.0 * m + dot(psi, u1) + dot(mul(conj(psi), ph), u2) + dot(psp, u4) + dot(mul(conj(psp), ph), u3);
            let v = e.exp(); s += v; s2 += v * v;
        }
        let mean = s / ns as f64; let se = ((s2 / ns as f64 - mean * mean) / ns as f64).sqrt();
        println!("beta={beta} trial={trial} target={target:.6} mc={mean:.6} +- {se:.6} z={:.2}", (mean - target) / se);
    }
}
