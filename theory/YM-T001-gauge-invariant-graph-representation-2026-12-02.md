# YM-T001 — Gauge-invariant universal graph representation of four-dimensional Yang–Mills theory (2026-12-02)

**Programme.** YM-001, Yang–Mills existence and mass gap. Target (Jaffe–Witten [JW]): for every compact simple gauge group G, a non-trivial quantum Yang–Mills theory exists on ℝ⁴ and has a mass gap Δ > 0.

**Status of the target.** OFFEN. Nothing in this file proves it. This file proves an exact graph representation of the lattice theory, decides which graph operations preserve which structures, and isolates the first obligation that no result here or in the cited literature reaches.

**Labels.** BEWIESEN (proved here in full), BEDINGT BEWIESEN (proved here from a cited theorem, named), WIDERLEGT (counterexample given), OFFEN.

**Finite checks.** `checks/ym_t001_checks.py` (exact arithmetic on the finite non-abelian group S₃ and on ℤ₂; a few seconds). They are sanity checks of the identities below. They are not used as proofs: every statement marked BEWIESEN has a general proof in the text.

**Reuse of PNP-001.** PNP-001 is not modified. The four graph operations are taken as the operation types reorder / relink / extend / contract. Their PNP-001 instances are the operators of T262 (Q quotient, J join, P projection) and the blow-up G[K_d]. Every transfer below is proved or refuted for the gauge setting; nothing is carried over by analogy. PNP-001 V23–V26 are not on the server, so the mapping to "the four laws" is my reading of T187, T191, T262 and V17/V22, and must be checked by the owner against V26.

---

## 0. Standing conventions

- G is a compact group with normalised Haar measure dU. For the target, G is compact, connected and simple. Statements marked "(all compact G)" hold also for finite and abelian G.
- ρ is a faithful irreducible unitary representation of G of dimension N; χ = tr ρ.
- A **weight** is a continuous class function w: G → (0, ∞) with w(g⁻¹) = w(g).
  - Wilson weight: w_β(g) = exp(−β(1 − Re χ(g)/N)), β ≥ 0. For SU(N), β = 2N/g².
  - Heat-kernel weight: h_t = Σ_λ d_λ e^{−t C₂(λ)/2} χ_λ, t > 0 (G a Lie group).
- Character expansion: w = Σ_λ c_λ χ_λ with c_λ = ∫ w χ̄_λ dU, λ over irreducible representations, d_λ = dim λ.
- Convolution identity (Schur orthogonality): ∫ χ_λ(AU) χ_μ(U⁻¹B) dU = δ_{λμ} χ_λ(AB)/d_λ.

## 1. The Yang–Mills graph

**Definition 1.1 (oriented 2-complex).** K = (V, E, P; s, t, ι, ∂) consists of:
- finite sets V (vertices), E (oriented edges), P (oriented 2-cells);
- source and target maps s, t: E → V;
- a fixed-point-free involution ι on E, written e ↦ e⁻¹, with s(e⁻¹) = t(e);
- for each p ∈ P a boundary ∂p: a closed edge path (e₁, …, e_k), t(e_i) = s(e_{i+1}), taken up to cyclic rotation;
- a fixed-point-free involution p ↦ p⁻¹ on P with ∂(p⁻¹) = (e_k⁻¹, …, e₁⁻¹).

E⁺ and P⁺ denote arbitrary sets of representatives of the two involutions.

**Definition 1.2 (the lattice complex).** Λ_{a,L} := a·(ℤ/Lℤ)⁴, L ≥ 4 even, with:
- E = all (x, x ± aμ̂), μ = 1..4;
- P = all elementary squares with both orientations.

So |V| = L⁴, |E⁺| = 4L⁴, |P⁺| = 6L⁴. Every edge lies in exactly 6 plaquettes of P⁺.

**Definition 1.3 (configurations, gauge group, holonomy).**
- 𝒜(K) := {U: E → G | U_{e⁻¹} = U_e⁻¹} ≅ G^{E⁺}.
- 𝒢(K) := G^V acts by (g·U)_e = g_{s(e)} U_e g_{t(e)}⁻¹.
- The holonomy of a path γ = (e₁, …, e_k) is U_γ = U_{e₁}⋯U_{e_k}. It transforms as U_γ ↦ g_{s(γ)} U_γ g_{t(γ)}⁻¹; for closed γ this is conjugation.

**Definition 1.4 (Yang–Mills graph).** Y = (K, G, w). Its measure on 𝒜(K) is

dμ_Y(U) = Z_Y⁻¹ ∏_{p∈P⁺} w(U_{∂p}) ∏_{e∈E⁺} dU_e,  Z_Y = ∫ ∏_{p∈P⁺} w(U_{∂p}) ∏ dU_e.

