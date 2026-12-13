# YM-FINAL-DEPENDENCIES — reconstructed dependency structure of the final theorem (2026-12-10)

Scope: the whole YM-001 corpus (T001–T195, FINAL-PROOF-01, RESEARCH-LOG with refuter corrections) and PNP-001 (read only).
Labels: PROVED, CONDITIONAL, REFUTED, OPEN, EXTERNAL, OPTIONAL (alternative route, not mandatory).
The proofbook, the graph, knowledge-graph/ and REGISTER.md were not modified.

## 1. Mandatory chain (shortest valid route)
```
FT  (existence + mass gap, every compact simple G)
 ⇐ [D4] (UC_m^T) ∧ (E1′)                              T188 Satz 166            PROVED as implication
 (UC_m^T) ⇐ [D3] (M_W) ∧ (O1)                         T188 L163/L164           PROVED as implication
 (M_W)    ⇐ [D2] (UV_Q) ∧ (IR_Q), Q = E[·|𝔅_avg]       T046 §1 (two-scale)      PROVED as implication
 (UV_Q)   ⇐ [D1] (ρ_fib) — uniform conditional max-correlation  T195 Satz 199/Kor 200 PROVED as implication
 𝔅_avg: covariant averaging variables                   T193 Lemma 189 (SU(2)) PROVED; general G CONDITIONAL on (AVG_G)
```
Irreducible open leaves: **(IR_Q)**, **(ρ_fib)** (or another proof of (UV_Q)), **(O1)** (+ possibly (O1a-F)), **(E1′)**; for G ≠ SU(2) also **(AVG_G)**. (E1) is contained in (E1′). Risk flag: the β(a) schedule of the existential family C (β-C).

## 2. Eliminated obligations (and why)
| obligation | status in the chain | reason |
|---|---|---|
| K1′ (energy angle / fibre transport, T160/T189) | **eliminated** | T046 is abstract; the coarse/fine coupling sits inside δ of (IR_Q). |
| K1 (Bochner–Kato on ν★, T158) | OPTIONAL | Sufficient only together with K1′ (route R1-H). Not needed under T046. |
| K5 (continuum transfer) | = D3 ∧ D4 | Proved as an implication modulo (O1), (E1′). |
| O2 (Kogut–Susskind vs Wilson) | **eliminated** | (M_W) is posed directly for H_W = −a⁻¹log T̂. KS results are not links (T190 §6, T191). |
| (IR-0) of FINAL-PROOF-01 | OPTIONAL | Alternative route via level-0 measures; the implication (IR-0) ⇒ (UC_m) is itself OPEN (T130 §4). |
| return density (T193/T194) | **closed** | T195 Satz 199, data augmentation reversible with respect to μ_c. |
| K2 with holonomy blocking | **refuted as a UV statement** | Equivalent to the gap (T192 Satz 186). Maxwell counterexample (T192 Satz 187). |
| small-field Lyapunov split, one-shot | **obstructed** | T193 Lemma 191 + Satz 192 (kernel-independent). |
| sup-influence Dobrushin transfer | **obstructed at link scale** | T194 Satz 198 (TV: Maxwell; W₁: also in the vacuum). |
| global KS form comparison | **refuted** | T190 Kor 173 / owner fixed-lattice argument (T191 appendix). |

## 3. Character of the open leaves
- **(IR_Q)** carries the mass. By the T046 converse it is **equivalent to the gap up to constants** (ℓ ≍ 1/m). It is posed at the fixed physical scale ℓ★, where g(ℓ★) = O(1): there is no small parameter. Strong coupling (P14) needs g⁴ > 163400; Bałaban's small-field control needs small g_k.
- **(UV_Q)** is mass-free.
  - Proved for Gaussian/Maxwell (T046 §3, T084, T195 Kor 201).
  - Interacting: ⇐ (ρ_fib).
  - (ρ_fib) ⇐ column correlation ρ* < 1 ∧ block factorisation (BF) over d+1 covers, with C block-local for all covers (T195 Kor 204; manuscript §4 corrections (a)–(c)). Both are OPEN.
- **(O1)** is state compatibility: thermal suppression (O1a), or the external construction for infinite-time states (O1b). Both are OPEN.
- **(E1′)**: (E1) + closure under time reflection and conjugation + per-phase OS positivity + phase structure.
  - The Lean repository commit 3456e5e was not rebuilt (toolchain v4.32, 9477 files).
  - The extensions beyond (E1) are not in the Lean statement. EXTERNAL.

## 4. Circularity check
- No node uses a descendant.
- (IR_Q) is not derived from (M_W). The converse T046 §2 is used only to classify (IR_Q), not as a link.
- Lemma A (FINAL-PROOF-01) is used only in the direction (UC_m) ⇒ (OBSQ).

## 5. PNP-001 (read only)
- T198 (residual compensation): not applicable to Lemma 191, which is exact for every W. No other use.
- T216 (interface separator): conceptual parallel to the space-time separator in T195 Kor 204 (existence trivial, cost decisive).
- T220 (dual energy) and T350 (algebraic reconstruction) do not enter the chain. No link uses them.
