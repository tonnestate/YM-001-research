# YM-T022 — Even sector: Gaussian Poincaré with random covariance, covariance tails, weighted tensorisation

Date: 2026-12-03. Labels as before. This is an independent check of the owner's derivation. Chain: open or
periodic, g = 1. D from T018 2.3 (≤ 30.85).
Path representation: the ground-state path measure is the Gibbs measure on path space; ZITAT
Lőrinczi–Hiroshima–Betz, *Feynman–Kac-Type Theorems and Gibbs Measures on Path Space* (2011).
- Its conditional specification in X_i(·), given ω_{≠i}, is centred Gaussian with precision
  P_ω = −∂_τ² + A(τ), where A = Σ_{j∼i}(|X_j|²I − X_jX_jᵀ) (T020 §1).
- At finite T this is elementary.
- For T = ∞ (DLR) the cited theory is used. Remaining technical point: P_ω must be a.s. invertible at
  τ = 0. This fails only if A vanishes on a half-line, which has probability 0.
- Label: **BEDINGT (technical, path-measure DLR on ℝ)**.

## 1. Even Gaussian Poincaré — BEWIESEN

For γ = N(0, Σ), s = λ_max(Σ) and F even:
Var_γF ≤ (s/2) E_γ|∇F|².
Proof:
- Whiten: x = Σ^{1/2}y. The function G(y) = F(Σ^{1/2}y) is even, so its chaos expansion has only
  components of degree k ≥ 2.
- E|∇_yG|² = Σk‖G_k‖² ≥ 2Var G.
- |∇_yG|² ≤ s|∇_xF|². ∎

The bound is sharp for F = (e·x)².

## 2. Covariance tails — BEWIESEN (given the path representation)

**2.1.** sup_{n,i} E exp(c|X_i|^{3/2}) < ∞ for every c < 2√2/3·2 = 1.885…
- Use f = e^{φ}, φ = (c/2)r^{3/2}, in T018 2.3: E(r − D − ½φ′²)e^{2φ} ≤ 0, with ½φ′² = (9c²/32)r < r.
- c = 1 is the owner's case: ½φ′² = (9/32)r.

**2.2.** sup_{n,i} E_ω exp(s_{i,ω}³/4) ≤ √(2π)e^{3/2} sup E e^{|X_i|^{3/2}} < ∞.
- |X_i| ≥ √s|Z| along the top eigenvector.
- On Z ∈ [s^{3/2}, s^{3/2}+1] the exponent is ≥ s³/2 − s^{3/2} − ½ ≥ s³/4 − 3/2, because this is
  equivalent to (s^{3/2}/2 − 1)² ≥ 0.
- The owner's bound is confirmed. Optimising the window gives up to exp((27/32)s³) times the constant
  from 2.1.

## 3. No uniform covariance bound — BEWIESEN

- Suppose |X_{i±1}(τ)| ≤ 1/L for |τ| ≤ L. Take h = (1 − |τ|/L)_+ e.
- Then ⟨h, P_ωh⟩ ≤ ∫ḣ² + (2/L²)∫h² = 2/L + 4/(3L) = 10/(3L).
- So s_{i,ω} ≥ sup_h h(0)²/⟨h, P_ωh⟩ ≥ 3L/10. ✓
- The event has positive probability (full support of the ground-state process), so ess sup s = ∞.
  This is consistent with 2.2: the probability of such events is ≤ C e^{−(3L/10)³/4}.

## 4. Weighted tensorisation — exact reduction BEWIESEN, the inequality OFFEN

**OBL-TENS-w:** Var_μF ≤ K Σ_i E_ω[Var_{i,ω}(F)/s_{i,ω}] for all F in the even sector, with K independent
of n.

**Reduction (BEWIESEN).**
- By 1: Σ_i E_ω[Var_{i,ω}F/s] ≤ ½Σ_i E|∇_iF|² = 𝓔(F).
- Hence OBL-TENS-w ⇒ Δ^{(0)} ≥ 1/K.
- With T020 Cor 3.2 this gives the uniform gap of the full chain.

Remarks (BEWIESEN):
- **(a) Sufficient, not necessary.** Step 1 is sharp only for quadratic F. A gap does not imply
  OBL-TENS-w.
- **(b) Path conditioning makes the inequality harder.** E Var(F|ω_{≠i}) ≤ E Var(F|X_{≠i}(0)), because
  ω_{≠i} carries more information. The inequality must hold with the *smaller* local variances.
- **(c) This is the price of conditional Gaussianity.** The configuration-space conditional law of X_i is
  not known to be Gaussian or log-concave.
- **(d) Test case: the scale observable F = Σ|X_i|².**
  - Var_{i,ω}F = 2tr Σ² ≤ 2·3s², so the RHS is ≤ 6K Σ E s_i = O(n) by 2.2.
  - OBL-TENS-w therefore requires Var(Σ|X_i|²) = O(n). This is exactly the exclusion of the global scale
    mode of the T021 mixture example, and it is necessary for OBL-TENS-w.
- **(e) Consequence of (d).** OBL-SCORE (T021) and a CLT-type bound Var(Σ|X_i|²) = O(n) are necessary
  test cases. They are cheaper first targets than the full inequality.

## 5. Status

| item | status |
|---|---|
| even Gaussian Poincaré (s/2) | BEWIESEN |
| E exp(c\|X\|^{3/2}) < ∞, c < 1.885 | BEWIESEN |
| E exp(s³/4) < ∞ | BEWIESEN, given the path DLR representation (BEDINGT technical) |
| ess sup s = ∞ | BEWIESEN |
| OBL-TENS-w ⇒ uniform chain gap | BEWIESEN |
| OBL-TENS-w | OFFEN |
| necessary test case Var(Σ\|X_i\|²) = O(n) | OFFEN |

## 6. Correction (owner, 2026-12-03; see T024)

**OBL-TENS-w is WIDERLEGT** (T024 §1).
- The implication OBL-TENS-w ⇒ gap (§4) remains formally true but vacuous.
- The gap itself is not refuted.
- Remark (d) of §4 was too optimistic. Single-site tail observables already break the weighting 1/s.
