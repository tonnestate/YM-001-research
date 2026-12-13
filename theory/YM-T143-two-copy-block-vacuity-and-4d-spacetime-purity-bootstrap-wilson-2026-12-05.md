# YM-T143 — Vacuity of local two-copy block certificates; 4D spacetime purity bootstrap for Wilson YM (2026-12-05)

Builds on T139 (two-copy identity), T141 (explicit strong-coupling constants, agent, BEDINGT), and T142 (volume scaling).
Sources:
- [R25] Rao, arXiv 2510.08427 v2. Read by an agent; HTML §1–6.1 verbatim.
- [L26] Lu, arXiv 2611.11049 and the CertifiedGaps blueprint ch. 2/9. The blueprint was read; the paper body was not (HTML 404).
- [G26] Grover, arXiv 2611.07400. Read by an agent; HTML §I–IV.3 verbatim.
All three are EXTERN. Formulas are quoted from the agent reports; they are ZITAT only where marked as verbatim there.

## A. Frustration-compensated two-copy certificate Δ ≥ ω* − 2F_H

**Source check.** In [R25] the inequality reads λ1−λ0 ≥ A − 2B, with A ≤ λ0+λ1 from an NPA hierarchy and B ≥ λ0 from an upper-bound hierarchy. A block decomposition with F = E0 − Σ w_B e_B does not appear there. Per the agent's summary [S], the hierarchy converges at level n, i.e. not uniformly in volume.

**Reduction (BEWIESEN).** Let H = Σ w_B h_B, e_B = λ0(h_B), and ω_B = λ1(h_B) − λ0(h_B), with eigenvalues taken on the whole space and counted with multiplicity.
- On ∧², λ_min(h_B⊗1 + 1⊗h_B) = λ0(h_B) + λ1(h_B).
- Hence E0+E1 ≥ Σ w_B(2e_B + ω_B), i.e. Δ ≥ Σ w_B ω_B − 2F_H.
- The single-copy form, Weyl applied to the operator H − Σ w_B e_B ≥ G := Σ w_B ω_B(1−P_B), gives the stronger bound Δ ≥ λ1(G) − F_H. Since λ0(G) ≤ F_H, this dominates the two-copy form.

**Satz 23 (BEWIESEN): local blocks are vacuous.** Let h_B act on a proper subsystem whose complement, has gauge-invariant multiplicity space of dimension ≥ 2 in the channel c0 that carries a ground vector of h_B. Then ω_B = 0.
- Proof: take φ a ground vector of h_B and χ1 ⊥ χ2 in the complement. Then (φ⊗χ1) ∧ (φ⊗χ2) ∈ ∧² has energy 2e_B. ∎
- This carries over to the gauge-invariant space ⊕_c 𝓗_B(c)⊗𝓗_rest(c), with all Gauss sectors and boundary intertwiners kept, whenever dim M_rest(c0) ≥ 2, where M_rest(c0) is the multiplicity space.
- Consequence: every certificate built from fixed-size local blocks gives Δ ≥ −2F_H ≤ 0. A non-trivial ω* needs global constraints. In [R25] these come from the full ∧² algebra relations, at a level that grows with n.

**Absolute frustration (empirical evidence; `ks_graph cube 1 fcert`, plaquette blocks with κ/n_p(e) per edge, full gauge-invariant space, dense eigensolve).**

| g² | E0 | gap | Σ e_B | F_H (absolute) | F/N_p | Σ ω_B |
|---|---|---|---|---|---|---|
| 40 | −2.4999939e−4 | 60.0001 | −4.99999e−4 | 2.49999e−4 | 4.17e−5 | <2e−15 |
| 20 | −1.9999185e−3 | 30.0010 | −3.99982e−3 | 1.99990e−3 | 3.33e−4 | <5e−16 |
| 8 | −3.1200447e−2 | 12.0156 | −6.23919e−2 | 3.11914e−2 | 5.20e−3 | <2e−16 |
| 4 | −0.2439774 | 6.1222 | −0.4868330 | 0.2428556 | 4.05e−2 | <2e−16 |

