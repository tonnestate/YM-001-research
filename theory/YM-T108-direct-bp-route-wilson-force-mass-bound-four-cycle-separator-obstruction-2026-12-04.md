# YM-T108 — Direct BP route: Wilson force-mass bound, abelian blindness of local control, and the four-cycle separator obstruction

Date: 2026-12-04. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, EXTERN, ZITAT.
Input:
- owner order "prioritize the direct BP route": Var_μ f ≤ C Σ_B E Var(f | U_{Bᶜ}), uniform at fixed physical cube size,
  using T018/T029 for rare low-deficit events and including the angular channel;
- owner order: transfer PNP-001 V26 Prop 7.2, 7.6 and Thm 7.4–7.5 via four-replica separator contraction,
  R₄ = 1 + Σσ_j⁴, Δ ≥ 1 − (R₄−1)^{1/4}.
T079–T107 are not reopened. PNP-001 is used read-only, as V26 §7 (pp. 16–20).
Lean: `formal/YM001/WilsonForceMass.lean` (young_pt, force_mass, surplus_ratio, scheme_blowup, pair_count, gap_from_r4).
It compiles with standard axioms only and no warnings.

Notation:
- μ is the SU(2) Wilson measure on the torus Λ_L.
- D_a, a = 1, 2, 3, is the derivative along U_e ↦ e^{tε_a}U_e. Its flow preserves Haar.
- V is a cube of n⁴ base points, X = U_V, Y = U_{Vᶜ}.

## 0. Scope of T018/T029 (correction to the order)

- T018–T029 are theorems about the 1D SU(2) matrix chain H_n = −½ΣΔ_i + ½Σ|X_i×X_{i+1}|² (T015 §0). They are not about the
  4D Wilson measure.
- They cannot be "used" for the Wilson measure. Their mechanism (rare events of large conditional covariance for unbounded
  variables) has to be re-derived there. §1 does this.

## 1. Wilson analogue of T029 Thm 1.1 (BEWIESEN)

**Thm 1.1.** For every link e, direction a, β > 0 and F ∈ C¹(SU(2)^E):

    β E[F²(D_aA)²] = E[F²·Σ_{p∋e}Re U_p] + 2E[F·D_aF·D_aA],          (exact)
    E[F²(D_aA)²] ≤ (12/β)E F² + (4/β²)E(D_aF)²,
    E[F²|∇_eA|²] ≤ (36/β)E F² + (4/β²)E|∇_eF|².

The bounds are uniform in the volume and in e.

**Proof.**
- Integrate by parts against e^{−βA} along the Haar-preserving flow.
- Every plaquette through e is Re(Y_pU_e) for some Y_p, and D_a²Re(YU) = −Re(YU) (Lean `UVHolonomy.second_deriv_unit`). Hence
  D_a²A = Σ_{p∋e}Re U_p ≤ 6.
- Apply Young pointwise (Lean `young_pt`) and close the algebra (Lean `force_mass`). ∎

**Meaning.**
- Test-state mass on large-force configurations (link far from its staple) is O(1/β) plus an energy term.
- This is the exact Wilson counterpart of T029 Thm 1.1 (mass on large-covariance events).
- The bound is per direction a. The angular (torque) directions are included, with the same constant.

## 2. Abelian blindness of local control (BEWIESEN; consequence BEDINGT on EXTERN)

**Prop 2.1.** Thm 1.1 holds verbatim for the U(1) Wilson model, with one direction (∂_θ²Re(Ye^{iθ}) = −Re(Ye^{iθ})).

**Nonabelian surplus.**
- At the single-link level, the only nonabelian term in the Bochner identity is Ric = 2 on S³.
- It competes with |β Hess A_e| ≤ 6β. The relative size is 2/(6β) → 0 (Lean `surplus_ratio`).
- The angular channel contributes nothing at the link level beyond this O(1/β) term.

**Cor 2.2 (BEDINGT on EXTERN).**
- Suppose a derivation of BP(n, ϖ) uniform in β ≥ β₀ used only:
  - inequalities of the Thm 1.1 / one-link heat-bath type, which hold with the same constants for U(1);
  - model-independent tensorization.
