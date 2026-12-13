# YM-T106 — Multi-path blockings at a fixed physical scale: one-step blockings are UV-randomized (rejected); curvature–retention anti-concentration bound for every blocking

Date: 2026-12-04. Scope: owner order — Bałaban-type multi-path blocking at a fixed physical scale. The order asks for three
things at once:
- (R) retention of renormalized observables;
- (BE) uniform positive Bakry–Émery curvature;
- B2 and B3 without assuming clustering;

and it rejects any blocking whose curvature comes from information loss. Nothing in T079–T105 is changed.
Lean: `formal/YM001/MultiPathRandomization.lean` (pow_le_exp, exp_sub_one_le, tv_bound, small_ball, median_bound), plus
T105 `ConvolutionSmoothing.lean`. All compile with standard axioms only.

**Result.**
1. **Rejection theorem (BEWIESEN), Thm 1.2.** Every one-step blocking whose block variables are functions of transports along
   link-disjoint (more generally, privately segmented) paths of length ≍ ℓ★/a is asymptotically independent of the fine
   field at a fixed physical scale:
   - the total-variation distance is ≤ 2MK₀(β)e^{−(m−3)/(4β+1)} → 0 whenever aβ(a)log M → 0;
   - this covers path-product, parallel-tube averages (even densely packed), and Swendsen staple averages with link-disjoint
     legs, with any projection or weights;
   - (R) fails for all of them, and their curvature is information-loss curvature (T105 §3). They are rejected.
2. **Curvature–retention bound (BEWIESEN), Thm 2.1, for every blocking.** Ambient BE(κ) forces
   P(θ_p ≤ θ₀ | rest) ≤ (2/(3π))e^{(2−κ)π²/2}θ₀³ for every block plaquette angle. In particular the median block angle is
   ≥ (3π/(4e^{(2−κ)π²/2}))^{1/3} ≥ 0.0496.
   - (R) at a concentration level below this is incompatible with (BE).
3. **What survives.** Only blockings built from heavily overlapping path families can satisfy (R): hierarchical Bałaban
   blocking, or covariant heat-kernel/flow smearing. For these, (BE), B2 and B3 at ℓ★Λ = O(1) are **OFFEN**:
   - no estimate is proved;
   - no obstruction beyond Thm 2.1 and the conditional T104 Prop 3.3 exists.
   - B3 for them is a constrained UV statement of (H_traj) type, which needs Bałaban (EXTERN). It cannot be obtained here
     without clustering.

## 1. UV randomization of one-step multi-path blockings

**Hypothesis (H_m).**
- V = Φ(T₁, …, T_M) for some measurable Φ. Here T_k is the transport along a lattice path P_k.
- Each P_k contains a private set S_k of ≥ m links, each traversed once and lying on no other P_{k′}.
- I = ⋃S_k is plaquette-sparse: no plaquette contains two links of I.

**Lemma 1.1 (H_m holds for the standard one-step families; BEWIESEN).**
- **Straight parallel paths** in direction μ, with transverse positions in Z³:
  - 2-colour the transverse lattice by parity;
  - path k takes its interior links at longitudinal positions ≡ colour(k) (mod 2).
  - A plaquette contains two μ-links only if they are on transversally adjacent lines at the same longitudinal position,
    which is excluded by the colouring. Transverse links are not in I. (T105 §1 is the isolated-line case.)
  - So m ≥ ⌊(ℓ−2)/2⌋, for arbitrarily dense tubes.
- **Staples** with link-disjoint middle legs: the same construction on the legs.
- Hence path product, tube averages Proj_{SU(2)}(Σ_k w_kT_k), staple averages, and any weights or projection all satisfy
  (H_m) with m ≍ ℓ.

**Thm 1.2 (UV randomization; BEWIESEN).**
- Assume (H_m) with m ≥ 3, and let ω′ be the links outside I.
- (i) By T105 §1, given ω′ the links of I are independent von Mises–Fisher with s ≤ 6β. This uses only plaquette sparsity
  and the form of the Wilson action.
- (ii) T_k = c₀u₁c₁⋯u_{m_k}c_{m_k}, with ω′-measurable c's. The density of T_k given ω′ is a convolution of translated vMF
  densities. Translation preserves the Fourier norms ρ_j, so by T105 §2:

      ‖p(T_k | ω′) − 1‖_∞ ≤ ε := K₀(β)(4β/(4β+1))^{m−3} ≤ K₀(β)e^{−(m−3)/(4β+1)}.

