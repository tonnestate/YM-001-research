// Check owner's FIRAS mode-purity conversion: nbar = c^2 I/(2 h nu^3), P = 1/(1+2 nbar), vs Planck at 2.725 K
fn main() {
    let (c, h, k, t) = (2.99792458e8f64, 6.62607015e-34f64, 1.380649e-23f64, 2.725f64);
    let data: [(f64, f64); 5] = [(68.05, 200.723), (163.39, 383.478), (353.76, 128.835), (544.12, 16.391), (639.46, 4.523)];
    for (ghz, i_mjy) in data {
        let nu = ghz * 1e9; let i = i_mjy * 1e-20;
        let nb = c * c * i / (2.0 * h * nu.powi(3));
        let np = 1.0 / ((h * nu / (k * t)).exp() - 1.0);
        println!("{:7.2} GHz nbar={:.5e} P={:.6}% | Planck nbar={:.5e} P={:.6}% | readout hnu>=kT ln(P/(1-P)) -> {:.4} K vs hnu/k={:.3} K",
            ghz, nb, 100.0 / (1.0 + 2.0 * nb), np, 100.0 / (1.0 + 2.0 * np),
            t * ((1.0/(1.0+2.0*nb)) / (1.0 - 1.0/(1.0+2.0*nb))).ln(), h * nu / k);
    }
    // MIT two-level: p1 = 1e-3
    let p1 = 1e-3f64; let p = (1.0 - p1).powi(2) + p1 * p1;
    println!("two-level P={:.6} S2={:.6e} ; ln(450/449)={:.6e}", p, -p.ln(), (450.0f64/449.0).ln());
}
