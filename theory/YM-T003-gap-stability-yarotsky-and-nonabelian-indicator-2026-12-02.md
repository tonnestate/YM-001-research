# YM-T003 — Gap stability via Yarotsky; the non-abelian indicator (2026-12-02)

Labels as in YM-T001. Trigger: owner note proposing (i) Yarotsky's stability theorem for OBL-9a, (ii) coupling of representation channels as the non-abelian mechanism, (iii) the commutator observable D_ρ.

## 1. Yarotsky's theorem, as read

[Y] D. Yarotsky, *Ground states in relatively bounded quantum perturbations of classical lattice systems*, Commun. Math. Phys. 261 (2006) 799–819, arXiv:math-ph/0412040. Sections 2 and the start of 3 were read verbatim (ar5iv); the rest only in summary.

Setting: H = H₀ + Φ on ⊗_x ℋ_x (sites x ∈ ℤ^ν, ℋ_x possibly infinite-dimensional). H₀ = Σ_x h_x, each h_x self-adjoint, possibly unbounded, with a non-degenerate ground state, h_xΩ = 0 and h_x ≥ 1 on the orthogonal complement. Φ = Σ_x φ_x with |φ_x(v,v)| ≤ α‖h_x^{1/2}v‖² + β‖v‖², interaction range a finite set Λ₀. Theorem 1: there are α, β > 0 depending only on ν and Λ₀ such that H_Λ has a non-degenerate ground state with a gap independent of Λ, and truncated correlations decay exponentially. The paper treats continuous-time Hamiltonians only; its proof is a polymer expansion of ⟨(e^{−t₀H})^N Ω, Ω⟩.

## 2. Application: the Hamiltonian (time-continuum) version of OBL-9a

Let Γ be the (n−1)-dimensional spatial lattice with free boundary, G a compact Lie group, and

H_KS = Σ_e γ_e Δ_e + λ Σ_p (1 − Re χ(U_p)/N)  on L²(G^{E(Γ)}),

with Δ_e the positive Laplacian of G on edge e normalised so that its lowest non-zero eigenvalue is 1, γ_e > 0, λ ≥ 0. This is the Kogut–Susskind Hamiltonian; it is the limit of the anisotropic Wilson theory in which all orientations containing the time direction become large.

**Theorem 2.1 (BEDINGT BEWIESEN on [Y] Theorem 1; all compact Lie G, every n).** Put γ := min_e γ_e. There is δ = δ(n) > 0 such that for λ ≤ δγ:
1. H_KS on the full space L²(G^{E(Γ)}) has a non-degenerate ground state and a spectral gap ≥ c(n)·γ > 0, uniformly in the size of Γ;
2. the ground state is gauge invariant, so the same gap bound holds on the physical space L²(G^{E(Γ)})^{𝒢(Γ)};
3. truncated ground-state correlations of local observables decay exponentially, uniformly in the volume.

*Proof (verification of hypotheses).* Sites are the edges e; ℋ_e = L²(G); h_e := (γ_e/γ)Δ_e has the constant function as non-degenerate ground state and h_e ≥ 1 on its complement. Assign each plaquette to one of its edges; then φ_e := (λ/γ)(1 − Re χ(U_p)/N) is a bounded multiplication operator with 0 ≤ φ_e ≤ 2λ/γ, of range 4 edges, so the form bound holds with α = 0, β = 2λ/γ. [Y] Theorem 1 applies when 2λ/γ ≤ β*(n), and rescaling by γ gives 1 and 3. For 2: H_KS commutes with the gauge group, the ground state is unique, hence it spans a one-dimensional representation of the compact connected group 𝒢(Γ) acting by a strongly continuous representation that fixes it up to phase; the ground state of a positivity-improving semigroup is strictly positive, so the phase is 1. The physical space is an invariant subspace containing the ground state, so its gap is at least the full gap. ∎

