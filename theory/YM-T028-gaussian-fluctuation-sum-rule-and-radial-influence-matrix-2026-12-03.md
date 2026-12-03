# YM-T028 — Gaussian-fluctuation sum rule, substochastic radial influence matrix, and the angular obstruction

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, NUMERISCH. No numerics used.
Source: owner derivation (2026-12-03), independently re-derived here.
Notation as in T020–T027:
- K_n = H_n − E_0(n), μ = Ω², 𝓔(F) = ½E|∇F|².
- Conditional on ω_{≠i} (all other paths), the path of X_i is a centred Gaussian process with precision
  P_i = −d²/dt² + A_i(t), where A_i = Σ_{j∼i} A_ij and A_ij = |X_j|²I − X_jX_jᵀ ⪰ 0.
- G_i = P_i⁻¹, Σ_i = G_i(0,0), s_i = ‖Σ_i‖, and u_a = G_i(·,0)e_a.
Target chain: OBL-MIX ⇒ Δ_even > 0 (T024), and then Δ_even > 0 ⇒ inf_n Δ_n > 0 (T020).

## 1. Spectral control of the local Gaussian fluctuations (BEWIESEN)

Let J_w = Σ_i w_i(|X_i|² − E[trΣ_i | X]), where X is the time-zero configuration.

**Prop 1.1.** For every F ∈ C¹ with finite energy:
⟨J_w, F⟩_μ = Σ_i w_i E[(Σ_iX_i)·∇_iF].
Proof: Gaussian integration by parts conditional on ω_{≠i}. Take g = X_iF, so Dg = F·I + X_i∇_iFᵀ, and
E[X·g] = E tr(Σ Dg). This gives E[(|X_i|² − trΣ_i)F | ω_{≠i}] = E[∇_iF·Σ_iX_i | ω_{≠i}]. Since F is
X-measurable, trΣ_i may be replaced by E[trΣ_i|X]. ∎

**Prop 1.2.** E|Σ_iX_i|² = E trΣ_i³ ≤ 3E s_i³, so M := sup_{n,i} E trΣ_i³ < ∞ by T022-P2.2 (T027).
Cauchy–Schwarz then gives |⟨J_w,F⟩|² ≤ 2M‖w‖₂² 𝓔(F). Since E J_w = 0:
- ⟨J_wΩ, K_n⁻¹J_wΩ⟩ ≤ 2M‖w‖₂²;
- ‖P_{(0,ε]}J_wΩ‖² ≤ 2Mε‖w‖₂².
∎

**Consequence.** For F_w = Σw_i|X_i|², the low-energy weight of F_w − EF_w is controlled exactly as
much as that of R_w = Σ_i w_i(E[trΣ_i|X] − E trΣ_i). Spectrally, OBL-SCALE reduces to the
conditional-covariance field, which sharpens T025/T026 on the spectral side.

## 2. Radial influence matrix (BEWIESEN)

**Prop 2.1 (energy identity).** P_iu_a = δ_0e_a, and u_a decays at ±∞ (T026), so
G_aa(0,0) = ⟨u_a, P_iu_a⟩ = ∫(|u_a′|² + u_aᵀA_iu_a)dt. Summing over a:
trΣ_i = Σ_a ∫(|u_a′|² + u_aᵀA_iu_a)dt.

Define C_ij = Σ_a ∫u_aᵀA_iju_a dt / trΣ_i, so C_ij ≥ 0 and C_ij ≠ 0 only for j ∼ i.
- **Meaning:** C_ij = −∂ log trΣ_i / ∂ log λ under A_ij → λA_ij, i.e. under the scaling
  X_j(·) → √λ X_j(·) of the whole neighbour path. This follows from ∂_λG = −G A_ij G.
- **Row sums:** Σ_jC_ij = 1 − Σ_a∫|u_a′|²/trΣ_i < 1.
- **Sign:** a larger neighbour amplitude decreases trΣ_i, so the radial coupling is anti-monotone.

## 3. Quantitative deficit (BEWIESEN)

- **Jump.** −u″ + A_iu = δ_0e gives u′(0+) − u′(0−) = −e, so max_± |u′(0±)| ≥ ½.
- **Size and slope.** |u(t)| ≤ |u(0)| ≤ s_i (T026-P1). For 0 < t ≤ 1 on the good side,
  |u′(t) − u′(0+)| ≤ ∫₀ᵗ‖A_i‖|u| ≤ s_iB_i√t, where B_i = (∫_{−1}^{1}‖A_i‖²)^{1/2}.
- **Window.** With h_i = 1/(16(1+s_iB_i)²) ≤ 1, we have |u′| ≥ ¼ on an interval of length h_i, so
  ∫|u_a′|² ≥ 1/(256(1+s_iB_i)²) for each a.
- **Deficit.** Using trΣ_i ≤ 3s_i:
  Σ_jC_ij ≤ 1 − δ_i, with δ_i = 1/(256(1+s_i)(1+s_iB_i)²).

