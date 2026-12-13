# YM-T129 — Instantiation on the physical operators: F1–F3 constructive, S1 proved, two_scale on H_KS, necessity analysis

Date: 2026-12-05. Labels: BEWIESEN, BEDINGT, EXTERN (standard theorems outside Mathlib), OFFEN.
Lean: `formal/YM001/PhysicalOperator.lean`. It compiles, contains no sorry, and `#print axioms` lists only propext,
Classical.choice and Quot.sound.

Setting:
- G is a compact simple Lie group. Λ is a finite periodic spatial lattice with links E and vertices V. a > 0.
- 𝓗 := L²(G^E, Haar)^{G^V} is the space of gauge-invariant functions.

## 1. F1 constructively: the electric operator via the exact duality

**EXTERN, standard.** The Peter–Weyl theorem (Peter–Weyl 1927), applied to G^E and projected onto G^V-invariants, gives
an orthonormal basis of 𝓗: the spin networks |(ρ_e)_e, (ι_v)_v⟩, where ι_v ranges over an orthonormal basis of
Inv(⊗_{e∋v} ρ_e). This is the Oeckl–Pfeiffer dual basis of T125.

**Definition.**
- H_el |ρ,ι⟩ := (g²/2a) Σ_e C₂(ρ_e) |ρ,ι⟩, on the maximal domain D(H_el) = {ψ : Σ |e(ρ)|²|⟨ρ,ι|ψ⟩|² < ∞}.
- This is a diagonal (multiplication) operator in a Hilbert basis, hence self-adjoint and ≥ 0.
- The Laplace–Beltrami operator is not needed: Peter–Weyl replaces it, and on smooth functions the two agree by the
  Casimir identity.

**Lemma 1.1 (BEWIESEN).** H_el has compact resolvent.

Proof.
- For each Λ₀, the set {ρ : Σ_e C₂(ρ_e) ≤ Λ₀} is finite: C₂(ρ) → ∞ on the discrete dual Ĝ, and E is finite.
- Each Inv space is finite-dimensional.
- So every spectral subspace below Λ₀ is finite-dimensional. ∎

**Lemma 1.2 (BEWIESEN; Lean: `electric_form_nonneg`, `electric_floor`).**
⟨ψ, H_el ψ⟩ = Σ e(ρ)|ψ_{ρ,ι}|² ≥ μ₁ ‖ψ − ψ_∅ Ω₀‖², where μ₁ = (g²/2a)·4·min_{ρ≠0} C₂(ρ).

The factor 4 is the girth (T080 §2(ii)). It follows from T080 §2(i): a nonempty admissible support contains a cycle,
and a cycle has ≥ 4 links. For SU(2), μ₁ = (g²/2a)·4·(3/4) = 3g²/(2a). For G₂ (7-dimensional representation),
C₂(7) = 2 in the normalisation C₂(adj) = 4, so μ₁ = 4g²/a.

## 2. F2: the Kogut–Susskind Hamiltonian

**Magnetic term.** V := −(1/(g²a)) Σ_p (Re χ_F(U_p) − d_F), a bounded multiplication operator.
- It is gauge invariant, so it maps 𝓗 → 𝓗.
- 0 ≤ V ≤ (2d_F/(g²a))|P|.

**Proposition 2.1 (BEWIESEN).** H_KS := H_el + V is self-adjoint on D(H_el), bounded below, and has compact resolvent.
- Self-adjointness: Kato–Rellich with relative bound 0, since V is bounded (EXTERN, standard).
- Compact resolvent: a bounded perturbation preserves it, by the second resolvent identity
  R_H = R_el − R_el V R_H, where R_el is compact. ∎
- The form domain equals Q(H_el) = {Σ e(ρ)|ψ_ρ|² < ∞}.

## 3. F3: the Wilson transfer operator

