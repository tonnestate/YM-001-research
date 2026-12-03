# YM-T062 — Two-block angle tensorisation: c_AB = ‖P_A P_B‖, cover condition, recursion needs summable angles

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, heuristic, G9 labels.
Source: owner derivation (2026-12-03, "die Überlappung selbst vakuumieren"), checked by Claude. Referee: see §6.
Direction control: a sharpened form of (AT) (T056) — reformulation plus two corrections (§2, §3). Not a result of type (1).
§3 is a type-(2) statement against the target "c_AB ≤ 1 − δ preserved under recursion" as sufficient for uniformity.

## 0. Setting
ν = KS ground-state measure on link configurations (fixed a). For a link block A: P_A f = E_ν[f | U_{A^c}] (full link
σ-algebra outside A, as in T044 §1). On L²₀(ν): E Var_A f = ‖(I − P_A)f‖². Relaxation (Schur, T058 §11) and conditioning
are different operations (owner; accepted): c_AB is the information-space quantity, the Schur complement the energetic one.

## 1. Two-block inequality (BEWIESEN; owner)
c_AB := ‖P_A P_B‖ on L²₀(ν) = maximal correlation ρ(F_{A^c}, F_{B^c}) (ZITAT: cosine of the minimal angle).
- ‖P_A + P_B‖ = 1 + ‖P_A P_B‖ for orthogonal projections (ZITAT, standard). Hence
  E Var_A f + E Var_B f = 2‖f‖² − ⟨f,(P_A + P_B)f⟩ ≥ (1 − c_AB) Var_ν f, i.e. C_AT ≤ 1/(1 − c_AB).
- The trivial-intersection hypothesis is automatic when c_AB < 1 (and the bound is empty when c_AB = 1).
- Widget arithmetic: c = 0.9 ⇒ 1 − c = 0.1, C_AT ≤ 10. Correct.

## 2. Cover condition (BEWIESEN; Claude)
If A ∪ B ≠ all links, every f measurable w.r.t. U_{(A∪B)^c} lies in Ran P_A ∩ Ran P_B, so c_AB = 1 (non-constant such f
exist). The two-block bound is non-trivial only for **covers**, A ∪ B = Λ. Then A^c ⊂ B, B^c ⊂ A are disjoint and
separated by the overlap A ∩ B; c_AB is the maximal correlation between A \ B and B \ A across an overlap of width w.
This is the setting of the block heat-bath / alternating projections (ZITAT, from memory: von Neumann–Friedrichs angle;
Amit 1991 for the two-block Gibbs sampler).

