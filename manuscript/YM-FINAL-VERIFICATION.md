# YM-FINAL-VERIFICATION — independent retrospective verification (2026-12-10)

Objects checked: YM-FINAL-PROOF.md, YM-FINAL-DEPENDENCIES.md, and the source notes T046, T084, T188, T190–T195.
Result: **the conditional composition (Theorem B) is valid for SU(2). The main theorem is NOT ESTABLISHED.**

## 1. Lean build (own formal layer)
- Toolchain: Lean 4.35.0 + Mathlib (/opt/lean-mathlib).
- Command, per file: `cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean <file>` (script: scratchpad/leanbuild/run.sh).
- Result: **34/34 files in formal/YM001 compile, rc = 0, 0 errors.**
  - There are no `sorry` tokens in code. The two hits are in doc comments ("sorry-free").
  - There are no `axiom` declarations.
  - `#print axioms` was not rerun here. The 2026-12-04 record lists only propext, Classical.choice and Quot.sound.
  - The one line rc = 1 in the log is the empty glob `formal/*.lean`, not a file.
- **Scope:** the Lean layer formalises only auxiliary inequalities, not the chain of Theorem B. `YM001.two_scale` is **not** Theorem 3.1 (different orthogonal-split lemma; the final refuter found this).
- **External construction (E1):** yang-mills-group/OpenAI-YM-20261028 @3456e5e (9477 files, toolchain v4.32) was **not** rebuilt. The installed toolchain is 4.35, and the repository's Mathlib pin would have to be fetched, which network policy does not allow here. (E1)/(E1′) therefore remain EXTERNAL.

## 2. Referee chain (fresh-context refuters, each REFUTE-first)
| object | verdict | confidence | corrections incorporated |
|---|---|---|---|
| T191 | confirmed (Satz 180–Lemma 183); Prop 184 research | 0.90–0.93 / 0.65 | local-f example withdrawn, clustering BEDINGT |
| T192 | confirmed (math), prototype overall → relabelled | 0.85 | SU(2) instance BEDINGT β(a); Bałaban equivalence withdrawn |
| T193 | confirmed, scope global/one-shot | 0.82 | Satz 192 proof rewritten (tower rule) |
| T194 | research (headline overclaimed) | 0.75 | "every sup transfer fails" withdrawn |
| T195 | research | 0.82 | prior art T084(c)/(d); whitening/dispersion; "equivalent" struck |
| **YM-FINAL-PROOF + DEPENDENCIES** | **prototype → corrected** | 0.75 (SU(2) composition) | see §3 |

## 3. Final refuter findings and repairs (all applied in the manuscript)
1. **Thm 3.1:** PROVED, re-derived by the refuter. QΩ^⊥ ⊆ Ω^⊥ is redundant. The Lean citation is removed.
2. **Thm 4.1/Cor 4.2:** PROVED. Quantifiers: ∃τ, κ independent of a and L (τ/a ∈ ℕ), ess-inf over c.
3. **Thm 4.3:**
   - The constant 0.368 holds only via d ≥ 2/ℓ (whitened T084(a)) and the full-zone dispersion ratio 0.760, which gives κ ≥ 0.476.
   - The 0.88 factor is withdrawn.
   - The d_* ≥ 2/(ℓ+2a) route gives only 0.318.
4. **Thm 4.4:**
   - Witsenhausen is EXTERNAL.
   - (BF) needs d+1 covers. The two-cover counterexample now uses a winding Wilson line or a plaquette, not a single link.
   - C must be block-local for **all** covers. Split averaging must therefore be applied at all hyperplanes, which feeds the OPEN retention question.
   - One averaging choice must be fixed for both (IR_Q) and (UV).
5. **§5/§6:** these match T188. Limit order: N → ∞ at fixed p, then p → ∞. Uniqueness across limit points is not needed.
6. **Missing statements added:**
   - **(AVG_G)**: without it, Theorem B covers SU(2) only.
   - **(O1a-F)**: excited-state norms of the smeared tokens in the T188 Lemma 164 remainder.
   - **(β-C)**: risk flag on the β(a) slope of the existential family C.
7. **Dependencies:**
   - General-G averaging relabelled CONDITIONAL.
   - Eliminating K1′ and O2 is confirmed as legitimate.
   - No circularity.

## 4. Checks of constants, quantifiers, measures and limit orders
- **Spectral thresholds:** Theorem 3.1 gives m = δ/(δK+(√ℓ+√K)²) with K = 2τ/κ. All constants are a- and L-independent **if** (IR_Q) and (ρ_fib) hold with a- and L-independent constants.
- **Measures:**
  - μ_c = ν(·|C=c) is the actual fibre measure.
  - R_c is μ_c-reversible, so there is no return-density substitution. T194 Satz 197 is obsolete.
- **Operator domains:**
  - D = I−e^{−ℓH} is bounded.
  - (UV) is used on the form domain of H.
  - q_W ≤ ⟨·,H·⟩ holds pointwise in the spectral calculus.
