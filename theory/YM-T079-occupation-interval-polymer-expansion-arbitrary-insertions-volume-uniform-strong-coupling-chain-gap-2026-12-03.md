# YM-T079 — Occupation-interval polymer expansion, arbitrary insertions, volume-uniform strong-coupling chain gap

Date: 2026-12-03. Input: owner derivation (occupation-interval polymers, electric term absorbed into H_D).
Author of this file: Claude (referee + proof of factorisation and spectral transfer). Independent referee: pending (G7).

## 0. Setting and hypotheses

Chain of L sites (open or periodic, L ≥ 3 if periodic), site space L²(SU(2)) (or its admissible subspace),
x_i = ½ tr U_i (multiplication, ‖x_i‖ = 1, ∫x² dU = 1/4, ∫x dU = 0), p_i = projection onto constants, q_i = I − p_i,
α = g²/(2a), β = 2/(g²a), μ = 2α·(3/4) = 3g²/(4a), λ = μ − β, z = β²/4.

    H_L = H_el − β Σ_i x_i.

The definition of H_el of the owner's chain operator is **not in the ledger**. Everything below is proved under:

- (H1) H_el ⪰ μ Σ_i q_i (owner: from H_el ⪰ 2αΣC_i and C ≥ 3/4 on q).
- (H2) [H_el, p_i] = 0 for all i (holds whenever H_el is built from left/right generators, which preserve every j-sector).
- (H3) **Locality on occupation:** H_el = Σ_i h_i + Σ_{⟨ij⟩} h_ij (nearest neighbours) with h_i p_i = p_i h_i = 0 and
  h_ij (p_i ⊗ I) = (p_i ⊗ I) h_ij = 0 (same for p_j). In words: an unoccupied site carries no electric energy and no coupling.

**Warning (G6, important).** (H3) FAILS for the Kogut–Susskind ladder in maximal-tree gauge. With all bottom links and rungs in the tree,
the Gauss law gives E_{b_z} = −Σ_{y≤z}(ℓ_y + r_{y−1}). For an unoccupied site z between occupied sites y < z < x, E_{b_z}² contains
|G_y|², with G_y = ℓ_y + r_y. This is the electric flux of the gauge-invariant loop tr(U_y h U_x h⁻¹), carried on the bottom links of
unoccupied plaquettes. In that geometry, occupation has to be link (flux) based: polymers must contain the flux path, and two
clusters then interact at any distance through flux. The repair is plausible (flux costs ≥ Casimir per link, i.e. extra decay
e^{−c·dist}) but NOT done here. Before this result is used for a concrete geometry, H_el of the chain operator has to go into the ledger
and (H3) has to be checked.

## 1. Referee of the owner derivation

| item | verdict |
|---|---|
| ‖φ^{(b)}‖ = 2β/(3α) = 8/(3g⁴), factor 8; β/μ = 8/(3g⁴) | correct (α = g²/(2a)) |
| H_el ⪰ μΣq_i | correct given (H1) |
| p x p = 0, ‖β q x p‖ = β/2 | correct (∫x = 0, ∫x² = 1/4) |
| H_D := H_el − βΣ q_i x_i q_i ⪰ λΣ q_i, [H_D, p_i] = 0 | correct (q x q ⪯ ‖x‖ q, plus (H2)) |
| interval majorant z e^{−λu}, cluster majorant z^k e^{−λΣu} | correct **as a norm bound**. The exact cluster weight is an operator-valued time-ordered product; under (H3) it is a scalar, see §2 |
| neighbourhood integral 3z(l/λ + 1/λ²) | correct (3 sites, time-overlap measure l + u) |
| weighted KP with A = 1 + λl/8, B = λl/4, condition z ≤ λ²/(48e²) | the condition is **sufficient but the tree step is not derived**. As written, B(I) = λl/4 → 0 for l → 0 is not compatible with a positive integral. Replaced by Lemma 3.1, which proves the stronger z ≤ λ²/(24e) |
| g⁴ ≥ 32 | correct as a sufficient condition. Exact thresholds: 384-form g⁴ ≥ 28.79, e²-form g⁴ ≥ 27.78, Lemma 3.1 g⁴ ≥ 13.44 |

## 2. Exact connected-component factorisation (BEWIESEN under H1–H3)

