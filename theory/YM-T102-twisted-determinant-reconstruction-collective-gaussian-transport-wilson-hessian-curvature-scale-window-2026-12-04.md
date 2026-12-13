# YM-T102 — Twisted determinant reconstruction, collective Gaussian transport, exact Wilson Hessian with curvature term, scale-window obstruction, routes

Date: 2026-12-04. Input: owner standing directive "Autonomous Extended Mathematical Research Directive", items §2–§7. T079–T101 kept.
T101 has received the owner's correction (erratum entered there).
Lean: `formal/YM001/TwistDeterminant.lean` (cheb_prod, anti_per_ratio, log_ratio_tail, walk_compare, second_order, pair_sum_le).
It compiles with standard axioms only.

## 1. Correction of T101 (owner correct)

- inf W = F_v + KL(fixed marginals) characterises the transport **method**. A small KL is sufficient for a small Jensen bound; it is not
  implied by small F_v.
- So failure of the transport criterion does not refute C1.
- T101 Prop 3.3 and §6 are amended by an erratum. The Gaussian inverse-flow obstruction (T101 §4) stands.

## 2. Exact twisted determinant reconstruction (owner §3–4 verified; constants made explicit)

**Thm 2.1 (Lean `cheb_prod`).** For every L ≥ 1 and all real γ, θ:

    Π_{k=0}^{L−1} (2cosh γ − 2cos(θ + 2πk/L)) = 2cosh(Lγ) − 2cos(Lθ).

- Proof:
  - Each factor equals e^{−γ}|e^γ − e^{i(θ+2πk/L)}|².
  - Π_k(X − ζ^k α) = X^L − α^L, with ζ a primitive L-th root of unity (Mathlib `X_pow_sub_C_eq_prod`).
  - Take the norm square.
- With cosh γ_a = 1 + a²ω_a²/2, this gives the owner's direction-1 elimination for α = 0 (periodic) and α = ½ (θ = π/L₁).
- Lean `anti_per_ratio`:

      det K_anti(k⊥)/det K_per(k⊥) = (cosh x + 1)/(cosh x − 1) = coth²(x/2),   x = L₁γ_a(k⊥).

**Prop 2.2 (cutoff-independent majorant, BEWIESEN).** Assume am ≤ 2 and use centred momenta |k_μ| ≤ L_μ/2.
- Jordan's inequality gives sin(π|k|/L) ≥ 2|k|/L. Hence ω_a² ≥ ω_*² := m² + 16Σ_{μ≠1}k_μ²/R_μ².
- Since aω_a/2 ≤ 2, arsinh y ≥ y/√5. So x = L₁γ_a ≥ R₁ω_*/√5 =: x_*(k).
- log((cosh x + 1)/(cosh x − 1)) is decreasing in x. By Lean `log_ratio_tail` it is ≤ 8e^{−x} once x ≥ log 4.
- Majorant M(k) = min{log((cosh x_* + 1)/(cosh x_* − 1)), 8e^{−x_*}}. It is independent of a and summable over ℤ³, with
  Σ_{|k|_∞≥K} M ≤ C_R(1+K)²e^{−4R₁K/(√5R_max)}, since x_* ≥ 4R₁|k|_∞/(√5R_max).
- Dominated convergence gives the owner's continuum limit D₁(m,R) (owner §4) and the exponential high-momentum tail.

**Prop 2.3 (IR term retained).**
- The k⊥ = 0 term is 2 log coth(mR₁/2) = −2log(mR₁/2) + o(1).
- m is a regulator. The divergence as m → 0 is the untwisted zero-mode (moduli) count, not a mass.

## 3. Application to the adjoint twist eater (exact lattice Gaussian, BEWIESEN)

**Thm 3.1 (exact second-order structure, Lean core `second_order`, `pair_sum_le`).**
- Perturb V_e → e^{εX_e}V_e with pure X. For a plaquette P = V₁V₂V₃⁻¹V₄⁻¹, write P(ε) = Π_i e^{εZ_i}·P, where
  Z_i = Ad(path)(±X_i).
