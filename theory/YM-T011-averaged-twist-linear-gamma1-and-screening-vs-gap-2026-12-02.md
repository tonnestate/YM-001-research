# YM-T011 — Averaged twist: linear-in-γ₁ vacuum excitation; screening vs. gap

Date: 2026-12-02. Owner derivations, checked. Setting as in YM-T008: T_0 = S^*S, S = e^{βW/2}K_3^{1/2}; K_e = ∫ k_1(g) R_e(g) dg, with k_1 a central probability density whose fundamental coefficient is r_1 = e^{−γ_1}.

## 1. Averaged cancellation
**Prop 1.1 (BEWIESEN).** ΔW_g := R_e(g) W R_e(g)^* − W only changes the ≤ 2 cut plaquettes, where V_{x+1} V_x^{-1} becomes V_{x+1} g V_x^{-1} (or the left action on chain y−1). Since k_1 is central, ∫ k_1 ρ(g) dg = r_1 I (Schur), and hence ∫ k_1 ΔW_g dg = (r_1 − 1) W_cut, with ‖W_cut‖ ≤ 2.
Moments: ∫ k_1 ‖ρ(g) − I‖² ≤ ∫ k_1 ‖ρ(g) − I‖²_HS = 2N(1 − r_1). For SU(2) this is exactly 2(1 − r_1), because both eigenvalues of ρ(g) − I have the same modulus.

## 2. Commutator
**Prop 2.1 (BEWIESEN).** R_e T_0 R_e^* = S^* e^{βΔW_g} S, so [K_e, T_0] = S^* ∫ k_1 D_g S R_e, with D_g = e^{βΔW_g} − 1. Also ‖S‖² = λ_0. For SU(2):
‖[K_e, T_0] Ω_0‖ / λ_0 ≤ C(β, m_full) (1 − r_1), where
C = 2|β| + 4β² e^{4|β|} + 8√2 β² e^{8|β|} / (1 − e^{−m_full}).
- Term 1 (first order): Prop 1.1. The higher orders are bounded via ‖ΔW_g‖ ≤ 2‖ρ − I‖ ≤ 4 and the second moment.
- Term 2: ‖D_g‖ ≤ 2|β| ‖ρ − I‖ e^{4|β|}, and ‖(R_e − I) Ω_0‖ ≤ √2 ‖P_⊥ R_e Ω_0‖ because ⟨Ω_0, R_e Ω_0⟩ > 0 (positivity). Combine with YM-T008 Prop 2.
For SU(N), multiply the β² terms by N.

## 3. Physical gap
**Cor 3.1 (BEWIESEN, given YM-T008 hypotheses and a physical gap m_phys of T_0).** K_e Ω_0 is gauge invariant, and (λ_0 − T_0) K_e Ω_0 = [K_e, T_0] Ω_0. Hence
‖P_⊥ K_e Ω_0‖ ≤ C (1 − e^{−γ_1}) / (1 − e^{−m_phys}) ≤ C γ_1 / (1 − e^{−m_phys}).
This improves O(|β| √γ_1) to O(|β| γ_1). It is uniform in volume. It is group-agnostic and also holds for U(1).
OPEN: connected sets of factors with vacuum subtraction, localisation, and summation (OBL-9e).

## 4. Screening vs. gap
**Prop 4.1 (BEWIESEN, elementary).** ρ(E) = 2E·1_{(0,1)} is normalised, and χ(0) = ∫ρ/E = 2, yet C(t) = 2[1 − (1 + t)e^{−t}]/t² ~ 2/t². So a finite static response does not imply a gap.
**Remark 4.2.** An excitation that is "invisible but present" cannot exist in the physical Hilbert space if the theory is cyclic (Reeh–Schlieder / OS reconstruction). If ρ_A = 0 on (0, Δ) for all local gauge-invariant A, then spec H ∩ (0, Δ) = ∅. The apparent gap can only come from a restricted class of observables, e.g. the gauge-fixed gluon propagator. That propagator violates positivity, so it is not a physical observable.
**Remark 4.3 (ZITAT from memory).** A trace anomaly β(g) ≠ 0 does not imply a gap. Counterexamples: massless QED (β > 0, massless photon) and massless QCD (pions). The a-theorem (Komargodski–Schwimmer 2011) only orders the IR, a_IR < a_UV, and does not force a_IR = 0. The sign (asymptotic freedom) together with the absence of protected massless modes would be the input, and it is not rigorous.
