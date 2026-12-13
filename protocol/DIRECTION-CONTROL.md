# YM-001 — Scientific direction control and AND/OR proof tree

Status: binding since 2026-12-03 (owner directive "FRUITSTACK — SCIENTIFIC DIRECTION CONTROL").
Applies to every YM-001 task: Claude's own work, subagent waves, and FruitStack missions.

## 1. Final theorem (fixed)

**GOAL.** For 4D Yang–Mills with compact simple G, there is a continuum theory satisfying the OS/Wightman axioms
whose Hamiltonian satisfies σ(H_G) ⊆ {0} ∪ [m_G, ∞), with m_G > 0.

## 2. Gates (every task, before execution and again at acceptance)

| gate | question |
|---|---|
| G1 relevance | Which node of the tree in §3 does the result close or reduce? |
| G2 necessity | Is the node necessary, sufficient, equivalent, or only one possible route? |
| G3 counter-hypothesis | Under which conditions is the whole approach wrong? |
| G4 negative control | Does the mechanism fail, as it must, for Maxwell / compact U(1) in the Coulomb phase? |
| G5 scaling | Does it survive a → 0, L → ∞ and constants along β(a)? |
| G6 transfer | Does it hold for real 4D YM, or only for a surrogate model? |
| G7 proof check | Is the complete inference independently verified (Claude + adversarial referee)? |
| G8 non-circular energy origin | Which independently derived estimate excludes the low-energy sequence ψ_ε ⊥ Ω, E(ψ_ε) → 0? (see §2a) |
| G9 openness / non-exclusion | Is an exclusion itself rigorous? Label REFUTED / CONDITIONAL / UNRESOLVED / DORMANT / INCOMPLETE_METHOD (see §2b) |
| G10 reduction control | Does a bound on a reduced, compressed or re-encoded description control the eliminated states, their back-reaction and the dynamics? (see §2c) |

**§2a G8 — NON-CIRCULAR ENERGY ORIGIN (owner, 2026-12-03, binding).**

Requirements:
- Every proof mechanism must name the precise mathematical source of a positive physical energy threshold.
- An equivalent reformulation of the gap is not an independent result. Equivalence alone does not invalidate a strategy,
  though: at least one decisive estimate must be derived independently from the actual Yang–Mills Hamiltonian, the
  Wilson measure, the group algebra or the nonperturbative dynamics.

Distinguish explicitly:
- algebraic information from physical energy;
- absolute energy from excitation energy above the interacting vacuum;
- local Casimir costs from collective spectral thresholds;
- reversible representation changes from genuine energetic estimates.

Tests:
- Apply the low-energy sequence test ψ_ε and name the independently established property that excludes it.
- The mechanism must survive gauge quotienting, vacuum subtraction, infinite volume and the continuum limit.
- Assumed coercivity, contraction or confinement bounds are not explanations of the gap.

**G8 clarifications (owner, 2026-12-03).**
- Equivalence is not circularity: an equivalent reformulation is a legitimate route if its premises are derived
  independently.
- SUPPORTED is not a mathematical proof status. The main theorem counts as proved only after its complete derivation,
  including every premise and limit, has been checked. CherryMe enforces this: since 76d29de a stated goal, final
  theorem or set/quantifier statement is never settled by a computation.

Scaling check (Claude, heuristic, added to G5/G8): along β(a) the physical gap in lattice units is a·m ~ e^{−1/(2b₀g²)}
(asymptotic freedom). A bound of order g² in lattice units, for example a Casimir cost 3g²/2, cannot hold uniformly
along the trajectory. A valid mechanism must produce a threshold with this dimensional-transmutation scaling.

**§2b G9 — SCIENTIFIC OPENNESS AND NON-EXCLUSION (owner, 2026-12-03, binding).**

- Never reject a research mechanism solely because it is unconventional, counterintuitive, non-obvious or inaccessible
  to established methods.
- Status labels for mechanisms and routes:
  - REFUTED: an explicit mathematical contradiction.
  - CONDITIONAL: dependent on unproved assumptions.
  - UNRESOLVED: neither proved nor refuted.
  - DORMANT: currently no productive attack.
  - INCOMPLETE_METHOD: existing tools or estimates are insufficient.
- A failed inequality does not refute its underlying mechanism. A failed representation does not refute the
  represented structure.
- Investigate combinations of independent or dormant approaches whenever their hypotheses are compatible. Preserve all
  valid partial results.
- Apply adversarial verification to proposed proofs *and* to proposed exclusions. Refuters must also check whether a
  possibly successful route was wrongly excluded.
- Openness does not lower proof standards.