The **factor hypergraph** H(Y) has the variables E⁺ as vertices and one hyperedge per p ∈ P⁺, labelled by the signed cyclic word ∂p. This is the object of the same type as the PNP-001 constraint hypergraph: variables, and local factors on bounded-size variable sets. For Λ_{a,L} it is 4-uniform and 6-regular.

**Theorem 1.5 (well-definedness and exact equivalence; BEWIESEN, all compact G).**
1. μ_Y does not depend on the choice of E⁺, of P⁺, or of the base points of the ∂p.
2. μ_Y is invariant under 𝒢(K).
3. For K = Λ_{a,L} and w = w_β, the coordinate map U ↦ (U_{x,μ})_{x,μ} identifies (𝒜(K), μ_Y, 𝒢(K)) with Wilson's lattice gauge theory [W]: the configuration space G^{4L⁴}, the Gibbs measure Z⁻¹e^{−S_W}∏dU with S_W = β Σ_p (1 − Re χ(U_p)/N), and the gauge action U_{xy} ↦ g_x U_{xy} g_y⁻¹.
4. Every cellular isomorphism φ: K → K′ induces a homeomorphism 𝒜(K′) → 𝒜(K) that intertwines the gauge actions, maps holonomies to holonomies and maps μ_{(K′,G,w)} to μ_{(K,G,w)}.
5. **Losslessness.** For K = Λ_{a,L}, the labelled hypergraph H(Y) determines K up to isomorphism.

*Proof.*
1. Rotating the base point conjugates U_{∂p}; w is a class function. Replacing p by p⁻¹ inverts U_{∂p}; w(g⁻¹) = w(g). Replacing e by e⁻¹ in E⁺ is the substitution U ↦ U⁻¹, which preserves Haar measure on a compact (unimodular) group.
2. The integrand depends on conjugacy classes of closed holonomies only. The map U_e ↦ g_{s(e)} U_e g_{t(e)}⁻¹ preserves Haar measure by left and right invariance.
3. Both sides are the same space, the same density and the same action, written in the same coordinates; Z cancels the constant e^{−β|P⁺|}.
4. Transport of structure, using 1.
5. E and ι are given by the signed variables, and ∂ by the words. Vertices are recovered as classes of edge ends under the relation "consecutive in some word": at a vertex of Λ the eight edge ends ±μ̂ are pairwise linked through plaquettes whenever μ ≠ ν, and this relation is connected, so each vertex is one class and distinct vertices give distinct classes. ∎

**Theorem 1.6 (gauge-invariant observables; BEWIESEN, all compact G).**
1. **Spin networks.** Let 𝔼_𝒢 f := ∫_𝒢 f(g·U) dg. The gauge-invariant continuous functions C(𝒜)^𝒢 are the uniform closure of the span of the functions 𝔼_𝒢 m, where m ranges over products of matrix coefficients of irreducible representations in the edge variables. Each 𝔼_𝒢 m is a spin network: the matrix indices at every vertex are contracted with an invariant tensor of the representations meeting there.
2. **Tree reduction.** If K is connected and T ⊆ E⁺ is a spanning tree, then 𝒜(K)/𝒢(K) ≅ G^{b₁}/Ad G with b₁ = |E⁺| − |V| + 1, and for every f ∈ L¹(𝒜)^𝒢,

   ∫ f ∏_{e∈E⁺} dU_e = ∫ f|_{U_T ≡ 1} ∏_{e∈E⁺∖T} dU_e.

*Proof.*
1. By Peter–Weyl, products of matrix coefficients span a dense subalgebra of C(G^{E⁺}). 𝔼_𝒢 is a sup-norm contraction and a projection onto C(𝒜)^𝒢, so it maps a dense set onto a dense set. The integral over g_v of the product of the representation matrices meeting at v is the projector onto the invariant subspace of their tensor product; expanding it in a basis of invariant tensors gives the contraction.
2. Pick a leaf-to-root order of T. For a leaf edge e with leaf vertex v, substitute the gauge transformation g_v = U_e (for s(e) ≠ v; otherwise U_e⁻¹) in the remaining integration variables. By invariance of f and of Haar measure the integrand becomes f|_{U_e = 1}, independent of U_e, and ∫ dU_e = 1. Repeat. The residual gauge group is the constant G, acting by simultaneous conjugation on the b₁ remaining variables. ∎

Wilson loops χ_λ(U_γ) are the spin networks supported on one cycle. Part 1 is the precise form of "the gauge-invariant observables are generated by holonomies"; it does not assert that single-loop traces in ρ alone separate orbits for every G.

## 2. Transfer operator and the finite-lattice gap

Write Λ = Λ_{a,L}, time direction 4, spatial slice Σ with spatial edges E_Σ⁺ (|E_Σ⁺| = 3L³) and spatial plaquettes P_Σ⁺.

**Definition 2.1.** On ℋ_L := L²(G^{E_Σ⁺})^{𝒢(Σ)} define, in temporal gauge,