- (iii) The T_k are conditionally independent, because the S_k are disjoint. Hence the density of law(T | ω′) with respect
  to Haar^M lies in [(1−ε)^M, (1+ε)^M] (T105 `prod_ratio`).
- (iv) By data processing and `tv_bound`, for Mε ≤ 1:

      TV( law(V, ω′), Φ_*Haar^M ⊗ law(ω′) ) ≤ (1+ε)^M − 1 ≤ 2Mε.

- (v) For bounded ω′-measurable F: E_ν★|E[F|V] − E F| ≤ 4Mε‖F‖_∞, the retention ratio Var(E[F|V])/Var F is O(Mε), and
  the mutual information is I(V; ω′) ≤ M log((1+ε)/(1−ε)).
- **Fixed physical scale.** m ≍ ℓ★/a and M ≤ poly(ℓ★/a)·N_b. So Mε → 0 along every trajectory with aβ(a)log(1/a) → 0, in
  particular under asymptotic freedom.
- **Dense class.** If the tubes have time-width < ℓ, choose I disjoint from the spatial links of a time slice t₀. Then all
  time-t₀ observables (dense in ℋ_L, T104 Thm 4.3) are ω′-measurable, and **none is retained**.
- For these blockings B3 is the unconditional decay up to O(Mε) (as in T105 Prop 4.2), and the bridge is tautological.
- ~~Under Haar^M, Φ is equivariant … curvature of ν★ is that of Haar~~ — superseded by §5 (S2, S3): the rejection rests on
  the failure of (R), proved at TV level, not on a curvature identity.

**Scope.**
- (H_m) fails for families of paths that share links. Examples:
  - hierarchical (nested) Bałaban blocking: step L = 2 averages short paths before noise accumulates, then iterates;
  - covariant heat-kernel or flow smearing Σ_P w(P)T_P over all paths.
- Such blockings can retain information, so the theorem does not touch them.
- The dichotomy is sharp: private long segments imply randomization.

## 2. Curvature–retention bound for every blocking

**Thm 2.1 (BEWIESEN; Lean `small_ball`, `median_bound`).**
- Let ν★ = e^{−S★}dV on SU(2)^{E_b} satisfy Ric + Hess S★ ≥ κ in single-link directions, with any blocking.
- (i) T104 Lemma 2.1: the conditional density of V_b given the rest has max/min ≤ e^{(2−κ)π²/2}. Its minimum is ≤ 1, so it
  is ≤ e^{(2−κ)π²/2} relative to Haar.
- (ii) Let V_p = V_bW_p, with W_p depending on the rest. The Haar angle density is (2/π)sin²θ, so
  P(θ_p ≤ θ₀ | rest) ≤ e^{(2−κ)π²/2}(2/π)θ₀³/3.
- (iii) Median: θ_med ≥ (3π/(4e^{(2−κ)π²/2}))^{1/3} ≥ (3π/(4e^{π²}))^{1/3} ≈ 0.0496.
- (iv) Retention at a perturbative level means block holonomies concentrated at angle ~ g★ ≪ 1. That is incompatible with
  (BE): ambient BE at scale ℓ★ requires a typical block angle ≳ 0.05.
- This strengthens T104 Prop 2.2 (mean) to a distributional statement.
- At ℓ★Λ = O(1) the physical block angles are expected to be O(1), so the bound does not decide that case.

## 3. Assessment of the three requirements

| blocking class | (R) retention | (BE) | B2/B3 without clustering |
|---|---|---|---|
| one-step, privately segmented paths (path product, tubes, staples) | **fails** (Thm 1.2) | only information-loss curvature → rejected | B3 ≡ original decay (tautological) |
| hierarchical Bałaban / overlapping smearing, perturbative scales | plausible (AF, EXTERN) | fails (T104 Prop 3.3, BEDINGT; Thm 2.1 below angle 0.05) | B3 = constrained UV statement, (H_traj), EXTERN |
| hierarchical Bałaban, ℓ★Λ = O(1) | expected, unproved | OFFEN (no estimate, no obstruction) | OFFEN |

Requirements (R) + (BE) + B2/B3 together at a fixed physical scale are **not established**. There is no rigorous route to
them with the present tools. The surviving object is a hierarchical, overlapping-path blocking at the crossover scale; its
curvature must come from the non-concentration of renormalized holonomies (Thm 2.1), not from information loss.