| finding | consequence |
|---|---|
| rigorous counter-proof | discard exactly the refuted statement |
| degenerating estimate | improve the estimate; do not automatically discard the mechanism |
| missing transfer theorem | investigate the connection specifically |
| unusual hypothesis | operationalise mathematically and test |
| equivalent reformulation | keep it if it opens new proof tools |
| heuristic contradiction | treat as a warning, not a refutation |

The abort criteria below apply to a *branch's current estimate or formulation*, never to the mechanism as such (G9).

**Abort / redirect** a branch when:
- its central premise is refuted;
- it has no proven link to the tree;
- its constants degenerate in the decisive limit;
- it only restates a known result;
- the agreed budget is spent with no relevant node closed and no concrete next attack.

New T-files, graph nodes, passing checks and agent runs are **not** progress metrics. Progress means closed
relevant obligations only.

**Acceptance rule (owner, 2026-12-03, binding).** From now on only two kinds of result are accepted: (1) a complete
analytic proof of the physical contraction constant q_G < 1 (or of continuum clustering with mass m > 0 on a dense
physical domain), including continuum passage; (2) a rigorous counter-witness that excludes a concrete route.
New reformulations, analogies or general reductions are not accepted as results.

**§2c G10 — REDUCTION CONTROL / NO ARTIFICIAL GAP (owner, 2026-12-03, binding; text T076 §3, referee-revised §7).**

Scope: a spectral bound obtained on a reduced description. This covers QHQ, Qe^{−tH}Q, an effective Hamiltonian, a
sub-algebra, a re-encoding, or a changed kinetic/potential term. Such a bound proves a gap of H on Ω⊥ only with all of
the following. Read every bound at form level; Q must preserve the form domain (an indicator multiplication does not).

1. **Eliminated states.** A bound on the complement Q⊥: either on Q⊥HQ⊥, or an energy-relative bound
   ‖Q⊥ψ‖² ≤ K⟨ψ,(H−E₀)ψ⟩.
2. **Back-reaction.** The coupling between Ran Q and Ran Q⊥ is controlled. Admissible mechanisms:
   (a) Q reduces H;
   (b) an exact Schur/Feshbach reduction, or an exact identity / change of variables of the same measure (RG, cluster
       expansion);
   (c) the relative form bound |h(x,y)|² ≤ (h(x) − m|x|²)(h(y) − m|y|²); for bounded coupling this is
       ‖QHQ⊥‖² ≤ (m_Q − m)(m_{Q⊥} − m);
   (d) the energy-relative complement bound of item 1, used through the full semigroup, as in T046.
   Two separate block bounds alone are not enough: K_ε = [[1, 1−ε], [1−ε, 1]] has spectrum {ε, 2−ε}.
3. **Same dynamics, or quantified comparison.** Either the reduction keeps the operator (kinetic term, potential,
   domain), or it compares with explicit two-sided bounds. Allowed comparisons: Holley–Stroock with bounded
   osc log(dν′/dν); kinetic comparison A ≥ cI; form ordering H ≥ H′ plus a trial bound on E₀.
   - Every inference must depend on the kinetic metric. The vacuum measure alone does not fix the gap (T76-W1).
   - At fixed a, state which operator is meant: the Wilson transfer matrix T, or KS. They differ: KS is only the a₀ → 0
     limit of T.
   - The kept state family must be total or dense in the relevant sector.
4. **Vacuum.** Either QΠ₀ = Π₀Q, or Q⊥Ω is bounded explicitly and handled by Kato/Davis–Kahan perturbation.
   T074 is the warning case: ‖PΩ‖ → 0.

Not affected: min-max on the full H, and Perron–Frobenius uniqueness.
Counter-witnesses on record: T74-W1, K_ε, T76-W1, T75-W2.
Checked (audit): T033 passes by 2(a), with totality conditioned. T046 passes by 2(d). T060 passes by 2(b).

## 3. AND/OR proof tree (state 2026-12-03)

Notation: [AND] all children are needed. [OR] one complete child suffices. Labels as in the registry.

