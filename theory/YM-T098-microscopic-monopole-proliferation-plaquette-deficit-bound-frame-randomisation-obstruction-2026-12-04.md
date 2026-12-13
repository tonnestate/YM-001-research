# YM-T098 — Microscopic monopole proliferation in fixed physical boxes; volume-uniform plaquette bound; frame-randomisation obstruction

Date: 2026-12-04. Input: owner/ChatGPT "Microscopic monopole integration" §1–§15. T079–T097 kept; T097 closed in its scope.
Lean: `formal/YM001/MonopoleLoop.lean` (re_mul_comm, re_mul_sq_le, normSq_sub_one, re_perturb, shared_plaquette, other_plaquette,
cost_values, exponent_ok, prod_one_sub_le_exp). It compiles with standard axioms only.

## 1. Referee of the owner derivation

The owner's two-link construction, transport inequality, conditional factorisation and concentration step are all correct. Three
inputs need precision:

- **(a) The volume-uniform bound E v_p ≤ A(β) was not in the ledger.** T092 §4 records it as BEDINGT. It is proved in §2 below, for
  both the untwisted and the twisted measure, so the owner's chain no longer depends on an unrecorded estimate.
- **(b) Isolation constant.**
  - G_ε is taken to contain all faces of all cubes that contain one of the 11 modified plaquettes. That gives K ≤ 11·4·6 = 264
    (crude; the owner's 203 was not checked and is not needed, any fixed K suffices).
  - On G_ε (v ≤ 1/128, so ½Tr > √3/2), every such cube has δη = +1 before the transformation (T096 `bianchi_sign`).
  - After it, exactly p is negative: ≤ −3/8 by `shared_plaquette`. The other 10 modified plaquettes are ≥ 3/8 by `other_plaquette`,
    and all remaining faces are unchanged.
  - So the monopoles are exactly the 4 cubes ∋ p (4D: 2(d−2) = 4). Their dual links bound the dual plaquette of p: an isolated
    elementary loop.
- **(c) Trajectory.** β(a) = b log(a₀/a) + o(log 1/a) with b = 11/(3π²) is a **hypothesis**, of the same type as (H_traj) in T088 §2
  (EXTERN). All continuum statements below are BEDINGT on it.

**Checked details.**
- P′ = APA, with the A's at the same corner, so Re P′ = Re(A²P) (Lean `re_mul_comm`).
- 11 modified plaquettes (6 + 6 − 1). Each of the 10 others contains A^{±1} at exactly one corner, so its ½Tr is Re(A^{±1}Q), with Q a
  conjugate of the original plaquette.
- C(π/3) = 13/2 and C(θ) → 11 − 5√2 as θ ↓ π/4 (Lean `cost_values`).
- ‖U − 1‖² = 2v (`normSq_sub_one`).
- Per-plaquette perturbation ≤ ‖Q − 1‖ (`re_perturb`). Hence ΔA ≤ 13/2 + 11/8 = 63/8.
- The transport inequality μ(M) ≥ e^{−Cβ}μ(G): T is a product-Haar-preserving bijection and T(G) ⊆ M. It holds for every conditional
  law of the pair given the exterior.
- Factorisation: no plaquette and no G_i-plaquette contains links of two different pairs (spacing ≥ 4). So M_i and G_i are functions
  of pair i and Z only.
- Markov, Π(1 − pᵢ) ≤ e^{−Σpᵢ} (Lean `prod_one_sub_le_exp`), and Chernoff P(N < μ/2) ≤ e^{−μ/8} with μ ≥ (n/2)e^{−Cβ}.
- bC: 11·63/(24π²) ≈ 2.926 < 4, and b(11 − 5√2) ≈ 1.459 (Lean `exponent_ok`). So α_max = 4 − b(11 − 5√2) ≈ 2.541.

## 2. Volume-uniform plaquette bound (BEWIESEN; closes T092 §4 caveat)

**Lemma 2.1.** For the SU(2) Wilson measure on an isotropic 4-torus, at every β ≥ 4/π² and every volume,

    E_β v_p ≤ A(β) = (8 + log β − (2/3) log c_H)/β,   c_H = 8/(3π³).

For the twisted measure (any closed τ admitting a zero-action configuration, e.g. the T096 twist eater), E_τ v_p^τ ≤ 6A(β).

*Proof.*
1. f(β) = log Z(β) is convex, with f(0) = 0 (Haar probability) and f′ = −E_β 𝒜. Convexity at 0 gives
   0 ≥ f(β) + βE_β𝒜, i.e. E_β𝒜 ≤ −log Z(β)/β.
2. Lower bound on Z.
   - Let B be the set where every link lies within angle δ of I (resp. of the twist-eater link U*_e).
   - The Haar angle density is (2/π) sin²θ and sin θ ≥ 2θ/π, so Haar(ball_δ) ≥ c_H δ³.
   - On B each plaquette is a product of 4 conjugated factors of angle ≤ δ, so Re ≥ cos 4δ by T096 `re_prod_ge` and `re_conj`. Hence
     v_p ≤ 1 − cos 4δ ≤ 8δ².
   - Z ≥ (c_H δ³)^{N_E} e^{−8βδ²N_P}.
3. N_E/N_P = 2/3 in d = 4. Taking δ² = 1/β (δ ≤ π/2) gives E𝒜/N_P ≤ A(β).
4. Translation and hypercubic symmetry make E v_p independent of p.
5. Twisted case:
   - The twisted measure is invariant under translations along the sheet.
   - A transverse translation equals a centre link transformation (τ → τδz), which preserves Haar measure and v^τ.
   - Hence E_τ v_p^τ depends only on orientation, and each of the 6 orientation classes holds N_P/6 plaquettes. ∎

## 3. Theorem 3.1 (microscopic SO(3)-monopole proliferation)

BEWIESEN at fixed lattice; continuum part BEDINGT on the trajectory hypothesis.

**Fixed lattice.** For every C > 11 − 5√2 there is ε_C > 0 such that, for n separated two-link pairs in any box, under ν₀ and under
ν_τ (with A(β) → 6A(β)):

    P(no isolated elementary loop M_i) ≤ 2K A(β)/ε_C + exp(−n e^{−Cβ}/2),
    P(N_M < n e^{−Cβ}/4)              ≤ 2K A(β)/ε_C + exp(−n e^{−Cβ}/16).

For C = 63/8 one may take ε = 1/128.

- Under the twist, use v^τ and the signs of τ_pU_p. A closed τ has Π_{∂c} τ = 1, so the cube charge is unchanged, and centre elements
  commute with A.

**Continuum (BEDINGT on the trajectory).**
- In a box of fixed physical side R, n ≍ (R/a)⁴ and A(β(a)) → 0.
- Hence P(box monopole-free) → 0, and P(N_M ≥ a^{−α}) → 1 for every α < 4 − (11/(3π²))(11 − 5√2) ≈ 2.541. This holds under both
  ν₀ and ν_τ.
- This supersedes the scope restriction of T096 Thm 4.1 / T097 §4 for **microscopic** monopoles.
- It is **not** a renormalised monopole density, and it is not confinement.

**Corollary 3.2 (Maxwell control: proliferation is abelian-blind, BEDINGT on EXTERN Coulomb phase).**
- The construction lives in the U(1) subgroup generated by A, so the fixed-β statement holds verbatim for compact U(1). In that case
  "monopole" means a cube with an odd number of plaquettes with cos θ_p < 0.
- Compact U(1) at large β is in the Coulomb phase (Guth; Fröhlich–Spencer; EXTERN). So microscopic Z₂-monopole proliferation does not
  imply confinement or a gap.

## 4. Coarse charges (identity, BEWIESEN)

- For η′ = ηχ_p and any 3-chain C: Π_{c∈C}(δη′)_c = η′(∂C).
- If p ∉ ∂C, this equals Π_{c∈C}(δη)_c. So elementary loops inside a block do not change its coarse boundary charge.
- Coarse charges change only through sign flips on block faces. This is exactly where Theorem 3.1 gives nothing, because creating a
  sign flip on a coarse block face is a coarse-scale twist (T095).

## 5. Frame-randomisation obstruction for measure-transport proofs (new, BEWIESEN)

The owner's method is a Haar-preserving transport T together with the action change ΔA. §V asks to push it to physical-scale
structures. The natural form is the Gibbs–Jensen transport bound below.

**Lemma 5.1 (Gibbs–Jensen transport bound).**
- For every product-Haar-preserving bijection T on configurations,

      Z_τ/Z₀ = E₀[e^{−β(𝒜_τ∘T − 𝒜₀)}] ≥ exp(−β E₀[𝒜_τ∘T − 𝒜₀]),   i.e.   F_v ≤ β·E₀[𝒜_τ∘T − 𝒜₀].

- This is the direction C1 needs: an upper bound on F_v.

**Lemma 5.2 (frame randomisation).**
- Setting:
  - Let T_g be fixed-element link multiplication, U_e ↦ g_e U_e. It is Haar-preserving.
  - In the word of plaquette p, the inserted elements sit at its corners. Let G_{p,v} be the product of the insertions at corner v.
  - μ is ν₀ or ν_τ; both are gauge invariant.
- Then for SU(2):

      E_μ[½Tr(τ_p (T_gU)_p)] = τ_p · Π_{v corner of p} Re(G_{p,v}) · E_μ[½Tr U_p].

- *Proof.*
  - Gauge invariance at corner v maps X G Y ↦ X k⁻¹Gk Y, and the four corners of p are distinct vertices.
  - Average over k ∈ Haar(SU(2)); by Schur, ∫ k⁻¹Gk dk = (½Tr G)·I.
  - Do this independently at each corner. ∎
- For U(1), k⁻¹Gk = G, and charge conjugation symmetry gives Re(Π_v G_{p,v})·E[cos θ_p] instead.

**Corollary 5.3.**
1. With fixed insertions, E₀[𝒜_τ∘T_g − 𝒜₀] = Σ_p E[½Tr U_p](1 − τ_p Π_v Re G_{p,v}).
   - For SU(2) only the corner-wise real parts survive. Commutator (holonomy) structure is averaged out.
   - Example: for the twist eater (A = i on seam 1, B = j on seam 2), the corner product at a crossing plaquette is Re(B⁻¹A) = Re k = 0.
     So the transport cost there is E[½Tr U_p] ≈ 1, not the classical 0. The single-insertion seam plaquettes cost
     (1 − Re A)E½Tr = E½Tr each.
   - The nonabelian twist-eating mechanism (T096 R2) is therefore **invisible** to every fixed-frame transport bound.
   - For U(1) the same bound reproduces the classical curl cost times ⟨cos θ⟩. The method is not degraded there.
2. The owner's two-link trick works because all insertions of the decisive plaquette sit at one corner (A·A at x), and the bound is
   pointwise on G_ε. Neither feature survives at coarse scale:
   - a coarse sign flip needs insertions at many corners, which Lemma 5.2 randomises;
   - pointwise small-field control over a block of ℓ⁴ plaquettes fails once ℓ⁴A(β) ≳ 1.
3. **Precise obligation (F).** Any transport proof of a physical-scale twist or vortex estimate must use **configuration-dependent,
   gauge-covariant** insertions, g_e(U) = W_e(U) A W_e(U)⁻¹ with W built from parallel transporters.
   - Such T is no longer automatically Haar-preserving. Its Jacobian is a functional of the SO(3) frame field.
   - This is the first point in the ledger where the non-commutativity of SU(2) enters an estimate of C1-type in a way that U(1) does
     not mirror. No bound on that Jacobian is obtained here. OFFEN.

## 6. Status

| part | status |
|---|---|
| two-link transformation, 11 plaquettes, signs, ΔA ≤ 63/8, C → 11 − 5√2 | BEWIESEN (Lean core) |
| E v_p ≤ A(β), E_τ v^τ ≤ 6A(β), volume-uniform (T092 §4 caveat closed) | BEWIESEN |
| μ(M) ≥ e^{−Cβ}μ(G) incl. conditional; factorisation; Markov/Chernoff bounds | BEWIESEN |
| P(box monopole-free) → 0, N_M ≥ a^{−α} (α < 2.541) under ν₀ and ν_τ | BEDINGT (trajectory hypothesis, EXTERN) |
| proliferation ⇏ confinement (U(1) analogue) | BEDINGT (Coulomb phase EXTERN) |
| interior loops leave coarse charges invariant | BEWIESEN |
| Gibbs–Jensen transport bound F_v ≤ βE₀[Δ𝒜] | BEWIESEN |
| frame randomisation: fixed-frame transports blind to twist eating | BEWIESEN |
| (F) gauge-covariant transport with controlled Jacobian | OFFEN |
| renormalised monopole density, (V)/C1, neutral-sector gap, IR mass gap | OFFEN |