## 3. Recursive composition: fixed δ is not enough (BEWIESEN; Claude)
Standard recursion (ZITAT, from memory: Martinelli's lecture notes 1999; Bertini–Cancrini–Cesi 2002): split a box of size
ℓ_k into two overlapping halves, C(ℓ_{k+1}) ≤ C(ℓ_k)/(1 − c_k) (+ boundary terms).
- With only c_k ≤ 1 − δ: C(L) ≤ C(ℓ_0) δ^{−log₂(L/ℓ_0)} = C(ℓ_0)(L/ℓ_0)^{log₂(1/δ)} — **polynomial in L, not uniform**.
- Uniformity needs Σ_k c_k < ∞ (Π(1 − c_k)^{−1} < ∞), e.g. c_k ≲ e^{−m w_k} with overlap width w_k ∝ ℓ_k: decay of the
  maximal correlation across the overlap = a spatial-mixing statement for the slice measure ν.
- So the right target is not "c_AB ≤ 1 − δ" but **summable decay of c_AB with the overlap width, uniformly in L and along
  β(a)**. This is the spatial-mixing form of OBL-IR / OBL-ACYL-w (T045/T046), restricted to the time-zero slice.

## 4. G4 (heuristic)
Free massless Maxwell, continuum: the slice measure is Gaussian and scale-invariant, so c_k = F(w_k/ℓ_k) is a non-zero
constant for geometric splittings — the product diverges like a power of L, consistent with gaplessness (Δ ~ 1/L).
A rigorous lattice version (canonical correlations of the transverse Gaussian across a slab) is OFFEN but straightforward.

## 5. G8/G5
- Equal-time spatial mixing of ν is implied by the gap (via the transfer-matrix argument) but the converse is not
  automatic for a non-local measure; ν is the time-zero marginal of a 4D Gibbs measure (T041 slab form).
- Constants must survive a → 0 at physical w, ℓ (G5); T057 gives the local inputs only at fixed a.

## 6. Status
| item | label |
|---|---|
| E Var_A + E Var_B ≥ (1 − c_AB) Var; C_AT ≤ 1/(1 − c_AB) | BEWIESEN |
| c_AB = 1 unless A ∪ B covers | BEWIESEN |
| fixed δ under recursion gives only C ~ L^{log₂(1/δ)} | BEWIESEN |
| summable decay of c across overlap width, uniform in L, a | OFFEN (= spatial-mixing form of OBL-IR/OBL-ACYL-w) |
| Maxwell: c_k constant on geometric splittings | heuristic (lattice proof OFFEN) |

Verification: Claude re-derived §1 and added §2–§4. Referee: §7.

## 7. Referee corrections (2026-12-03; one WRONG = wrongful exclusion, rest OK/IMPRECISE)
- **§1.** ‖P+Q‖ = 1 + ‖PQ‖: Duncan–Taylor, Proc. Roy. Soc. Edinburgh A 75 (1975) (re-proved Conde 2024). The bound is
  sharp: two-block C_AT **=** 1/(1 − c). "Minimal angle" = Dixmier angle; equals the Friedrichs angle here because c < 1
  forces trivial intersection. Consistent with T056 (AT) (r enters only in the composition).
- **§2 restricted (G9).** "c = 1 unless A ∪ B covers" holds for the full link σ-algebra. In the physical sector L²₀(ν)^G
  (P_A commutes with gauge transformations, c^G ≤ c) gauge-invariant functions of a link set are constant if it contains
  no closed loop / winding line. Correct condition there: c^G = 1 if (A∪B)^c contains a closed loop or Wilson line;
  non-cover partitions whose uncovered set is a forest are **not** excluded.
- **§3 WRONG (wrongful exclusion), corrected.** The polynomial bound L^{const·log(1/δ)} belongs to the dyadic recursion
  only. Global two-colour (checkerboard) splitting — A = all even collared blocks, B = all odd ones — gives C_AT = 1/(1−c)
  directly if c_AB ≤ 1 − δ uniformly in L; this needs intra-colour (approximate) conditional independence, e.g. via
  Witsenhausen tensorisation (cf. Cesi's quasi-factorisation, PTRF 2001). For non-Markov ν that is itself an open
  Dobrushin-type input, but not a summability condition. So: "fixed δ for halves under dyadic recursion ⇒ only polynomial;
  fixed δ for the global two-colour split + intra-colour tensorisation suffices." Summability Σc_k < ∞ is sufficient for
  the dyadic scheme, not necessary for uniformity. Recursion form (Martinelli LNM 1717; Bertini–Cancrini–Cesi AIHP 38
  (2002)): C(ℓ_{k+1}) ≤ C(ℓ_k)(1 − c_k)⁻¹(1 + O(ℓ_k^{−1/3})), scales ×3/2, alternating directions.
- **§4.** Must be stated on L²^G / transverse modes (non-compact ν degenerate along gauge directions), torus zero modes
  and holonomies removed; compact U(1) only asymptotically Gaussian. "Product diverges ⇒ Δ ~ 1/L" is not evidence (the
  recursion is an upper bound on C only).
- **§5.** Gap ⇒ weak equal-time clustering (proof route to be specified: KS is the a_t → 0 limit, no Euclidean rotation;
  Lieb–Robinson faces unbounded electric terms). Strong (ρ-)mixing between volume-size regions, as needed in §3, is not
  implied.
- Citations: Amit, J. Multivariate Anal. 38 (1991) and Ann. Statist. 1996 (two-block rate = maximal correlation²).
- **Updated target (OFFEN).** For a global two-colour split in the gauge-invariant sector: c^G_AB ≤ 1 − δ uniformly in L
  and along β(a), plus intra-colour tensorisation. Maxwell must fail one of the two.