(T ψ)(U) = ∫ e^{−V(U)/2} ∏_{e∈E_Σ⁺} w_β(U_e U′_e⁻¹) e^{−V(U′)/2} ψ(U′) ∏ dU′_e,  V(U) = β Σ_{p∈P_Σ⁺} (1 − Re χ(U_p)/N),

followed by the projection onto 𝒢(Σ)-invariant functions. Let λ₀ ≥ λ₁ ≥ … be its eigenvalues and

m_lat(β, L) := −log(λ₁/λ₀) ∈ (0, ∞].

**Theorem 2.2 (finite lattices always have a gap; BEWIESEN for all compact G; the identification with correlation decay is BEDINGT BEWIESEN on [OSe, Lü]).**
1. T is self-adjoint, compact and positive semidefinite.
2. λ₀ > 0 is a simple eigenvalue with a strictly positive eigenfunction Ω. Hence m_lat(β, L) > 0 for every β ≥ 0 and every finite L.
3. [OSe, Lü] For gauge-invariant F, H supported in one time slice, ⟨F̄ · τ_n H⟩ − ⟨F̄⟩⟨H⟩ on the lattice with infinite time extent equals (F̂Ω^⊥, (T/λ₀)ⁿ ĤΩ^⊥). Hence |⟨F̄ τ_n H⟩ − ⟨F̄⟩⟨H⟩| ≤ ‖F‖₂‖H‖₂ e^{−n·m_lat}, and the rate is attained on a dense set. The measure is reflection positive for link and site reflections.

*Proof of 1 and 2.*
- The kernel is continuous, real, symmetric and strictly positive on a compact space. So T is Hilbert–Schmidt and self-adjoint.
- Positivity: T = M K M with M multiplication by e^{−V/2} and K convolution on the group G^{E_Σ⁺} by ∏_e w_β(U_e). Now e^{β Re χ/N} = Σ_n (β/N)ⁿ (Re χ)ⁿ/n!, and (Re χ)ⁿ = 2^{−n}(χ + χ̄)ⁿ is 2^{−n} times the character of (ρ ⊕ ρ̄)^{⊗n}. So every c_λ(w_β) ≥ 0, K ≥ 0 and T ≥ 0. The gauge projection commutes with T.
- A compact operator with strictly positive continuous kernel is positivity improving, so its top eigenvalue is simple with a strictly positive eigenfunction (Jentzsch). Ω is gauge invariant because the kernel is invariant and the eigenvalue is simple. ∎

**Consequence.** Positivity of the gap on a finite lattice is free. The whole problem is uniformity in L and the rate in a. This is what OBL-1 and OBL-Ω below state.

## 3. The four graph operations

Each operation is defined on Yang–Mills graphs Y = (K, G, w). "Exact" means: there is a stated map of observables under which all listed expectations agree. All proofs hold for all compact G.

### 3.1 O1 — Reorder

**Proposition 3.1 (BEWIESEN).** The following leave (𝒜, μ_Y, 𝒢) and every expectation unchanged: relabelling by a cellular automorphism; changing E⁺, P⁺ and base points; changing the order of integration. If the automorphism commutes with the reflection θ and the time translation, then reflection positivity and the spectrum of T are unchanged.

*Proof.* Theorem 1.5 (1, 4) and Fubini (bounded integrand, finite measure). ∎

**Counterexample 3.2 (WIDERLEGT: reordering inside a holonomy).** A non-cyclic permutation of the edges of a path does not preserve holonomy classes for non-abelian G. In S₃ with the 2-dimensional character, a = (12), b = (23), c = (123): χ(abc) ≠ χ(acb) (check (i)). For abelian G every permutation is admissible. So "reorder" transfers exactly as: permutations of cells and of integration order, not of factors along a path.

### 3.2 O2 — Relink

**Proposition 3.3 (gauge and slide moves; BEWIESEN).**
- (a) A gauge transformation is a relinking of local frames; it preserves μ_Y and every gauge-invariant expectation.
- (b) **Edge slide.** For an edge e and any path γ from t(e) to a vertex v that avoids e, the substitution U_e ↦ U_e U_γ, with e re-attached to end at v, is a homeomorphism 𝒜(K) → 𝒜(K′) preserving ∏dU and mapping each closed holonomy to the holonomy of the correspondingly re-routed loop. Expectations of gauge-invariant functions agree under this dictionary.
- (b′) The slide preserves reflection positivity as a property of the expectation functional. The transfer-operator form of Def. 2.1 survives only if the slide commutes with θ and with time translation.

*Proof.* (a) Theorem 1.5 (2). (b) Right invariance of Haar measure in U_e, with U_γ independent of U_e. (b′) Expectations are unchanged, so every inequality ⟨θF̄ · F⟩ ≥ 0 persists for the transported F; the factorised form uses θ-covariance of the coordinates. ∎

