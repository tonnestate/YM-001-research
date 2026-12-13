# YM-T104 — IR-BE for exact blocked variables: metric and Ricci, exact blocked Hessian, rigorous horizontal obstruction, bridge to the Wilson transfer operator

Date: 2026-12-04. Scope: owner order "only IR-BE and OBL-BRIDGE".
- Nothing in T079–T103 is changed. T043 (Witten-Laplacian route), T065 and T067 (ambient BE excluded for the vacuum measure)
  are used and cited, not re-derived.
- Lean: `formal/YM001/BlockedBakryEmery.lean`. It contains osc_bound, antipodal_bias, stokes_norm, conj_norm, block_cost
  and horizontal_obstruction. All compile with standard axioms only.

**Result in one line.** IR-BE is **not** established at any fixed physical scale.
- **Rigorous** (Thm 3.1): horizontal Bakry–Émery for the exact blocked action fails, uniformly in the volume, at every block
  size ℓ ≤ ℓ_A(β) ≍ (β/log β)^{1/6}. In physical units aℓ_A(β) → 0.
- **Conditional** (Prop 3.3, Bałaban small-field form): it fails at every perturbative scale (β★ ≫ 1).
- At ℓ★Λ = O(1) neither proof nor refutation is possible with the available inputs.
- The bridge to the transfer operator for all sectors is proved as an implication (Thm 4.2). It needs IR-BE plus two
  conditional statements, (B2) and (B3).
- Maxwell control: IR-BE is impossible for U(1) for every blocking, scale and coupling (Prop 2.4).

## 1. Exact blocked variables

**Setting.**
- Fine periodic torus of side Lℓ. Block lattice of side L, with N_b = L⁴ block sites.
- Block link b = straight path of ℓ fine links. The paths are link-disjoint.
- Path-product blocking: Q(U)_b = u₁u₂⋯u_ℓ.
- Counts: N_E = 4ℓ⁴N_b fine links, N_p = 6ℓ⁴N_b fine plaquettes.
- Wilson action A = Σ_p(1 − Re U_p). Metric: unit-quaternion bi-invariant product metric, so SU(2) = S³ and Ric = 2g.

**Lemma 1.1 (exact marginal; BEWIESEN).**
- Q_*Haar = Haar, since every path owns links not shared with any other.
- The disintegration of Haar along Q is the fibre measure dU_V:
  - Haar on (u₁,…,u_{ℓ−1}) of each path, with u_ℓ = (u₁⋯u_{ℓ−1})⁻¹V_b;
  - Haar on the non-path links.
- Hence ν★ = Q_*μ_β = Z⁻¹e^{−S★(V)}dV, with

      S★(V) = −log Z(V),   Z(V) = ∫ e^{−βA(U)} dU_V.

- This is exact: no expansion and no Jacobian. S★ is smooth and gauge invariant under block gauge transformations.

**Lemma 1.2 (metric and Ricci of the blocked variables; BEWIESEN).**
- Horizontal vectors of Q have the form X_i = Ad(u₁⋯u_{i−1})⁻¹Y on the path links and 0 elsewhere.
- Then |X|² = ℓ|Y|² and |dQ X|² = ℓ²|Y|². So Q is a Riemannian submersion onto (SU(2)^{E_b}, g/ℓ).
- In that metric Ric = 2g = 2ℓ·(g/ℓ): the induced block Ricci curvature is 2ℓ.
- This is **not a gain**. Under a constant rescaling g ↦ λg, the tensors Ric and Hess S★ do not change, so "Ric + Hess S★ ≥ κg"
  becomes "≥ (κ/λ)(λg)". The off-diagonal Hessian norm J of T043 Prop 2.1 rescales the same way, so the decay rate
  θ = arcosh(1 + κ/2J) is metric-scale invariant.
- We therefore work with g on SU(2)^{E_b} (Ric = 2).

**Lemma 1.3 (exact blocked Hessian; BEWIESEN).**
- Let e₁ be the first link of path(b), Y ∈ su(2), and φ_s(U) = (e^{sY}u_{e₁}, rest).
- φ_s maps the fibre over V onto the fibre over e^{sY}_bV and preserves the fibre measure. Hence Z(e^{sY}_bV) = ∫e^{−βA∘φ_s}dU_V.
- s ↦ e^{sY}_bV is a geodesic, so

      Hess S★(Y_b, Y_b) = β E[D_Y²A | V] − β² Var(D_Y A | V),   D_Y²A = |Y|² Σ_{p∋e₁} Re U_p ≤ 6|Y|².

