# YM-T036 — Block model: uniform gap for small κg^{2/3} (cluster expansion); degeneration at large κ; the open window

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT. Numerics only as cross-check of hand-derived
moments (marked). Source: MISSION-YM-BLOCKGRAD-001 wave 2 (routes E, F; separate adversarial referees, no refutation;
one constant corrected), checked by Claude. Model and notation: T031.

## 1. Exact scaling (BEWIESEN)

X_i = g^{2/3}u_i gives H(g, κ) ≅ g^{2/3}H(1, λ), **λ := κg^{2/3}**. So gap_n(g, κ) = g^{2/3}G_n(λ). With the physical
gradient coupling κ ≈ c/g² (T013 §28.2), λ ≈ c·g^{−4/3}: small λ = strong coupling, λ → ∞ = weak (Lüscher) coupling.

## 2. Small λ: uniform gap (BEWIESEN; route E)

- **Single block.** H₁ has compact resolvent, a simple positive ground state and Δ₁ = c*g^{2/3} > 0 (c* exists,
  explicit value OFFEN; T013 §28.1's 0.1096 does not apply: other model, invariant sector only). e₁ ≤ 4.2523 g^{2/3}.
- **Second-order relative bound.** |X|² ≤ 4H₁² + (8/49)g^{2/3}H₁ + g^{4/3}/8 (IMS + Hardy in d = 9 + T031 Prop 2.1),
  although |X|² is not form-bounded by H₁.
- **Two-block defect.** ‖e^{−τA} − e^{−τ(A+κW)}‖ ≤ e^{−τΛ} + (2eτΛ)^{−1/2} + 2(2κτB(Λ)/e)^{1/2} → 0 as κ → 0.
- **Möbius expansion** of e^{−τ(L₀+κW)} over bond × time cells: Mayer weights in [−1, 0], runs factorise
  (product reference measure), ‖Q_R‖ ≤ ε^{⌈|R|/2⌉}; P/P⊥ insertion at cell boundaries gives a polymer gas satisfying
  Kotecký–Preiss (ZITAT from memory) uniformly in n and in the number of time cells.
- **Thm 2.1.** For λ < λ₀ (referee-corrected: λ₀ = e(ε₀/2)²/(8τB(Λ)) ≈ 1.8·10⁻⁵²/c*), every n (open chain; ring
  n ≥ 3): gap(H_n) ≥ 0.1059·c*·g^{2/3}. ∎
- Abelian control: the input fails (Δ₁ = 0, no block ground state).

## 3. Large κ: degeneration (BEWIESEN, upper bounds; route F)

- κ = ∞ surrogate H_∞ = −(g²/(2n))Δ + nV(X̄) ≅ g^{2/3}n^{−1/3}h₁: gap c·g^{2/3}n^{−1/3} (a motivated surrogate, not a
  proved limit of H).
- Centre-of-mass/relative decomposition + Heisenberg/ground-state-transform trial states:
  Δ(n, κ) ≤ 1.890g^{2/3}n^{−1/3} + 2^{1/6}g^{1/3}n^{1/3}H_{n−1}κ^{−1/2} + nH²_{n−1}/(2κ); colour-singlet (spin-2 trial):
  ≤ 6.442g^{2/3}n^{−1/3} + 3.478g^{1/3}n^{1/3}H_{n−1}κ^{−1/2} + 9nH²_{n−1}/(8κ) (H_k harmonic numbers).
- **n-uniform gap at large κ.** m(κ) := inf_nΔ(n, κ) ≤ 4.30 (singlet 13.07) g^{1/2}κ^{−1/4}(1 + ln(2g^{1/2}κ^{3/4}))^{1/2} → 0.
- **Physical normalisation κ = κ₀/g².** For n with g n H^{3/2}_{n−1} ≤ 1 (n ≲ g^{−1}(ln 1/g)^{−3/2}):
  Δ_phys ≤ (6.442 + 3.478κ₀^{−1/2} + 1.125/κ₀)g^{2/3}n^{−1/3}. The block gap is **not inherited**: merged blocks follow
  the scaling of the Lüscher law g^{2/3}(nℓ³)^{−1/3} (upper bound, elongated region).
- Fixed-n lower bound (adiabatic limit) and MODEL_INADEQUATE as an end state: OFFEN.

## 4. Consequence for the bridge (BEWIESEN as logic)

- The block model has a uniform gap only in the strong-coupling corner λ < λ₀; at weak coupling and n ≲ 1/g the gap
  of merged blocks decays like n^{−1/3}. A volume-uniform gap can therefore only be produced at scales where the
  effective coupling is O(1) — consistent with choosing ℓ with g(ℓ) = O(1) (T033 §6, YM-CONTINUUM-01 B4).
- **Open window.** Between λ₀ ≈ 10⁻⁵² and λ = O(1) (the physical point once g(ℓ) = O(1)) nothing is proved. Closing it
  needs either a realistic λ₀ (better c*, better constants) or the averaged mechanism of T032/T034 at λ = O(1).

## 5. Status

| item | label |
|---|---|
| exact scaling gap = g^{2/3}G_n(κg^{2/3}) | BEWIESEN |
| |X|² ≤ 4H₁² + …; two-block defect bound; Möbius/KP expansion | BEWIESEN |
| uniform gap ≥ 0.1059c*g^{2/3} for κg^{2/3} < λ₀ ≈ 1.8·10⁻⁵²/c* | BEWIESEN (c* existence only) |
| m(κ) → 0 as κ → ∞; physical-normalisation bound ∝ g^{2/3}n^{−1/3} for n ≲ 1/g | BEWIESEN (upper bounds) |
| explicit c*; gap for λ ∈ [λ₀, O(1)]; Lüscher regime | OFFEN |

Verification: route E referee — no refutation, λ₀ constant corrected; route F referee — no refutation, F1 labelled as
surrogate, F6 wording "Lüscher scaling (upper bound)". Claude checked the scaling, the E2 chain and the F bounds' form.
