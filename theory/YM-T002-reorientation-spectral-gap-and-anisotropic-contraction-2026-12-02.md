# YM-T002 — Reorientation on the spectral gap; anisotropic contraction (2026-12-02)

Labels as in YM-T001. Trigger: owner deep-research note of 2026-12-02. This file (i) records what was verified about the new external results, (ii) adjusts the obligation register, (iii) proves how the anisotropic regime of [Sh26] sits inside our contraction law, (iv) assesses the "operator certificate" route.

## 1. External state, as verified on 2026-12-02 (web search and abstract/HTML reading only)

| Claim | Verification | Used here as |
|---|---|---|
| OpenAI existence proof of 4D quantum Yang–Mills, Lean-formalised 16 Oct 2026; committee chaired by D. Gross with A. Jaffe | Confirmed by several secondary reports and by the committee's 4th statement (KITP, 25 Nov 2026). Excerpts: the Lean code is judged to establish existence; the original formal target was too weak and was strengthened; attribution of earlier work is criticised; Gross and Jaffe do not certify the claims; no journal review. Timeline disputed publicly (Buckmaster, Woit). | EXTERN BEHAUPTET. Not checked by us. Lean repository not read. |
| Mass gap not proved; infinite-volume limit only subsequential, uniqueness open | Confirmed in the reports of the committee statements | OFFEN |
| [SZZ23] Shen–Zhu–Zhu, CMP 400 (2023) 805–851: for SU(N), \|β\| < 1/(16(d−1)) (their normalisation S = Nβ Σ Re Tr) gives log-Sobolev, Poincaré, uniqueness of the infinite-volume lattice measure, exponential decay | Bibliography and condition confirmed; proofs not read | BEDINGT basis |
| [Sh26] H. Shen, arXiv:2611.39042 (28 Nov 2026), anisotropic lattice Yang–Mills | Theorem statements read from the arXiv HTML; proofs not readable (HTML truncated) | BEDINGT basis, preprint |

**[Sh26], statements as read.** SU(N), N ≥ 2, finite box with free boundary, dμ ∝ exp(N Σ_p β_p Re Tr Q_p) ∏ dH.
- Thm 1.1 (n = 3): β₁₂ < ∞ arbitrary, N² max(β₁₃, β₂₃) ≤ b*. Then |Cov(W_p, W_{p′})| ≤ C N² e^{−m d(p,p′)}, m = ½ log 2, constants independent of N, β₁₂ and the box.
- Thm 1.2 (n ≥ 4): the orientations (2a−1, 2a) may carry arbitrary finite couplings; all other orientations need N² β_r ≤ b*(n). Same bound, uniform in the box and all couplings.
- Thm 1.3 (n = 3, staggered pattern): half of the vertical plaquettes may also carry arbitrary couplings.
- Author's remark: "Our method does not seem to apply to the case that all β_p are large."
- Method (introduction only): replica/switching, spanning-tree integration of horizontal edges using solvability of 2D Yang–Mills, reduction to connection probabilities.

## 2. Consequences for the register

- OBL-3 (existence of continuum Schwinger functions), OBL-4 (Euclidean invariance) and the existence part of OBL-5 are reclassified **EXTERN BEHAUPTET**: YM-001 does not rebuild existence. New bookkeeping obligation OBL-10: read the Lean target statement and record exactly which objects, limits and axioms it provides.
- The spectral obligations are unchanged and now primary: OBL-1 (first barrier), OBL-Ω, OBL-2, OBL-6.
- New: OBL-9 below. New: OBL-11 (gap must be proved for the externally constructed theory or for a construction shown to coincide with it; with only subsequential infinite-volume limits, the bound must hold for every limit point, so a uniform-in-volume bound as in OBL-Ω is the right form).

Theorem 5.2 of YM-T001 stays valid and now reads: given the external existence result as (H1), (H2) and non-triviality, the only missing hypothesis is OBL-Ω (in the form (H3)) for that construction.

## 3. The anisotropic regime is exactly the closure domain of contraction B

Let n be the lattice dimension and R a set of orientations {i, j} ("large orientations"). Write K_R for the sub-complex of Λ containing all vertices and edges and only the plaquettes with orientation in R.