- (Any link of the path may replace e₁, which gives ℓ exact identities.)
- Consequence: Hess S★ ≤ 6β, and all negativity comes from the conditional variance of the fine force. Lower bounds on
  Hess S★ are therefore upper bounds on conditional force fluctuations, i.e. a fine-scale (UV) statement.

## 2. Necessary conditions for IR-BE and the Maxwell control

**Lemma 2.1 (oscillation along closed geodesics; Lean `osc_bound`).**
- Suppose Ric + Hess S★ ≥ κg on a set of directions containing γ′, where γ is a closed geodesic of period 2π and constant
  speed |γ′|² = s².
- Then f = S★∘γ satisfies f″ ≥ −(2−κ)s², so osc_γ S★ ≤ (2−κ)s²π²/2.
- Proof: compare with q = (c/2)(x−a)(b−x) on [a, a+2π] with a the minimiser; f − q is convex.

**Prop 2.2 (ambient form: block disorder; BEWIESEN, the blocked analogue of T067 §4).**
- Any two points of S³ lie on one great circle. By Lemma 2.1 (s = 1) the conditional density of one block link has
  log-oscillation ≤ (2−κ)π²/2.
- With the antipode V ↦ −V (Lean `antipodal_bias`):

      E_ν★(1 − Re V_p) ≥ 2/(1 + e^{(2−κ)π²/2})   for every block plaquette p.

**Prop 2.3 (upper bound on block deficits; BEWIESEN).**
- Energy bound, uniform in the volume:
  - log Z convex in β gives E A_p ≤ (2/β)(−log Z(β))/N_p.
  - The lower bound Z(β) ≥ (8/(3π³))^{N_E}β^{−3N_E/2}e^{−8N_p} comes from all links within angle β^{−1/2} of 1.
  - Together: E(1 − Re U_p) ≤ (2 log β + 19.27)/β.
- Lattice Stokes:
  - The block plaquette equals a product of ℓ² lasso-conjugated fine plaquettes (Lean `stokes_norm`, `conj_norm`).
  - Cauchy–Schwarz then gives E(1 − Re V_p) ≤ ℓ⁴(2 log β + 19.27)/β.
- With Prop 2.2: ambient IR-BE fails if ℓ⁴(2 log β + 19.27)/β < 2/(1 + e^{2π²}).

**Prop 2.4 (Maxwell control; BEWIESEN).**
- For U(1), the block space (U(1)^{E_b}) and its gauge quotient are compact flat tori, so Ric = 0.
- At a maximum of S★ (or of its descent to the quotient), Hess S★ ≤ 0.
- So Ric + Hess S★ ≥ κ > 0 is impossible for every S★, every blocking, scale and β, both ambient and horizontal.
- IR-BE never fires for Maxwell, so no false photon gap. (It also fails for gapped strong-coupling U(1): IR-BE is
  sufficient, not necessary, cf. T043 §4.)

## 3. Horizontal IR-BE: rigorous obstruction and conditional obstruction

**Thm 3.1 (horizontal obstruction, uniform in volume; BEWIESEN; Lean `block_cost`, `horizontal_obstruction` for the core
steps).**
- Curve: γ(t) has V₁ = e^{(π/4+t)i}, V₂ = e^{(π/4−t)j}, V₃ = V₄ = 1 at every block site.
- Properties of γ:
  - it is a closed geodesic with |γ′|² = 2N_b;
  - it is **horizontal** for every t, since X = (i, −j, 0, 0) is constant and commutes with V(t), so d_V⋆X = 0.
- Upper bound: horizontal BE(κ) and Lemma 2.1 give S★(γ(0)) − S★(γ(π/4)) ≤ (2−κ)π²N_b.
- Lower bound (exact cost against entropy, Lemma 1.1), with γ(0) = V (every (12) block plaquette has 1 − Re P = ½) and
  γ(π/4) = V′ (V₁ = i, all others 1, flat):
  - Stokes and Cauchy–Schwarz give βA ≥ βN_b/(2ℓ²) on the whole fibre of V, so Z(V) ≤ e^{−βN_b/(2ℓ²)}.
  - Reference R for V′: all direction-1 links e^{(π/2ℓ)i}, the rest 1. All fine plaquettes are 1.
  - Fibre configurations whose free links lie within δ of R:
    - every link then lies within ℓδ of R, so A_p ≤ 8ℓ²δ²;
    - their fibre measure is ≥ (8δ³/(3π³))^{N_E}.
  - With δ² = 1/(βℓ²): Z(V′) ≥ (8/(3π³))^{N_E}(βℓ²)^{−3N_E/2}e^{−8N_p}.
  - Per block site:

        [S★(V) − S★(V′)]/N_b ≥ β/(2ℓ²) − ℓ⁴[6 log(βℓ²) + 57.81].