- Then it would prove BP for 4D U(1) at large β.
- That is false if the U(1) Coulomb phase has non-exponential gauge-invariant correlations: BP ⇒ exponential decay (T107 §3,
  Thm 64). The Coulomb phase is Guth 1980 / Fröhlich–Spencer 1982, EXTERN, statement not re-read.
- Hence rare-event control of T029 type cannot be the missing ingredient. The nonabelian input must be **collective**:
  over regions where the O(1/β) surplus accumulates, i.e. at ℓ★Λ = O(1).

## 3. PNP V26 §7 transfer: exact four-cycle algebra (BEWIESEN)

**Prop 3.1 (owner formulas, checked).**
- Let T: L²(μ_Y) → L²(μ_X) be the conditional expectation operator, with kernel r = dμ_XY/d(μ_X⊗μ_Y). Its singular values
  on the mean-zero parts are σ_j (canonical correlations). Then:
  - R₄ := ∫ r(x₁,y₁)r(x₂,y₁)r(x₂,y₂)r(x₁,y₂) = tr((TT*)²) = 1 + Σσ_j⁴, with R₄ = ∞ if T₀ ∉ S₄.
  - The random-scan two-block heat bath has gap (1 − σ₁)/2. The deterministic scan has 1 − σ₁².
  - σ₁ ≤ (R₄ − 1)^{1/4} (Lean `gap_from_r4`). The owner's Δ ≥ 1 − (R₄−1)^{1/4} is correct in the normalization 1 − σ₁.
- R₄ is **multiplicative** over independent products (r factorizes, so the four-cycle integral factorizes). It is the analogue
  of V26 Prop 7.2's interface cost 2^{O(w)}: extensive in the separator, while σ₁ is not.

**Thm 3.2 (gauge-orthogonal crossing blocks; BEWIESEN).**
- Let W_k = P_X^{(k)}(P_Y^{(k)})⁻¹, k = 1, …, N, be loops crossing the separator. P_X^{(k)} is a path in X and P_Y^{(k)} a path
  in Y, both from u_k to v_k, and the endpoint pairs {u_k, v_k} are pairwise disjoint.
- Let ω_j(W) = ⟨χ_j(W)⟩/(2j+1). Then

      R₄(X;Y) − 1 ≥ Σ_k Σ_{j≥1/2} (2j+1)² ω_j(W_k)⁴.

**Proof.**
- Gauge invariance at u_k acts on the endpoint transitively, so P_X^{(k)} and P_Y^{(k)} have Haar marginals.
- The functions √(2j+1)D^j_{ab}(P_X^{(k)}) are orthonormal in L²₀(μ_X): Peter–Weyl within one k. Across k, a gauge
  transformation at u_k moves only the k-th family, so the cross terms vanish exactly. The same holds on the Y side.
- Mixed moments are block diagonal for the same reason; across different j they vanish by Schur.
- In block (k, j), invariance under (x, y) ↦ (g x h⁻¹, g y h⁻¹), with g at u_k and h at v_k, forces the block to be a
  multiple of an orthogonal matrix. Its trace gives the multiple ω_j(W_k), with multiplicity (2j+1)².
  - For j = 1/2 this is the SO(4)-invariant pairing: E[4(P_X)_m(P_Y)_{m′}] = δ_{mm′}E Re W.
- Schatten norms do not increase under compression, so ‖T₀‖_{S₄}⁴ ≥ the sum of the block norms. No decay of correlations is
  used: orthogonality comes from exact local gauge symmetry. ∎

**Lemma 3.3 (uniform plaquette expectation; BEWIESEN).**
- Let f(β) = |P|⁻¹ log E_Haar e^{βΣ_pRe U_p}. It is convex, f(0) = 0, and f′(β) = E_β Re U_p. All plaquettes are
  equivalent by translations and hypercubic symmetry. So ω(β) := E_β Re U_p is nondecreasing and ≥ f(β)/β.
- Gibbs variational principle with the product trial measure (i.i.d. vMF(κ) links, E U = m(κ) = I₂(κ)/I₁(κ) ≥ κ/(κ+4),
  Lean `UVHolonomy.bessel_ratio`) gives

      ω(β) ≥ m(κ)⁴ − (2/3)D₁(κ)/β,

  where D₁(κ) is the relative entropy of one vMF link to Haar.
- Hence ω(β) ≥ ω₁ > 0 for all β ≥ β₁, uniformly in L.