- The ε²-coefficient of Π e^{εZ_i} is ½S² + ½Σ_{i<j}[Z_i,Z_j], with S = ΣZ_i (Lean `second_order`).
- With S² = −|S|², [Z_i,Z_j] = 2Z_i×Z_j and Re(wP) = −w·Im P for pure w:

      d²/dε² A_p = Re(V_p)·|S_p(X)|²  +  2 (Σ_{i<j} Z_i×Z_j)·Im(V_p).

  - The first term is the covariant "−D²" part, weighted by Re V_p. The second is the lattice "−2 ad F" part.
  - Exact for every background V; no small-field assumption.
- Curvature bound (Lean `pair_sum_le`): |2(Σ_{i<j}Z_i×Z_j)·Im V_p| ≤ 3‖Im V_p‖ Σ_{e∈p}|X_e|².

**Cor 3.2 (twist eater).**
- At the twist eater, all τ_pV_p = 1, so the curvature term vanishes. Ad A and Ad B are diagonal (±1), so the adjoint Hessian
  splits into three scalar Z₂-twisted 1-form operators ½‖d_{z_c}x_c‖², with the owner's shifts α^{(c)}.
- The lattice Hodge Laplacian on 1-forms with a flat character twist is diagonal in momentum space: Δ₁^{z} ≅ (Δ₀^{z})^{⊕4}.
- Twisted line bundles have H⁰ = H¹ = 0 on the torus. Gauge-orbit integration then gives exactly

      Z_G^{(c)} ∝ det(d*d|coexact)^{−1/2} det(Δ₀^{z})^{1/2} = det(Δ₀^{z_c})^{−1}         (Feynman-gauge power, exact at Gaussian level).

- Mode count: twisted, 3 colours × 3N = 9N coexact modes; untwisted, 9N − 9 modes plus 12 moduli and 3 stabiliser directions. This
  reproduces T097's exponents (β^{−(3M−3)/2} vs β^{−(3M−6)/2}·log β, M = non-tree links). It is a consistency check of T097 against
  the Hodge count.
- The one-loop twist ratio is therefore

      log(Z_τ/Z₀)|_{1-loop, non-moduli} = −Σ_c log(det Δ₀^{z_c}/det′Δ₀),

  UV-finite by Prop 2.2. (In lattice units the a² factors cancel between operators of equal size. The removed zero mode contributes
  the log a that combines with the moduli measure; see §7.)

## 4. Collective Gaussian transport (owner §5 verified)

- T_G = K_τ^{−1/2}K₀^{1/2} satisfies S_τ∘T_G = S₀ and J = (det K₀/det K_τ)^{1/2}. Hence W = ½log(det K_τ/det K₀) = F_G and KL = 0.
- Every T_G·O with Oᵀ K₀ O = K₀ is equally optimal, so the transport is unique only up to the K₀-orthogonal group.
- **Consequence for the seam problem.** The extensive UV seam cost (T100/T101) is an artefact of local deterministic insertions. In
  the quadratic theory the collective transport has cost exactly F_G, which is UV-finite (Prop 2.2).
- **Scope.** T_G is non-local. On the compact nonlinear space it can only be used where a positive Hessian is available, i.e. on
  small-field regions. See §5 for where that holds.

## 5. Walk-expansion comparison (owner §6 verified; exact scope determined)

**Thm 5.1 (BEWIESEN; Lean core `walk_compare`).**
- For a rank-r unitary/orthogonal U, c = 8 + a²m² > ‖A_U‖:

      log det K_U = rN log c − Σ_n Tr(A_Uⁿ)/(n cⁿ),

  absolutely convergent. Tr(A_Uⁿ) is the sum over closed walks of Tr U_γ (walks and their reverses give the real part).
- For a flat Z₂ cocycle z, only walks with z(γ) = −1 differ. Since z ∈ {±1}, Tr(A_{zU}ⁿ) − Tr(A_Uⁿ) = −Σ_γ(1 − z(γ))Tr U_γ. Hence

      |log det K_{zU} − log det K_U| ≤ r(log det K_z − log det K_I).

**Thm 5.2 (scope, BEWIESEN).**
- The cancellation needs a twist D_e that **commutes with every transport matrix** of the background (central/scalar cocycle).
- **Adjoint SU(2).** The twist-eater cocycle consists of Ad A = diag(1,−1,−1) and Ad B = diag(−1,1,−1). Their commutant in SO(3) is
  the Klein group {diag(±1)}.
  - A background commuting with the cocycle is therefore itself ±1-diagonal, i.e. flat.
  - So for the adjoint fluctuation problem, Thm 5.1 applies **only at the flat twist eater**. It does not apply to interacting
    backgrounds.