Write V = Σ_i (V_i⁺ + V_i⁻), V_i⁺ = −β q_i x_i p_i (creation), V_i⁻ = −β p_i x_i q_i (annihilation). Then H = H_D + V, with V bounded
(‖V‖ ≤ Lβ). The Dyson series for e^{−T(H_D+V)} converges in norm. Because V has no q→q part, the history of every site alternates
p, q, p, …. A Dyson term is therefore a finite family of **occupation intervals** I = (i, s, u), each opened by one V⁺ and closed by one V⁻.
Intervals may also be cut by the time boundary; see §4.

Relation: I ~ J if they lie on the same or neighbouring sites and their time intervals overlap. A **cluster** is a ~-connected component.

**Lemma 2.1.** For reference boundary states Ω₀ = ⊗_i 1_i at times 0 and T,

    ⟨Ω₀, e^{−TH} Ω₀⟩ = Σ_{families of pairwise compatible clusters} Π_γ w(γ),
    w(γ) = ⟨1_{supp γ}, 𝒯 Π (events of γ, e^{−s H_D^{(γ)}}) 1_{supp γ}⟩   (scalar),

where H_D^{(c)} is the restriction of H_D to the sector "exactly the sites of c occupied".

*Proof.*
1. On a time slab with occupation set S, (H3) gives H_D P_S = Σ_{c} H_D^{(c)} over the spatial components c of S.
2. These terms act on disjoint site sets, so they commute; unoccupied sites contribute 0 (h_i p_i = 0) and propagate trivially.
3. Every V-event acts on one site and belongs to exactly one cluster.
4. On an unoccupied site the state is the rank-one vector 1_i. Inserting p_i = |1_i⟩⟨1_i| at every unoccupied time splits each
   site history into scalar factors.
5. Two clusters on the same site are separated by such a p-insertion. Clusters on neighbouring sites that never overlap in time
   never meet a coupling h_ij, because h_ij vanishes when one site is in p.
6. Together, the time-ordered product is the product over clusters of the scalars w(γ). Clusters are compatible exactly when they
   are not ~-connected. ∎

Free cuts: an open chain has fewer neighbours, so every bound below holds with 3 replaced by ≤ 3. Time boundaries with Ω₀ allow
no interval to cross them.

**Lemma 2.2 (activity).** |w(γ)| ≤ Π_{I∈γ} z e^{−λ u_I}. *Proof:* each pair of events gives ‖V^±‖ ≤ β/2. On a slab,
‖e^{−sH_D^{(c)}}‖ ≤ e^{−λ|c|s} by (H1) and (H2). ∎

## 3. Convergence (BEWIESEN, continuum KP)

**Lemma 3.1.** Let ŵ(I) = z e^{−λ'u} on intervals (λ' > 0) and a(I) = ½ + λ'u/4. If z ≤ λ'²/(24e), then

    (i) Σ_{clusters γ ∋ J (rooted)} Π_{I∈γ} ŵ(I) e^{a(I)} ≤ ŵ(J) e^{2a(J)},
    (ii) ∫_{J~I} ŵ(J) e^{2a(J)} dJ ≤ a(I).

So the Kotecký–Preiss condition holds for clusters with weight a(γ) = Σ_{I∈γ} a(I). Ref.: Ueltschi, J. Math. Phys. 45 (2004),
continuous polymers; cited from memory, OBL-8.