- **Conclusion.** Horizontal BE with any κ > 0 is impossible whenever

      β > 2ℓ²[2π² + ℓ⁴(6 log(βℓ²) + 57.81)],

  for example ℓ = 1 and β ≳ 230.
- This holds uniformly in the volume. It upgrades the horizontal statement T066-W1 (heuristic) to a theorem, for the exact
  blocked measure, at block sizes ℓ ≤ ℓ_A(β) ≍ (β/(12 log β))^{1/6}.

**Remark 3.2 (reach).**
- In physical units aℓ_A(β) → 0 as a → 0, because β grows only logarithmically.
- So Thm 3.1 excludes IR-BE exactly on the scales where the rigorous cost bound (Stokes plus Cauchy–Schwarz) beats the
  fibre entropy. It does **not** reach a fixed physical scale.
- The obstruction is the competition: block cost β/ℓ² against fine entropy ℓ⁴ log β.

**Prop 3.3 (conditional obstruction at all perturbative scales; BEDINGT).**
- Hypothesis: at block scale ℓ★, on the small-field set {‖1 − V_p‖ ≤ ε★}, S★ = β★A_block + R with ‖Hess R‖ ≤ r. This is
  Bałaban form, EXTERN.
- The T103 witness (constant V₁ = e^{iθσ₁}, V₂ = e^{iθσ₂}, horizontal X) with 2sin²θ = ε★ lies in the small-field set. It gives

      κ ≤ 2 − 2β★ε★ + r.

- A small-field set must contain the typical configurations, whose ‖1 − V_p‖ is of order β★^{−1/2}. So ε★ ≳ β★^{−1/2}, and IR-BE
  fails as soon as β★^{1/2} ≳ 1 + r/2.
- Under asymptotic freedom (β★ → ∞ as ℓ★Λ → 0) this covers every scale with ℓ★Λ ≪ 1.

**3.4 What remains at ℓ★Λ = O(1).**
- Rigorously, IR-BE there requires (Prop 2.2, Lemma 2.1):
  - E(1 − Re V_p) ≥ 2/(1 + e^{2π²});
  - every constant-field oscillation per block site ≤ (2−κ)π².
- If S★ ≈ β★A_block, this forces β★ ≤ 2π²(2−κ) by the curve of Thm 3.1.
- Sufficient: Wilson-type S★ with β★ < 1/15 (T103 Thm 4.1), plus Hessian locality.
- Between these lies exactly the crossover, where no rigorous control of S★ exists. **IR-BE at fixed physical scale is OFFEN, and
  it cannot be decided with the present inputs.**

**3.5 Refinement of T103 §7.3 (no edit there).**
- IR-BE is **blocking-dependent**. For path-product blocking at fixed physical size, perimeter self-energy drives the block
  measure toward Haar (heuristic). IR-BE could then hold trivially, and the whole content moves into (B2)/(B3) below.
- For smooth blockings S★ stays β★-Wilson-like, and Prop 3.3 applies.
- So "(IR-BE) + (H_traj)" is not one estimate. The precise remaining statement is the triple (IR-BE, B2, B3) for **one** blocking
  map (Thm 4.2).

## 4. Bridge to the physical Wilson transfer operator (OBL-BRIDGE)

**Lemma 4.1 (exact decomposition; BEWIESEN).** For F, G ∈ L²(μ) and the σ-algebra 𝒱 of block variables,

    Cov_μ(F, G) = E_ν★[Cov_μ(F, G | 𝒱)] + Cov_ν★(F̄, Ḡ),   F̄ = E_μ[F | 𝒱].

**Thm 4.2 (bridge; BEWIESEN as an implication).** Assume, uniformly in L, T and a:
- **(IR-BE)** Ric + Hess S★ ≥ κ on all of T(SU(2)^{E_b}), and J = sup_b Σ_{b′} sup‖(Hess S★)_{bb′}‖e^{μ₀d(b,b′)} < ∞.
- **(B2) quasi-locality** ‖∇_b F̄‖_∞ ≤ C_F e^{−m₂d(b, supp F)} for smooth local gauge-invariant F.
- **(B3) conditional decay** E_ν★|Cov(F, G | 𝒱)| ≤ C_F C_G e^{−m₃d(supp F, supp G)}.

Then |Cov_μ(F, G)| ≤ C′_F C′_G e^{−m′d(supp F, supp G)} with m′ = min(θ, m₂, m₃) − ε, where θ = arcosh(1 + κ/2J) ∧ μ₀.