**Proposition 3.1 (BEWIESEN).** The following are equivalent:
1. every edge of Λ lies in at most two plaquettes of K_R;
2. R is a matching on {1, …, n} (no direction occurs in two orientations of R);
3. K_R is a disjoint union, over edges, of two-dimensional lattices (the planes parallel to the orientations in R) together with free edges.

In n = 3 the maximal such R is one orientation; in n = 4 it is a pair of complementary orientations such as {12, 34}. These are precisely the hypotheses of [Sh26] Thms 1.1 and 1.2.

*Proof.* An edge in direction i lies in two plaquettes of orientation {i, j} for each j with {i, j} ∈ R. So it lies in 2·deg_R(i) plaquettes of K_R, and 1 ⇔ deg_R ≤ 1 ⇔ 2. For 3: if R is a matching, an edge in direction i with partner j lies in exactly one plane parallel to {i, j}, and in no other plaquette of K_R; directions without partner give free edges. Conversely a disjoint union of 2D lattices has edge degree ≤ 2. ∎

**Theorem 3.2 (exact solution of the large sector; BEWIESEN, all compact G, all weights).** Let R be a matching and let all plaquettes outside R have weight 1 (coupling 0), with arbitrary weights w_r, r ∈ R. On a box with free boundary:
1. μ is the product, over the planes of K_R, of two-dimensional Yang–Mills measures, times Haar measure on the free edges.
2. In each plane the plaquette holonomies are independent, each with density w_r/c₀(w_r) with respect to Haar measure.
3. Hence Cov(F(U_p), H(U_{p′})) = 0 for all p ≠ p′ and all F, H, for every value of the large couplings.

*Proof.* 1: by Prop. 3.1.3 the weight factorises over planes with disjoint edge sets. 2: in one planar box choose a spanning tree T; by YM-T001 Thm 1.6.2 fix U_T = 1. The remaining b₁ = (number of plaquettes) edges and the plaquette holonomies determine each other by a triangular substitution (order the plaquettes so that each contains a non-tree edge not in the earlier ones), which preserves Haar measure. So the plaquette holonomies are independent Haar variables under ∏dU, and the density is ∏_p w_r(U_p). 3 follows. ∎

**Reading of the proof of [Sh26] (TeX source read 2026-12-02: §2–§3 in full, §4–§7 not).** The proof has three steps.
1. Replica pair and an FK-type marking: each small plaquette r is marked with conditional probability 1 − e^{−t_r(2+X¹_r+X²_r)} ≤ q := 1 − e^{−4N² max β_small}. Given the marked set, the density contains only large weights and the marks.
2. In each plane of K_R, every large plaquette that can be reached from the outside of the box without crossing an edge of a marked or observed plaquette is integrated away along a dual spanning tree; each integration gives the constant ∫ w, because the integrated edge occurs in exactly one remaining weight.
3. The surviving factors lie in boxes around the clusters of marks; exchanging the two replicas on the boxes of p's cluster flips the sign of the integrand unless p and p′ are connected. So |Cov| ≤ 2·P(p ↔ p′), and a Peierls count finishes.

**Corollary 3.3 (BEWIESEN from the proof as read).**
- (a) Step 2 is a sequence of elementary collapses of the 2-complex K_R: remove a plaquette together with an edge that lies in no other remaining plaquette. It is contraction B restricted to edges of current degree 1, where it returns a constant.
- (b) The argument uses only invariance of Haar measure and |Re χ| ≤ N. It is group-agnostic: it holds verbatim for every compact G, including U(1) and finite groups. So [Sh26] does not touch the non-abelian barrier of YM-T001 Thm 5.3. This settles the question left open in the first version of this file.

**Correction (2026-12-02, same day).** The first version of this file claimed that beyond matchings "contraction B leaves the cell class, and the unperturbed sector is itself a 3-dimensional-type problem". That is WIDERLEGT: degree-4 edges need not be integrated. For n = 3 and R = {12, 23} the complex K_R is Grid₁₃ × Path₂ (the edges in directions 1 and 3 form a planar grid graph, times the direction-2 path), and it collapses completely through the direction-1 and direction-3 edges. The correct boundary of the method is spectral, as follows.