- **Limit orders:** as in T188 Satz 166, at the torus level with t ≤ L_p/2.

## 5. Negative and positive controls
- **Maxwell (non-compact; an analogue control, not an instance):**
  - (IR_Q) fails (massless coarse modes), as it must.
  - (ρ_fib) holds with κ ≥ 0.476.
  - All implications remain valid.
  - The mass therefore sits exactly in (IR_Q).
- **Holonomy blocking:** (UV) false in Maxwell (T192 Satz 187). This forces averaging.
- **Small-field Lyapunov split (one-shot):** δ → 0 (T193). The route is excluded.
- **Strong coupling P14:** a positive control for KS only. It is not a link.

## 6. Final status
**NOT ESTABLISHED.** Irreducible missing statements (exact formulations in YM-FINAL-PROOF §7):
1. **(IR_Q)**: coarse transfer contraction at ℓ★, uniform in a and L. It carries the mass and is equivalent to the gap up to constants.
2. **(ρ_fib)**: uniform conditional maximal correlation of the fibre operator. Sufficient: ρ* < 1 ∧ (BF) over d+1 covers with all-cover-compatible averaging.
3. **(O1)**: state compatibility, possibly with (O1a-F).
4. **(E1′)**: extended external construction (EXTERNAL, not rebuilt).
5. For G ≠ SU(2) additionally **(AVG_G)**.

Risk flag (not a premise): (β-C).

## Lean certification of the elementary chain (2026-12-10, owner „Alles Lean zertifizieren“)
- File formal/YM001/FinalChain.lean, Lean 4.35.0/Mathlib, 10 theorems, 0 sorry/axiom; `#print axioms`: propext, Classical.choice, Quot.sound only.
- Refuter verdicts: two_scale_T046 confirmed 0.90; bound_simplify 0.95; lemma53a statement 0.95 / as certificate of 5.3(a) prototype 0.80; lemma53b 0.93; lemma53d 0.90; one_sub_pow_le 0.95; cover_pigeonhole 0.90 (sentence only, does not prove (BF)); dispersion_076 0.93; kappa_0476 0.95; kappa_route arithmetic confirmed, route prototype 0.60 (ω̃-whitening not re-derived). Lemma 5.3(a),(c) hand-checked by refuter: correct.
- Added after refuter: `diag_sq_le`, `lemma53a_matrix` (real-symmetric matrix form of 5.3(a), eigenbasis of H); compiles, standard axioms only.
- Manuscript fixes applied: §3 Lean pointer, §4.3 header 0.88→0.760, κ main statement 0.368→0.476 route.
- Not Lean-certifiable now: spectral calculus of unbounded H, Peter–Weyl/H_KS (F1/F2), conditional variance/Gebelein/Witsenhausen, OS reconstruction; and the OPEN leaves IR_Q, ρ_fib, O1, E1′, AVG_G, BF are unproved, so there is nothing to certify.
- External construction OpenAI-YM-20261028 @3456e5e: pinned to Lean v4.32.0 and Mathlib 81a5d257; local toolchain 4.35 only, no network → not rebuilt, remains EXTERN.

## YM-FINAL-COMPUTATION (2026-12-10)
- T196 refuter: research. 206 0.93, 207 0.88, 208 0.80 modulo EXTERN; 209 downgraded; 210 OPEN. All fixes applied.
- T197: new Lean trace_concentration and exp_sub_one_le_two; FinalChain has 22 theorems, standard axioms only.
- MC data: results/ym_final_viz. EMPIRICAL only.
- Final independent refuter on T197 and manuscript §11: see the entry below.
- Final refuter T197/§11: overall 0.8; all overclaims corrected (211 CONDITIONAL, 212 'replaces', 213 prototype, FKG OPEN, T131 kill reverted to OPEN, dispersion 2asinh(sin(π/L)), MC control asymmetry noted + same-operator rerun).

## 2026-12-10 — Owner-Gegenbeispiel zu §12 (Volumen-Uniformität), Lean
- `cex_R1`: 2 log(1+y) − log(1+y²) ≤ 2y (y ≥ 0) — R1-Schritt des Zwei-Niveau-Modells.
- `cex_R2`: n ≥ 2^{K/4}, w ≥ 2^K ⇒ 1 ≤ n w³ 2^{−2K} — R2-Fehlerbudget dominiert log 2.
- Beide in `formal/YM001/FinalChain.lean`; Datei kompiliert (Lean 4.35, Mathlib), 24 Sätze, kein `sorry`,
  alle 18 `#print axioms` = [propext, Classical.choice, Quot.sound] (übrige 6 sind Hilfslemmata der geprüften).
- Konsequenz: (R1)∧(R2) ⇏ inf_{a,w} m > 0. §12-Volumenaussage WIDERLEGT; gültig bleibt m_{a,w} ≥ −n⁻¹ log(e^{p_a(n,w)} − 1) bei festem w; fehlend zusätzlich (R3).