Status and scope:
- This is the strong-coupling regime of the Hamiltonian theory. It is expected to be known; no priority is claimed. It holds for U(1) as well.
- One point to confirm on a full reading of [Y]: that single-site h_x (rather than block operators) is the intended setting. Example 1 of [Y] (anharmonic crystal) is of this form.

## 3. The two obstacles named in the order

**Obstacle A (transfer operator; OFFEN).** The Wilson transfer operator T = e^{−V/2} K e^{−V/2} is not e^{−(H₀+V)}, and [Y] does not treat it. Theorem 2.1 therefore proves the time-continuum analogue of OBL-9a, not OBL-9a itself. Since [Y]'s own proof expands a discrete-time product (e^{−t₀H})^N, an adaptation to Tᴺ is plausible; it is not a citation and remains to be written (OBL-9a).

**Obstacle B (unequal large couplings; the owner's point is correct).** YM-T002 Theorem 3.4 was stated for one weight. With edge-dependent weights the same proof gives:

**Proposition 3.1 (BEWIESEN).** For K = Γ × Path with weights w_e, the unperturbed gap on the gauge-invariant space is m₀ = min over admissible non-trivial labellings (λ_e) of Σ_e log(1/r^{(e)}_{λ_e}), where admissible means an invariant tensor exists at every vertex. For the planar grid with heat-kernel weights of parameters γ₁ (direction 1) and γ₃ (direction 3): m₀ = 2γ₁ + 2γ₃, because every cycle has at least two edges of each direction and the fundamental square attains it.

**Corollary 3.2 (BEWIESEN).** The gap of H₀ on the full space is min(γ₁, γ₃), while on the physical space it is 2γ₁ + 2γ₃. So Theorem 2.1 needs λ ≤ δ·min(γ₁, γ₃), which is far stronger than λ ≤ ε·m₀ when γ₁ ≪ γ₃. The single-edge excitations that make the full-space gap small are not gauge invariant.

**OBL-9c (OFFEN).** Stability with λ ≤ ε·m₀ (the physical loop gap) when the edge gaps differ. The product structure is lost on the physical space, so [Y] does not apply as stated; a stability theorem on the spin-network space is needed.

## 4. The commutator indicator and the "channel coupling" idea

**Proposition 4.1 (BEWIESEN).** For an irreducible unitary ρ of dimension d and D_ρ(U,V) := 1 − Re tr ρ(UVU⁻¹V⁻¹)/d: D_ρ ≥ 0, D_ρ is invariant under simultaneous conjugation, and ∫∫ D_ρ dU dV = 1 − 1/d². Values: 0 for every character of an abelian group, 3/4 for SU(2) fundamental, 8/9 for SU(3) fundamental.

*Proof.* ∫ ρ(U)Aρ(U)⁻¹ dU = (tr A/d)·I gives ∫ tr ρ(UVU⁻¹V⁻¹) dU = |χ(V)|²/d, and ∫|χ|² = 1. ∎ (This is the torus computation of YM-T001 Counterexample 3.4.)

**Counterexample 4.2 (WIDERLEGT: "one-dimensional irreducibles ⇒ no gap at weak coupling"; BEDINGT on the cited results).** G = ℤ₂ is abelian, all its irreducibles are one-dimensional and D_ρ ≡ 0. Yet four-dimensional ℤ₂ lattice gauge theory has exponential decay of correlations at weak coupling (finite gauge groups: Borgs 1984; Adhikari–Cao 2025; both cited from memory, unread). So coupling of representation channels is not necessary for a gap. What removes the gap for U(1) is the continuous abelian direction: small fluctuations are a free massless field.

**Remark 4.3 (why D_ρ > 0 cannot suffice either).** For SU(2) at weak coupling, the quadratic approximation of the Wilson action around the trivial configuration is dim G = 3 independent copies of the U(1) quadratic form. Every finite order of the small-fluctuation expansion is therefore massless, exactly as for U(1). A mechanism based on D_ρ must be non-perturbative in this sense and must give a bound uniform in β; neither is provided by Proposition 4.1, which concerns Haar measure (β = 0).

**Proposition 4.4 (the "chain without restoring force"; BEWIESEN, all compact Lie G).** Write U_e = exp(A_e), A_e ∈ 𝔤, and ‖X‖² := −tr ρ_*(X)². On the torus Λ = (ℤ/Lℤ)ⁿ the Wilson action satisfies S_β(U) = (β/2N) Σ_p ‖(dA)_p‖² + O(|A|³), where d is the lattice exterior derivative on 𝔤-valued 1-cochains. Hence the Hessian at the trivial configuration is (β/N)·d*d ⊗ ⟨·,·⟩_ρ, and:
1. its kernel is the closed 1-cochains, i.e. gauge directions plus the n·dim G harmonic ones;
2. its non-zero eigenvalues are (β/N)·Σ_μ 4 sin²(k_μ/2), k ∈ (2π/L)ℤⁿ ∖ {0}, each with multiplicity (n−1)·dim G;
3. the smallest is (β/N)·4 sin²(π/L) → 0 as L → ∞, for every G.

*Proof.* The plaquette holonomy is exp((dA)_p + O(|A|²)) by Baker–Campbell–Hausdorff, and 1 − Re χ(exp X)/N = ‖X‖²/(2N) + O(|X|⁴); the cross terms between (dA)_p and the O(|A|²) correction are O(|A|³). The form A ↦ Σ_p‖(dA)_p‖² is ⟨A, d*dA⟩, which acts as the scalar Σ_μ 4 sin²(k_μ/2) on the co-closed 1-cochains of momentum k (dimension n−1 per k ≠ 0 and per Lie-algebra component) and vanishes on closed ones. ∎

So in the quadratic approximation the dispersion is that of the harmonic chain without on-site term, ω²(k) ∝ Σ_μ 4 sin²(k_μ/2), identically for U(1) and SU(2) apart from the multiplicity dim G. This is the quantitative form of Remark 4.3. The group enters only through the O(|A|³) terms (non-abelian) and through the compactness of G (global, invisible at this order).

**Remark 4.5 (where a "restoring force" does exist).** In the Hamiltonian picture the single-edge gap γ of Theorem 2.1 is the lowest non-zero eigenvalue of the Laplacian on the compact group G. It is the lattice counterpart of an on-site term and is the source of the strong-coupling gap; it comes from compactness, not from non-commutativity, and is present for U(1) as well. Gauge invariance does not remove zero modes here: by Corollary 3.2 the restriction to the physical space raises the unperturbed gap from min γ_e to the loop gap.

**Assessment.** D_ρ is a correct algebraic separator of abelian and non-abelian representations. As a route to OBL-1 it is OFFEN and currently without a mechanism: the correct three-way distinction is discrete groups (gap at weak coupling), continuous abelian (no gap), continuous non-abelian (gap expected), and D_ρ separates only the last two.

## 4a. Selection rules for the magnetic perturbation (owner proposal, checked)

Setting: G = SU(2), Γ a finite piece of ℤ² or ℤ³ with free boundary, equal edge weights with r_{1/2} > r_j for j ≥ 1 (true for the Wilson and heat-kernel weights), T₀ as in YM-T002 Theorem 3.4, W := Σ_p ½ tr U_p, and T_β := e^{βW/2} T₀ e^{βW/2} (the Wilson transfer operator up to a constant factor). m(β) := −log(λ₁(β)/λ₀(β)).

**Proposition 4a.1 (XOR rule; BEWIESEN).** For a spin-network labelling (j_e) put q_e := 2j_e mod 2. Multiplication by ½ tr U_p maps the span of the spin networks of parity q into the span of those of parity q ⊕ ∂p. Equivalently, q is the grading by the centre ℤ₂ of SU(2), edge by edge.

*Proof.* Let z_e be the operator U_e ↦ −U_e. It acts on matrix coefficients of spin j_e by (−1)^{2j_e}, so parity-q vectors are the joint eigenvectors of (z_e) with eigenvalues (−1)^{q_e}. Multiplication by tr U_p anticommutes with z_e for e ∈ ∂p and commutes otherwise. ∎

**Proposition 4a.2 (lowest excited space; BEWIESEN).** The eigenspace E₁ of T₀ for λ₁ is spanned by the plaquette loops ½ tr U_p, one per elementary square, and P₁ W P₁ = 0, ⟨Ω₀, WΩ₀⟩ = 0.

*Proof.* By YM-T002 Theorem 3.4 the eigenvalue is ∏_e r_{j_e}; an admissible support has minimum degree ≥ 2, the only such supports with four edges are the unit squares, and r_{1/2} is the largest factor, so λ₁/λ₀ = r_{1/2}⁴ exactly on labellings "one square, all j = ½". At each corner two spin-½ lines carry a one-dimensional invariant, so each square contributes the single vector tr U_p. For the matrix elements: ⟨tr U_p, tr U_{p″}·tr U_{p′}⟩ ≠ 0 needs ∂p ⊕ ∂p′ ⊕ ∂p″ = 0 by 4a.1. The boundaries of the squares are linearly independent over 𝔽₂ in ℤ² with free boundary, and in ℤ³ the smallest dependency is a cube (six squares). So no three sum to zero. ⟨Ω₀, WΩ₀⟩ = Σ_p ∫ ½ tr = 0. ∎

**Theorem 4a.3 (the gap is an even function of the magnetic coupling; BEWIESEN, finite volume).** There is a unitary σ on the physical space with σ T_β σ⁻¹ = T_{−β}. Hence spec(T_β) = spec(T_{−β}), m(β) = m(−β), and m′(0) = 0; more generally all odd-order perturbation coefficients of every eigenvalue cluster vanish.

*Proof.* Choose c: E(Γ) → ℤ₂ with (dc)(p) = 1 for every square p. On ℤ²: c = y mod 2 on the horizontal edges at height y, 0 on vertical edges. On ℤ³ the all-ones 2-cochain is closed (six faces per cube) and H² of a box vanishes, so c exists. Put σ := ∏_e z_e^{c_e}. It is unitary (Haar measure is invariant under U ↦ −U), commutes with the gauge group (−1 is central) and with T₀ (the kernel w(U_eU′_e⁻¹) is invariant under a simultaneous sign), and σ W σ⁻¹ = −W because each square contains an odd number of flipped edges. Analyticity of the eigenvalue branches in finite volume (compact self-adjoint analytic family) gives the statement on coefficients; the first-order term also follows from 4a.2. ∎

Scope: 4a.3 strengthens the owner's first-order statement and removes its extra hypothesis in this setting. It uses the central element −1 ∈ SU(2), so it is a centre-symmetry statement: it holds equally for U(1) (with z_e: U ↦ −U) and for every group whose representation ρ contains −1. It is exact algebra, not yet a bound.

**What remains (OFFEN).** A volume-uniform bound |m(β) − m₀| ≤ Cβ²/m₀. Two facts are available:
- In finite volume λ₀ and λ₁ each move by an amount proportional to the number of squares at order β²; only their ratio can be bounded uniformly. This cancellation is the linked-cluster property and is the content of the polymer expansion (OBL-9a).
- All intermediate states of the perturbation series started from physical states are physical, since W is gauge invariant. So the energy denominators are loop gaps (≥ m₀-type), not single-edge gaps. This is formal support for a threshold proportional to m₀ and for OBL-9c; it is not a proof.

## 5. Register changes

- New: Theorem 2.1 (BEDINGT), Proposition 3.1, Corollary 3.2, Proposition 4.1 (BEWIESEN), Counterexample 4.2.
- OBL-9a narrowed: Wilson transfer operator, equal large couplings, β₁₃ ≤ ε·m₀; route: adapt [Y]'s expansion to Tᴺ.
- OBL-9c added.
- OBL-1 unchanged: first barrier. **The mass gap is NOT established.**
