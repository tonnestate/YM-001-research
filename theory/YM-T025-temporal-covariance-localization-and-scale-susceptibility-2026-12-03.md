# YM-T025 — Temporal covariance localisation and scale susceptibility

Date: 2026-12-03. Labels as before. This is an independent check of the owner's derivation (proposed as
"T024"; T024 already holds the OBL-TENS-w refutation). It uses the T022 path representation, label
BEDINGT technical.
- P_ω = −∂_τ² + A_ω(τ), A ⪰ 0, acting on L²(ℝ; ℝ³). Covariance = P_ω⁻¹, G = Green function.
- s(τ) = ‖G(τ,τ)‖ and q(h) = ⟨h, P_ωh⟩.

## 1. Pointwise bound and regularity — BEWIESEN

- **(a) Pointwise bound.** |h(τ)|² ≤ s(τ)q(h), by Cauchy–Schwarz in the P-inner product.
- **(b) Regularity.** √s(t) ≤ √s(k) + √|t−k|, since |h(t)| ≤ |h(k)| + |t−k|^{1/2}‖h′‖.
  So sup_{[k,k+1]} s ≤ (√s(k) + 1)².

## 2. Coercivity from bounded point variance — BEWIESEN

- Assume s(c) ≤ S for all centres c that can meet supp h.
- IMS localisation with triangles χ_c of half-width R: the cross term vanishes, since ∫χ_c² dc is
  constant in τ. This gives exactly ∫q(χ_ch)dc = (2R/3)q(h) + (2/R)‖h‖².
- Combined with (a): ‖h‖² ≤ S[(2R/3)q + (2/R)‖h‖²].
- R = 4S gives q(h) ≥ (3/(16S²))‖h‖². ✓
- Local version: if s ≤ S on [−L, L], this holds for h supported in [−L+4S, L−4S].

## 3. Dirichlet truncation — inequality BEWIESEN, exponential bound BEDINGT

- Σ^{(L)} := G^{Dir}_{[−L,L]}(0,0). Dirichlet restriction only adds constraints, so 0 ⪯ Σ − Σ^{(L)}.
- Agmon/Combes–Thomas for the matrix-valued 1D operator: w = (G − G^{Dir})(·,0)e is P-harmonic in
  (−L, L), with boundary values |w(±L)| ≤ S (from (a) and 1(b)). Local coercivity γ = 3/(16S²) then gives
  ‖Σ − Σ^{(L)}‖ ≤ C·poly(S, L)·e^{−c L/S} on {sup_{|τ|≤L} s ≤ S}.
- Constants are not tracked. This is standard, but not written out here; label BEDINGT on this standard
  estimate.

## 4. Stretched-exponential decorrelation in time — BEWIESEN, given 3

- By 1(b), stationarity of the ground-state process and T022 2.2:
  P(sup_{|τ|≤L} s > S) ≤ (2L+1)·C·e^{−c S³}.
- On the bad event, ‖Σ − Σ^{(L)}‖ ≤ s(0). By Hölder with E s⁴ < ∞:
  E‖Σ − Σ^{(L)}‖² ≤ C·poly·e^{−2cL/S} + C(L e^{−cS³})^{1/2}.
- With S = L^{1/4}: (E‖Σ − Σ^{(L)}‖²)^{1/2} ≤ C e^{−c L^{3/4}}. Owner's statement confirmed.

## 5. Scale susceptibility — reduction BEWIESEN, final step OFFEN

- For an independent set I, conditioning on ω_{∉I} gives:
  Var(Σ_{i∈I}|X_i|²) = Σ_{i∈I} 2E tr Σ_i² + Var(Σ_{i∈I} tr Σ_i).
- The first term is ≤ 6|I| sup E s² = O(n).
- With tr Σ_i = tr Σ_i^{(L)} + ε_i and ‖ε_i‖₂ ≤ 3C e^{−cL^{3/4}}:
  Var(Σ tr Σ_i) ≤ 2Var(Σ tr Σ_i^{(L)}) + 2n²·9C² e^{−2cL^{3/4}}.
- L = C′(log n)^{4/3} makes the second term O(1).
- **Remaining step (OBL-SCALE-loc):** Var(Σ_i f_i^{(L)}) = O(n) for the time-localised, space-local
  observables f_i^{(L)} = tr Σ_i^{(L)}. These depend on the neighbour paths on [−L, L].
  - This needs spatial correlation decay of the path measure that is uniform for window lengths
    L ~ (log n)^{4/3}.
  - Correlation decay summable with a window-independent constant gives O(n).
  - A polylog loss would give only O(n·polylog).

## 6. Status of OBL-SCALE — BEWIESEN (independent of OBL-TENS-w)

- Gap Δ_n ≥ δ ⇒ Var(Σ|X_i|²) ≤ 𝓔/δ = 2E Σ|X_i|²/δ = O(n).
- So OBL-SCALE is **necessary** for the uniform gap.
- Var(Σ|X_i|²)/n → ∞ along some n would be a counter-witness (H₋) for the gap.

## 7. Status

| item | status |
|---|---|
| pointwise bound, √s regularity | BEWIESEN |
| coercivity q ≥ 3/(16S²) when s ≤ S | BEWIESEN |
| 0 ⪯ Σ − Σ^{(L)} | BEWIESEN |
| exponential truncation bound | BEDINGT (standard Agmon, constants not tracked) |
| stretched-exponential decorrelation in time | BEWIESEN, given row above + T022 path representation |
| OBL-SCALE ⇒ reduces to OBL-SCALE-loc | BEWIESEN |
| OBL-SCALE necessary for the gap | BEWIESEN |
| OBL-SCALE-loc (spatial correlation decay in time windows) | OFFEN |