- ω_B vanishes to machine precision, as Satz 23 predicts.
- F_H ≈ |E0|. At strong coupling the plaquette blocks recover about twice the true vacuum energy, because the bond-splitting overcounts −γ²/κ shifts.
- Uniformity is already ruled out by Satz 23 alone (WIDERLEGT as a route to uniformity). That F_H is extensive is expected but measured here on one volume only, so it is not evidence.
- The extensive cancellation the user asked for does not occur in E-based certificates. It does occur in ratios of partition functions (part B).

## B. Spacetime purity bootstrap for 4D Wilson Yang–Mills

Notation: Z(x) for the periodic lattice with side vector x ∈ N⁴, D_i doubles side i, and P_i(x) = Z(D_i x)/Z(x)².

**Satz 24 (BEWIESEN; transfer positivity for every compact G and every direction).**
- The Wilson kinetic kernel K(U) = exp((β/d_F) Re χ_F(U)) = Σ_k (β/2d_F)^k (χ_F+χ̄_F)^k/k! has character coefficients c_ρ ≥ 0, because tensor powers of F⊕F̄ decompose with nonnegative multiplicities. For faithful F, c_ρ > 0.
- Therefore T_kin = Σ_ρ (c_ρ/d_ρ) Π_ρ ≥ 0 (the eigenvalue on each isotypic block is c_ρ/d_ρ, depending on normalisation) and T = T_pot^{1/2} T_kin T_pot^{1/2} ≥ 0. T commutes with the Gauss projector P_G.
- For the isotropic action this holds in all four directions. Hence Z(x) = Tr(P_G T_i^{x_i}) = Σ_k μ_k^{x_i} with μ_k ≥ 0, a nonnegative moment form in each x_i with the other sides fixed. All electric-flux and center sectors are included.
- Standard result (Lüscher 1977, Osterwalder–Seiler 1978: EXTERN); the proof here is self-contained.
- Lu's conditions (1)–(3) [L26 Def 2.14] follow from the moment form.

**Satz 25 (BEWIESEN; sharp squaring lemma).** For a nonnegative moment form with ε = 1−P_i(y):

  1 − P_i(D_i y) ≤ ε² / (2(1−ε)²),

with equality for two levels.
- Proof: let p_k = μ_k^n/Σμ^n, S = Σp_k² = P, and U = Σ_{k<l} p_k p_l, so 1−S = 2U.
- Then S² − Σp⁴ = 2Σ_{k<l} p_k²p_l² ≤ 2U² = (1−S)²/2.
- And P(D y) = Σp⁴/S². ∎
- This matches [L26] Def 2.7. The user's form 2ε²/(1−ε) is correct but weaker by a factor of 4(1−ε).

**Satz 26 (BEWIESEN; content of the coupling identity).**
- P_i(D_j x) P_j(x)² = P_j(D_i x) P_i(x)² holds for every function Z. In log form it is the symmetry of the mixed second difference of log Z, so it carries no information on its own.
- Combined with P ≤ 1 (Satz 24/25) it gives the one non-trivial transverse estimate, P_i(D_j x) ≥ P_j(D_i x) P_i(x)². This is [L26] Lemma 2.20 and the mechanism of [G26].
- The transverse defect grows only additively: ε_i(D_j x) ≤ 2ε_i(x) + ε_j(D_i x).

**Satz 27 (BEWIESEN by our own derivation; refuter-derived, independently rechecked by the lead; Lean OFFEN): the four-direction recursion.**
- Define Q(x) = Z(2x)/Z(x)^16 = P_1(x_0)^8 P_2(x_1)^4 P_3(x_2)^2 P_4(x_3) along x_k = D_k x_{k−1}. This decomposition is BEWIESEN.
- Since P ≤ 1 and Q is path-independent, Q(x) ≤ P_k(D_T x) for every T ⊆ {1..4}∖{k}. Take the path T, then k, then the rest.
- Derivation. Let d ∈ {0,1,2}⁴ count the extra doublings relative to x. Define A_m = sup ε_k over points with d_k = 0, m entries equal to 2 and the rest ≤ 1, so A_0 ≤ u.
  - Satz 26 gives ε_k(D_j w) ≤ 2ε_k(w) + ε_j(D_k w).
  - For d_j(w) = 1, Satz 25 gives ε_j(D_k w) ≤ g(A_m) with g(e) = e²/(2(1−e)²).
  - Hence A_{m+1} ≤ 2A_m + g(A_m).
  - At scale 2x, direction k doubles from d_k = 1 at a point with k−1 twos, so ε_k ≤ g(A_{k−1}).
  - With 1−Π P^{e} ≤ Σ e(1−P): u' ≤ Σ_k 2^{4−k} g(A_{k−1}) = 60.0 u² (u → 0) and ≤ 61.9 u² at u = 1/450. Computed: this is ≤ 0.534·a²u²/(2(1−au)²).
