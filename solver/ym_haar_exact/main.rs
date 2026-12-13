// T201: exact check of the SU(2) = S^3 Haar moment formula
// E[∏ q_i^{2 r_i}] = ∏(2r_i)! / (4^R (R+1)! ∏ r_i!)  via the exact identity Σ_i E[q_i^2 M] = E[M] (|q| = 1),
// plus the known values E[q0^2] = 1/4, E[q0^4] = 1/8 (= 3/(n(n+2)), n = 4). Exact rationals in u128 with gcd reduction.
fn gcd(a: u128, b: u128) -> u128 { if b == 0 { a } else { gcd(b, a % b) } }
#[derive(Clone, Copy, PartialEq, Debug)]
struct Q(u128, u128);
impl Q {
    fn new(n: u128, d: u128) -> Q { let g = gcd(n, d); Q(n / g, d / g) }
    fn add(self, o: Q) -> Q { let g = gcd(self.1, o.1); let l = self.1 / g * o.1;
        Q::new(self.0 * (l / self.1) + o.0 * (l / o.1), l) }
}
fn fact(n: u128) -> u128 { (1..=n).product::<u128>().max(1) }
fn mom(r: [u128; 4]) -> Q {
    let rr: u128 = r.iter().sum();
    let mut num = 1u128; let mut den = fact(rr + 1) * 4u128.pow(rr as u32);
    for &x in &r { num *= fact(2 * x); den *= fact(x); }
    Q::new(num, den)
}
fn main() {
    assert_eq!(mom([1, 0, 0, 0]), Q(1, 4));
    assert_eq!(mom([2, 0, 0, 0]), Q(1, 8));
    assert_eq!(mom([0, 0, 0, 0]), Q(1, 1));
    let mut checked = 0;
    for a in 0..=6u128 { for b in 0..=6 { for c in 0..=6 { for d in 0..=6 {
        if a + b + c + d > 11 { continue; }
        let base = mom([a, b, c, d]);
        let s = mom([a + 1, b, c, d]).add(mom([a, b + 1, c, d])).add(mom([a, b, c + 1, d])).add(mom([a, b, c, d + 1]));
        assert_eq!(s, base, "identity fails at {:?}", [a, b, c, d]);
        checked += 1;
    }}}}
    println!("Haar moment formula: E[q0^2]=1/4, E[q0^4]=1/8, normalisation 1, and sum identity exact for {checked} monomials (2R ≤ 22). OK");
}