**Counterexample 3.4 (WIDERLEGT: re-attaching 2-cells).** Changing which cycles carry 2-cells changes the theory even when |V|, |E⁺|, |P⁺| and w are kept. Take one vertex, two loop edges a, b and one 2-cell.
- Attached along aba⁻¹b⁻¹ (torus): Z = ∫ w(aba⁻¹b⁻¹) = Σ_λ c_λ/d_λ.
- Attached along aa⁻¹bb⁻¹ (sphere with two tails): Z = w(1) = Σ_λ c_λ d_λ.

These differ whenever all c_λ ≥ 0 and c_λ > 0 for some λ with d_λ > 1; this holds for the Wilson weight on every non-abelian G (Thm 2.2) (check (d)). So relinking transfers exactly as gauge and slide moves, and not as free rewiring of incidences.

### 3.3 O3 — Extend

**Proposition 3.5 (edge subdivision and flat extension; BEWIESEN).**
- (a) Subdividing an edge e into e₁e₂ with a new vertex leaves all gauge-invariant expectations unchanged under U_e ↔ U_{e₁}U_{e₂}.
- (b) **Flat extension.** Add new vertices and edges, and for every new independent cycle c a 2-cell carrying the δ-measure at U_c = 1 (a "flat cell"). Contracting a spanning forest of the new edges (Thm 1.6.2) and integrating the δ's returns Y. All gauge-invariant expectations agree. The clique blow-up K[K_d] of PNP-001 is of this type exactly when all new cycles inside and between twin blocks carry flat cells.

*Proof.* (a) is the inverse of a tree-edge contraction. (b) After contracting the forest, each remaining new edge closes one new cycle and its δ-cell sets its variable to the holonomy of old edges. ∎

**Counterexample 3.6 (WIDERLEGT: blow-up without flat cells).** Double an edge e into parallel edges e, e′ with no cell on the bigon. Let γ be a loop through e and γ′ the same loop routed through e′. If the twins were equivalent, ⟨χ(U_γ) χ̄(U_{γ′})⟩ would equal ⟨|χ(U_γ)|²⟩ > 0. But U_{e′} is a Haar variable that occurs in no weight, and ∫ ρ(U) dU = 0, so ⟨χ(U_γ) χ̄(U_{γ′})⟩ = 0 (check (j)). The twin edges are not gauge twins. So the PNP-001 statement "twins are removed by the occupancy quotient" transfers only with the flat cells of 3.5(b).

**Proposition 3.7 (face subdivision in d = 2; BEWIESEN, with a refutation for the Wilson class).**
- (a) Splitting a 2-cell p by a new edge into p₁, p₂ with weights w₁, w₂ leaves all expectations of observables not involving the new edge unchanged iff w₁ ∗ w₂ = w, i.e. c_λ(w₁)c_λ(w₂)/d_λ = c_λ(w) for all λ.
- (b) The heat-kernel family is closed: h_s ∗ h_t = h_{s+t}.
- (c) **WIDERLEGT for the Wilson family (G = SU(2), small β).** There is no β′ with w_{β′} ∗ w_{β′} ∝ w_β.

*Proof.* (a) Integrate the new edge with the convolution identity. (b) c_λ(h_t) = d_λ e^{−tC₂(λ)/2}. (c) For SU(2), r_j := c_j/(d_j c₀) = I_{2j+1}(β)/I₁(β), with I_n the modified Bessel functions. By (a) the condition is r_j(β′)² = r_j(β) for all j. As β → 0, r_{1/2}(β) = β/4·(1+o(1)) and r_1(β) = β²/24·(1+o(1)). The j = ½ equation forces β′² = 4β(1+o(1)); then r_1(β′)² = β′⁴/576·(1+o(1)) = β²/36·(1+o(1)) ≠ r_1(β). ∎

### 3.4 O4 — Contract

There are two different contractions. They must not be confused.

**Theorem 3.8 (A: tree-edge contraction is gauge fixing; BEWIESEN).** Contracting a non-loop edge e (identify s(e) and t(e), delete e, shorten every ∂p through e) gives Y/e with: residual gauge group G^{V/e}; all closed holonomies preserved; and ⟨f⟩_Y = ⟨f|_{U_e=1}⟩_{Y/e} for all gauge-invariant f. Reflection positivity, all correlation functions, the spectrum of T and m_lat are unchanged. Contracting all temporal edges is the temporal gauge of Def. 2.1.

*Proof.* Theorem 1.6 (2) for one edge. ∎

So contraction A is exact and changes nothing. It is not a renormalisation.

**Theorem 3.9 (B: integrating an edge; BEWIESEN).** Let e ∈ E⁺ lie in the cells p₁, …, p_n, oriented so that U_{∂p_i} = U_e S_i with staples S_i. The marginal of μ_Y on the remaining edges has density

∏_{p∌e} w(U_{∂p}) · Φ(S₁, …, S_n),  Φ(S) := ∫ ∏_{i=1}^{n} w(U S_i) dU.