```
GOAL  continuum mass gap                                                    OFFEN
└─[OR]
  ├─ R0 OBL-PHYS (T044): continuum clustering, total physical family    OFFEN  (top node; R1 is one sufficient route)
  ├─ R1 transfer route (T033)                                               OFFEN
  │  └─[AND]
  │     ├─ E1 continuum limit exists, OS axioms, totality/convergence        EXTERN BEHAUPTET / OFFEN
  │     │      of correlations (T33-P1/P2 hypotheses)
  │     ├─ OBL-BRIDGE uniform ‖T̂^{⌈ℓ/a⌉}(1−Π₀)‖ ≤ q_G < 1                    OFFEN
  │     │  └─[OR]
  │     │     ├─ B1 gauge-compatible replica defect decay                   OFFEN
  │     │     │  └─[AND]
  │     │     │     ├─ T035 cancellation theorem, re-proved on quotient vars BEWIESEN (links) / OFFEN (quotient)
  │     │     │     ├─ OBL-POSBLOCK-G gauge-quotiented block weights,         OFFEN
  │     │     │     │    joint bound P(B1..Bk active) ≤ Cρ^k, Dρ < 1,
  │     │     │     │    constants uniform in a
  │     │     │     └─ G4: mechanism fails for compact U(1) Coulomb phase    OFFEN
  │     │     ├─ B2 Cartan/centre disorder: kinematic version WIDERLEGT (T042); dynamic version OFFEN
  │     │     ├─ B4 slab-variance / column factorisation (T041)            OFFEN  <- main attack
  │     │     │  └─[AND]
  │     │     │     ├─ OBL-ACYL-w collared column factorisation (T045), 4D Wilson,  OFFEN  <- open core (carries the mass)
  │     │     │     │    uniform in a, L at physical b, w; Gaussian control BEWIESEN, Maxwell fails (G4 ok)
  │     │     │     ├─ OBL-BCYL-w collared column information loss  BEWIESEN at fixed a (T044 argument); OFFEN uniformly in a
  │     │     │     └─ retired (T045): sharp OBL-ACYL / OBL-WCYL — gap does not imply them (face-sheet C >= c log(b/a))
  │     │     ├─ B6 two-scale splitting (T046): EQUIVALENT to the gap (owner contrapositive), not an attack by itself  OFFEN
  │     │     │  └─[AND]
  │     │     │     ├─ OBL-UV block-variable UV reconstruction, mass-free (Bałaban-type)  OFFEN (Gaussian BEWIESEN)
  │     │     │     └─ OBL-IR clustering of block observables, uniform in a, L        OFFEN (carries the mass)
  │     │     ├─ B5 Witten Laplacian (T043): OBL-WITTEN, strictly stronger than gap   OFFEN (gauge obstruction)
  │     │     └─ B3 local energetic blow-up                                 WIDERLEGT (T038)
  │     └─ F1 flux sectors (OBL-FLUX): zero-flux restriction OR flux bound  OFFEN (T040, refereed)
  │            E(e) ≥ m uniformly in L ≥ L₀
  └─ R2 other complete routes (e.g. Bałaban-type RG + gap)                  OFFEN, not attacked

NECESSARY conditions (exclusion only, never sufficient):
  N1 no vacuum-orthogonal sequence with energy → 0 (T033 mixture criterion);
     N2 OBL-DIS projected-flux channel (T042, implied by OBL-BRIDGE)   OFFEN
     counter-witness families: flux sectors, Cartan/nematic modes, phase mixtures, scale modes   OFFEN (YM-ADVERS-01)

OFF THE TREE (G6 fails, T38-W1): SU(2) block-gradient model — independent mathematical subproblem
  OBL-GLOBAL, OBL-WINDOW, OBL-CM, OBL-BLOCKGRAD-*, T031–T037, T039
EQUIVALENCES (G2: no gain in strength): spectral moment certificate (T035 §2) ⇔ spectral bound
```

## 4. Branch decisions (owner table, 2026-12-03)

| branch | control decision |
|---|---|
| PNP blow-up theory | prove or refute energetic transfer (B3 refuted locally; only B1/B2 variants remain) |
| SU(2) block model | independent subproblem, off the tree |
| OBL-WINDOW | only as a block-model contribution, or after a proven 4D bridge |
| OBL-POSBLOCK | direct attack on physical correlation channels (B1) |
| OBL-CM | necessary but not sufficient (block model) |
| continuum mass gap | fixed main goal |

## 5. Roles per task

Every task has four separate roles: prover, refuter, verifier, and **relevance checker**. The relevance checker
answers G1, G2, G5 and G6 against §3 and can stop a branch even when the mathematics is correct.

## 6. Konsolidierung 2026-12-06 (T158, verbindlich bis zur nächsten Revision)
Route R1-H (Hamilton): T152 Satz 62 → T084 §1/§5 Zwei-Skalen-Satz → offen nur K1 (Grob-Schrödinger-Unterkante der Marginale Q_*μ_Ω bei ℓ★Λ=O(1), Merge-Lemma M1), K1′ (Energiewinkel θ<1 grob/fein, G10), K2 (wechselwirkendes d*, OBL-8), K4 (Mannigfaltigkeitsversion von T13-P11.1), K5 (Kontinuum). R1-E (T104-Brücke) braucht punktweises IR-BE bei ℓ★ (OFFEN) + B2/B3 + C1/(V). DO-NOT-RE-ATTACK-Liste: T158 §2.