Proof of the block term:
- T043 §1–2: Helffer–Sjöstrand representation with weight W = e^{−θ′d(b, supp F)}, θ′ < min(θ, m₂).
- Ambient IR-BE gives coercivity on all 1-forms, so the T043 gauge obstruction (horizontality broken by W) does not arise.
- Then |Cov_ν★(F̄, Ḡ)| ≤ (2/κ)‖W⁻¹dF̄‖‖WdḠ‖.
- (B2) makes both norms finite. The second carries e^{−θ′d(supp F, supp G)}, with polynomial sums over the block lattice that
  are volume independent.
- The first term of Lemma 4.1 is (B3).

**Thm 4.3 (transfer operator, all sectors; BEWIESEN, given the conclusion of Thm 4.2 with t-uniform constants).**
- Let 𝕋_L be the Wilson transfer operator on ℋ_L = L²_inv(SU(2)^{spatial links}): positive, self-adjoint, trace class.
- (i) Reflection positivity gives E_T[Θ(F)·τ_tF] = Tr(𝕋^{T−t}F𝕋^tF)/Tr𝕋^T.
- (ii) The kernel is strictly positive, so by Perron–Frobenius λ₀ is simple and Ω > 0. As T → ∞ the right side tends to
  ⟨FΩ, (𝕋/λ₀)^tFΩ⟩.
- (iii) {FΩ: F smooth gauge-invariant} is dense in ℋ_L, because multiplication by Ω is bounded with bounded inverse on the
  compact space.
- (iv) T103 Prop 6.1 (`decay_criterion`) gives H_L − E₀ ≥ m′(I − P₀), with m′ independent of L.
- **Sectors.**
  - ℋ_L contains every electric-flux sector e: spatial Polyakov loops are admissible F, and the C_F may grow with L.
    This settles the T040 caveat: the e ≠ 0 sectors are included, with the same rate m′.
  - Every magnetic twist n gives its own Euclidean measure and transfer operator. The hypotheses are then needed for each
    twisted measure, and the same proof applies verbatim.
  - Continuum: m_phys = m′/(aℓ★) in block units, so uniformity needs m′ ≍ aℓ★·m_phys, i.e. block-unit constants independent of a.
- **Maxwell.**
  - IR-BE fails (Prop 2.4), and (B3)/T040 fail as well (Coulomb flux energy ~ e²/L).
  - Thm 4.3 is an implication, so no photon gap is produced.

## 5. Status

| item | status |
|---|---|
| exact marginal S★ = −log Z(V), Q_*Haar = Haar | BEWIESEN |
| Riemannian-submersion metric g/ℓ, Ric = 2ℓ; BE metric-scale invariant | BEWIESEN |
| exact blocked Hessian = βE[D²A\|V] − β²Var(DA\|V) ≤ 6β | BEWIESEN |
| ambient IR-BE ⇒ block disorder; ambient fails for ℓ⁴(2log β+19.27)/β < 2/(1+e^{2π²}) | BEWIESEN |
| horizontal IR-BE fails for β > 2ℓ²[2π² + ℓ⁴(6log(βℓ²)+57.81)], volume-uniform | BEWIESEN (Lean core) |
| IR-BE fails at all perturbative scales ℓ★Λ ≪ 1 | BEDINGT (Bałaban small-field form, AF) |
| IR-BE at fixed physical scale ℓ★Λ = O(1) | OFFEN (not decidable with present inputs) |
| Maxwell: IR-BE impossible for U(1) at every scale | BEWIESEN |
| bridge (IR-BE, B2, B3) ⇒ Euclidean decay ⇒ H_L − E₀ ≥ m′(I−P₀), all e- and n-sectors | BEWIESEN (implication) |
| (B2), (B3) | OFFEN (fine-scale conditional statements, (H_traj) type) |

## 6. Next step (concrete)

The obstruction of Thm 3.1 stops at ℓ_A(β) only because the cost bound uses Stokes plus Cauchy–Schwarz, which is not
sharp. The only rigorous lever that could reach a physical scale is the variance identity of Lemma 1.3:
- A lower bound on Hess S★ at ℓ★ is equivalent to an upper bound on β²Var(D_Y A | V), the conditional fine-force fluctuation
  given block variables.
- That is a conditional (B3-type) statement.

Proposal: prove the variance bound and (B3) together for one smooth blocking, as a single conditional-mixing estimate
under the block constraint.

Maxwell test for that proposal:
- For U(1), Var(D_YA | V) is Gaussian and computable.
- Hess S★ → 0 on the long-wavelength block modes (flat torus).
- So the estimate must use the non-abelian Ric = 2 together with the conditional variance; it cannot follow from variance
  control alone.
