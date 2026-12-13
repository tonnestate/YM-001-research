# YM-T093 — Block weighting obstruction; Shen §6 fused root; coupled surfaces: exact seam integration and the Z₂ grading obstruction

Date: 2026-12-04. Input: owner order "Extended Nonperturbative Surface Reconstruction" (I–V). Shen, arXiv:2611.39042, read here at
text level (§1–3, §5, §6, incl. (2.4), Lemma 3.1/(3.2), (6.1)–(6.4)). T079–T092 unchanged except the two corrections in §0.
Lean: `formal/YM001/SurfaceFusion.lean` (8 theorems, sorry-free, `#print axioms` = propext, Classical.choice, Quot.sound).

Writing criterion met: §3 is a genuine nonperturbative estimate (a quantitative improvement of Shen's Gibbs-uniqueness rate) and §4.6 is
a rigorous obstruction. **No IR gap is claimed. No isotropic claim is made.**

## 0. Corrections to the ledger

- **T092 §2.** The owner's constant is correct: ‖k−1‖₂² ≤ ‖k‖₂² ≤ sup k · ∫k = e^β/Z_β ≤ e^{1/2}β^{3/2}/c_H = C_H β^{3/2}, with
  C_H = 3π³e^{1/2}/8 ≈ 19.2. My earlier claim that an upper bound on Z_{2β} is needed was wrong. Corrected in place.
- **T091 §6.** A bare block has at most **32** neighbours, not 80 (§1.1). Corrected in place.

## 1. Physical Wilson block boundary: geometry, volume uniformity, invariant observables, diagonal weights (BEWIESEN)

Setting (T091 §6). Blocks are space-time cubes of side ℓ, at spacing a. Each link is assigned to the block containing its base point. The
quantity c^inv_ij(ℓ,a) is the gauge-invariant TV influence of block j on block i, taken over arbitrary fine boundary data.

**1.1 Geometry.**
- A plaquette in the (μ,ν)-plane at x has links with base points in x + {0, e_μ, e_ν}.
- So the blocks it touches differ in at most the coordinates μ, ν, each by at most 1.
- Hence c_ij ≠ 0 only if j − i ∈ {−1,0,1}⁴ with at most two nonzero entries. That gives 4·2 + C(4,2)·4 = **32** neighbours.

**1.2 Volume uniformity.**
- Take the periodic torus with L ≥ 3 blocks per side, so the 32 offsets name distinct blocks.
- μ_i(·|rest) depends on the configuration only through the straddling plaquettes of i. Every block neighbourhood is isometric to the Z⁴
  one.
- So c^inv_ij = c(j − i) depends only on the offset, and every row sum equals s(ℓ,a) := Σ_{j≠i} c(j − i), **independent of i and of L**.
- No volume-uniformity question remains: (B-inv)_bare is exactly the statement s(ℓ,a) ≤ κ < 1, uniformly in a.

**1.3 Invariant observables.** As in T091 §6: c^inv_ij ≥ ½|E_x w − E_y w| for every gauge-invariant w on block i with |w| ≤ 1. So
s(ℓ,a) < 1 requires boundary-flux screening within one block. Maxwell fails here at every ℓ (Coulomb shift of O(1)), as required.

**1.4 Diagonal weights cannot help (Lean `diag_weight`, `diag_weight_inf`).**
- For C ≥ 0 and weights w > 0, let i₀ minimise w. Then Σ_j c_{i₀j} w_j/w_{i₀} ≥ Σ_j c_{i₀j}.
- So max_i Σ_j c_ij w_j/w_i ≥ min_i Σ_j c_ij.
- With constant row sums (§1.2): inf_w max_i Σ_j c_ij w_j/w_i = s(ℓ,a), attained at w ≡ 1. This is the Collatz–Wielandt value
  ρ(C) = s.
- **Consequence.** On the torus, every diagonally weighted Dobrushin/RvH criterion for bare blocks is **equivalent** to the unweighted
  one. The same holds for the single-link Wilson matrix: by T091 §3a its row sums exceed 1 for g² ≤ 30, so **no diagonal weighting**
  rescues single-link Dobrushin there.
- The Hölder weighting of T091 §6 is a weighting in **time distance** (off-diagonal, multiplicative in c_ij). It serves temporal
  summability, not contraction, and does not contradict this.
- The remaining freedom: block shape and ℓ, and non-diagonal comparison metrics, such as Dobrushin–Shlosman finite-volume conditions.
  §1 says nothing about these.

## 2. Exact SU(2) surface core (Part II)

**2.1 Checked identities (BEWIESEN analytically, T092 §1; not in Mathlib, so not formalised).**
- Z_β = 2I₁(β)/β.
- r_j = I_{2j+1}/I₁.
- 1 − r_{1/2} ≥ 1/(4e√π β) > 1/(32β) for β ≥ 1.

**2.2 Fusion along dual trees (BEWIESEN; generalises T092 §2).**
- Let S be any set of plaquettes, and T a spanning tree of the dual graph of S whose edges cross links that occur in no factor outside S.
- Integrating the |S| − 1 tree links gives Z_β^{|S|} k_β^{*|S|}(W), where W is the boundary word of S cut open along the non-tree links.
  W may contain a link twice.
- *Proof.* Process the tree from a root. At each step the crossed link e occurs once in the fused word, because its other plaquette is
  not yet fused, and once in the child. By class-function cyclicity and k(g⁻¹) = k(g), ∫ f(Xe) h(e⁻¹Y) de = (f*h)(XY). ∎
- **S need not be a disc.** Strips, trees of plaquettes and sets with holes are all allowed.

**2.3 Screening bounds.** Let ε_A := sup_W |k^{*A}(W) − 1|.
- (a) ε_A ≤ C_H β^{3/2} e^{−(A−2)/(32β)} for β ≥ 1. This is BEWIESEN. The Lean `screen_compose` gives the composition
  r^{A−2}·K ≤ K e^{−(A−2)x}.
- (b) Constant-free form: **ε_A ≤ 26 e^{−A/(32β)} whenever r_{1/2}^A ≤ ½**, which holds if A ≥ 32β log 2. It is BEWIESEN modulo the
  classical Turán inequality I_k² ≥ I_{k−1}I_{k+1} (Thiruvenkatachar–Nanjundiah 1951; EXTERN-classical).
  - *Proof.* Turán gives I_{k+1}/I_k decreasing in k. So r_j = Π_{k=1}^{2j} I_{k+1}/I_k ≤ r_{1/2}^{2j}.
  - Peter–Weyl gives k^{*A} = Σ_j d_j r_j^A χ_j with |χ_j| ≤ d_j = n+1 (n = 2j). So, with ρ = r_{1/2}^A,
    ε_A ≤ Σ_{n≥1} (n+1)² ρ^n = (1+ρ)/(1−ρ)³ − 1 = ρ(4 − 3ρ + ρ²)/(1−ρ)³ ≤ 26ρ for ρ ≤ ½ (equality at ρ = ½). ∎
  - This removes the β^{3/2} prefactor and the log β from the area threshold.
- (c) **Area threshold** (Lean `area_threshold`): log(M/ε) ≤ s ⇒ M e^{−s} ≤ ε. So A ≥ 2 + 32β log(C_H β^{3/2}/ε) ⇒ ε_A ≤ ε, and by
  (b), A ≥ 32β log(26/ε) suffices (for ε ≤ 13).

**2.4 Positive decomposition (Lean `pos_decomp`).** For K¹, K² ∈ [1−ε, 1+ε] with 0 ≤ ε < 1:
- K¹K² = (1−ε)² + R with R ≥ 0;
- the non-constant probability satisfies 1 − (1−ε)²/(K¹K²) ≤ 4ε/(1+ε)² ≤ 4ε.

**Protected edges, boundary holonomies and sectors.**
- Fusion integrates only tree links. Protected links (Γ) and boundary links stay in W.
- The full sector content survives in the expansion Σ_j d_j r_j^A χ_j(W). The bound in 2.3 is uniform in W, including W = −I and
  every word in protected or exterior variables.

## 3. Shen §6 with a fused root (Part III)

**3.1 Normalisation (checked against the text).**
- Shen's weight is exp(N β_f Re Tr Q_f), and line (3.2ff) writes the two-replica weight as e^{t_f(X¹+X²)}. With X := Re Tr Q/N ∈ [−1,1],
  t_f = N² β_f.
- For SU(2), X = ½Tr Q, which is our x. So **our heat-kernel parameter is β = t_f = 4 β_f^{Shen}**. (The earlier guess "2β" was
  wrong.)
- δ = exp(−4N² max β) = exp(−4 t_max), consistent with 2 + X¹ + X² ≤ 4.
- The SU(2) bounds of §2 apply with β → t. N > 2 is not covered.

**3.2 Where the fused estimate enters, and only there.**
- §3 (Lemma 3.1, (3.2)): the exterior tree integration from the root ∂ produces exact constants. Nothing to improve.
- §4–5: chain counting and the q*-bound (2.4) are governed by the **vertical** couplings. Untouched.
- §6: the only lossy step tied to the layer coupling is P(some perimeter component has no constant plaquette) ≤ C_n Lⁿ (1−δ)^L.
  Its role: (6.3) needs a root in every perimeter component D whose factor is constant. Then the tree integration replaces Π H_f by the
  same scalar in the numerator and the denominator.

**3.3 Fused-root lemma (BEWIESEN, inside Shen's framework, which is EXTERN).**
- Let D_c be a perimeter component: plaquettes of one layer joined across links ∉ Γ and off ∂Λ_{2L}.
- Let S ⊂ D_c be connected in D_c, with a dual spanning tree T.
- Each tree link lies in exactly two horizontal plaquettes, both in S. It lies in no H_r (marked plaquettes use only Γ links), in no
  observable (supported on Γ), and in no boundary factor (off ∂Λ_{2L}). Unmarked vertical plaquettes contribute 1.
- So §2.2 applies **per replica**: Π_{f∈S} ω_f integrates to Z_t^{2|S|} K_A(W¹) K_A(W²), with A = |S| and K_A = k_t^{*A}.
- Expand with §2.4 instead of Shen's per-plaquette (2.2):
  - choose the constant summand (1−ε_A)² with probability (1−ε_A)²/(K¹K²) ≥ 1 − 4ε_A;
  - otherwise choose R_S ≥ 0.
- In the constant case, S is a root whose factor does not depend on any remaining link. Shen's processing of D_c \ S then goes through
  verbatim, because the child's factor is the only one containing the crossed link. Plaquettes of B are allowed, since (3.2) holds for
  any fixed exterior A, B.
- Choices on disjoint S are conditionally independent given the unintegrated fields, exactly as Shen's per-plaquette choices.
- A non-constant piece S′ reached by the tree also integrates to a scalar: its crossed boundary link occurs once in W, and
  ∫∫(K¹K² − (1−ε)²) de¹de² = 1 − (1−ε)² by Haar invariance. Unexpanded plaquettes keep ω_f and integrate by (3.2).

**3.4 Tree-partition lemma (BEWIESEN).**
- A connected subgraph of the square-lattice dual graph (degree ≤ 4) with n ≥ A vertices contains m ≥ (n − A)/(4A) disjoint connected
  subsets of exactly A vertices.
- *Proof.* Root a spanning tree. Repeatedly cut the subtree of a deepest vertex whose subtree has ≥ A vertices. Its ≤ 4 children have
  subtrees < A, so the piece has ≤ 4A − 3 vertices. Stop when < A vertices remain. Then n ≤ m(4A−3) + A − 1. Each piece contains a
  connected subset of exactly A vertices. ∎

**3.5 Improved Gibbs-uniqueness estimate (BEWIESEN modulo Shen's framework).**
- Let t̄ := max(1, max_a t_a) and A := ⌈64 t̄ log 104⌉ (≈ 298 t̄).
- By §2.3(b), 4ε_A ≤ 104 e^{−A/(32t̄)} ≤ e^{−A/(64t̄)}. The C_H route instead needs A − 4 ≥ 64t̄ log(4C_H t̄^{3/2}) (Lean `fused_rate`).
- Here 1 − r_{1/2}(t_a) ≥ 1/(32t̄) is used for every layer. This needs r_{1/2} increasing in t, a classical monotonicity of I₂/I₁
  (EXTERN-classical). Alternatively assume every t_a ≥ 1.
- Each perimeter component has ≥ L plaquettes, so by §3.4 it has ≥ (L−A)/(4A) disjoint fused candidates. Then

      sup_{ξ,ξ′} |γ^ξ_I(F) − γ^{ξ′}_I(F)| ≤ 2‖F‖_∞ [ C_n Lⁿ min{ (1−δ)^L , e^{−(L−A)/(256 t̄)} } + q*^{−|K|} Σ_{ℓ≥L/4} 2^{−ℓ} ].

- **Gain.** The decay length in L of the layer term drops from ≍ e^{4t̄} = e^{4N²β} (Shen) to ≍ 256 t̄ + A = O(N²β). The improvement is
  exponential in the horizontal coupling.
- **Scope.**
  - This changes only the rate in Thm 6.1 (uniqueness and convergence), at large horizontal β.
  - Thm 1.2 (the gap) is untouched, because its proof (§3) has no perimeter term.
  - The vertical smallness D_n q* = ½ is still required. **No isotropic closure.**
- **Protected-component geometry.** No disc condition is needed (§2.2). Holes from Γ and B-plaquettes are harmless. The only geometric
  input is size ≥ L plus degree ≤ 4.

## 4. Coupled surfaces: exact nonabelian Haar integration (Part IV)

**4.1 Exact link integration: the foam form (BEWIESEN, Peter–Weyl + Haar projector).**
- e^{βx} = Z_β Σ_j d_j r_j χ_j (SU(2)). Expand every plaquette and integrate every link. The Haar average of ⊗_{p∋e} D^{j_p}(U) is the
  projector P_e onto Inv(⊗_{p∋e} V_{j_p}^{(±)}). So

      Z = Z_β^{|P|} Σ_{j: P→½ℕ} Π_p d_{j_p} r_{j_p} · Eval({P_e}),

  where Eval contracts the projectors along each plaquette boundary.
- On Z⁴ every link has valence 2(d−1) = 6.
- U(1): Z = Σ_{n: P→ℤ} Π_p r_{n_p} · Π_e 1[Σ_{p∋e} ±n_p = 0], with r_n = I_n/I₀.

**4.2 Two-valent regions are abelian-blind (BEWIESEN).**
- Where the nonzero spins form a region whose links are 2-valent within the support, Inv(V_j ⊗ V_{j′}*) ≠ 0 forces j = j′, and
  Eval reduces to §2.2.
- Each such face carries a single spin with weight d_j^{χ}-type factors and r_j^{A}. This is Migdal's formula.
- Every bound built from 2-valent fusion and |χ_j| ≤ d_j (as in §2.3) holds verbatim for U(1), with r_n = I_n/I₀ and gap
  1 − I₁/I₀ ≍ 1/(2β).
- So isolated or two-valently coupled surfaces satisfy G4 only trivially, the owner's point made exact. Nonabelian content can enter
  only at links of valence ≥ 3 inside the support.

**4.3 Exact seam (book) integration (BEWIESEN).**
- Three fused faces P₁, P₂, P₃ of areas A_i share a seam path σ of n links. Each seam link lies in exactly one plaquette of each face.
  The outer boundaries T_i are fixed.
- The integrand depends on the seam links only through h = hol(σ), whose law is Haar. So

      F(T₁,T₂,T₃) = Σ_{(j₁,j₂,j₃) admissible} Π_i d_{j_i} r_{j_i}^{A_i} · ⟨ι_{j}| D^{j₁}(T₁) ⊗ D^{j₂}(T₂) ⊗ D^{j₃}(T₃) |ι_{j}⟩,

  with ι_j the normalised 3j intertwiner, unique because SU(2) is multiplicity-free.
- Admissible means triangle inequality and integer sum.
- **The seam length n drops out exactly.** A seam carries no cost per unit length. Every amplitude has modulus ≤ 1 and equals 1 at
  T = I.
- U(1) control: the same with the admissibility n₁ + n₂ + n₃ = 0 and amplitudes e^{i Σ n_i θ_i}.

**4.4 Conserved surface charges: SU(2) has only Z₂ (BEWIESEN; Lean `su2_grading`).**
- Let φ : Irr → A be an additive charge, φ(0) = 0, conserved under fusion (V_c ⊂ V_a ⊗ V_b ⇒ φ(c) = φ(a) + φ(b)). Then φ(2j) =
  2j·φ(½) with 2φ(½) = 0.
- So the only conserved flux of the SU(2) foam is the parity of 2j: the centre Z₂ = Ẑ(SU(2)). For U(1), φ(n) = nφ(1) is unconstrained:
  integer flux conservation, which is the dual mechanism of the Coulomb phase (Villain duality; the photon as Goldstone of the
  continuous 1-form symmetry).
- **Exact local consequences.**
  - (a) An adjoint face can end on **any** face of spin j ≥ ½ without changing it, since (j, j, 1) is admissible. In U(1) a face of
    charge n ending on a face forces the charge jump m → m ± n.
  - (b) A lone mixed plaquette with spin 1, between 12-layers and 34-layers (T092 §3), is admissible on the four layer sheets through
    its links whenever they carry spins ≥ ½ that continue unchanged ("adjoint glue", weight 3r₁(β_mixed)).
  - (c) A lone mixed plaquette with spin ½, or a lone U(1) mixed plaquette with n ≠ 0, forces spin or charge changes on all four sheets.
  - (b) is the lowest-order genuinely nonabelian inter-layer coupling. It has no U(1) counterpart.

**4.5 What the fused estimates do at fixed physical scale (BEWIESEN, arithmetic).**
- At a physical scale ℓ, faces have A ~ (ℓ/a)² plaquettes, while the screening threshold of §2.3(b) is A ~ 32β log(26/ε) =
  O(log(1/a)) as a → 0 (β ~ b₀⁻¹ log(1/a)).
- So any physical-scale face that **is** fused is screened to Haar at error exp(−c(ℓ/a)²/log(1/a)).
- At fixed physical scale, the entire non-Haar content of the foam therefore sits on the branching (valence ≥ 3) 1-skeleton: seams by
  §4.3 and their junctions.

**4.6 Obstruction: sign-blind foam estimates cannot yield the nonabelian bound (BEWIESEN as stated).**
- Any estimate obtained by exact fusion on 2-valent regions (§4.2), exact seam integration (§4.3), and summation of |amplitudes| over
  admissible spins is a positive surface-gas bound in the data (d_j, r_j^{A}, admissibility).
- (i) Its only group-dependent inputs are spectral data and the admissible set. U(1) has the same kind of data (§4.2).
- (ii) The nonabelian difference in admissibility (§4.4) **enlarges** the admissible set. Every U(1)-admissible configuration maps to an
  SU(2)-admissible one under n ↦ |n|/2: Kirchhoff implies parity and the polygon inequality. A positive sum over a larger set cannot
  gain from non-conservation.
- (iii) Per-face suppression r^{A} ≈ e^{−3A/(2β)} (SU(2)) or e^{−A/(2β)} (U(1)) is not small per plaquette as β → ∞. A positive foam
  gas therefore meets the surface-entropy barrier, and Kotecký–Preiss fails for β > β₀ for both groups. (Exponential lattice-animal
  surface count: standard, EXTERN.)
- **Conclusion.** A genuinely nonabelian coupled-surface estimate must be **sign- or cancellation-sensitive**: it must use the
  3j/6j phases of Eval, or the Z₂-only grading inside a non-positive resummation. Fusion + screening + absolute summation, which is all
  T092–T093 provide, cannot exceed what U(1) also satisfies.

## 5. Remaining obligations (precise)

- **(C1) OFFEN, principal.** A sign-sensitive resummation of the branched SU(2) foam at fixed physical scale. Concretely, decompose
  by the Z₂ grading (§4.4): centre-vortex sheets (half-integer parity) dressed by integer-spin foams. Then prove that the integer-spin
  (SO(3)) dressing is disordered at scale ℓ, with adjoint glue (§4.4b) and adjoint ends (§4.4a) entering with their exact amplitudes.
  The result needed is an O(1)-per-unit-area free-energy cost for Z₂ sheets, uniform in a. This is the Tomboulis-type SO(3)×Z₂ route:
  EXTERN, not read here; a gap in Tomboulis' 2007 argument is reported in the literature (Ito–Seiler), not verified here.
- **(C2) OFFEN.** (B-inv)_bare ⟺ s(ℓ,a) < 1 (§1). Diagonal weights are exhausted; only block geometry and non-diagonal metrics remain.
- **(C3) EXTERN.** Correctness of Shen's framework (Thm 1.2, Thm 6.1) as written. §3 improves only its rate.
- **(C4) EXTERN-classical.** The Turán inequality for I_ν, and monotonicity of I₂/I₁ in β, used in §2.3(b) and §3.5. The C_H route of
  §2.3(a) needs neither.
- The nonabelian IR gap stays OFFEN.

## 6. Status

| part | status |
|---|---|
| T092 constant retraction (C_H valid); T091 32 neighbours | corrected |
| block geometry 32; row sums independent of i, L (L ≥ 3) | BEWIESEN |
| diagonal weighting ≡ unweighted on torus; single-link Dobrushin unrescuable for g² ≤ 30 | BEWIESEN (Lean) |
| fusion along arbitrary dual trees (words with repeats) | BEWIESEN |
| ε_A ≤ C_H β^{3/2}e^{−(A−2)/(32β)}; ε_A ≤ 26e^{−A/(32β)} if r^A ≤ ½ | BEWIESEN; second modulo Turán (EXTERN-classical) |
| positive decomposition, area threshold, fused rate | BEWIESEN (Lean) |
| normalisation t = N²β_Shen (SU(2): β_ours = 4β_Shen) | checked against text |
| fused-root lemma + tree partition ⇒ Shen (6.4) layer term e^{−(L−A)/(256t̄)} | BEWIESEN modulo Shen framework (EXTERN) |
| isotropic closure | not claimed |
| foam form, 2-valent abelian-blindness, length-free seam amplitude | BEWIESEN |
| SU(2) conserved surface charges = Z₂; adjoint ends/glue; U(1) control | BEWIESEN (Lean grading) |
| sign-blind foam estimates cannot give a nonabelian bound | BEWIESEN (obstruction) |
| (C1) sign-sensitive SO(3)×Z₂ resummation; nonabelian IR gap | OFFEN |