- **Fundamental representation.** A flat central Z₂ cocycle is the centre transformation (Polyakov/electric-flux sector). Thm 5.1
  bounds fundamental-matter determinants uniformly in the background.
- For pure Yang–Mills the magnetic twist is **not** a flat link cocycle at all. It changes action weights, not the operator family.

## 6. Curvature term: positivity criterion and bare-scale obstruction

**Prop 6.1 (BEWIESEN, from Thm 3.1).**
- Suppose Re V_p ≥ 1 − η and ‖Im V_p‖ ≤ η for all p. Then

      H_V ≥ (1 − η)Q_V − 18η|X|²,

  where Q_V = Σ_p|S_p|² is the covariant δd form (each link lies in 6 plaquettes).
- On the gauge-orthogonal coexact space with lowest eigenvalue λ₁(Q_V), the condition 18η < (1−η)λ₁ gives H_V > 0. Then the
  owner's reconstruction

      log det H = log det K + log det(I + K^{−1/2}RK^{−1/2})

  holds with ‖K^{−1/2}RK^{−1/2}‖ ≤ 18η/((1−η)λ₁) < 1. For the flat torus, λ₁ ≍ 4π²/L².

**Prop 6.2 (bare-scale obstruction, BEWIESEN).**
- Under μ₀ (and ν_τ),

      P(max_p ‖Im V_p‖² < 3/(12β+8)) ≤ exp(−6N/(19(6β+4))).

- Proof:
  - Choose a greedy independent link set S with |S| ≥ 4N/19 (Lean `greedy_indep`). For each e ∈ S pick a plaquette p_e ∋ e.
  - Given the rest, the ‖Im V_{p_e}‖² are independent. Each has mean ≥ μ = 3/(6β+4) (T101 Lemma 8.1), hence
    P(≥ μ/2) ≥ μ/2.
- Hence the bare criterion of Prop 6.1 fails with probability → 1 as soon as L² ≳ √β·const, i.e. L ≳ β^{1/4}.
- Determinant reconstruction with the bare curvature term is impossible beyond lattice size β^{1/4}. Positivity has to be used scale by
  scale, on block fields (Bałaban CMP 122 (1.9), EXTERN, BEDINGT on (H_traj); T088 §2).
- This statement concerns the sufficient criterion. It does not show that H_V is indefinite.

## 7. Exact sector UV cancellation and the scale window

**Thm 7.1 (thermodynamic integration with translation invariance, BEWIESEN).**
- F_v(0) = 0 and ∂_βF_v = E_τ[A_τ] − E₀[A₀].
- Moving τ by a coboundary is an exact symmetry (T101 §5). Hence E_τ[v^τ_p] depends only on the orientation (μν) of p, and

      F_v(β) = Σ_{μ<ν} N_{μν} ∫₀^β Δ_{μν}(β′) dβ′,   Δ_{μν} = ⟨v^τ⟩_{τ,μν} − ⟨v⟩_{0,μν}.

- Every local energy density agrees between the sectors up to O(∂_βF_v/N): the UV contributions cancel **exactly, plaquette by
  plaquette**.
- This is an equivalent form of F_v, not a bound. It locates C1 in the size of the per-plaquette sector difference Δ.

**Prop 7.2 (scale window, heuristic/BEDINGT).**
- Determinant expansions (§2–§5) are expansions around flat backgrounds, valid when the running coupling at the box scale is small:
  R ≪ Λ_YM⁻¹.
- There the twisted sector is **suppressed**: F_v ≈ (3/2)log β_R + log log β_R (T097, with the log(R/a) from §3 recombining β into
  β_R). This is deconfinement in small boxes, the opposite of C1.
- C1 requires R ≫ Λ_YM⁻¹, where no Gaussian small parameter exists.
- Hence no refinement of the Gaussian determinant reconstruction alone can yield C1. The missing link is the crossover window, i.e. the
  T088 UV/IR separation. This matches the owner's statement that the curvature term carries the substance.

## 8. Routes (proposals for the bound and for the transport cost)

**R1 — multiscale collective transport (cost bound, the most direct continuation).**
- Construction:
  - At each block scale k ≤ k_UV, on small-field regions, use T_G^{(k)} built from the block Hessians. Positivity: CMP 122 (1.9),
    BEDINGT (H_traj).
  - On large-field regions, use the identity transport. Large fields cost Peierls weights, controlled per scale by e^{−p(g_k)}.
