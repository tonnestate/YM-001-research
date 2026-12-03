# YM-T024 — OBL-TENS-w refuted; conditional OU / data-augmentation operator; contraction target

Date: 2026-12-03. Labels as before. This is an independent check of the owner's derivation (proposed as
"T023"; T023 = OBL-SCORE already exists). It rests on the T022 path representation, label BEDINGT
technical.

## 1. Counterexample to OBL-TENS-w — BEWIESEN (fixed n)

- F_R is smooth and even, a function of X_i only, with F_R = 0 for |X_i| < R and F_R = 1 for
  |X_i| > R+1, and 0 ≤ F_R ≤ 1.
- **Only site i contributes.** For j ≠ i, X_i(0) ∈ ω_{≠j}, so Var_{j,ω}F_R = 0.
- **Upper bound for the right-hand side.**
  - Gaussian tail: P(|X|>R | ω) ≤ 2^{3/2}e^{−R²/(4s)}, from E e^{|X|²/(4s)} ≤ 2^{3/2} and Markov.
  - Split at an arbitrary S:
    - s > S: contribution ≤ E F_R²/S;
    - s ≤ S: e^{−R²/(4s)}/s is increasing for s < R²/4, so the contribution is
      ≤ 2^{3/2}S^{−1}e^{−R²/(4S)}.
- **Lower bound for the left-hand side.**
  - Var F_R ≥ (1 − P(|X_i|>R))·E F_R², by Cauchy–Schwarz: (EF)² ≤ EF²·P(F>0).
  - E F_R² ≥ P(|X_i|>R+1) ≥ P(s ≥ S′)·c_{S′}e^{−(R+1)²/(2S′)}.
  - Choose S′ > 2S. Then P(s ≥ S′) > 0, by T022 §3 (ess sup s = ∞).
  - The Gaussian term is therefore o(E F_R²).
- **Conclusion.** limsup_R RHS/Var ≤ 1/S for every S, so the ratio tends to 0 and no finite K exists. ∎

Mechanism: the tail |X_i| > R is carried by s ~ R^{1/2}. This matches E e^{c|X|^{3/2}} together with
E e^{s³/4}: optimising s³ + R²/s gives s ~ R^{1/2}. The weight 1/s → 0 kills exactly this mass.
Unaffected:
- the real gap (𝓔(F_R)/Var F_R does not tend to 0 by this argument);
- the unweighted OBL-TENS, Var F ≤ K Σ E Var_{i,ω}F. That version does not, however, combine with
  T022 §1 into 𝓔.

## 2. Conditional OU operator and data augmentation — BEWIESEN

- **Fixed Σ.** L_Σ = ½Δ − ½(Σ⁻¹x)·∇ is reversible with respect to N(0, Σ), with ⟨f, −L_Σf⟩ = ½E|∇f|².
  Its semigroup is X′ = e^{−tΣ⁻¹/2}X + [Σ(I − e^{−tΣ⁻¹})]^{1/2}Z, which preserves the stationary
  covariance (check: e^{−tA/2}Σe^{−tA/2} + Σ − Σe^{−tA} = Σ).
- **Bound without any upper bound on Σ.** ⟨F, (I − e^{tL})F⟩ ≤ t⟨F, −LF⟩ = (t/2)E|∇F|², since
  1 − e^{−tλ} ≤ tλ.
- **Data-augmentation kernel M_A(t)** (A an independent colour class):
  - x ↦ ω_{∉A} drawn from the posterior given x;
  - x_A′ ~ OU_t under N(0, Σ_ω) for every site of A (conditionally independent), with x_{∉A} kept.
  - It is reversible with respect to μ (two-stage augmentation on the joint law of ω_{∉A} and X_A(0)).
  - ⟨F, (I − M_A)F⟩ = E_ω⟨F, (I − P_ω^{OU})F⟩ ≤ (t/2)E|∇_AF|².
  - Exact at finite T; T → ∞ as in T022.
- **Two colour classes.** M = ½(M_A + M_B) gives ⟨F, (I − M)F⟩ ≤ (t/2)𝓔(F).
  - Hence OBL-MIX: sup_n λ_max(M(t)|_{L²_0, even}) ≤ 1 − η ⇒ Δ^{(0)} ≥ 2η/t.
  - Owner's statement confirmed.

## 3. What OBL-MIX must avoid, and what it is — BEWIESEN / OFFEN

- **(a) Not via the local gap.** On the conditional even sector, −L_Σ ≥ 1/s (chaos 2 has eigenvalue 1/s).
  The estimate ⟨F, (I − P_t)F⟩_ω ≥ (1 − e^{−t/s})Var_{i,ω}F gives only weight ~ t/s for large s. That
  repeats the §1 obstruction (BEWIESEN as a statement about this proof route).
- **(b) The tail regime contracts through drift.** For |X| ~ R and s ~ R^{1/2}, the OU drift
  Σ⁻¹X/2 ~ R^{1/2}/2 is large. Within time t, F_R is transported out of the tail, so
  ⟨F_R, (I − M)F_R⟩ ~ Var F_R. The §1 counterexample therefore does **not** refute OBL-MIX (heuristic,
  NUMERISCH-free; label OFFEN). A rigorous treatment needs Lyapunov/drift arguments (Harris type), not a
  Poincaré inequality.
- **(c) The limit t → ∞ is a block angle.** M_A(∞) is the two-stage data-augmentation operator with
  ⟨F, M_A(∞)F⟩ = ‖E[F | ω_{∉A}]‖². By ZITAT Liu–Wong–Kong (1994), its gap is governed by the maximal
  correlation between X(0) and the B-paths. A uniform η at t = ∞ is therefore OBL-ANG in path form. A
  finite t interpolates between this and the local OU rate.

## 4. Literature named by the owner — EXTERN BEHAUPTET (not read here)

- Kozitsky–Pasurek (Euclidean Gibbs measures of quantum anharmonic crystals).
- Menz (Otto–Reznikoff revisited).
- Schlichting (Poincaré/LSI for mixtures).
- Chen–Eldan (localization schemes).
- Caputo–Parisi (block factorization).
- Caputo–Chen–Parisi (2026).
- "Spectral gap bounds for reversible hybrid Gibbs chains" (2025).
- H. Shen, *Anisotropic lattice Yang–Mills: mass gap at semi-strong couplings* (2026-11-28).

None of them supplies OBL-MIX for this Hamiltonian (owner's assessment, not checked).

## 5. Status

| item | status |
|---|---|
| OBL-TENS-w | WIDERLEGT (fixed n, T022 path representation) |
| conditional OU / data-augmentation operator, ⟨F, (I − M)F⟩ ≤ (t/2)𝓔 | BEWIESEN |
| OBL-MIX ⇒ Δ^{(0)} ≥ 2η/t ⇒ chain gap | BEWIESEN |
| OBL-MIX (uniform η) | OFFEN; t = ∞ version = path-form OBL-ANG |