Maxwell (U(1)):
- Thm 1.2 holds verbatim, with circle Fourier ρ₁ ≤ 2s/(2s+1).
- Thm 2.1 is void, because Ric = 0 already forbids BE (T104 Prop 2.4).
- No false gap.

## 4. Status

| item | status |
|---|---|
| (H_m) for path product, dense parallel tubes (parity colouring), staples | BEWIESEN |
| UV randomization: TV ≤ 2MK₀(β)e^{−(m−3)/(4β+1)}; no retention; B3 tautological; rejected | BEWIESEN |
| BE(κ) ⇒ P(θ_p ≤ θ₀) ≤ (2/3π)e^{(2−κ)π²/2}θ₀³; median ≥ 0.0496 | BEWIESEN |
| hierarchical/overlapping blockings: (R), (BE), B2, B3 at ℓ★Λ = O(1) | OFFEN |
| independent B3 without clustering for an informative blocking | OFFEN (requires Bałaban (H_traj), EXTERN) |

## 5. Scope correction (2026-12-04, owner review)

This section corrects §1–§3. Where they conflict, §5 wins. Nothing in T079–T105 changes.

- **S1 (locality, volume).** M counts the paths that enter V. For all block links, M ∝ N_b, so the global bound
  TV ≤ 2Mε is **not** uniform in volume. The correct statement is local. For every finite set B of block links, with M_B the
  number of paths entering V_B:

      TV( law(V_B, ω′), Φ_*Haar^{M_B} ⊗ law(ω′) ) ≤ 2 M_B ε   (M_B ε ≤ 1).

  - Thm 1.2 (v) holds in the same local form, for F that depend on finitely many links.
  - "Mε → 0" in §1 means M_B ε → 0 for every fixed B of fixed physical size. That is uniform in volume.
- **S2 (TV, not C²).** For a general Φ, Thm 1.2 shows only that law(V_B) is TV-close to Φ_*Haar.
  - It gives no C² bound on S★, and no statement about Ric + Hess S★.
  - A C² statement exists only for the path product (T105 §2–§3).
  - The rejection of these blockings is therefore an (R) statement (no retention). It is not a curvature identity.
- **S3 (when the reference measure is Haar).** Φ_*Haar^M = Haar on the block links requires two things:
  - every P_k runs between the same block endpoints;
  - Φ is equivariant under gauge transformations at those endpoints.
  Otherwise Φ_*Haar^M is some fixed measure that does not depend on β. S1 and S2 are unaffected.
- **S4 (dense class).** The claim "no time-t₀ observable retained" needs a slice t₀ whose spatial links avoid I. It holds when
  the tubes have time-width < ℓ, or when the private runs lie off t₀. It is not generic.
- **S5 (sparsity across directions).** Two issues in Lemma 1.1:
  - Staple end links are not private, since staples with common endpoints share them. Only the legs are private.
  - The parity colouring handles one direction only. Families that mix directions (staple legs, multi-direction tubes) can put
    two private links of different directions in one plaquette.
  - Fix:

        I₈ = {(z, μ) : Σᵢ zᵢ ≡ 2μ (mod 8)}

  - Lean `I8_sparse`: no plaquette contains two links of I₈.
  - Lean `I8_run`: every straight run of 8 links contains a link of I₈.
  - Hence (H_m) holds for every link-disjoint family whose private straight runs have total length r_k, with m ≥ Σ⌊r_k/8⌋ ≍ ℓ.
    The constants in Thm 1.2 change only through m → m/8.
- **S6 (coupling trajectory).** M_B ε → 0 needs log M_B − (m−3)/(4β+1) → −∞. With m ≍ ℓ★/(8a) and M_B ≤ poly(ℓ★/a), that
  is aβ(a)log(1/a) → 0.
  - This is a condition on the chosen bare trajectory β(a).
  - It holds for the asymptotic-freedom choice β(a) ∝ log(1/a). No continuum statement is used.
- **S7 (Thm 2.1).** Thm 2.1 assumes **ambient** (single-link) BE, which is stronger than the horizontal BE of T104 Thm 3.1.
  It says nothing about measures that satisfy only horizontal BE.
- **S8 (meaning of "Bałaban-type").** In T106 this means one-step families only. Nested Bałaban L-steps and covariant
  heat-kernel or flow smearing are **not** covered, by §1 Scope or by §3.

Lean: `formal/YM001/MultiPathRandomization.lean` adds `I8_sparse` and `I8_run` (standard axioms only).
