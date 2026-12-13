# YM-T091 — S3b via the effective action S_eff = Σ_X Φ_X: referee, nonlocal summability, window obstruction

Date: 2026-12-04. Builds on T090 (S3a criterion, (B-inv)). T079–T090 and all Lean files are unchanged. No Lean work, by owner order:
the elementary inequality is not formalised before its applicability is settled.

## 1. Referee of the owner criterion (BEWIESEN, with one normalisation)

- **TV step.** For conditional densities ∝ e^{−h} and e^{−h′}, TV ≤ tanh(osc(h − h′)/4). This is the standard Dobrushin estimate.
  Restricting to the gauge-invariant σ-algebra can only lower TV, so c^inv_ij ≤ c_ij ≤ tanh(D_ij/4).
- **Mixed oscillation.** Only the Φ_X with X ∋ i, j depend on both blocks. Each difference Φ_X(·, x_j) − Φ_X(·, y_j) has oscillation
  ≤ 4‖Φ_X‖_∞ in x_i, so D_ij ≤ 4Σ_{X∋i,j}‖Φ_X‖_∞.
- **Normalisation.** ‖Φ_X‖_∞ must be the **centred** norm, inf_c ‖Φ_X − c‖_∞ = osc(Φ_X)/2. Otherwise additive constants count.
- **Criterion.** tanh u ≤ u, and summing over j: Σ_j c^inv_ij ≤ Σ_{X∋i}(|X|−1)‖Φ_X‖_∞ =: κ_i. The criterion sup_i κ_i < 1 is
  sufficient. Correct.
- **Wilson-form calibration.** For Φ_p = −β x_p, the centred norm is β. A block link lies in 6 plaquettes with |X| − 1 = 3, so
  κ = 18β. The criterion holds iff β_W < 1/18, i.e. g² > 72. This is 4× better than T090 §2(a), because of tanh.

## 2. Nonlocal generated interactions: exact summability condition (BEWIESEN)

- Let Δ be the maximal degree of the block adjacency graph. The number of connected X ∋ i with |X| = n is ≤ (eΔ)^{n−1}. This is the
  standard lattice-animal bound, cited.
- If ‖Φ_X‖_∞ ≤ ε e^{−ϰ|X|} for |X| ≥ 2, then

      κ_i ≤ ε Σ_{n≥2} (n−1)(eΔ)^{n−1} e^{−ϰn} = ε e^{−ϰ} r/(1−r)²,   r := eΔ e^{−ϰ}.

- **Corrected 2026-12-04 (owner).** ϰ > log(eΔ) is **sufficient** for this majorant to converge. It is **not necessary** for the
  summability of the actual interactions, which can be summable below the threshold. (For 4D block links Δ = 18 and
  log(eΔ) ≈ 3.89.)
- Distance-type bounds ε e^{−ϰ d(X)} lead to the same sufficient condition on d.
- **Corrected.** A one-loop-type upper bound ~ g_k² e^{−δ d(X)} with δ = O(1) does **not** prove that κ_i diverges. It is only too
  weak to establish convergence. Proving convergence requires either a decay rate above the sufficient threshold (e.g. large blocks
  with δ·L ≥ log(eΔ)) or a cancellation-sensitive bound on the actual Φ_X. OFFEN.

## 3. Window obstruction (BEWIESEN as an implication; Bałaban form EXTERN)

**Proposition 3.1.** Suppose at scale k the effective action is S_eff = β_k S_W + R, with mixed oscillation D_ij(R) ≤ r for adjacent
block links. Then:
- The mixed oscillation of β_k x_p in (U_i, U_j) is 4β_k: choose x_j, y_j so that x_p ranges over ±1.
- Hence D_ij ≥ 4β_k − r.
- The owner criterion (and every D-based criterion) **fails** as soon as Σ_j tanh((4β_k − r)/4) ≥ 1, in particular when
  18·tanh(β_k − r/4) ≥ 1.

