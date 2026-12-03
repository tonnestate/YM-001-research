# YM-T076 — Same vacuum, different gap (mobility counter-witness); G10 reduction control; cause audit

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, EXTERN BEHAUPTET, heuristic.
Source: owner audit findings 15–16, the G10 sharpening, and the "Ursachenaudit" proposal (2026-12-03). Claude re-derived
everything and checked T033 against G10. Referee: pending.
Direction control: §1 is type (2), a rigorous exclusion of the claim "vacuum knowledge fixes the gap". §3 is a binding
protocol rule (owner instruction). §4 and §5 are mapping and heuristic only.

## 1. Mobility counter-witness (BEWIESEN; owner, constants checked by Claude)

**Generators.** For Ω = e^{−F/2} > 0, ν = Ω²dU and a smooth, positive, gauge-compatible A, set
L_A f = −(κ/ν)div(νA∇f). Then L_A1 = 0, the invariant measure is ν, E_A(f) = κ∫⟨∇f, A∇f⟩dν, and
Δ_A = inf E_A/Var_ν. All L_A share the same vacuum.

**Witness.**
- One SU(2) loop of ℓ links, Haar vacuum (V = 0).
- A_ε(w) = ε on |w| ≤ ½ and 1 on |w| ≥ ¾.
- f = clamp(2w, −1, 1) is odd, so E f = 0.

**Estimates.**
- Haar density of w is (2/π)√(1−w²).
- Γ(w,w) = ℓ(1−w²)/4 in KS units, so E(f) = κεℓ∫_{|w|<½}(1−w²)dν ≤ κεℓ. The owner's κε is the case ℓ = 1.
- Var f ≥ ν(|w| ≥ ½) = 2/3 − √3/(2π) = c₀ ≈ 0.391.
- Hence Δ_ε ≤ κεℓ/c₀ → 0.

**Uniqueness converse (BEWIESEN).** If the kinetic operator −κΔ is fixed and Ω > 0 is the ground state, then
V = E₀ + κΔΩ/Ω. So kinetic operator plus vacuum determines H; the vacuum alone does not.

**Scope and G8 consequence (Claude).**
- Every result in YM-001 that uses the exact min formula (T066 §2) uses A = I, the bi-invariant metric with ΣC_e = −Δ.
  None of them derives a gap from ν alone. Bakry–Émery, Poincaré and log-Sobolev inequalities always refer to that
  metric. No result is invalidated.
- **Rule:** any proposed gap mechanism must name where it uses the kinetic metric. A property of ν alone (concentration,
  rare-event suppression, centre statistics) can never give a gap. This is now G10 item 3.

**OBL-KINETIC, OBL-DOMAIN (mapping, Claude).**
- *Fixed a.* The KS kinetic term is fixed by the Wilson action in the time direction (temporal-gauge transfer-matrix
  limit; ZITAT Creutz 1977, Lüscher 1977). The configuration space SU(2)^E is a compact manifold without boundary, so
  −Δ + V is essentially self-adjoint on C^∞ (standard). There is no domain or boundary choice: both items are
  BEWIESEN at fixed a.
- *Continuum.* Both are part of E1 and universality: the ratio of electric to magnetic coefficients is fixed by
  restoring Euclidean (Lorentz) invariance, as with anisotropic lattices. EXTERN/OFFEN as in E1. No new node.

## 2. Finding 16: what a complete description stores (accepted, with one correction)

- At fixed a: the gauge-invariant Hilbert space plus the kinetic operator plus the potential determine everything.
- In the continuum: the OS/Wightman data, i.e. all time-dependent correlations, determine H on the vacuum sector by
  reconstruction (BEWIESEN under OS axioms).
- Correction: holonomies and the full gauge invariants determine the classical configuration up to gauge (Giles 1981,
  ZITAT; T075 §5f). They are kinematic only, as the owner says.

## 3. G10 — binding text (owner instruction 2026-12-03; added to DIRECTION-CONTROL.md §2c)