- Sharpened: u' ≤ 62 u² for u ≤ 1/450, against Grover's 225 and the user's 50000.
- With a = 2^4 − 1 = 15 and u = 1−Q: u' ≤ a²u²/(2(1−au)²) ≤ 225 u² for u ≤ 1/450.
- Hence u_j ≤ (225u_0)^{2^j}/225 and m ≥ log(1/(225 u_0))/n_0 ≥ log 2/n_0 (lattice units), on every torus (2^j n_0)⁴.
- The user's recursion ε_{k+1} ≤ 50000 ε_k² is implied (weaker by a factor of 222). The user's threshold Q ≥ 449/450 = 1 − 1/(2a²) and m ≥ log 2/(na) agree with [G26] Eq. 14.
- With the sharp constant: u_j ≤ (62u_0)^{2^j}/62 and m ≥ log(1/(62u_0))/n_0. A sufficient seed is u_0 ≤ 1/450, with a margin of factor 7. Lean formalisation: OFFEN.

**Exact validation (empirical evidence; `purity4d M n…`, exact 4D reflection-positive Gaussian field, Kahan sums, resolution ~1e−10).**
- Satz 25 and Satz 26 held in every printed case. Resolution caveat: wherever 1−P is below ~1e−10 (squaring at n ≥ 8 for M ≥ 2), the check is vacuous. Resolved, non-vacuous cases: M = 0.5, 1 and 0.01 at all n, and M = 2 and 3 at n ≤ 4. The Grover check assumes that consecutive n values double (no assert in the code).
- M = 2: u(8) = 5.61e−4 ≤ 1/450, so the seed is met. The bound gives m ≥ 0.2586 against the exact lattice mass 2 asinh(1) = 1.7627 (valid, factor 6.8 conservative).
  - Grover step: u(16) = 9.3e−10 ≤ 3.6e−5. Note: 9.3e−10 = 2^{−30} sits at the f64 resolution floor, so it is an upper value, not a measurement.
- M = 3: u(4) = 0.061, u(8) = 1.12e−5.
- Direction defects double in each successive direction (1.76e−5, 3.51e−5, 7.02e−5, 1.40e−4). This is the extensive transverse factor of Satz 26.
- Gapless control (M = 0.01, a near-zero-mode free scalar; not Maxwell): u = 1.0000 for n = 2, 4, 8. The seed is never met, so the criterion correctly does not fire.

**Satz 28 (BEWIESEN as an algebraic statement): exact extensive cancellation.**
- log Q = log Z(2x) − 16 log Z(x) cancels every term of the form |x|·f exactly (|2x| = 16|x|), including all UV-divergent local vacuum energies and the bare-coupling-dependent bulk free energy.
- At strong coupling, in the convergent character/cluster expansion, only polymers that wrap the torus survive: u_0 ≲ C n_0³ e^{−m_sc n_0} with m_sc ≈ −4 log(I₂(β)/I₁(β)) for SU(2) only. This is BEDINGT on explicit constants of the Euclidean Wilson cluster expansion (Osterwalder–Seiler 1978). T141 is a Hamiltonian KS expansion, and its constants do not carry over.
- So the seed holds analytically at strong coupling. This reproduces the known uniform gap there (Osterwalder–Seiler); it is not new.

## C. The seed at weak coupling, and the three questions