**Thm 3.4 (four-cycle separator obstruction; BEWIESEN).**
- Construction: on the face x₁ = n−1 of the cube, take the plaquettes (z; 1, 2) with z₂ even.
  - Three of their links lie in X and one in Y. The endpoint pairs {z+e₁, z+e₁+e₂} are pairwise disjoint.
  - There are N ≥ (n−2)n²/2 of them (Lean `pair_count`).
- By Thm 3.2 and Lemma 3.3, for β ≥ β₁ and uniformly in L:

      R₄(cube; exterior) − 1 ≥ 4N ω₁⁴ ≥ 2(n−2)n²ω₁⁴.

- At fixed physical cube size, n = ℓ★/a → ∞. So R₄ → ∞, and R₄ ≤ 2 − ε **fails** for every physical-scale cube.
- R₄ ≥ 2 already once N ≥ 1/(4ω₁⁴), i.e. for cubes of bounded lattice size.
- The nonabelian representation algebra makes this **worse**, not better: every j-sector enters with multiplicity
  (2j+1)², against 1 for U(1).
- Centre/flux symmetry does not remove these sectors, because the crossing loops are contractible.

**Thm 3.5 (local two-block bounds do not give global BP; BEWIESEN for the scheme).**
- Two-block bounds give Var ≤ K_ℓ(E Var(·|A) + E Var(·|B)) with K_ℓ = 1/(1 − σ₁^{(ℓ)}).
- In a bisection or decomposition tree (the V26 Prop 7.2 / 7.6 transfer), the certified constants compose multiplicatively
  over the depth log₂(L/n).
- Every separator of every level carries a crossing plaquette, so σ₁^{(ℓ)} ≥ ω₁ (Thm 3.2 with N = 1).
- Hence the certified constant is ≥ (1 − ω₁)^{−log₂(L/n)} ≥ 1 + ω₁log₂(L/n) → ∞ (Lean `scheme_blowup`). It is not uniform
  in volume.
- A uniform result would need Σ_ℓ σ₁^{(ℓ)} < ∞, i.e. separator correlations decaying with scale. That is clustering, which
  may not be assumed, and it is false for the full-space σ₁ by the bound above.
- This matches V26 itself:
  - Thm 7.4: λ = 2|S| is extensive in the middle set.
  - Thm 7.5: width ≍ branchwidth, which is ≍ L³ for 4D boxes.
  - Prop 7.6 closing remark: a local per-node replacement would decide 3-colourability in polynomial time.
  - Exact separator contraction is exponential in the separator, and the 4D separators at fixed physical scale grow like
    (ℓ★/a)³.

**Scope (stated, OFFEN).**
- Thms 3.2–3.5 concern R₄ as posed: r on the full configuration space, i.e. all sectors, including charge sectors at
  separator sites. That is what "preserve all physical sectors" retains.
- For BP on gauge-invariant functions 𝒜 only, the compressed quantity R₄^𝒜 has no exact gauge orthogonality for distinct
  crossing loops. Its growth with n is expected but unproved.
- Exponential decay of separator correlations would close that gap, and that is clustering.

## 4. Status

| item | status |
|---|---|
| T018/T029 are chain theorems, not Wilson | correction |
| Wilson force-mass bound E[F²(D_aA)²] ≤ (12/β)‖F‖² + (4/β²)‖D_aF‖² (all directions) | BEWIESEN |
| local controls are abelian-blind; nonabelian link surplus 2/(6β) | BEWIESEN |
| no BP from local + model-independent tensorization | BEDINGT (U(1) Coulomb phase, EXTERN) |
| R₄ = 1 + Σσ⁴, Δ ≥ 1 − (R₄−1)^{1/4}, multiplicativity | BEWIESEN |
| R₄(cube; ext) − 1 ≥ 2(n−2)n²ω₁⁴ → ∞ at fixed physical scale; R₄ ≤ 2−ε | WIDERLEGT |
| recursive two-block (V26 §7 transfer) certifies no uniform BP | WIDERLEGT (scheme) |
| gauge-invariant compressed R₄^𝒜 growth | OFFEN |
| Var_μ f ≤ C Σ_B E Var(f\|U_{Bᶜ}) uniform at ℓ★Λ = O(1) (BP) | OFFEN |
| OBL-BRIDGE | OFFEN |
