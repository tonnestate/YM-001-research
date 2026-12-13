# YM-T114 — Reflection-positive loop certificates: equivalence, SDP duality, locality/growth obstruction, continuum per-family criterion

Date: 2026-12-04.

Task (owner):
- exact Wilson-loop elimination;
- G_{2k+1} ⪯ qG_{2k};
- the certificate q ΘF F − ΘF 𝒯_τ F = Σ_j ΘA_j A_j + Σ_e (D_eB_e − βB_eD_eS), with 0 < q < 1 uniform along the trajectory.

Pair-angle certificates are discontinued (T113). T079–T113 are kept unchanged.

Lean: `formal/YM001/LoopGramCertificate.lean`. Theorems: spectral_suff, ratio_detect, light_dominates, staircase_growth. All 4 compile
with standard axioms only.

External sources (ZITAT, abstract level only; read via abstract pages, full texts not read):
- arXiv:2601.04316, Liu–Yang: direct and indirect loop equations. Indirect equations come from eliminating intermediate loops of higher
  length, via vertex filtering. The paper gives counts for SU(2) in 2D–4D.
- arXiv:2502.14421, Guo–Li–Yang–Zhu: SU(3) positivity bootstrap. It uses Hermitian and reflection positivity with Schwinger–Dyson
  equations, and proves rigorous bounds on plaquette expectation values at **fixed β and finite truncation**.

Neither paper claims transfer-operator or gap certificates.

## 1. What the certificate proves (BEWIESEN)

Setup:
- The SD terms satisfy E_μ[D_eB_e − βB_eD_eS] = 0, by integration by parts with the Haar-preserving D_e.
- RP gives E[ΘA·A] ≥ 0.

Hence the identity implies ⟨F, 𝒯_τF⟩ ≤ q‖F‖².

**(a) For a single F the certificate is empty.** The number q‖F‖² − ⟨F, 𝒯F⟩ ≥ 0 is already ‖A‖² for a constant A = c. Content arises only
when the identity holds **linearly in the coefficients** of F = Σ_a c_aW_a, i.e. as a matrix identity qG₀ − G₁ = Σ(Gram of A_j) +
SD-null.

**(b) Dense family.** G_{2k+1} ⪯ qG_{2k} on a dense V ⊂ Ω⊥, for any single k ≥ 0, is equivalent to 𝒯_τ ≤ q on Ω⊥, i.e. to
Δ ≥ −log q/τ.
- 𝒯^k is injective, positive and has dense range, so 𝒯^kV is dense.
- The converse direction is Lean `spectral_suff`.

So completeness on a dense physical algebra is the mass gap itself, an equivalent reformulation.

**(c) Fixed finite V, all k.** This holds iff the spectral measure of every ψ ∈ span V lives in {𝒯 ≤ q}. Equivalently, E_{<m★}V = 0
with m★ = −log q/τ.
- A light component of weight a > 0 drives G_{2k+1}/G_{2k} above q as k → ∞ (Lean `ratio_detect`, `light_dominates`).
- So finite families certify only the **absence of light overlap**. Directions ⊥ V, including eliminated ones, remain uncontrolled. This
  is the T110 Lehmann situation.

## 2. SDP duality (BEWIESEN, standard)

At truncation ℓ:
- the unknowns are the loop expectations;
- the constraints are the SD equations (direct and indirect) and RP/Hermitian positivity;
- the certificate is a dual SOS solution.

Under Slater's condition, an exact certificate exists iff **every** feasible point satisfies qG₀ − G₁ ⪰ 0.

Loop elimination (indirect equations, PNP contraction) does not change the feasible set of the expectations being kept. It shrinks the
SDP, not the content. Therefore the certificate certifies the bound for all RP solutions of the truncated equations, including the true
measure, which is only one of them.

## 3. Locality/growth obstruction to a-uniform certificates (BEWIESEN)

- 𝒯_τ at fixed physical τ is n = τ/a lattice steps. G₁ contains ⟨Θ W_a · shift_n W_b⟩, so the truncation must contain observables of
  time extent ≥ n.
- Every A_j, B_e and every SD equation used is supported in the truncated region. Hence ℓ(a) ≥ τ/a → ∞.
- Already the staircase loops of half-length n number C(2n, n) ≥ 4ⁿ/(2n+1) (Lean `staircase_growth`). The SDP dimension along the
  trajectory therefore grows at least like e^{(log 4)τ/a}.
- **No a-independent finite certificate exists.** "Uniform q" can only be a sequence of SDPs of exponentially growing size.
- At fixed lattice transfer time n₀, a finite Δ_phys gives q(a) ≥ e^{−n₀aΔ} → 1 (BEDINGT on finite Δ).

## 4. Continuum spectral limit per family (BEWIESEN, conditional on Gram convergence)

Assumptions:
- 𝒜 is a dense physical observable algebra;
- for each finite V ⊂ 𝒜, the Gram matrices G_j(a) converge to continuum values G_j (OS limit — BEDINGT, not proved);
- λ_max(G₁(a) − qG₀(a)) ≤ δ_V(a), with δ_V(a) → 0 **non-uniformly in V**.

Conclusion: the continuum transfer operator satisfies 𝒯_τ ≤ q on Ω⊥ (via §1b), i.e. Δ_cont ≥ −log q/τ.

Regulator states whose overlap with each fixed V vanishes as a → 0 are therefore harmless; no uniform lattice gap is needed. This is the
precise form of "examine the continuum spectral limit directly". Its inputs are:
- the existence of the OS limit for 𝒜 (OFFEN);
- per-V bounds with vanishing error. By §3 these need SDPs of size e^{Ω(1/a)}, and their feasible-set width must also tend to 0 (OFFEN;
  the cited bootstrap results give fixed-β intervals of non-vanishing width).

## 5. Status

| part | status |
|---|---|
| per-F certificate is empty; content = matrix identity | BEWIESEN |
| dense V, any single k ⇔ Δ ≥ −log q/τ | BEWIESEN (equivalence) |
| finite V, all k ⇔ no light overlap (E_{<m★}V = 0) | BEWIESEN |
| certificate ⇔ bound for all feasible RP solutions; elimination preserves the feasible set | BEWIESEN |
| truncation ℓ ≥ τ/a; SDP size ≥ 4^{τ/a}/(2τ/a+1); no a-independent certificate | BEWIESEN (obstruction) |
| continuum per-family criterion (regulator states harmless) | BEWIESEN / BEDINGT (OS limit) |
| feasible-set width → 0 along the trajectory; continuum OS limit; Δ_cont > 0 | OFFEN |
