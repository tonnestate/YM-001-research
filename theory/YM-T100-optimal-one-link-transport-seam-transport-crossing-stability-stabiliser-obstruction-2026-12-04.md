# YM-T100 — Optimal one-link transport, joint seam transport, crossing stability, stabiliser obstruction

Date: 2026-12-04. Input: owner/ChatGPT "Pflicht (F)" §1–§11. T079–T099 kept; nothing in them is changed.
Lean: `formal/YM001/SeamTransport.lean` (stab_mono, crossing_identity, crossing_stability, conj_pure_re). It compiles with
standard axioms only.

## 1. Referee by section

| owner § | claim | verdict |
|---|---|---|
| 1 | active/fixed split, T_e = G_e(U_fix)U_e, Haar-preserving, J = 1 | correct; already T099 Lemma 1.2 (triangular, more general) |
| 2 | T_e = Q_τQ_0⁻¹U_e covariant; E₀[ΔA_e \| rest] = r(β‖h₀‖)(‖h₀‖−‖h_τ‖), r = I₂/I₁ | correct (needs: no plaquette contains two active links, so h₀, h_τ depend on fixed links only) |
| 2 | optimal among Haar-preserving one-link maps for E⟨TU,h_τ⟩ | correct (Hardy–Littlewood rearrangement: p₀ and f∘T are both increasing in ⟨U,Q₀⟩) |
| 3 | radial transport, J_e = 𝒵(s_τ)/𝒵(s₀)·e^{s₀cosθ − s_τcosθ'}, βΔA_e − log J_e = log 𝒵(s₀)/𝒵(s_τ) | correct (checked from C_{s_τ}(θ') = C_{s₀}(θ)); the map is gauge covariant (radial map commutes with conjugation) |
| 4 | W(T) = F_v + D_KL(T_*μ₀‖μ_τ) | correct (direct computation) |
| 4 | inf over transports fixing E_fix = F_v + D_KL(μ₀^fix‖μ_τ^fix), attained by the radial map | correct (chain rule; conditional independence of the active links under both measures) |
| 4 | checkerboard active set (L₃, L₄ even), ≥ (2−o(1))β per link, ≤ 2β; inf W/(β\|Σ\|) → 2 volume-uniformly | correct (‖h₀−6U_e‖, ‖h_τ−4U_e‖ ≤ q_e; log 𝒵 is 1-Lipschitz and nondecreasing; T098 Lemma 2.1; Bessel asymptotics) |
| 4 | "the twist variables must be changed jointly" | heuristic: proved only for this active set (one link per twisted plaquette) |
| 5 | joint seam transport with shared Haar frame q: Haar-preserving, covariant on (U,q), twist eater on central flat U | correct |
| 6 | E_q[A_qXA_q⁻¹] = x₀ − x/3; E_qΔA_p = −(4/3)x·y; ‖x+y‖ ≤ ‖P−1‖; bound with s_e | correct (Lean `conj_pure_re`: pointwise Re(nXn⋆Y) = x₀y₀ − 2(n·x)(n·y) + x·y) |
| 7 | P' = A(uBu⁻¹)P(tA⁻¹t⁻¹)B⁻¹; compensation Re(−P') = Re P if u, t commute | correct (Lean `crossing_identity`; compensation is the d = 0 case of K1) |
| 7 | E_qΔA_p ≤ (8/3)(s_u+s_t) + √((32/3)a_p(s_u+s_t)) | **result correct, derivation incomplete** (see K1) |
| 8 | F_v ≤ β[(4/3)B₁ + (4/3)√(2n₁AB₁) + (8/3)B_× + √((32/3)n_×AB_×)]; s_e = ¼(3 − E₀χ₁(Û_e)) | correct (Gibbs–Jensen on the extended space (U,q); Cauchy–Schwarz over plaquettes) |
| 9 | Stab(U) ⊆ Stab(T(U)) for everywhere-covariant T; abelian flat U ⇒ T(U) abelian ⇒ A_τ(T(U)) ≥ L₃L₄N(1−cos π/N) | correct (Lean `stab_mono`; commuting SU(2) tuples lie in one maximal torus; T096 R3) |
| 10 | fixed Λ, fixed continuous Haar-preserving covariant T: liminf W/β ≥ c_Λ vs F_v ≍ (3/2)log β | correct (weak limit points of μ₀ live on the flat set; A_τ∘T is continuous) |

## 2. Corrections and additions

**K1 (crossing stability: proof supplied; Lean `crossing_stability`).**
- The owner derives the §7 bound "from d₁ + d₂". That only gives |ΔA_p| ≤ d₁ + d₂, which is first order. The quadratic leading term
  needs a second-order expansion.