**Consequence along the trajectory.**
- In Bałaban's controlled regime (EXTERN; CMP 109/122, under (H_traj)), S_eff = g_k⁻² S_W + O(1) on small fields, so r = O(1) while
  β_k = 4/g_k² ≥ 4/ε_B² ≫ 1. The criterion fails on **every** scale that Bałaban controls.
- The criterion can only become verifiable where β_k ≲ 1/18 + O(r), i.e. g_k² ≳ 72 for Wilson-dominated actions.
- **Scope (corrected).** All of §3 concerns the sufficient D-norm criterion. A large D_ij gives **no lower bound** on the actual
  c^inv_ij. Block and gauge-invariant contraction are not excluded.
- Between ε_B and g_D ≈ √72 there is no small parameter and no control of Φ_X. This is T082 Obstruction B in Dobrushin form, with a
  sharper threshold: g² > 72 instead of T080's g⁴ > 1.8·10⁴.
- "Strong effective coupling" (β_k small) alone is **not** enough (§2). The generated tails need decay rate ϰ > log(eΔ) at that scale.

**U(1) control.**
- In the Coulomb phase the abelian effective coupling at large scales stays finite (e_R), with no growth. So β_eff ≈ 1/e_R² does not
  fall below 1/18 on any scale, and the criterion correctly fails.
- An argument **via the D-norm criterion** must therefore prove that the nonabelian effective coupling grows past the threshold.
  Other contraction routes are not bound by this. One-loop growth
  (b₀ > 0) is perturbative and leaves the regime before reaching it.

## 3a. Genuine single-link Dobrushin obstruction (owner/ChatGPT derivation; checked, BEWIESEN)

**Construction.**
- In 4D a link e has 6 staples, and each of its 18 neighbour links occurs in exactly one staple, so the staples can be chosen
  independently.
- Choose five staples with sum 0 (unit quaternions: three at 120° in a plane plus an antipodal pair).
- Flipping one link of the sixth staple S turns S into −S. After the Haar substitution U → US⁻¹ this gives
  dν_± = e^{±β_W x₀}dU/Z with x₀ = ½tr U, and Z_+ = Z_− = E cosh(β_W x₀).

**Distance.**
- TV = E sinh(β_W|x₀|)/E cosh(β_W x₀).
- The Haar density of x₀ = cos θ is (2/π)sin²θ, so E|x₀| = 4/(3π). Using sinh u ≥ u and cosh(β_W x₀) ≤ cosh β_W:

      c_ij ≥ 4β_W/(3π cosh β_W),   Σ_j c_ij ≥ 24β_W/(π cosh β_W).

- At β_W = 2/15 this is 1.0096 > 1.
- **Monotonicity.** With A = E sinh(β|x|) and B = E cosh(βx), A′B − AB′ = E[|x|cosh]·E[cosh] − E[sinh]·E[|x|sinh] ≥ 0,
  because cosh ≥ sinh ≥ 0 pointwise.

**Result.** g² ≤ 30 ⇒ the actual single-link Dobrushin constant κ_TV > 1.
- This is a failure of the actual contraction, not only of a majorant.
- It does **not** refute block or gauge-invariant contraction ((B-inv), T090 §3).
- An independent preprint (A. R. Cohen, exact SU(2) Dobrushin threshold, aixiv.online) is reported by the owner; not checked here.

## 4. Further risk: Gibbsianness of the exact block measure (OFFEN)

- S_eff = Σ_X Φ_X with absolutely summable Φ requires the exact block-spin measure to be quasilocal (Gibbsian).
- For Ising block-spin maps at low temperature this fails (van Enter–Fernández–Sokal 1993), through hidden phase transitions of the
  fibre conditioned on atypical block data. For gauge theories, block data that force flux (Stokes, T087) can give degenerate
  fibre minimisers, the same mechanism.
