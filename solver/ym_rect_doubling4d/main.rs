// T200: 4D rectangular doubling constant. Bounds (Δ = Δ(b) ≤ δ):
// a1 ≤ q(Δ)        q(x) = 2 e^{2x} x²  (O3 lemma: p' ≤ 2 s² ≤ 2 p² e^{2p}, valid p ≤ 1/4)
// x2 = 2Δ + a1, a2 ≤ q(x2); y = 2Δ + a1, x3 = 2y + a2, a3 ≤ q(x3);
// z1 = 2Δ + a1, z2 = 2 z1 + a2, x4 = 2 z2 + a3, a4 ≤ q(x4);  Δ(2b) ≤ 8a1 + 4a2 + 2a3 + a4.
// Monotone in Δ, so the sup over Δ ≤ δ of bound/Δ² is attained at Δ = δ. Upward rounding margin 1e-12 relative.
fn q(x: f64) -> f64 { 2.0 * (2.0 * x).exp() * x * x * (1.0 + 1e-12) }
fn main() {
    for &d in &[1.0 / 512.0, 1.0 / 1024.0, 1e-6] {
        let a1 = q(d);
        let x2 = 2.0 * d + a1; let a2 = q(x2);
        let y = 2.0 * d + a1; let x3 = 2.0 * y + a2; let a3 = q(x3);
        let z1 = 2.0 * d + a1; let z2 = 2.0 * z1 + a2; let x4 = 2.0 * z2 + a3; let a4 = q(x4);
        let b = 8.0 * a1 + 4.0 * a2 + 2.0 * a3 + a4;
        println!("delta={d:.6e} maxx={x4:.5} (≤1/4 needed) C=bound/Δ²={:.4} C·δ={:.4}", b / (d * d), b / d);
    }
}