1. Φ is gauge invariant. All expectations of observables that do not involve U_e are unchanged, and so are reflection positivity and every decay rate, as statements about those observables.
2. **d = 2 (Migdal closure).** n = 2 and Φ(S₁, S₂) = (w ∗ w)(S₁⁻¹S₂) = Σ_λ (c_λ²/d_λ) χ_λ(S₁⁻¹S₂): the two cells merge into one cell of the same type. On character coefficients the contraction is c_λ/d_λ ↦ (c_λ/d_λ)².
3. **d ≥ 3 (non-closure).** Let G = SU(2), w = w_β, K the d-dimensional lattice with L ≥ 4. Then n = 2(d−1) ≥ 4 and, for all β > 0 outside a discrete set (in particular for all sufficiently small β), there are **no** class functions φ_{ij} with

   log Φ(S₁, …, S_n) = Σ_{i<j} φ_{ij}(S_i⁻¹S_j).

   That is, the contracted theory is not a Yang–Mills graph on the complex whose 2-cells are the pairwise glued cells; it carries a genuine interaction among at least four staples (12 edges).

*Proof.*
1. Φ(gS₁h, …, gS_nh) = ∫∏w(UgS_ih) dU = ∫∏w(hUg·S_i) dU = Φ(S), by conjugation invariance of w and invariance of Haar measure; these are the gauge transformations at the two ends of e. Marginals preserve expectations of functions of the remaining variables.
2. The convolution identity.
3. Regard S₁, …, S_n as independent Haar variables (the staples of distinct plaquettes are products over disjoint edge sets, so every value in Gⁿ occurs). In L²(Gⁿ) use the ANOVA decomposition f = Σ_{R⊆[n]} P_R f, where P_R f depends on (S_i)_{i∈R} and integrates to 0 in each of them. A sum of functions of pairs has P_R = 0 for |R| ≥ 3.
   - With X_i := ½ tr(U S_i) and Y := Σ_i X_i we have Φ = e^{−nβ}·𝔼_U e^{βY}, so log Φ = −nβ + Σ_{k≥1} (βᵏ/k!) κ_k(Y), with κ_k the cumulants in U.
   - Take R = {1,2,3,4}. A joint cumulant κ(X_{i₁}, …, X_{i_k}) involving fewer than four distinct indices of R, or only indices of R with k < 4, has P_R = 0. So P_R log Φ = β⁴ P_R κ(X₁,X₂,X₃,X₄) + O(β⁵).
   - κ(X₁,…,X₄) = 𝔼[X₁X₂X₃X₄] − 𝔼[X₁X₂]𝔼[X₃X₄] − 𝔼[X₁X₃]𝔼[X₂X₄] − 𝔼[X₁X₄]𝔼[X₂X₃], since odd moments vanish. Each term integrates to 0 over any single S_i, because ∫ tr(US_i) dS_i = 0. Hence P_R κ = κ.
   - At S₁ = … = S₄ = 1: κ = κ₄(½ tr U) = (1/16)(𝔼(tr U)⁴ − 3(𝔼(tr U)²)²) = (2 − 3)/16 = −1/16 ≠ 0 (tr U is semicircle-distributed under Haar measure on SU(2), with moments 1, 2, 5). By continuity κ ≠ 0 in L².
   - So P_R log Φ ≠ 0 for small β > 0. The map β ↦ P_R log Φ is real-analytic into L², so its zero set in (0, ∞) is discrete. ∎

**Remarks on 3.9.3.**
- The same argument applies whenever some cumulant κ_k(Re χ/N) with 3 ≤ k ≤ 2(d−1) is non-zero. For d = 4 this covers SU(N), 2 ≤ N ≤ 6 (first non-Gaussian moment at order N, from the ε-invariant). For SU(N), N ≥ 7, and for the other simple groups the low moments of Re χ are Gaussian and the leading-order argument does not decide; this is OBL-7 (expected true, not needed for the main line).
- For G = ℤ₂ in d = 4 the marginal is cosh(β Σ_i a_i), a_i = ±1, and the coefficient of a₁⋯a₆ in its logarithm is 2⁻⁶ Σ_k (−1)ᵏ C(6,k) log cosh(β(6−2k)) = 16β⁶ + O(β⁸) ≠ 0 (check (e)).

**Corollary 3.10 (conservation; BEWIESEN).** Recursive contraction B, combined with relinking 3.3(b) to keep coarse edges, is an exact renormalisation transformation: all expectations of retained observables are preserved at every step. In d = 2 it stays inside the one-cell class and is solved in closed form (§4). In d ≥ 3 it leaves every class of nearest-cell actions after one step (3.9.3), and the generated interactions grow in range and order at every iteration. Exactness therefore moves the whole difficulty into bounding the generated effective actions uniformly in the number of steps (OBL-6). This is the gauge-theory counterpart of PNP-001 T268.3: the composition law is exact and free; the cost is in the evaluation.