**Construction.**
- Write the temporal link weight as k_β(U) = exp(β Re χ_F(U)/d_F) = Σ_ρ c_ρ(β) d_ρ χ_ρ(U), with
  c_ρ(β) = ∫ k_β χ̄_ρ / d_ρ dU.
- For SU(2), c_j ∝ I_{2j+1}(β) > 0. For general G, positivity of every c_ρ follows from expanding
  exp(β Re χ_F/d_F) = Σ_n (β/d_F)^n (Re χ_F)^n/n!. Each power (χ_F + χ̄_F)^n/2^n is a nonnegative combination of
  characters (tensor products decompose with nonnegative multiplicities), and the n = 0 term already gives c_0 > 0.
  So c_ρ ≥ 0 for every ρ, and c_ρ > 0 for every ρ that occurs in some (F ⊕ F̄)^{⊗n}, which is all of Ĝ for faithful F.
  **(BEWIESEN.)**
- Convolution by k_β on every link is K = ⊗_e Σ_ρ c_ρ P_ρ^{(e)}. In the spin-network basis it is diagonal with
  eigenvalue Π_e c_{ρ_e} ≥ 0, so K ≥ 0.
- T := e^{−V_s/2} K e^{−V_s/2}, with V_s the spatial plaquette action, is bounded, self-adjoint and positive
  (Lean: `sandwich_pos`). This is F3.
- Normalising the top of the spectrum to λ₀ = 1, a spectral bound ⟨Tf,f⟩ ≤ λ‖f‖² on Ω^⊥ with λ < 1 gives
  m = −log λ/τ > 0 (Lean: `mass_pos`).

## 4. S1 proved: positive gap in every finite box at every fixed a

**Theorem 4.1 (BEWIESEN, using EXTERN standard theorems).** For every finite Λ, every a > 0 and every g > 0, the ground
state of H_KS on 𝓗 is simple, and gap_Λ(a) := E₁ − E₀ > 0.

Proof.
1. By Proposition 2.1 the spectrum is discrete, so E₁ > E₀ as soon as E₀ is simple.
2. On the full space L²(G^E), e^{−tH_el} is convolution with the heat kernel of G^E, which is strictly positive
   (standard). e^{−tV} multiplies by a strictly positive function.
3. Trotter gives e^{−tH} = lim(e^{−tH_el/n} e^{−tV/n})^n. So e^{−tH} is positivity preserving. It is in fact positivity
   improving: the first factor already is, and the Trotter limit of positivity-improving factors with a uniformly
   positive lower bound stays so. Alternatively, Reed–Simon XIII.45 shows that a positivity-improving e^{−tH₀} perturbed
   by a bounded V remains positivity improving.
4. Perron–Frobenius (Reed–Simon XIII.44): the ground state on L²(G^E) is simple and strictly positive.
5. H commutes with gauge transformations, and a gauge transform of a positive function is positive. So the unique
   ground state Ω is gauge invariant, Ω ∈ 𝓗, and E₀(𝓗) = E₀ is simple in 𝓗 as well. ∎

**Consequence.**
- The subgoal S1 of the obligation ledger is closed mathematically.
- Lean formalisation would need Perron–Frobenius for positivity-improving semigroups and the heat kernel on G, which
  are not in Mathlib. That is formal-infrastructure work, not missing mathematics.

## 5. two_scale on the actual operator

**Ground-state transform.**
- dν := Ω² dU on G^E, restricted to gauge-invariant functions. f ↦ fΩ is unitary L²(ν)^{G^V} → 𝓗.
- (H − E₀)(fΩ) = Ω · (g²/2a)(−L_ν f), with Dirichlet form q(f) = (g²/2a)∫|∇f|² dν (T013 §2, BEWIESEN). This uses
  Ω > 0 from Theorem 4.1.

**Splitting.** Let P be the ν-conditional expectation onto the σ-algebra generated by the block variables at scale ℓ_UV.
It is an orthogonal projection in L²(ν) and commutes with gauge transformations. Set Q := 1 − P.