**Theorem 3.4 (unperturbed transfer gap for product complexes; BEWIESEN, all compact G).** Let Γ be a finite graph and K = Γ × Path, with one plaquette e × τ for every edge e of Γ and every step τ of the path, all with weight w, and no other plaquettes. Put r_λ := c_λ/(d_λ c₀) ∈ (−1, 1) for λ ≠ 0. The transfer operator along the path, on gauge-invariant functions of the slice configuration, is T₀ = c₀^{|E(Γ)|} ⊗_e K_e (K_e = normalised convolution by w), restricted to L²(G^{E(Γ)})^{𝒢(Γ)}. Then:
1. If Γ is a forest, T₀/λ₀ is the projection onto the constants: the gap is infinite.
2. If Γ has a cycle and all c_λ > 0, the gap is m₀ = girth(Γ) · min_{λ≠0} log(1/r_λ).
3. For the Wilson and heat-kernel weights m₀ → 0 as the coupling → ∞. For the heat-kernel weight m₀ = girth(Γ) · t · C₂^{min}/2.

*Proof.* In temporal gauge along the path, a plaquette e × τ has holonomy U_e U′_e⁻¹, so the kernel is ∏_e w(U_e U′_e⁻¹). By Peter–Weyl, ⊗_e K_e acts on the matrix coefficients of the labelling (λ_e)_e by ∏_e r_{λ_e}. The gauge-invariant part of that eigenspace is non-zero iff at every vertex the tensor product of the incident representations contains the trivial one (YM-T001 Thm 1.6.1). A vertex with exactly one non-trivially labelled incident edge has no invariant, so the support of an admissible labelling has minimum degree ≥ 2 and contains a cycle. Forest: only the trivial labelling. Otherwise the support has at least girth(Γ) edges, each contributing a factor ≤ max r_λ, and a shortest cycle labelled by the maximiser λ (a Wilson loop) attains it. 3: r_λ → 1 pointwise as the weight concentrates at the identity; c_λ(h_t)/d_λ = e^{−tC₂(λ)/2}. ∎

**Corollary 3.5 (the exact boundary of [Sh26]; BEWIESEN).** With the small couplings set to 0:
- R a matching: transfer along any large direction has Γ = a path, so the unperturbed gap is infinite, for every value of the large couplings. A perturbation in the small couplings can then be uniform in the large ones, as in [Sh26].
- R not a matching (a direction i in two large orientations {i, j}, {i, k}): transfer along i has Γ ⊇ the jk-grid, girth 4, and m₀ = 4 min_λ log(1/r_λ) → 0 as the large couplings → ∞.

**Consequence for OBL-9 (corrected).** OBL-9 as first stated (β₁₂, β₂₃ arbitrary, β₁₃ small uniformly) is not a small step. With direction 2 as time it is the Kogut–Susskind Hamiltonian picture: the large plaquettes are the electric term, β₁₃ is the magnetic term, and fixed β₁₃ with β₁₂ = β₂₃ → ∞ is the weak-coupling end of the (2+1)-dimensional Hamiltonian theory. It is split:
- **OBL-9a (OFFEN, expected reachable).** n = 3, R = {12, 23}: volume-uniform gap of the perturbed transfer operator for β₁₃ ≤ ε · m₀(β₁₂, β₂₃), ε absolute. This is stability of the explicit gap of Theorem 3.4 under an extensive sum of bounded local multiplication operators. It needs a proof (no uniform operator-norm argument applies, since the perturbation is extensive).
- **OBL-9b (OFFEN, hard).** The same with smallness of β₁₃ independent of the large couplings. For G = U(1) this would be a (2+1)-dimensional abelian mass-gap statement at arbitrarily weak Hamiltonian coupling.

## 4. The operator-certificate route

**Statement of the route.** Find B_k with H − Δ(I − P_Ω) = Σ_k B_k† B_k.

**Proposition 4.1 (BEWIESEN).** On every finite lattice such a decomposition exists for every Δ ≤ gap, and exists for no larger Δ. So existence of a certificate carries no information; all content is in bounds on Δ uniform in L and with the rate a.

*Proof.* A ≥ 0 iff A = B†B with B = A^{1/2}; apply to A = H − Δ(I − P_Ω), which is ≥ 0 iff Δ ≤ gap. ∎

