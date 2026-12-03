# YM-T029 — Energetic control of test-state mass on large-covariance events; one-site update defect

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, NUMERISCH. No numerics used.
Source: owner derivation (2026-12-03), independently re-derived here.

Notation:
- μ = Ω²; F is a function of the time-zero configuration X in the form domain; N = ‖F‖₂².
- 𝓔(F) = ½E|∇F|² and 𝓔_i(F) = ½E|∇_iF|².
- Conditional on ω_{≠i} (all other paths), X_i(0) ~ N(0, Σ_i) (T027-P4); s_i = λ_max(Σ_i) with unit
  eigenvector e_i. Both are ω_{≠i}-measurable.
- Inputs:
  - local coercivity E|X_i|F² ≤ DN + 𝓔(F), D ≤ 30.85 (T018-T2.3);
  - even Gaussian Poincaré (T022-P1).

## 1. Mass of arbitrary test states on {s_i > S} (BEWIESEN)

Let z = e_i·X_i, so z ~ N(0, s_i) conditionally, and let h_R(z) = max(−R, min(R, z)).

**Step 1 (Gaussian integration by parts).** Conditionally, E[z g] = s_i E[∂_{e_i}g]. With
g = h_R(z)F² this gives
E[h_R′(z)F²] = E[z h_R(z) F²/s_i] − 2E[h_R(z) F ∂_{e_i}F].
The indicator 1_{s_i>S} is ω_{≠i}-measurable, so it may multiply this identity.

**Step 2 (split).** Split N_{i,S} := E[1_{s_i>S}F²] into {|z| < R} and {|z| ≥ R}.
- On {|z| ≥ R}, 1 ≤ |z|/R ≤ |X_i|/R.
- On {|z| < R} with s_i > S, Step 1 gives z h_R/s_i ≤ R|X_i|/S.
- The cross term is ≤ 2R√(N_{i,S}·2𝓔_i).

Local coercivity then gives
N_{i,S} ≤ (R/S + 1/R)(DN + 𝓔(F)) + 2R√(2N_{i,S}𝓔_i(F)).

**Step 3 (Young).** Using ab ≤ a²/2 + b²/2 with S = R²:

**Thm 1.1.** E[1_{s_i>R²}F²] ≤ (4/R)(DN + 𝓔(F)) + 8R²𝓔_i(F), uniformly in n, i and F. ∎

**Cor 1.2.** For normalized F, lim sup_{𝓔(F)→0} sup_{n,i} E[1_{s_i>R²}F²] ≤ 4D/R.
- Low-energy states cannot concentrate at a single site on the large-covariance event.
- This is control of the test state, not only of μ. It is exactly what the T024 tail counterexample
  showed to be missing from probability bounds alone.

## 2. One-site update defect (BEWIESEN)

Let F be even in X_i, and let Var_{i,ω} be the variance under N(0, Σ_i).
- On {s_i ≤ R²}, T022-P1 gives Var_{i,ω} ≤ (R²/2)E_{i,ω}|∇_iF|².
- On {s_i > R²}, Var_{i,ω} ≤ E_{i,ω}F², which Thm 1.1 controls.

**Thm 2.1.** E Var_{i,ω}(F) ≤ 9R²𝓔_i(F) + (4/R)(DN + 𝓔(F)).
With N = 1, 𝓔 ≤ 1 and R = 𝓔^{−1/3}:
sup_i E Var_{i,ω}(F) ≤ (9 + 4D + 4)𝓔(F)^{1/3}. ∎

**Consequence (necessary property of any counter-witness).** A gap-closing sequence F_n (even, normalized,
𝓔 → 0) becomes asymptotically invariant under every single conditional Gaussian update, uniformly in
the site.

## 3. Why this does not yet give a gap (OFFEN)

- **Summing over sites loses the volume.** The bad-event term costs (4/R)DN per site, so
  Σ_i E Var_{i,ω} ≤ 9R²𝓔 + (4/R)(nDN + n𝓔). This loss is inherent at this level: for F ≡ 1,
  Σ_i N_{i,S} = nP(s > S).
- **Where the loss comes from.** The full mass N is charged at every site. A volume-free version must
  charge only the fluctuation G_i = F − E_{i,ω}F.
- **What is missing.** Thm 1.1 for G_i needs a coercivity bound E_{i,ω}[|X_i|G_i²] ≲ … that is
  conditional on the paths. G_i is not a function of time-zero X alone, so T018 does not apply directly.
- **What the result is.** Even with a volume-free one-site defect, approximate tensorisation across
  sites is still required (OBL-MIX / OBL-INFL). Thm 2.1 is a necessary condition on counter-witnesses,
  not a sufficient condition for the gap.

## 4. Correction: window minorisation versus localisation error (WIDERLEGT as a general route)

- A combination of a temporal localisation error C e^{−cL^{3/4}} (T026/T027) with a local minorisation
  constant e^{−aL} (for example from the Gaussian correlation two-step bound on a strip) does not give
  a contraction.
- The reason: error/gain = e^{aL − cL^{3/4}} → ∞.
- A favourable regime would need L < (c/a)⁴ with explicit constants, which is not available.
- This corrects the "GCI two-step + bridge rate" combination proposed in the T027 discussion and the
  corresponding hint in the master mission.

## 5. Status

| item | label |
|---|---|
| E[1_{s_i>R²}F²] ≤ (4/R)(DN+𝓔) + 8R²𝓔_i (all F, uniform) | BEWIESEN |
| E Var_{i,ω}F ≤ 9R²𝓔_i + (4/R)(DN+𝓔); ≤ C𝓔^{1/3} | BEWIESEN |
| counter-witnesses are asymptotically invariant under every one-site update | BEWIESEN |
| volume-free version (fluctuation G_i), tensorisation across sites | OFFEN |
| window minorisation e^{−aL} + localisation error e^{−cL^{3/4}} ⇒ contraction | WIDERLEGT |
