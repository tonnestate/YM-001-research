# YM-T107 — Quotient and mean obstructions (referee), the averaged cube Poincaré criterion, and the trapped-pair obstruction to exponential averaged influence

Date: 2026-12-04. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, EXTERN, ZITAT.
Input:
- owner "Deep Research – YM-001 / OBL-BRIDGE" §1–§5;
- owner follow-up: compare T028/T029 with the averaged cube criterion; angular channel; exponential decay.
T079–T106 are not reopened.
Lean: `formal/YM001/QuotientInfluence.lean` (rank_count, dim_gap, fibre_exceeds_kernel, no_symmetric_mean, trap). It
compiles with standard axioms only.

## 1. Referee: isometric quotient obstruction (owner §2) — correct, with a sharper reason

**Prop 1.1 (BEWIESEN).**
- Let G act on SU(2)^E by isometries preserving μ_β = Z⁻¹e^{−βA}dU, with β > 0.
- Isometries preserve dU, and A is continuous. Hence A∘h = A for every h ∈ G.
- Every orbit lies in a level set of A. The orbit through U = 1 therefore lies in the flat set {A = 0}.
- Since A ≥ 0 and A(1) = 0, the second derivative along any curve in the orbit through 1 is Hess A(1)(v,v) = 0. So the
  tangent space of the orbit lies in ker Hess A(1).
- On the periodic 4-torus with n sites, ker Hess A(1) = closed su(2)-valued 1-cochains, of dimension 3(n−1) + 12 (exact plus
  harmonic). The rank is 9(n−1) (Lean `rank_count`). The second-order term of 1 − Re e^{Y}, Y = curl X + O(X²), is
  |curl X|²/2; the commutator terms enter at third order.
- A blocking that is a submersion at 1 onto 12n/b⁴ coarse dimensions has a fibre of dimension 12n(1 − b⁻⁴). For b ≥ 2 and
  n ≥ 2 this exceeds 3n + 9 (Lean `dim_gap`, `fibre_exceeds_kernel`).
- Hence its fibre is not an orbit of such a G. The owner's comparison D_grob < 9(n−1) is equivalent to this.

**Remark 1.2 (an independent second reason).**
- Even a genuine quotient only transports the fine lower curvature bound.
- For the fine Wilson measure, BE is impossible for β > 1/2 (T103 Thm 4.1).
- So a curvature-preserving quotient (Galaz-García–Kell–Mondino–Sosa Thm 1.1, EXTERN as reported by the owner, statement not
  re-read here) starts from a negative bound and cannot produce IR-BE.
- The route is closed for full-space isometric actions on two independent counts.

**Scope.**
- Not covered:
  - metric-measure foliations (GKMS Thm 8.8);
  - actions on extended spaces (U, aux), as in T100, where only e^{−βA(U)}ρ(aux) has to be invariant.
- Bałaban's block maps (averaging of path products, possibly Gaussian-smeared; ZITAT from memory, unverified) are not orbit
  maps. Prop 1.1 shows they cannot be recast as such near U = 1.

## 2. Referee: symmetric mean obstruction (owner §3) — correct, not an obstruction to OBL-BRIDGE

**Prop 2.1 (BEWIESEN; the classical Eckmann argument).**
- Let M: (S³)^r → S³ be continuous, symmetric, and satisfy M∘Δ = id.
- Write M*σ = Σk_i pr_i*σ. Symmetry forces all k_i = k, and Δ* gives rk = 1. This is impossible for r ≥ 2 (Lean
  `no_symmetric_mean`).

**Applicability.**
- (a) If every path has a private link, the holonomy map U ↦ (T₁, …, T_r) is onto (S³)^r. A continuous, symmetric,
  diagonal-preserving blocking of such paths is therefore impossible on the full configuration space.
- (b) Bałaban averages only on small-field configurations, a neighbourhood of the diagonal. There symmetric means exist
  (for example exp of the mean of log). No obstruction there.
- (c) OBL-BRIDGE needs only the law Φ_*μ and the smoothness of its density, not continuity of Φ.
  - Proj(ΣT_k) is defined off the null set {ΣT_k = 0}, and it is equivariant.
  - For r = 2 under Haar², bi-invariance gives Φ_*Haar² = Haar, which is smooth.
- Prop 2.1 restricts how continuous maps can be built. It is **not** an obstruction to smooth blocked densities or to
  OBL-BRIDGE.

