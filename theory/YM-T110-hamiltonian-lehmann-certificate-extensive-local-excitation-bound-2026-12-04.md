# YM-T110 — Hamiltonian G₂ (Temple–Lehmann) certificate: exact reduction, and an extensive local-excitation bound that caps c★

Date: 2026-12-04. Labels: BEWIESEN, OFFEN.
Input: owner order. K = H − E₀ (Kogut–Susskind), G_j = V*K^jV, QKQ ⪰ c★Q, Schur condition, conclusion K ⪰ m★(I − P_Ω).
T079–T109 are not reopened.
Lean: `formal/YM001/HamiltonianLehmann.lean` (schur_scalar, rayleigh_bound). It compiles with standard axioms only.

## 1. The certificate implication (BEWIESEN)

- Assumptions: KΩ = 0, Ran V ⊂ Dom K with Ran V ⊥ Ω, G₀ > 0, c★ > m★ > 0, and QKQ ⪰ c★Q.
- Write K on Ω⊥ = Ran P ⊕ Ran Q in blocks [[A, B], [B*, D]].
- Then (D − m★)⁻¹ ⪯ (c★ − m★)⁻¹Q, and BB* = PK²P − (PKP)², because PKP_ΩKP = 0.
- In W = VG₀^{−1/2} coordinates the Schur complement condition reads Ĝ₂ − Ĝ₁² ⪯ (c★−m★)(Ĝ₁ − m★). Conjugating by G₀^{1/2}
  gives the boxed condition, and K ⪰ m★(I − P_Ω) follows. The rank-one core is Lean `schur_scalar`.
- **The hypotheses are equivalent to the gap up to rank r = dim V.**
  - (⇒) By min–max, QKQ ⪰ c★Q forces λ_{r+1}(K|Ω⊥) ≥ c★.
  - (⇐) If there is a gap, take V = 0.
  - So the substance is entirely QKQ ⪰ c★Q. T109 §1–§2 rule out obtaining it from local bounds through gauge-invariant
    localization.

## 2. Extensive local-excitation bound (BEWIESEN; new estimate, no clustering)

**Thm 2.1.**
- Let F be a smooth gauge-invariant function of the links of a region R. Let R₁, …, R_M be translates of R, pairwise
  separated so that no plaquette meets two of them. Put

      e(F) = E_{Ω²}|∇F|²,   v(F) = E[Var(F(U_R(0)) | paths of all links outside R)],

  where the second is taken in the Feynman–Kac path measure of H. Then, uniformly in L and for every k ≤ M:

      λ_k(K|Ω⊥ ∩ ℋ_inv) ≤ κ·e(F)/v(F),   κ = g²/(2a).

**Proof.**
- (a) H is a Laplacian plus a potential on L²(SU(2)^E). The semigroup is positivity improving. So Ω is unique, positive and
  gauge invariant, and Ω² is the time-0 marginal of the stationary Feynman–Kac path measure: independent SU(2) Brownian
  motions per link, weighted by e^{−∫V}.
- (b) V is a sum over plaquettes. So link-path sets that share no plaquette are conditionally independent given all other
  paths (spatial Markov property).
- (c) Take G_c = Σ_jc_j(F_j − EF_j). By (b) and translation invariance, Var_{Ω²}(G_c) ≥ Σ_jc_j²v. This is the exact control
  of leakage between translates, and it needs no decay of correlations.
- (d) ∇_eF_j vanishes outside R_j, so E_{Ω²}|∇G_c|² = Σ_jc_j²e.
- (e) The ground-state representation (T013 §2/§26) gives ⟨G_cΩ, KG_cΩ⟩ = κE_{Ω²}|∇G_c|². Min–max on the M-dimensional
  span {G_cΩ} ⊂ Ω⊥ ∩ ℋ_inv, with Lean `rayleigh_bound`, finishes the proof. ∎

**Consequences.**
- (i) For every fixed rank r and L large enough that M > r: c★ ≤ λ_{r+1} ≤ ℰ_loc := inf_{F,R} κe(F)/v(F). The certificate's
  constants are capped by a **local** conditional Rayleigh quotient, uniformly in volume.
- (ii) There are at least M ∝ L³ states below ℰ_loc. A finite-rank V can only certify if c★ < ℰ_loc. Then
  m★ < c★ < ℰ_loc, so the mass gap could be certified at most up to the local scale ℰ_loc.
- (iii) A matching lower bound λ_{r+1} ≥ c·ℰ_loc would be approximate tensorization of the Ω²-variance across regions. That
  is the open OBL-MIX (T028/T029) and the open estimate here.
- (iv) Maxwell control: smooth F at scale R ≤ L/2 give ℰ_loc ≲ 1/R → 0, so the certificate fails, as it must.

## 3. Status

| item | status |
|---|---|
| Hamiltonian G₂ implication (Schur), domain Ran V ⊂ Dom K | BEWIESEN |
| QKQ ⪰ c★Q with rank r ⇔ λ_{r+1}(K\|Ω⊥) ≥ c★ | BEWIESEN (gap up to r states) |
| λ_k ≤ κe(F)/v(F) for k ≤ M ∝ L³; c★ ≤ ℰ_loc; leakage exact via conditional independence | BEWIESEN |
| lower bound λ_{r+1} ≥ c★ > 0 uniform (tensorization of Ω²-variance) | OFFEN |
| K ⪰ m★(I − P_Ω), OBL-BRIDGE | OFFEN |