**Proposition 4.2 (spectral illumination; BEWIESEN).** Let H ≥ 0 be self-adjoint with HΩ = 0, and (ψ_n) unit vectors in Ω^⊥ whose span is dense in Ω^⊥. Put 𝓘(t) := Σ_n 2^{−n} ⟨ψ_n, e^{−tH} ψ_n⟩. For Δ > 0 the following are equivalent:
1. spec(H|_{Ω^⊥}) ⊆ [Δ, ∞);
2. 𝓘(t) ≤ e^{−Δt} for all t ≥ 0;
3. there are C, t₀ with 𝓘(t) ≤ C e^{−Δt} for all t ≥ t₀.

The same holds on the lattice with e^{−tH} replaced by (T/λ₀)^t, t ∈ ℕ.

*Proof.* 1 ⇒ 2: each term is ≤ 2^{−n} e^{−Δt}. 2 ⇒ 3 is trivial. 3 ⇒ 1: all terms are ≥ 0, so ∫ e^{−tλ} dν_n(λ) ≤ 2ⁿ C e^{−Δt} for the spectral measure ν_n of ψ_n; as in YM-T001 Thm 5.2.3 this forces ν_n([0, Δ)) = 0, i.e. ψ_n ∈ Ran E([Δ, ∞)). This range is closed and contains the dense span, hence all of Ω^⊥. ∎

So the illumination bound is equivalent to the gap: it loses nothing and gains nothing by itself. Its use is as a bookkeeping form with a concrete probe family. On the lattice that family is the spin networks (YM-T001 Thm 1.6.1; Baez, cited from memory). In the unperturbed model of Theorem 3.4 they are exact eigenvectors, and 𝓘(t) = Σ_n 2^{−n} ∏_e r_{λ_e(n)}^t ≤ e^{−m₀t}. OBL-9a is the statement that this survives the magnetic perturbation.

**Assessment.**
- A useful certificate must be local and scale-covariant. At strong coupling one exists and is of exactly this algebraic type: the Bakry–Émery criterion Γ₂ ≥ K Γ for the Langevin generator, which is what [SZZ23] verifies (Ricci curvature of G minus the Hessian of the action bounded below by K > 0). It gives a Poincaré inequality, hence exponential decay, with K → 0 at the stated β threshold.
- It fails beyond that threshold because the action is not uniformly convex relative to the curvature of G. This is the barrier of YM-T001 §5.3 in certificate language. OFFEN: a multiscale replacement (convexity after contraction, i.e. for the effective actions of OBL-6).
- Finite truncations (exact diagonalisation, quantum-simulation tools) can test candidate certificate structures. They cannot prove a uniform bound, and the local state space L²(G) is infinite-dimensional, so truncation errors would need their own proof. No such computation is started; the order forbids large simulations and finite verification as proof.

## 5. Next steps (ordered)

1. Done: [Sh26] §2–§3 read; see Corollary 3.3.
2. OBL-9a: prove stability of the gap m₀ of Theorem 3.4 under the magnetic perturbation, by a cluster expansion around the spin-network eigenbasis or by transferring [Sh26]'s marking argument to the transfer operator.
3. OBL-10: extract the formal statement of the external existence theorem.

**Target status unchanged: the mass gap is NOT established.**

## References (beyond YM-T001)

- [Sh26] H. Shen, *Anisotropic lattice Yang–Mills: mass gap at semi-strong couplings*, arXiv:2611.39042.
- [SZZ23] H. Shen, R. Zhu, X. Zhu, *A stochastic analysis approach to lattice Yang–Mills at strong coupling*, Commun. Math. Phys. 400 (2023) 805–851, arXiv:2204.12737.
- [C4] Shepherding Committee (D. Gross, A. Jaffe et al.), 4th statement on the OpenAI proof, 25 Nov 2026, https://www.kitp.ucsb.edu/sites/default/files/4th-Statement-About-Quantum-YangMills-Theory_Nov-25.pdf (excerpts only).
- Unvetted, found in passing: arXiv:2606.19362 (claims a 4D SU(N) construction with mass gap; not assessed); arXiv:2610.35286 (log-Sobolev for 2D SU(N) lattice gauge theory at all couplings; relevant to Thm 3.2).