**Proposition 3.11 (gap covariance; BEDINGT BEWIESEN on Thm 2.2.3).** If a contraction retains the observables of the sublattice bΛ (b ∈ ℕ), then the decay rate of retained correlations in coarse lattice units is b·m_lat, unless the first excited eigenvector of T is orthogonal to the cyclic subspace of the retained algebra, in which case it is larger. In physical units the rate is unchanged. Hence OBL-Ω is equivalent to a uniform lower bound on the unit-scale gap of the effective theories obtained after log_b(1/a) steps.

*Proof.* A separation of n coarse steps is bn fine steps; apply the spectral representation of Thm 2.2.3 to the retained observables. ∎

### 3.5 Summary table

| Operation | Gauge invariance | Holonomy | Measure | Reflection positivity | Correlations | Spectrum / gap |
|---|---|---|---|---|---|---|
| O1 cell relabelling, integration order | yes | yes | yes | yes if θ-covariant | yes | yes |
| O1 permuting edges inside a path | — | **no** (3.2) | — | — | — | — |
| O2 gauge move, edge slide | yes | yes (re-routed) | yes | as functional: yes; operator form only if θ-covariant | yes | yes |
| O2 re-attaching 2-cells | yes | changed | changed | — | **no** (3.4) | **no** |
| O3 edge subdivision, flat extension | yes | yes | yes | yes | yes | yes |
| O3 blow-up without flat cells | yes | — | changed | — | **no** (3.6) | — |
| O3 face subdivision, d = 2 | yes | yes | iff w₁∗w₂ = w | yes | yes | yes; Wilson class **not** closed (3.7c) |
| O4-A tree-edge contraction | yes (residual) | yes | yes | yes | yes | yes |
| O4-B edge integration | yes | retained loops | marginal | yes (retained) | yes (retained) | rate ×b per step (3.11); class closed iff d = 2 (3.9) |

Every "yes" is proved in the cited statement; every "no" has the cited counterexample.

## 4. Dimension two: the contraction solves the theory

**Theorem 4.1 (d = 2, all compact G, all weights; BEWIESEN).** On the cylinder with spatial circle of L edges, ℋ_L = L²(G)^{Ad}, the characters χ_λ are eigenvectors of T with eigenvalues (c_λ/d_λ)^L, and

m_lat(L) = L · min_{λ≠0} log( c₀ d_λ / |c_λ| ) > 0.

*Proof.* Contract the L cells of a time step into one cell of area L (3.9.2): the kernel between holonomies V, V′ is Σ_λ (c_λ/d_λ)^L χ_λ(V)χ̄_λ(V′). Strict positivity: |c_λ| = |∫ w χ̄_λ| < d_λ ∫ w = d_λ c₀ for λ ≠ 0, because w > 0 and |χ_λ| < d_λ on a set of positive measure. ∎

**Corollary 4.2 (the analogue of OBL-Ω holds in d = 2; BEWIESEN for the heat-kernel weight).** Take w = h_t with t = g²a² and fixed physical length ℓ = La. Then for all a:

m_lat/a = (g²/2) · C₂^{min} · ℓ,  C₂^{min} := min_{λ≠0} C₂(λ) > 0.

So the physical gap is independent of a and strictly positive.

This is the model case of "recursive contraction = controlled renormalisation": the flow c_λ/d_λ ↦ (c_λ/d_λ)² is explicit. It uses n = 2, i.e. d = 2, in an essential way (3.9.3). The d = 2 theory has no local degrees of freedom, and the gap grows with ℓ; it gives no information on d = 4.

## 5. The central obligation OBL-Ω

### 5.1 Exact formulation

A **continuum trajectory** is a sequence (a_n, L_n, β_n) with a_n → 0, L_n a_n → ∞. The order's formula reads, with m_lat from Def. 2.1:

**OBL-Ω.** ∃ c_G > 0: liminf_n m_lat(β_n, L_n)/a_n ≥ c_G.

Corrections to the formula as stated in the order:
- it must name the coupling β_n; m_lat depends on (β, L), not on a;
- it must be read with L_n a_n → ∞ (infinite physical volume);
- by Prop. 5.1 it is not sufficient, and an upper bound is needed as well.

**Proposition 5.1 (OBL-Ω alone is satisfied by a trivial limit; BEDINGT BEWIESEN on the strong-coupling expansion [OSe]).** There is β₀(G) > 0 such that for β < β₀, inf_L m_lat(β, L) =: m(β) > 0. Hence for constant β_n = β < β₀, m_lat/a_n → ∞, OBL-Ω holds with every c_G, and every truncated correlation of bounded lattice observables at fixed positive physical separation x is bounded by C e^{−m(β)|x|/a_n} → 0. The limit has no correlations at positive distance.

So OBL-Ω must be accompanied by non-triviality, which forces β_n → ∞ (weak coupling), outside the region of [OSe].

### 5.2 What turns the bound into a physical mass gap