## 3. The averaged cube criterion (Bhattacharjee et al., hexagonmath 2610.00341v7, 2026-11-06; read in source TeX)

**Statements read: Def 62, Thm 64, Cor 65, Thm 66, Prop 67 (§X.F).**
- BP(n, ϖ): ϖVar_μ(f) ≤ n⁻⁴ Σ_x μ((f − 𝒫_x f)²) for all gauge-invariant f, where 𝒫_x is the heat-bath resampling of
  the cube V_x of side n.
  - In words: a spectral gap ≥ ϖ for the overlapping-cube heat-bath dynamics on the gauge-invariant part of L²(μ).
  - There is no supremum over exteriors and no gauge fixing.
- Thm 64: BP(n, ϖ) ⇒ |Cov(f, g)| ≤ C(1 + d)e^{−ϖd/(e²q_n n)}, uniformly in L.
  - The proof is spectral (‖K^T h‖ ≤ e^{−εT}‖h‖) plus finite propagation speed of the cube chain (Lemma 63).
  - Proof checked line by line: correct.
- Cor 65 / Thm 66: lattice transfer-matrix gap ≥ ϖ/(e²q_n n). With n_k a_k ≤ ℓ this gives a continuum gap
  ≥ 16ϖ/(625e²ℓ) for every nontrivial continuum limit.
- Prop 67: the sup-form Dobrushin condition D⁰(n, α < 1) ⇒ BP(n, 1 − α); also BP(n, 1) at β = 0.
- The strong-coupling range claimed in the abstract was not verified here. The authors state that BP is open along the
  continuum tuning.
- The page discloses mixed human/AI authorship. Not peer-reviewed.

**Classification (BEWIESEN, from these statements).**
- (i) BP is genuinely weaker than the worst-case block Dobrushin condition (Prop 67(i), by averaging) and needs no gauge
  fixing.
- (ii) BP is **not** weaker than clustering. By Thm 64 it implies exponential clustering and the gap. Whether
  clustering ⇒ BP is not known (not shown in the paper).
  - So BP is a dynamical (Poincaré) gap hypothesis, not a weaker physical screening condition.
  - Proving it at n = ℓ/a uniformly is at least as hard as the clustering we may not assume.
- (iii) For OBL-BRIDGE it is the better-posed target. The implication BP(n_k, ϖ) ⇒ continuum gap is a proved bridge.
  It replaces the T104 package (IR-BE + B2 + B3, with B3 ≡ decay by T105) by **one** averaged inequality.
- (iv) Relation to T029: Σ_x μ((f − 𝒫_x f)²) is the cube analogue of T029's E Var_{i,ω}F. Together, a volume-free linear
  comparison "heat-bath form ≤ C·Langevin energy" (the open part of T029 §3) and BP would give a Langevin Poincaré
  inequality, i.e. the Hamiltonian gap. T029 Thm 2.1 is only sublinear (𝓔^{1/3}) and is volume-lossy.
- (v) Relation to T028: "E Σ_j(C^k)_ij summable" is an annealed average of products of linear responses. Prop 67(i)
  converts influence into BP only through a pointwise W₁-contraction (Lip(K^t h) ≤ (1 − κ₀)^t Lip h). An average of
  influences does not give that. T028 therefore does not imply BP by this route. §5 shows why the annealed product average
  is the wrong object.

## 4. Angular channel of T028 (OFFEN, with the exact defect)

- The radial channel is controlled by the energy identity trΣ_i = Σ_a∫(|u_a′|² + u_aᵀA_iu_a).
- The angular channel comes from the rank-2 projector structure of the commutator coupling
  A_ij = |X_j|²I − X_jX_jᵀ. It is the nonabelian channel: a rotation-invariant scalar coupling would have none.
- Its relative influence ≤ 2θ√(C_ij R_ij), with R_ij = Σ_a∫|X_j|²(X̂_j·u_a)²/trΣ_i.
- The direction X̂_j costs no A_ij-potential, so R_ij is not bounded by the energy identity and is pointwise unbounded.
  - Example: if X̂_j is a free direction of A_i over a time T, u is linear there and R_ij ≍ |X_j|²s_iT.
- Only moment bounds are available. So the 2×2 block extension has at best the same annealed, non-geometric form as the
  radial bound, and §5 applies to it a fortiori. No estimate is claimed.

