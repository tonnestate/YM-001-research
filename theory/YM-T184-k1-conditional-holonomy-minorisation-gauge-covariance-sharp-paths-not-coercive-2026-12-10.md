# YM-T184 — YM-FINAL-K1: conditional holonomy minorisation (gauge reduction, sharp paths), and why minorisation does not give K1

Date: 2026-12-10. Mission YM-FINAL-K1. Reuses T057, T158 (K1 definition), T171 (Satz 113/115/116), T180 (Satz 141), T181 (Lemma 142), T183 §2.
Status: Satz 146 BEWIESEN; Satz 147 BEWIESEN (SU(2), sharp straight paths, time-slice marginal of the isotropic Euclidean Wilson measure); Prop 148 BEWIESEN (explicit counterexample, abstract class); Prop 149 BEDINGT (Refuter). K1 remains OFFEN. Refuter 2026-12-10: confirmed 0.80 with corrections (incorporated).

## 0. Exact setting
- ν★: the marginal on one time slice of the Euclidean Wilson measure, on the 4D lattice aZ⁴, in temporal gauge, with action β/2 Σ_p Re tr U_p (G = SU(2), β = 4/g²). This is |Ω_W|² of the Wilson transfer matrix.
- Coarse variables: holonomies x_e of straight spatial lattice paths of n = ℓ★/a links along the edges e of the coarse lattice ℓ★Z³ ("sharp" blocking).
- Conditioning: F_ext is the σ-algebra of all links outside I. I is the set of interior links of all coarse edges, excluding the first and last link of each edge.
  - With this choice no plaquette contains two links of I. Collinear links lie in different plaquettes; temporal plaquettes contain only one spatial link per slice.
  - Parallel coarse edges are at distance ℓ★ ≥ 2a.
- Gauge: temporal gauge plus the exterior links. No further fixing is used. §1 shows that further fixing is mandatory whenever μ_s is not Haar.

## 1. Satz 146 (gauge covariance forces Haar-type comparison) — BEWIESEN
Suppose the admissible domain of F_ext is closed under gauge transformations at path endpoints, and suppose, uniformly in it,
dν★(x|F_ext) ≥ ε dμ_s(x),
where μ_s is the heat kernel centred at 1 with density p_s.
- Then the density of ν★(·|F_ext) with respect to Haar is ≥ ε p_s(1) everywhere.
- Hence ε ≤ 1/p_s(1) = O(s^{dim G/2}).
- The heat-kernel comparison is therefore equivalent to a Haar comparison ν★ ≥ ε′·Haar.
- A genuine heat-kernel scale s requires a complete gauge fixing, for example axial gauge. In that gauge the frustrated-boundary obstruction of T167 applies.

*Proof.* Under an endpoint gauge g the conditional law transforms as ν(·|F^g) = (L_g R_h)_*ν(·|F). The assumed bound therefore holds for every translate of μ_s. Its density is ≥ ε·sup_g p_s(g⁻¹x) = ε p_s(1). ∎

## 2. Satz 147 (sharp holonomies are conditionally Haar) — BEWIESEN for SU(2)
Given F_ext, the links in I are independent. Each has density ∝ exp(κ_l ½ tr(u g_l)), where:
- the staple sum A_l = κ_l g_l/β with g_l ∈ SU(2) (a sum of SU(2) matrices is a scalar times an SU(2) matrix);
- κ_l ≤ κ_max = 6β.

The Fourier coefficient of this density in the spin-j representation has operator norm I_{2j+1}(κ)/I_1(κ). This is ≤ ρ := I_2(κ_max)/I_1(κ_max) ≤ 1 − 1/(2κ_max), checked for κ ≥ 1 with mpmath.

Every coarse holonomy x_e is (boundary links) × a convolution of n′ = n−2 such factors. Translations do not change the norm. Hence, uniformly in F_ext and L:
sup_x |dν★(x_e|F_ext)/dHaar − 1| ≤ Σ_j (2j+1)² ρ_j^{n′} ≤ C κ_max³ exp(−(n′−1)/(12β))  (Refuter correction: Σ(m+1)²ρ^m ≤ 2/(1−ρ)³ with ρ_j ≤ ρ^{2j}).