- Excluding this needs fibre uniqueness for **all** block configurations, not only small fields. OFFEN. It is a prerequisite only of the potential route §1–3. It is **not** needed for the kernel route of §6 (owner correction).

## 5. Result

| part | status |
|---|---|
| c^inv ≤ tanh(D/4), D ≤ 4ΣΦ, criterion sup_i Σ(\|X\|−1)‖Φ_X‖ < 1 (centred norms) | BEWIESEN |
| Wilson-form threshold β_W < 1/18 (g² > 72) | BEWIESEN |
| ϰ > log(eΔ) ≈ 3.89 suffices for majorant convergence; not necessary; a diameter bound does not imply divergence | BEWIESEN (corrected) |
| criterion fails on every Bałaban-controlled scale | BEWIESEN (given Bałaban form, EXTERN) |
| actual single-link Dobrushin contraction fails for g² ≤ 30 | BEWIESEN (owner derivation, checked) |
| control of Φ_X in the window ε_B < g < √72, with tails ϰ > log(eΔ) | OFFEN: the genuine nonabelian estimate |
| quasilocality of the exact block measure | OFFEN (prerequisite) |

## 6. Scope correction and kernel route (2026-12-04, owner input; checked)

**Hölder weighting (BEWIESEN).**
- Σ_j e^{θs₀d_ij}c_ij = Σ_j (e^{s₀d_ij}c_ij)^θ c_ij^{1−θ} ≤ M^θ κ^{1−θ}, where d_ij = |t_i − t_j|. This is < 1 for
  0 < θ < −log κ/(log M − log κ).
- The weight is submultiplicative (d_ik ≤ d_ij + d_jk). Hence Σ_j e^{θs₀d_ij}(Σ_n Cⁿ)_ij ≤ 1/(1 − κ_θ).
- With T090 §1 steps 3–6 this gives m_phys ≥ θs₀/τ₀.
- No universal 3.89 per block is required. §2 is a statement about one majorant only.

**Actual conditional block kernels of the bare Wilson measure.**
- Take as blocks the sets of fine links inside space-time cubes of physical side ℓ, at spacing a.
- The Wilson action is nearest-neighbour, so μ_i(·|rest) depends only on the adjacent blocks: c_ij = 0 for non-adjacent i, j. At most
  **32** neighbours (corrected 2026-12-04 from 80, T093 §1): a plaquette spans two directions, so the blocks it touches differ in at
  most two block coordinates, by ±1: 4·2 + 6·4 = 32.
- Hence M ≤ e^{s₀}κ for every s₀, and temporal summability is automatic.
- No effective potential and no quasilocality are needed.
- S3b reduces exactly to

      (B-inv)_bare:  sup_i Σ_j c^inv_ij(ℓ, a) ≤ κ < 1, uniformly in a → 0 and in the volume,

  where TV is on block-i functions invariant under gauge transformations at all sites of block i, and arbitrary fine boundary data is
  allowed.

**Necessary condition (BEWIESEN, elementary).**
- For every gauge-invariant w with |w| ≤ 1, for instance w = ½tr hol(γ) with γ ⊂ i, c^inv_ij ≥ ½|E_x w − E_y w|.
- So (B-inv)_bare requires **screening of boundary holonomy changes within one block**: no change of neighbouring boundary data may
  shift block-internal Wilson loops by more than 2κ in total over the neighbours.
- Pure-gauge boundary changes, including central singular gauge transformations supported in i ∪ j, are invisible to c^inv.
  Genuine boundary flux (Stokes, T087) must be disordered within the block.

**Maxwell control.** In the U(1) Coulomb phase, a quantised boundary flux produces a Coulomb field that shifts internal loops by O(1).
So (B-inv)_bare fails at every ℓ, as required.

**Status.** (B-inv)_bare is OFFEN. It is the precise nonabelian estimate: screening of physical boundary flux within one block of
physical size, uniformly in a. Neither a lower bound (obstruction) nor an upper bound (estimate) has been established.
