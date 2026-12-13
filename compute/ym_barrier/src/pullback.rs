//! Explicit constants of III.2.9 `pullback_gain`, reconstructed from the Lean proofs:
//!  Stationary.layers (SoftTransfers.lean:151): eta_n(s) = s/4^n,
//!     K_n(s) = prod_{k<n} P(s/4^k),  P(s) = (s/4)^{-1} (2(1+s/4)/(s/4))^{|alpha|}  (Koszul.lean:84)
//!  real_difference_division (Differences.lean:46): w = sigma/4^n, eta = w/4,
//!     K' = K_n(sigma) * (2(1+eta)/eta)^{|I|}
//!  row_division: same (eta, K') with I = Axis (|I| = 4)
//!  pullback_gain (Pullback.lean:56): K_out = |Fin d -> Axis| * m^2 * e^{4 tau} * K' * C^2,
//!     |Fin d -> Axis| = 4^d, m = |alpha_row|.
//! All quantities are returned as natural logarithms (f64; relative error ~1e-15 per op,
//! reported values carry a margin of 1e-9 absolute in ln).
pub fn ln_p(s: f64, card: f64) -> f64 {
    let q = s / 4.0;
    -q.ln() + card * (2.0 * (1.0 + q) / q).ln()
}
pub fn ln_k_layers(sigma: f64, n: u32, card: f64) -> f64 {
    (0..n).map(|k| ln_p(sigma / 4f64.powi(k as i32), card)).sum()
}
pub struct Pull { pub eta: f64, pub ln_k: f64 }
pub fn pullback(sigma: f64, tau: f64, c: f64, d: u32, m_rows: f64) -> Pull {
    let axis = 4.0;
    let ln_kl = ln_k_layers(sigma, d, axis);
    let w = sigma / 4f64.powi(d as i32);
    let eta = w / 4.0;
    let ln_kp = ln_kl + axis * (2.0 * (1.0 + eta) / eta).ln();
    let ln_k = (d as f64) * axis.ln() + 2.0 * m_rows.ln() + 4.0 * tau + ln_kp + 2.0 * c.ln();
    Pull { eta, ln_k }
}