F_ext here is the 4D exterior (all other links, all time slices). The slice marginal ν★ is a mixture of these conditionals, and the (1±δ) bounds carry over to it. Caveat: the bound is per edge or per pair. The joint density of all edges lies only in [(1−δ)^{|E|},(1+δ)^{|E|}], which is not uniform in the volume.

The same bound holds for the derivatives, at the cost of polynomial factors in j. All coarse edges are conditionally independent given F_ext.

**Consequence.**
- Suppose β(a) = o(ℓ★/(a log(1/a))); the perturbative relation β ~ log(1/a) satisfies this.
- Then dν★(U,V|F_ext) ≥ (1−δ_a)·Haar⊗Haar ≥ ((1−δ_a)/p_s(1)²)·μ_s⊗μ_s, with δ_a → 0.
- ε_G is uniform in a ≤ a₀ and in L.
- **The measure comparison holds. There is no support obstruction and no counterexample to the comparison.**
- T180 transfers: Γ_R^{ν★(·|F)} ≥ (1−δ_a)²(1−1/d²), because Γ_R has a nonnegative integrand.

*Caveats.*
- The Kogut–Susskind limit a_t → 0 gives κ_max ~ β/ξ → ∞, and the bound breaks down. The result holds only for the isotropic transfer matrix.
- For SU(N) and G₂, the per-link bound 1 − c/κ on the Fourier norm is OFFEN.

## 3. Why this does not give K1
**Prop 148 (minorisation ⇏ coercivity; explicit counterexample) — BEWIESEN.**
- On G^N (G = SU(2)) set φ(x) = ½tr x, so that E_Haar φ = 0 and Var φ = 1/4. Define dν ∝ exp(c|Σ_e φ(x_e)|) dHaar.
- Every single-site conditional has density in [e^{−2c}, e^{2c}]. This holds uniformly in N and in the boundary. As c → 0 the Doeblin constant tends to 1.
- Cramér: the magnetisation m = Σφ/N concentrates at ±m*, with m* ≈ c/4 > 0.
- The test function f = ψ(m) (a smoothed sign at scale m*/2) has Var f ≈ 1. Its Dirichlet form is ≤ C N^{−1} ν(|m| < m*/2) ≤ e^{−c′N}.
- So the gap is ≤ e^{−c′N}, and no volume-uniform κ exists.
- In ν★ the analogous term is the covariance part of Hess log E_F[Π_e p_e(F;·)], namely −Cov_w(∇ log p). Bounding it uniformly in L needs summable correlations of the exterior F, i.e. (IR-0)-type clustering. *(This transfer to ν★ is an interpretation: OFFEN/heuristic.)*

**Prop 149 (Maxwell control: the local K1 bound is kinematic) — BEDINGT.** The identity below holds only for the KS electric form. §0 uses the isotropic transfer matrix, and the KS limit breaks Satz 147. So the two settings are incompatible. OFFEN: q ≥ a⁻¹⟨f,(1−T)f⟩ together with the near-Haar one-step kick should give q ≳ Var h/a.
- For sharp holonomies q(h∘Q) = (g²n/(2a))∫|∇h|²dν★, because each of the n links contributes the same gradient (bi-invariant metric).
- By Satz 147 the single-edge marginal is (1±δ)-Haar. Hence q(h∘Q) ≥ (g²ℓ★/(2a²))·λ₁(G)·(1−δ)/(1+δ)·Var h, which tends to ∞.
- The same argument holds verbatim for compact U(1) at fixed β, which is massless.
- So the local coarse coercivity carried by the comparison contains no mass information. The mass is in collective coarse functions (Prop 148 type), and there the comparison says nothing.

**Admissible blocking with bounded coarse time (T171 Satz 115).** The smeared variables share plaquettes, so the factorisation in §2 fails. Conditional control then reduces to e^{−osc S_eff} at ℓ★ (T181 Lemma 142), which is the window failure of T183 §2. OFFEN; no new content.

## 4. Result
- The comparison is proved: Haar-type, ε_G → 1, SU(2), sharp paths. The T180 transfer is proved.
- K1 does **not** follow from it. The first failing step is the volume-uniform control of the mixture covariance Cov_w(∇ log p_F). Prop 148 is the counterexample to the abstract implication.
- In sharp blocking K1 is also probably vacuous as a mass bound (Prop 149, BEDINGT).
- K1 stays OFFEN.