1. **Transfer positivity, all directions, any compact simple G.** Done by Satz 24 (BEWIESEN, standard).
2. **Lower-bounding Q at weak coupling without enumeration.** Upper bounds Q ≤ 1 are free (chessboard/RP). A lower bound is equivalent to an upper bound on the excited-state weight Σ e^{−n(E_k−E_0)} in a box of side n, i.e. a finite-box spectral statement.
   - Known rigorous tools cover either strong coupling (Satz 28) or small physical boxes ℓ ≪ Λ⁻¹ (Lüscher/van Baal small-volume expansion).
   - In small boxes the electric-flux and torelon energies are O(g²/ℓ), so u = O(1) and the seed fails there.
   - Seed scale, corrected 2026-12-05 after REFUTE. The earlier formula with an (ℓ/a)³ lattice factor was wrong: it diverges as a → 0, and ℓ√σ ≈ 6 did not even follow from it. The continuum count instead gives:
     - glueball term: u ≈ 30·c·e^{−mℓ}, with m_0++ ≈ 3.7√σ and c = O(1–10) momentum and species states;
     - torelon/electric-flux term: ≈ 90·e^{−σℓ²}.
     - Requiring u ≤ 1/450 gives ℓ√σ ≈ 3.3–3.5 (rough estimate; 1/ℓ ≈ 0.3√σ < T_c ≈ 0.7√σ).
   - At a√σ = 0.2 that is n_0 ≈ 17, i.e. Z on 34⁴. Because of the factor 16, log Z(x) must be known to ~6e−5. No certified method exists for this.
   - Monte Carlo free-energy differences (snake algorithm) would give evidence only.
   - Status: OFFEN (reduced, not solved).
3. **Uniformity as a → 0.** By Satz 28, log Q(ℓ/a) has no bulk divergence. The condition "u(ℓ/a) ≤ 1/450 for all small a at fixed ℓ" is a statement about the finite-volume free energy F(T⁴_{2ℓ}) − 16F(T⁴_ℓ) of the continuum theory at temperature 1/ℓ ≈ 0.17√σ ≪ T_c.
   - Then m ≥ log 2/ℓ, uniform in volume and cutoff.
   - Equivalence (heuristic, BEDINGT on bounded free-energy density growth): a uniform gap implies u → 0, so the criterion is also necessary up to constants.
   - **Reduction (Satz 27 BEWIESEN; BEDINGT on the existence of the continuum limit and its RP):** the Clay gap for G follows from existence + RP (Osterwalder–Schrader) + one dimensionless finite-box inequality at an intermediate scale.
   - The intermediate scale is exactly the non-perturbative regime. The bootstrap removes the volume problem (S3a), not the continuum problem (T046 IR). OFFEN.
   - The October 2026 existence construction the user mentions has not been read here (EXTERN, unverified).

Maxwell: compact U(1) in 4D has a Coulomb phase at weak coupling (massless photon). There u stays O(1) for every box, as in the Gaussian control. This shows the criterion distinguishes the theories without excluding Maxwell by assumption.
SU(3), G₂, general G: Satz 24–28 are group-independent. Only the seed depends on G. For G₂ (trivial center) the electric-flux sectors are absent but string breaking makes the would-be torelon states light; the seed estimate changes, OFFEN.

## D. Ledger
- WIDERLEGT: uniform certificates from fixed local blocks of the form ω* − 2F (Satz 23 + extensive F).
- BEWIESEN: Satz 23, 24, 25, 26, 28. BEWIESEN: Satz 27 (own derivation, constant 62; Lean pending). BEDINGT: the strong-coupling seed (Euclidean cluster constants).
- OFFEN: own proof of the d=3 doubling step (Lean); certified weak-coupling seed; uniform seed as a → 0; G₂ seed.
- Next probe: `purity4d` → a 2D exactly solvable U(1)/SU(2) Wilson torus (Z = Σ_ρ r_ρ^{area}) as a gauge positive control; then Lean formalisation of Satz 25/26 and the 4D induction.

## E. REFUTE (2026-12-05, fresh context)
Verdicts: Satz 23 confirmed (0.92), 24 (0.90), 25 (0.97), 26 (0.95), 27 recursion with own derivation (0.8, upgraded after the lead's recheck), 28 algebraic part (0.95), seed part prototype (0.6). §C seed formula killed and corrected above. Validation numbers reproduced (`purity4d 2.0 4 8`: u = 5.6137e−4, m ≥ 0.2586).