A gap bound on a reduced description proves a gap of H on Ω⊥ only with all four of:
1. a complement bound;
2. back-reaction control. One of: QH = HQ; an exact Schur/Feshbach reduction; or ‖QHQ⊥‖² ≤ (m_Q−m)(m_{Q⊥}−m).
   Proof of the last: (a−m)|x|² + (b−m)|y|² − 2‖C‖|x||y| ≥ 0.
3. the same dynamics, i.e. kinetic operator, potential, domain and a total state family;
4. control of the vacuum.

**Owner's witness.** K_ε has spectrum {ε, 2−ε}, so two block bounds alone fail. Checked.

**Existing files checked.**
- **T046 passes.** (UV) is the complement bound; (IR) uses the full e^{−ℓH}, so the coupling sits inside δ (T046 §1).
- **T033 passes.** §2 works on the closed reducing span H_𝒜, so QH = HQ and there is no back-reaction. Extending the
  bound to Ω⊥ is explicitly conditioned on totality: finite-volume totality BEWIESEN, infinite-volume OFFEN; the
  plug-in form is BEDINGT on GNS density. The compressed slab-word algebra (§4) is used for the phase decomposition of
  an external construction, not for a gap bound.
- T060 (Feshbach) was audited in T074: it passes items 1–2. Item 3 is satisfied: same H.

## 4. Owner's obligation table (mapping; no new nodes without instruction)

| proposed | maps to | state |
|---|---|---|
| OBL-STATE | G10 item 3 + T073–T075 audit | fixed a: complete (L²(SU(2)^E)^G); infinite volume: totality OFFEN (T033) |
| OBL-ACTION | E1 / universality | not unique without extra axioms (T075 §5a); Clay fixes YM by short-distance structure |
| OBL-QUANT | E1 | fixed a BEWIESEN (KS = Wilson transfer matrix, no gauge fixing); continuum OFFEN |
| OBL-KINETIC | §1 | fixed a BEWIESEN; continuum in E1 |
| OBL-DOMAIN | §1 | fixed a BEWIESEN (essential self-adjointness); continuum in E1 |
| OBL-UNIVERSALITY | E1 | OFFEN (EXTERN) |
| OBL-PHYS | R0 (T044) | OFFEN |

## 5. Cause audit (heuristic; owner hypothesis)

The owner's three roles are witness, cause and bound. The hypothesis is that the YM formula and the gap share a deeper
common source. The owner proposes to run backwards: from the observed dynamics, to the admissible states, to the
necessary structural conditions.

Mathematically testable form (Claude):
- **(a) Rigidity.** Which axioms single out YM? Locality, Poincaré invariance, gauge-deformation rigidity
  (Barnich–Henneaux–Tatar; Weinberg–Witten type constraints) and renormalisability / asymptotic freedom. The
  admissible class is the YM universality class.
- **(b) Structural gap source.** Does some property common to the whole class force an energetic bound independently?
  Candidates in YM-001: non-abelian rank-2 commutator (T070 χ > 0), centre structure (T073–T075), asymptotic freedom
  (G5 scaling).
- **G8 test.** A structural property qualifies only if it fails for Maxwell (G4). It must also survive G10 item 3: it
  must act through the kinetic metric, not only through ν.

So far T070 is the only one of these candidates with a proven positive statement, and it is pointwise and conditional
(T69-W1). Status: heuristic research direction, no result.

## 6. Status

| item | label |
|---|---|
| same ν, different generators; Δ_ε ≤ κεℓ/c₀ → 0 | BEWIESEN (T76-W1: vacuum does not fix the gap) |
| kinetic operator + Ω determine V | BEWIESEN |
| no YM-001 result derives a gap from ν alone | BEWIESEN (audit) |
| G10 sharpened; T033, T046, T060 pass | binding rule; checks BEWIESEN |
| OBL-KINETIC / OBL-DOMAIN at fixed a | BEWIESEN; continuum in E1 |
| cause audit | heuristic |