Let 𝒪 be a finite family of gauge-invariant local lattice fields (for example renormalised plaquette fields Z(a)·a⁻⁴(1 − Re χ(U_p)/N) − const), and S_n^{(k)} their k-point functions on (a_n, L_n, β_n), as distributions on ℝ^{4k} at non-coinciding points.

- **(H1) Convergence.** S_n^{(k)} → S^{(k)} for all k (possibly along a subsequence), with bounds uniform in n of the type required by the Osterwalder–Schrader regularity condition [OS2].
- **(H2) Euclidean invariance.** The S^{(k)} are invariant under SO(4) and translations (the lattice gives the hypercubic group only).
- **(H3) Uniform clustering.** For all polynomials F, H in the smeared fields supported at positive times: |⟨θF̄ · τ_s H⟩_n − ⟨θF̄⟩_n⟨H⟩_n| ≤ C_{F,H} e^{−c s} for all physical times s ≥ s₀, uniformly in n, with c > 0.
- **(H4) Non-triviality.** Some truncated S^{(k)}, k ≥ 2, is non-zero at non-coinciding points; for the Clay statement the limit must not be a generalised free field.

**Theorem 5.2 (reduction; BEDINGT BEWIESEN on the reconstruction theorem [OS1, OS2] and Thm 2.2.3).** Assume (H1)–(H4). Then:
1. The S^{(k)} are reflection positive. (No hypothesis needed: lattice reflection positivity is a closed condition under H1.)
2. There are a Hilbert space ℋ, a vacuum Ω, a self-adjoint H ≥ 0 and Wightman fields with Schwinger functions S^{(k)}.
3. spec(H) ⊆ {0} ∪ [c, ∞) on the cyclic subspace, and the vacuum is unique. That is, Δ ≥ c > 0.
4. OBL-Ω with constant c_G implies (H3) with c = c_G and C_{F,H} = sup_n ‖F‖_n‖H‖_n, which is finite under (H1).

Hence the weakest sufficient combination found is:

**(H1) + (H2) + (H4) + OBL-Ω.**

*Proof.*
1. ⟨θF̄ · F⟩_n ≥ 0 for every n and every F supported at positive times (Thm 2.2.3); pass to the limit.
2. [OS1, OS2] under H1, H2 and 1.
3. For Ψ = φ(f)Ω − ⟨Ω, φ(f)Ω⟩Ω with f supported at positive times, the spectral measure ν_Ψ of H satisfies ∫ e^{−sλ} dν_Ψ(λ) ≤ C e^{−cs} for s ≥ s₀ by (H3) and (H1). If ν_Ψ([0, c−ε]) = δ > 0 then the left side is ≥ δ e^{−s(c−ε)}, which exceeds C e^{−cs} for large s. So ν_Ψ([0, c)) = 0. The same holds for Ψ = FΩ − ⟨Ω, FΩ⟩Ω with F any polynomial as in (H3); these span a dense subspace of Ω^⊥ in the cyclic subspace. Uniqueness of the vacuum is the case λ = 0.
4. Thm 2.2.3 with s = n a_n and m_lat ≥ c_G a_n eventually. ∎

Not covered by Theorem 5.2 and required by [JW]: that the limit is a Yang–Mills theory in the sense of the problem statement (agreement with perturbative short-distance behaviour, asymptotic freedom), and existence for every compact simple G. These are recorded as part of OBL-5.

### 5.3 The first barrier

**OBL-1 (L-uniform gap at fixed lattice spacing).** For d = 4 and G = SU(2): for every β > 0, inf_L m_lat(β, L) > 0.

- Proved for β < β₀ [OSe]. Proved for all β in d = 2 (Thm 4.1).
- OBL-1 is necessary for the target route: OBL-Ω along a trajectory with β_n → ∞ gives m_lat(β_n, L_n) > c_G a_n > 0 at arbitrarily large L_n for those β_n.
- It contains no continuum limit, no renormalisation and no rate. It is the weakest unproved statement on the route.

**Theorem 5.3 (group-agnostic barrier; BEDINGT BEWIESEN on [FS]).** For G = U(1), d = 4, Wilson weight and β large, the lattice theory is in a massless phase: gauge-invariant field correlations do not decay exponentially [FS; G]. Consequently:
1. The statement "for every compact G and every β, inf_L m_lat(β, L) > 0 in d = 4" is false.
2. Every result of §1–§3 holds verbatim for G = U(1). So no argument that uses only §1–§3 (exact reorder, relink, extend and contract identities, and reflection positivity) can prove OBL-1.
3. Likewise every such argument is dimension-agnostic, and must fail to distinguish d = 4 from the solved d = 2 only through 3.9.3; the proof of OBL-1 has to enter through the generated multi-staple interactions.

*Proof.* 1 is [FS]. 2: all statements of §1–§3 are marked "(all compact G)" or use only Haar measure and class functions. 3: Theorem 3.9. ∎