- Cost:
  - W = Σ_k ½log(det H_τ^{(k)}/det H₀^{(k)}) + (large-field terms) + (inter-scale coupling terms).
  - By Thm 5.1 and its locality, each scale contributes only walks that are non-contractible on the block lattice. These are
    exponentially small in L/2^k as long as the block walk expansion converges, which needs a block mass.
- The last scales (L/2^k = O(1)) give an O(1) cost. This is UV-uniform, but it is not small.
- **Precise dependency:** an IR block mass at scale ℓ_UV. That is the T088 (IR) obligation. R1 converts C1 into (H_traj) + (IR).

**R2 — thermodynamic integration plus strong-coupling endpoint (bound).**
- Use Thm 7.1 along an RG trajectory. Blocking with a centre-equivariant, gauge-covariant normalised kernel preserves Z_τ/Z₀ exactly
  and carries the twist to the block lattice.
- At the effective scale where the blocked action is in the cluster-expansion regime, Z_τ/Z₀ = 1 − O(e^{−σL₁L₂}) (strong-coupling
  area law; standard, EXTERN).
- **Precise gap:** "approximate RG with sandwich bounds" needs upper and lower effective actions that keep the twist ratio
  monotone. This is the step at which Ito–Seiler criticised Tomboulis (T096 sources). Next: formulate the exact centre-equivariant
  blocking identity in Lean, and determine which monotonicity survives without the interpolation step that was criticised.

**R3 — sector-difference energy bound (bound).**
- Bound Δ_{μν}(β′) by a correlation between the τ-sheet location and the plaquette. Because τ can be moved by coboundaries, Δ is a
  global quantity, and a clustering bound ⟨v_p; twist⟩ ≤ e^{−m·dist} would give Δ = O(e^{−mL}).
- This is circular with the gap. It is useful only as a consistency target for R1/R2.

**Transport cost proposal (answering the open "smooth seam cost").**
- Replace every local seam insertion by T_G of the block Gaussian on small-field regions.
- Its cost is exactly the block determinant ratio, UV-finite by Prop 2.2. Only the large-field and IR terms of R1 remain.

## 9. Centre-neutral sector

- No progress in this unit.
- Proposal: apply Thm 3.1/Prop 6.1 to the **neutral** fluctuation spectrum. The untwisted block Hessian's lowest coexact eigenvalue at
  scale ℓ_UV is the IR datum that R1 needs, and it is twist-blind. So R1's dependency (IR) and the neutral gap are the **same**
  quadratic-form question at scale ℓ_UV. This merges the two open obligations into one: T088 (IR).
- Maxwell control:
  - For U(1), the lowest coexact eigenvalue is 4π²/R² → 0 (gapless), and Thm 3.1 has no curvature term.
  - So any proof of (IR) must use the nonabelian curvature term and the large-field structure.

## 10. Status

| part | status |
|---|---|
| T101 equivalence claim | corrected (sufficient, not equivalent) |
| Chebyshev product, anti/per = coth², log-ratio tail ≤ 8e^{−x} | BEWIESEN (Lean) |
| cutoff-independent majorant, continuum limit D₁(m,R), exponential tail | BEWIESEN |
| exact Wilson second variation = Re V_p\|S\|² + 2(ΣZ×Z)·Im V_p; curvature bound | BEWIESEN (Lean algebra core) |
| adjoint TE Gaussian = ⊕ scalar Z₂ twists; det(Δ₀^{z})⁻¹ per colour; mode count matches T097 | BEWIESEN (Gaussian level) |
| collective Gaussian transport exact (up to K₀-orthogonal group) | BEWIESEN |
| walk comparison bound; scope: central cocycles only (adjoint TE: Klein commutant ⇒ flat only) | BEWIESEN (Lean core) |
| bare positivity criterion; fails w.h.p. for L ≳ β^{1/4} | BEWIESEN |
| sector UV cancellation exact (thermodynamic integration, translation invariance) | BEWIESEN (equivalent form) |
| determinant route is small-box only (scale window) | heuristic/BEDINGT |
| R1 ⇒ C1 given (H_traj) + IR block mass | conditional programme, not proved |
| (IR) at ℓ_UV ≡ neutral-sector quadratic datum; nonabelian IR gap | OFFEN (principal) |