**Theorem 5.1 (BEWIESEN, instantiation of the Lean `two_scale`).** For the physical H_KS on every finite Λ: if
- (hIR) q(Pf + v) ≥ m‖Pf‖² for v ∈ Ran Q and f ⊥ 1, and
- (hUV) q(f) ≥ d‖Qf‖²,

then gap_Λ(a) ≥ md/(m + d).

The hypotheses are now statements about the actual operator, not about an abstract form. Uniformity in Λ of m and d
is exactly UniformGap.

## 6. Necessity analysis (item 4 of the directive)

**(a) S3a, the finite-size criterion, is not necessary.**
- It is one sufficient way to obtain hIR. hIR may be proved directly.
- A general finite-size criterion cannot exist for translation-invariant local Hamiltonians as a class: the spectral
  gap problem is undecidable (Cubitt–Pérez-García–Wolf, Nature 2015; ZITAT from memory, not re-read). Any criterion
  must therefore use YM-specific structure: reflection positivity, Gibbs structure, compact spins.

**(b) U1–U3 (the UV obligations) are not necessary for a lattice gap uniform in volume at fixed a.**
- Choose ℓ_UV = a. Then Q = 0, and hIR becomes the gap itself.
- They are necessary for the continuum statement (S2: a uniform gap in a fixed physical box as a → 0), and for
  continuum existence itself.

**(c) Exact duality cannot replace UV control (BEWIESEN, scope).**
- Duality is a unitary change of basis (§1). It maps estimates to estimates but creates none.
- The two quantities a continuum limit must control, the effective coupling at every scale and the remainders, are
  basis-independent.

**(d) Direct continuum constructions without RG are not available in 4D.**
- Stochastic quantisation / regularity structures reach the 2D and 3D Yang–Mills measures and state spaces
  (Chandra–Chevyrev–Hairer–Shen; EXTERN from memory, not re-read). 4D is critical/marginal, where these methods do not
  apply as they stand.
- So continuum existence in 4D currently requires multiscale control: Bałaban (EXTERN, partly unpublished) or a
  replacement.

**(e) Shortest route after the recombination.**

    Clay(G) ⇐ [continuum: Bałaban-type UV control at all scales, all G]
             ∧ [gap: hIR at ℓ_UV ⟺ coupling-uniform bound over [g_B, g_S] (T128)]

- S1 is now closed (§4).
- The strong-coupling anchor in 3D is g⁴ > 163400 (T080, g_S ≈ 20).
- The physical SU(2) crossover lies near β = 4/g² ≈ 2.2, i.e. g² ≈ 1.8.
- So the bridge has to cover g² from about 404 down to g_B² ≪ 1. Tightening T080's constants moves the strong-coupling
  anchor at most into g² ≈ O(10). The crossover region g² = O(1) cannot be reached by a strong-coupling expansion,
  whose radius is bounded by roughening and crossover singularities (EXTERN).
- This consequence is BEWIESEN: no constant improvement inside the polymer method closes the bridge.

| item | label |
|---|---|
| F1 via Peter–Weyl, H_el self-adjoint, compact resolvent | BEWIESEN (EXTERN: Peter–Weyl) |
| F2: H_KS self-adjoint, compact resolvent | BEWIESEN (EXTERN: Kato–Rellich) |
| F3: transfer operator positive, c_ρ ≥ 0 for all G | BEWIESEN; Lean `sandwich_pos` |
| S1: simple ground state, finite-box gap > 0 | BEWIESEN (EXTERN: Perron–Frobenius, Reed–Simon XIII.44/45) |
| two_scale instantiated on the physical H_KS | BEWIESEN |
| S3a not necessary; U1–U3 not necessary at fixed a, necessary for the continuum | BEWIESEN (logic) |
| coupling-uniform bridge | OFFEN (= Clay) |