**Where the literature stops (BEDINGT on the cited papers; bibliographic data verified 2026-12-02, contents cited from memory except where a URL is given in `literature/SOURCES.md`).**
- [OSe]: lattice theory, reflection positivity, convergent strong-coupling expansion ⇒ gap and area law for β < β₀.
- [B1–B4] Bałaban: block-averaging renormalisation group for lattice gauge theories in d = 3, 4 with small-field/large-field decomposition; ultraviolet stability, i.e. bounds on the partition function uniform in a on a torus of fixed physical size. Not obtained there: expectations of observables (H1), infinite volume, (H2), any gap bound.
- No result gives OBL-1 at one β ≥ β₀ in d = 4 for a non-abelian G.

**The first barrier that cannot be overcome with present means (precise statement).** After exact contraction down to the unit physical scale (Cor. 3.10, Prop. 3.11), the effective theory has coupling of order one and interactions of all orders and ranges. A uniform gap for it needs a mechanism that (i) is non-abelian (5.3.2), (ii) is specific to the generated multi-staple terms (5.3.3), and (iii) works with no small parameter: strong-coupling expansions need β < β₀, and Bałaban's bounds need small effective coupling and stop at the scale where it ceases to be small. OBL-1 is the smallest statement beyond this barrier.

## 6. Register of open obligations

| Key | Statement | Status | Depends on |
|---|---|---|---|
| OBL-Ω | liminf m_lat(β_n, L_n)/a_n ≥ c_G > 0 on a trajectory with β_n → ∞, L_n a_n → ∞ | OFFEN | OBL-1, OBL-6 |
| OBL-1 | d = 4, SU(2): inf_L m_lat(β, L) > 0 for every β | OFFEN (first barrier) | — |
| OBL-2 | upper bound: limsup m_lat/a_n < ∞ on the same trajectory (scaling) | OFFEN | OBL-6 |
| OBL-3 | (H1): existence and regularity of continuum Schwinger functions of gauge-invariant fields, infinite volume | OFFEN | OBL-6 |
| OBL-4 | (H2): SO(4) invariance of the limit | OFFEN | OBL-3 |
| OBL-5 | (H4) and identification as Yang–Mills in the sense of [JW], for every compact simple G | OFFEN | OBL-3 |
| OBL-6 | uniform bounds on the effective actions generated by recursive contraction B (all steps, observables included) | OFFEN | — |
| OBL-7 | non-closure 3.9.3 for every compact simple G and every β | OFFEN (minor) | — |
| OBL-8 | Thm 2.2.3 and Thm 5.2 re-derived inside the programme instead of cited | OFFEN (bookkeeping) | — |

## 7. Result

**Proved here:** exact and lossless graph representation of Wilson's theory (1.5); spin-network generation and tree reduction (1.6); positivity of the gap on every finite lattice (2.2); a complete decision of the four operations with proofs and counterexamples (§3); non-closure of edge contraction in d ≥ 3 for SU(2) (3.9.3); the solved case d = 2 including the analogue of OBL-Ω (4.1, 4.2); insufficiency of OBL-Ω alone (5.1); the reduction to (H1) + (H2) + (H4) + OBL-Ω (5.2); the group-agnostic barrier (5.3).

**Not proved:** OBL-1 and everything depending on it. **The existence of four-dimensional Yang–Mills theory with a mass gap is NOT established.**

## References

- [JW] A. Jaffe, E. Witten, *Quantum Yang–Mills Theory*, Clay Mathematics Institute problem description (2000).
- [W] K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974) 2445–2459.
- [OS1] K. Osterwalder, R. Schrader, *Axioms for Euclidean Green's functions*, Commun. Math. Phys. 31 (1973) 83–112.
- [OS2] K. Osterwalder, R. Schrader, *Axioms for Euclidean Green's functions II*, Commun. Math. Phys. 42 (1975) 281–305.
- [OSe] K. Osterwalder, E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978) 440–471.
- [Lü] M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977) 283–292.
- [B1] T. Bałaban, *Renormalization group approach to lattice gauge field theories I*, Commun. Math. Phys. 109 (1987) 249–301.
- [B2] T. Bałaban, *Renormalization group approach to lattice gauge field theories II*, Commun. Math. Phys. 116 (1988) 1–22.
- [B3] T. Bałaban, *Large field renormalization I*, Commun. Math. Phys. 122 (1989) 175–202.
- [B4] T. Bałaban, *Large field renormalization II*, Commun. Math. Phys. 122 (1989) 355–392.
- [FS] J. Fröhlich, T. Spencer, *Massless phases and symmetry restoration in abelian gauge theories and spin systems*, Commun. Math. Phys. 83 (1982) 411–454.
- [G] A. Guth, *Existence proof of a nonconfining phase in four-dimensional U(1) lattice gauge theory*, Phys. Rev. D 21 (1980) 2291–2307.
- [M] A. A. Migdal, *Recursion equations in gauge field theories*, Sov. Phys. JETP 42 (1975) 413–418.