*Proof.*
(ii): ∫_{J~I} = 3z e ∫_0^∞ (l+u) e^{−λ'u/2} du = 3ze(2l/λ' + 4/λ'²) ≤ ½ + λ'l/4. Comparing coefficients in l gives z ≤ λ'²/(24e).
The constant term gives z ≤ λ'²/(24e) as well, with equality at the choice a₀ = ½. That choice is optimal for the two-parameter
family a₀ + c₁λ'u: c₁ = 1/4 maximises c₁(1 − 2c₁).

(i): Every connected set has a spanning tree. So the left side is at most R(J), the generating function of rooted trees with
children J' ~ J and an exponential for unordered child sets: R(J) = ŵ(J)e^{a(J)} exp ∫_{J'~J} R(J') dJ'. The truncations
R_n increase in n. By induction R_n(J) ≤ ŵ e^{2a}, because by (ii) ∫ ŵ e^{2a} ≤ a(J). ∎

With λ' = λ the vacuum expansion converges for β/2 ≤ (μ−β)/√(24e), i.e. **g⁴ ≥ 8(1 + √(6e))/3 ≈ 13.44**.
This improves the owner's g⁴ ≥ 32 and implies the owner's condition.

## 4. Arbitrary insertions and spectral transfer (BEWIESEN under H1–H3)

Fix m ∈ (0, λ) with z ≤ (λ−m)²/(24e), i.e. m ≤ λ − √(6e)·β. Write e^{−λu} = e^{−mu} · e^{−(λ−m)u} and run Lemma 3.1 with λ' = λ − m.

**Vacuum.** Absolute convergence, uniform in T, gives log⟨Ω₀, e^{−TH}Ω₀⟩ = −T E* + B_T with B_T → B finite as T → ∞.
Here E* is a sum over clusters per unit time. Hence ⟨Ω₀, e^{−T(H−E*)}Ω₀⟩ → e^B > 0: the spectral measure of Ω₀ has an atom
c = e^B at E* and no mass below E*. Put Ω := P_{{E*}} Ω₀ / √c (nonzero).

**Insertions.** Let A be any bounded operator on the finite-volume Hilbert space (support up to all L sites, NOT restricted to
the cyclic space of Ω₀). Decompose A = Σ_{S',S''} P_{S'} A P_{S''} into 4^L occupation blocks. In the Dyson expansion of

    N_T(t) = ⟨Ω₀, e^{−TH} A* e^{−tH} A e^{−TH} Ω₀⟩,

an insertion opens or closes occupied sites. The resulting intervals carry one or zero factors β/2 and the decay e^{−λu}, without
a factor z at the inserted end. For arbitrary internal q-states this decay is again (H1)+(H2): **no low-energy eigenstate or
representation-tail bound is used.**

The clusters touching the insertion slab at time 0 (resp. t) form an insertion polymer. Its total weight is bounded by
C_A = ‖A‖ 4^L K^L with K = 1 + 2(1 + β/(2λ)) e^{a-terms}, finite for fixed L. The other clusters are vacuum clusters.
KP with insertions (Ueltschi, correlation version) gives:

    N_T(t) / ⟨Ω₀, e^{−(2T+t)H}Ω₀⟩ → ⟨AΩ, e^{−t(H−E*)} AΩ⟩     (T → ∞),
    |⟨AΩ, e^{−t(H−E*)} AΩ⟩ − |⟨Ω, AΩ⟩|²| ≤ C'_A e^{−m t}.

The truncated part consists of configurations in which a chain of clusters connects the two insertion slabs. A ~-connected chain
from time 0 to time t has time projections covering [0,t], so Σ u ≥ t. The tilted factor e^{−mΣu} ≤ e^{−mt} comes out, and the
remainder is KP-summable with λ − m.

**Theorem 4.1 (volume-uniform gap, chain, strong coupling).** Assume (H1)–(H3) and β ≤ (μ − β)/√(6e). Then for every L,
E* = E₀ is a simple eigenvalue of H_L with eigenvector Ω, and

    σ(H_L) ∩ (E₀, E₀ + m) = ∅,   m = μ − (1 + √(6e)) β = (3g²/4 − 2(1+√(6e))/g²)/a = (0.75 g² − 10.08/g²)/a,

uniformly in L and without any representation cutoff. m > 0 iff g⁴ > 13.44.

*Proof.* Take ψ ⊥ Ω arbitrary and A = |ψ⟩⟨Ω| (bounded). Then AΩ = ψ, ⟨Ω, AΩ⟩ = 0 and ⟨ψ, e^{−t(H−E*)}ψ⟩ ≤ C'_A e^{−mt}
for all t ≥ 0.
- Mass of the spectral measure μ_ψ below E* would make the left side grow, so there is none.
- Mass at E* would prevent decay, so there is none: ψ ⊥ Ω has no ground-state component, i.e. the ground state is simple.
- Mass in (E*, E* + m) would decay slower than e^{−mt}, so there is none (Laplace transform: ∫e^{−tE}dμ ≤ Ce^{−mt} ∀t ⇒ μ((0,m)) = 0).

Only m has to be uniform; C'_A may depend on L. ∎

## 5. Gates

- G1: closes the **strong-coupling sub-case of OBL-1/OBL-BRIDGE for chain operators satisfying (H3)**. Classical in spirit
  (Osterwalder–Seiler 1978 strong-coupling gap for lattice gauge theories, Euclidean). New here: a Hamiltonian chain version with an
  explicit constant, no cutoff, arbitrary insertions.
- G2: sufficient for this regime only.
- G4: holds verbatim for U(1) (x = cos θ, ∫x² = 1/2 changes constants). This is correct: compact U(1) is confined and gapped at
  strong coupling. No conflict.
- G5: **FAILS.** m·a ~ 0.75g² is not dimensional transmutation (scaling e^{−1/(2b₀g²)}). The region g⁴ > 13.4 does not contain g² = 1
  or the weak-coupling trajectory.
- G6: chain surrogate; (H3) fails for the tree-gauge KS ladder (§0). Real 4D requires link/flux occupations and plaquette events
  acting on 4 links.
- G8: energy origin = Casimir 3/4 of the first nontrivial representation (independent, not circular). It does not survive a → 0
  (G5).
- G10: no reduction. The full Hilbert space is used and eliminated states are controlled by (H1)+(H2).

## 6. Open

- OBL-T079-H3: put H_el of the chain operator into the ledger and check (H3). For the KS ladder, set up flux-occupation polymers.
- OBL-T079-REF: independent referee of §2 and §4 (G7), in particular the insertion-polymer constant C_A and the precise statement
  of Ueltschi's correlation theorem.
- The weak-coupling core OBL-BRIDGE is unchanged.

## 7. Owner reply (same day) on H3, and response

Owner: "the generators of an unoccupied site annihilate the constant state, so separated components do not interact".
- This is correct **if every electric term is built only from the generators of the sites it touches**, e.g.
  H_el = Σ_i α(C_i + C_{i+1} + 2ℓ_i·r_{i+1})-type nearest-neighbour bilinears. In that case (H3) holds and Theorem 4.1 applies directly.
- It is not sufficient in general. A tree-link electric field is fixed by the Gauss law as a **sum of generators of other sites**.
  KS ladder, maximal tree: E_{b_z} = −Σ_{y≤z}(ℓ_y + r_{y−1}). Take sites y < z < x with y, x in j = 1/2 and z in p.
  Choose the adjoint (spin-1) component of V_{1/2}⊗V̄_{1/2} at y and at x, coupled to a global singlet. Then |G_y|² = 2.
  Thus E_{b_z}² ⊇ |G_y|² = 2 ≠ 0 on an unoccupied site, and y and x interact through z.
  This is the gauge-invariant state tr(U_y h U_x h⁻¹) (a doubled flux line on the bottom links). Status: WIDERLEGT for that geometry,
  not for the owner chain if its H_el is nearest-neighbour in site generators.
- Decision needed: the explicit H_el of the chain operator, to settle (H3).
- The owner's KP form (A = 1+λl/8, B = λl/4, z ≤ λ²/(48e²)) is kept as a valid sufficient condition, because it is implied by
  Lemma 3.1. The tree step itself is proved by Lemma 3.1.
- The requested remaining task (arbitrary insertions, spanning components, explicit uniform gap) is §4 / Theorem 4.1:
  m = μ − (1+√(6e))β. Spanning components are the ~-connected chains from time 0 to time t (Σu ≥ t ⇒ e^{−mt}).
  The proof does not restrict to the cyclic space, and vacuum convergence alone is not used as the gap proof.

## 8. Status after T080 (2026-12-03, owner + referee)

- T079 is kept as a **conditional nearest-neighbour theorem**. It applies to H_el^loc = α[4ΣC_i − 2ΣT_{i,i+1}].
  - (H3) holds: T_{i,i+1} is a bilinear of the generators of sites i, i+1 and vanishes if either site is in p.
  - (H1) holds: |2T| ≤ C_i + C_{i+1}, so H_el^loc ⪰ 2αΣC_i.
- T079 does **not** apply to the complete tree-gauge KS ladder (T080 §1 obstruction, δE_flux = (g²/a)(j−i−1)).
- Insertion argument (§4) refereed via T080 §10: SOUND. Rank-one A = |ψ⟩⟨Ω| affects only C_A, not the rate.
- Clarification: run the expansion on the full tensor space L²(SU(2))^{⊗L}, where the site factorisation holds. The global-singlet
  subspace is invariant and contains Ω₀, so the gap restricts to it.
