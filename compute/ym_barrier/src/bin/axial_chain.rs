// T167: two S^3 rotors, density exp(beta (a.x1 - a.x2 + x1.x2)), a = e0 (frustrated axial-gauge 2-chain block).
// s = E sin^2 psi1. Upper bound rho_B <= 3/s - 1 (O(3)-stabiliser symmetry, test f = v.x1, v ⊥ a).
// Coordinates: x_i = (cos psi_i, sin psi_i w_i), w1.w2 = cos g. Measure sin^2 psi1 sin^2 psi2 sin g.
// usage: axial_chain n   (midpoint grid n^3)
fn main() {
    let n: usize = std::env::args().nth(1).map(|s| s.parse().unwrap()).unwrap_or(200);
    let pi = std::f64::consts::PI;
    let h = pi / n as f64;
    let c: Vec<f64> = (0..n).map(|i| ((i as f64 + 0.5) * h).cos()).collect();
    let s: Vec<f64> = (0..n).map(|i| ((i as f64 + 0.5) * h).sin()).collect();
    for &beta in &[0.0, 0.1, 0.5, 1.0, 2.0, 4.0, 8.0, 20.0, 50.0] {
        // log-sum-exp guard: max exponent <= beta*3
        let (mut z, mut zs) = (0.0f64, 0.0f64);
        for i in 0..n { for j in 0..n { for k in 0..n {
            let dot = c[i] * c[j] + s[i] * s[j] * c[k];
            let w = (beta * (c[i] - c[j] + dot) - 3.0 * beta).exp() * s[i] * s[i] * s[j] * s[j] * s[k];
            z += w; zs += w * s[i] * s[i];
        }}}
        let sv = zs / z;
        println!("beta={beta:6.2} s=E sin^2 psi1={sv:.5}  rho_B <= {:.4}", 3.0 / sv - 1.0);
    }
}