## 5. Trapped-pair obstruction: averaged influence powers cannot decay exponentially

**Thm 5.1 (BEWIESEN; Lean `trap`).**
- Let C ≥ 0 be any random nearest-neighbour influence matrix on a chain, and x_i = C_{i,i+1}C_{i+1,i}.
- Then (C^{2m})_ii ≥ x_i^m (one closed walk), so E Σ_j(C^{2m})_ij ≥ P(x_i ≥ a)a^m.
- If E Σ_j(C^k)_ij ≤ Ke^{−ρk} for all k, then P(x_i ≥ a) = 0 for every a > e^{−2ρ}. That is, x_i ≤ e^{−2ρ} almost surely.

**Prop 5.2 (deterministic construction BEWIESEN; positive probability BEDINGT).**
- Construction, for the T028 matrix, given η > 0:
  - X_{i−1} and X_{i+2} ≈ 0 on a window [−T−1, T+1].
  - X_i and X_{i+1} are small on [−T, T], except a short burst at t = 0 that rotates through three directions. Its
    integrated strength m satisfies m·u(0) = 1 − 2c.
  - X_i and X_{i+1} are large and rotating on [T, T+1] and [−T−1, −T] (walls).
- With T = u(0)/c, the Green function is linear with slope c on (0, T). So kinetic/trΣ ≤ 2c + O(burst width) + O(wall⁻¹ᐟ²).
  Almost all potential energy comes from the partner site. Hence C_{i,i+1}, C_{i+1,i} ≥ 1 − η, i.e. x_i ≥ (1 − η)².
- These are window conditions. The Green function is exponentially small beyond the walls.
- So P(x_i ≥ (1 − η)²) > 0 **provided** the ground-state path measure charges every nonempty open window set. This is full
  support, standard for Feynman–Kac bridges with locally bounded potentials (T027 bridges); not re-proved here.

**Cor 5.3.**
- Under the full-support condition, ess sup x_i = 1.
- By Thm 5.1, T028's averaged radial bound E Σ_j(C^k)_ij can **not** be strengthened to uniform exponential decay in k.
  The same holds for any angular extension that keeps the radial entries.
- With a lower large-deviation bound P(x ≥ 1 − η) ≥ e^{−c/η}, the best possible annealed rate is e^{−O(√k)}. That rate is
  heuristic, since the lower bound is not proved.
- This is an obstruction to the method, not to clustering. A trapped pair recycles influence locally; it costs only its
  probability mass in L².
- That is why the L²-spectral average of §3 (BP) is the right shape, and the annealed product average is not.

**What remains (OFFEN).**
- Exponential decay in **distance** d of E(I − C)⁻¹_ij is not excluded by Cor 5.3.
- It would need P(d consecutive low-deficit sites) ≤ e^{−c′d}. That is a multi-site large-deviation bound for the δ-field.
- Candidate route: exponential moments of Σ_{l∈D} s_l³ from the operator inequality H_n ≥ H_l + H_r + |X_i| (T018), iterated
  over a segment.

## 6. Status

| item | status |
|---|---|
| isometric μ_β-preserving quotients: fibre through 1 ⊆ ker Hess, dim 3n+9 < 12n(1−b⁻⁴); not a blocking | BEWIESEN |
| curvature-preserving quotients cannot create IR-BE (fine BE fails for β > 1/2, T103) | BEWIESEN (GKMS EXTERN) |
| no continuous symmetric diagonal mean S³ʳ → S³, r ≥ 2 | BEWIESEN (classical) |
| … is an obstruction to OBL-BRIDGE / to Bałaban's small-field averaging | WIDERLEGT (a.e. maps suffice; small field is local) |
| BP ⇒ decay (Thm 64) | ZITAT, proof checked |
| BP weaker than sup-Dobrushin; BP ⇒ clustering, so not weaker than clustering | BEWIESEN (from Prop 67, Thm 64) |
| BP as single OBL-BRIDGE target replacing IR-BE + B2 + B3 | proposal; BP at n = ℓ/a OFFEN |
| angular channel of T028 | OFFEN (R_ij pointwise unbounded) |
| exponential-in-k decay of averaged influence powers | WIDERLEGT (Thm 5.1; Prop 5.2 BEDINGT on full support) |
| exponential-in-distance decay of E(I−C)⁻¹ | OFFEN (needs a multi-site large-deviation bound) |
| OBL-BRIDGE | OFFEN |