- Statement. For units A, B, B', C, P with AB = −BA, put d₁ = ‖B'−B‖ and d₂ = ‖C−A⋆‖. Then

      Re P + Re(A B' P C B⋆) ≤ ½(d₁+d₂)² + ‖P−1‖(d₁+d₂).

  - With B' = uBu⁻¹ and C = tA⁻¹t⁻¹, the left side is ΔA_p for the crossing plaquette with τ = −1.
- Proof:
  - Expand with β' = B'−B, γ = C−A⋆, R = P−1. Three exact identities hold:
    - Re(ABPA⋆B⋆) = −Re P;
    - Re(Aβ'A⋆B⋆) = ‖β'‖²/2;
    - Re(ABγB⋆) = ‖γ‖²/2.
  - The three remaining cross terms are bounded by ‖β'‖‖R‖, ‖R‖‖γ‖ and ‖β'‖‖γ‖.
  - Only AB = −BA and unitarity are used. Purity of A and B is not needed.
- With E_q d_i² = (8/3)‖Im·‖², the owner's bound follows exactly. It holds **pointwise in q**; the q-average is used only to evaluate
  E_q d².

**K2 (the cancellation of linear terms is structural).**
- By `conj_pure_re`, the per-q cost of a one-seam plaquette is ΔA_p = 2(n·x)(n·y) − 2x·y. With x = −y + δ, |δ| ≤ ‖P−1‖:

      ΔA_p = 2|n×y|² + O(|δ||y|).

- This is quadratic in Im Û_t for every fixed frame. The q-average (factor 2/3 → 4/3) makes it isotropic and centre-blind
  (invariant under Û → −Û, i.e. adjoint).
- Consequence for T099 Thm 2.2:
  - Its first-order lasso terms 2√2Σ√(1−⟨W⟩) come from the crude estimate `conj_close`, not from the geometry.
  - In the seam geometry, the §8 bound supersedes them: it is quadratic and adjoint, s_e = ¼(3 − E₀χ₁).

**K3 (scope of §9/§10).**
- The stabiliser obstruction needs covariance under **all** gauge transformations, including the root k_o.
- The T099 transports (fixed insertions at the root) are covariant only under based gauge transformations (k_o = 1), so they are not
  covered.
- Gibbs–Jensen needs no covariance at all. §9/§10 therefore exclude covariant deterministic transports, not deterministic transports
  in general.
- The shared frame q evades the obstruction because k_o acts freely on q (Stab(U,q) has trivial root component).

**K4 (§4 as an exact identity: a reformulation, not progress).**
- Integrating out the active links exactly gives

      Z_τ/Z₀ = E_{μ₀}[ Π_{e∈E_akt} 𝒵(β‖h_{τ,e}‖)/𝒵(β‖h_{0,e}‖) ].

- Hence F_v = −log E₀[e^{−Σ_e g_e}] with g_e ∈ [−2β, 2β], and E₀g_e ≥ (2−o(1))β. The twist ratio is carried entirely by the large
  deviations of Σg_e, i.e. by fixed-link configurations in which the twisted staple decouples.
- This is the (F′) object in explicit form. It is not an estimate.

## 3. Assessment of the seam route (heuristic, labelled)

- **B_× (crossing).** u and t are seam links. Their Û are holonomies of **non-contractible** lassos winding once in directions 1 or 2.
  So B_× is controlled by adjoint Polyakov-type lines in the twist directions.
- **B₁ (one-seam plaquettes).** The cost is carried by the tangential links t in the slice x₁ = L₁ (and x₂ = L₂).
  - The slice has ≈ 3L³ such links. A spanning tree contains at most ≈ L³ of them, so ≈ 2L³ are non-tree links with lasso Û_t.
  - Perturbatively, a loop of length ℓ has s ≍ ℓ/β, so βs ≍ ℓ ≥ 1. This is not proved.
  - Hence the bound is ≳ #non-tree slice links ≍ L³ = (R/a)³, already in the perturbative regime. In the C1 regime adjoint lines are
    screened: s → 3/4.
- The seam route therefore removes the O(1) crossing cost of T098 and the first-order lasso terms of T099. It is still a first-moment
  (Jensen) bound and cannot give C1 at a physical scale.
- This confirms T099 §3: smallness of F_v must come from re-sampling, i.e. the large-deviation structure of K4.
- Agreement with the owner: the missing substance is collective adjoint (centre-neutral) frame structure. It is the same adjoint
  quantity s_e that also enters the centre-neutral sector.

## 4. Status

| part | status |
|---|---|
| active/fixed transports Haar-preserving | BEWIESEN (T099 Lemma 1.2) |
| optimal rotation transport; radial transport with βΔA − log J = log 𝒵(s₀)/𝒵(s_τ) | BEWIESEN |
| W(T) = F_v + D_KL; inf over fixed-E_fix class = F_v + D_KL(fixed marginals) | BEWIESEN |
| checkerboard obstruction inf W/(β\|Σ\|) → 2, volume-uniform | BEWIESEN (for that active set) |
| joint seam transport (shared q): Haar-preserving, covariant, twist eater on central backgrounds | BEWIESEN |
| one-seam cost −(4/3)x·y exact after q-average; pointwise 2\|n×y\|² + O(\|δ\|\|y\|) | BEWIESEN (Lean pointwise formula) |
| crossing identity; crossing stability ½(d₁+d₂)² + ‖P−1‖(d₁+d₂) | BEWIESEN (Lean; owner's derivation gap closed, K1) |
| seam F_v bound via adjoint lassos s_e = ¼(3−E₀χ₁) | BEWIESEN |
| stabiliser monotonicity; covariant deterministic T cannot reach twist eaters from abelian flat U | BEWIESEN (Lean core; scope K3) |
| fixed-Λ: liminf W/β ≥ c_Λ for fixed continuous covariant T | BEWIESEN |
| seam bound ≳ L³ even perturbatively; Jensen route cannot give C1 | heuristic |
| (F′) large deviations of Σg_e (K4); (V)/C1; centre-neutral sector; IR mass gap | OFFEN |