**Inverse moments.**
- δ_i⁻ᵖ ≤ 256ᵖ(1+s_i)ᵖ(1+s_iB_i)^{2p}.
- Jensen gives B_i^{2p} ≤ 2^{p−1}∫_{−1}^{1}‖A_i‖^{2p}dt. Time-stationarity of the ground-state path
  measure gives E B_i^{4p} ≤ C_p E‖A_i(0)‖^{4p} ≤ C_p′ sup E|X|^{8p} < ∞ (T018 moments).
- Cauchy–Schwarz with E e^{s³/4} < ∞ (T022-P2.2) then gives M_p := sup_{n,i} Eδ_i⁻ᵖ < ∞ for every p. ∎

## 4. Summable random contraction of C (BEWIESEN)

- **Good event.** Let 𝒢_k = {δ_j ≥ k^{−1/2} for all j with dist(i,j) < k}. By induction on the row
  sums, Σ_j(Cᵏ)_ij ≤ (1 − k^{−1/2})ᵏ ≤ e^{−√k} on 𝒢_k.
- **Bad event.** Markov and a union bound over ≤ 2k+1 sites give P(𝒢_kᶜ) ≤ (2k+1)M_pk^{−p/2}.
  Row sums are always ≤ 1.
- **Conclusion.** For p > 4:
  - E Σ_j(Cᵏ)_ij ≤ e^{−√k} + (2k+1)M_pk^{−p/2}, which is summable;
  - therefore sup_{n,i} E Σ_j(I−C)⁻¹_ij < ∞.
  - No independence of the coefficients is used. The decay in k is polynomial, not geometric. ∎

## 5. What this does NOT give, and the exact obstruction (OFFEN)

(a) **Angular perturbations are not dominated by C.**
- Write δX_j = δ_r X̂_j + δ_⊥ with δ_⊥ ⊥ X_j, and θ = |δ_⊥|/|X_j|.
- The radial part changes uᵀA_iju by (2δ_r/|X_j|)·uᵀA_iju, so it is controlled by C_ij.
- The angular part changes uᵀA_iju by −2|X_j| u_∥ (δ_⊥·u_⊥). After Cauchy–Schwarz the relative
  influence is ≤ 2θ √(C_ij) √(R_ij), with R_ij = Σ_a∫|X_j|²(X̂_j·u_a)²dt / trΣ_i.
- R_ij is the energy the u_a would pay if the component parallel to X_j were penalised. That
  component costs no potential in A_ij, so R_ij does not appear in the energy identity 2.1 and is
  **not** bounded by 1 − δ_i.
- A Dobrushin argument therefore needs a 2×2 (radial, angular) influence block per bond, and an
  expected-product bound for that block matrix. This is OFFEN and recorded as **OBL-INFL**.

(b) **Time-zero observable versus conditional path law.**
- C measures the response of the scalar trΣ_i(0).
- Dobrushin needs the response of the law N(0, G_i) of the path. Its KL sensitivity involves
  ∫tr(A_ij(t)G_i(t,t))dt over all times, which is infinite on ℝ.
- So the influence must be taken on time windows (T026/T027 localisation), and the window cost e^{aL}
  must be beaten.

(c) **Linear response is not covariance decay.**
- Σ(I−C)⁻¹ < ∞ bounds the linearised propagation of radial perturbations along a fixed configuration.
- Turning it into Var(Σ trΣ_i) = O(n) needs a coupling or a Dobrushin comparison theorem for the actual
  conditional laws.
- A Helffer–Sjöstrand/Brascamp–Lieb representation would presuppose a Poincaré inequality, which is
  circular (mission §5 rule 6).

**OBL-INFL (OFFEN).** Construct path-window influence coefficients (radial and angular) for the
two-colour conditional Gaussian laws whose random block matrix 𝐂 satisfies E Σ_j(𝐂ᵏ)_ij summable,
uniformly in n. Combined with a Dobrushin-in-expectation comparison theorem, this would give
OBL-SPACE, and with a coupling of M(t), OBL-MIX. The radial block is closed by §2–§4. The missing
input is a bound on R_ij (the parallel component of the Green function, weighted by |X_j|²) that is
small enough, in the product sense, relative to the kinetic deficit.

## 6. Status

| item | label |
|---|---|
| ⟨J_wΩ, K⁻¹J_wΩ⟩ ≤ 2M‖w‖², low-energy weight ≤ 2Mε‖w‖² | BEWIESEN |
| energy identity trΣ_i = Σ_a∫(|u′|² + uᵀA_iu); C substochastic | BEWIESEN |
| deficit δ_i = 1/(256(1+s)(1+sB)²), all inverse moments uniform | BEWIESEN |
| E Σ_j(Cᵏ)_ij summable, sup E Σ(I−C)⁻¹ < ∞ (no independence) | BEWIESEN |
| angular block / path-law influence / covariance comparison (OBL-INFL) | OFFEN |
| OBL-MIX, OBL-SPACE, uniform gap | OFFEN |
