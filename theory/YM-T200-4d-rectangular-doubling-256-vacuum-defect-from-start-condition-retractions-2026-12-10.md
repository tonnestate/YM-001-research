# YM-T200 — 4D rectangular doubling Δ(2b) ≤ 256Δ(b)², the vacuum-energy defect V(L) proved from the start condition, and retractions in T198/T199

Date: 2026-12-10. Setting: 4D lattice gauge theory with Wilson action, arbitrary compact gauge group G.
EXTERN inputs are only (RP) and (TM), as in T198. Labels: BEWIESEN, BEDINGT, OFFEN, ZITAT, EXTERN.

Source of the method (ZITAT, read):
- PNP-001/literature/sources/openai-math/repo/preprints/The-canonical-massive-continuum-limit-of-the-two-dimensional-O3-model-October-4-2026/build/sections/trace.tex
- Lemma trace-concentration, identities (trace-rectangle-identities), Prop. trace-doubling, 2D constant 44 ≤ 64.

## 1. Definitions

- b = (b_0, b_1, b_2, b_3) is a box of torus periods. Direction 0 is time.
- b^i is b with b_i doubled.
- p_i(b) := 2 log Z(b) − log Z(b^i) ≥ 0 is the one-direction defect. It is ≥ 0 by transfer positivity in direction i.
- Δ(b) := 16 log Z(b) − log Z(2b).

These are partition-function quantities only. Each p_i is normalised by the transfer matrix of its own direction
and cross-section, so no ratio of vacuum eigenvalues of different cross-sections occurs.

## 2. Exact identities (BEWIESEN, telescoping)

(I1) For every ordering σ of the four directions:

    Δ(b) = 8 p_{σ1}(b) + 4 p_{σ2}(b^{σ1}) + 2 p_{σ3}(b^{σ1σ2}) + p_{σ4}(b^{σ1σ2σ3}).

Since all terms are ≥ 0, p_i(2b^{−i}) ≤ Δ(b), where 2b^{−i} is b with every direction except i doubled.

(I2) Exchange identity, for i ≠ j:

    p_i(C^j) = 2p_i(C) − 2p_j(C) + p_j(C^i) ≤ 2p_i(C) + p_j(C^i).

Iterating it over three or four directions gives

    p_i(C^{jk}) ≤ 4p_i(C) + 2p_j(C^i) + p_k(C^{ij}),
    p_i(C^{jkl}) ≤ 8p_i(C) + 4p_j(C^i) + 2p_k(C^{ij}) + p_l(C^{ijk}).

## 3. Squaring lemma (ZITAT [O3] Lemma trace-concentration, dimension-free; Lean `defect_squaring`)

Let s_n be the excited trace in direction i. Then:
- s_n ≤ e^{p} − 1 and s_{2n} ≤ s_n²;
- hence p_i(b^i) ≤ 2 p_i(b)² e^{2p_i(b)};
- for p ≤ 1/60 this gives p_i(b^i) ≤ 2.07 p_i(b)² (Lean `sq_const`).

## 4. Recursion (Satz 219, BEWIESEN; Lean `rect_doubling_4d`, `rect_iterate`)

Let Δ := Δ(b) ≤ 1/512. Use ordering (0,1,2,3) for Δ(2b) and define:

- a1 := p_0(2b) ≤ 2.07Δ². This comes from p_0(2b^{−0}) ≤ Δ by (I1) and §3.
- a2 := p_1(4b_0, 2b_1, 2b_2, 2b_3).
  - The pre-squaring defect is x2 = p_1(4b_0, b_1, 2b_2, 2b_3) ≤ 2Δ + a1, by (I2) with C = 2b^{−1}.
  - Then a2 ≤ 2.07 x2².
- a3 := p_2(4,4,2,2).
  - The pre-squaring defect is x3 ≤ 4Δ + 2a1 + a2, by the three-direction form of (I2) with C = 2b^{−2}.
  - Then a3 ≤ 2.07 x3².
- a4 := p_3(4,4,4,2).
  - The pre-squaring defect is x4 ≤ 8Δ + 4a1 + 2a2 + a3, by the four-direction form.
  - Then a4 ≤ 2.07 x4².

Result: Δ(2b) = 8a1 + 4a2 + 2a3 + a4 ≤ 256Δ². All pre-squaring defects are ≤ 1/60; Lean checks x4 ≤ 1/60.

Float evaluation, f64 with 10⁻¹² margin (Rust, solver/ym_rect_doubling4d, results/ym_rect_doubling4d.txt; certification is the Lean layer): the bound is 250.06Δ²
at Δ = 1/512. As Δ → 0 the constant tends to 240.

Iteration (rect_iterate): from Δ(b_0) ≤ 1/512,

    Δ(2^k b_0) ≤ (1/2)^{2^k} / 256    for all k.

The bound holds for rectangular b_0, i.e. aspect ratios ≠ 1 are allowed.

## 5. The constant 210 (precise finding)

The scheme above has the exact asymptotic constant

    Σ_{k=1}^{4} 2^{4−k} · 2 · (2^{k−1})² = 16 + 32 + 64 + 128 = 240.

**Correction (refuter, KILL of my earlier sub-claim "210 unreachable").** The 240 comes from the lossy squaring
constant 2. For p ≤ 1/60, s < 1 and p ≥ log(1 + 2s/(1+s²)) give s ≤ (p/2)(1+O(p)), hence p′ ≤ 2s_n² ≈ p²/2
(single-mode check: p ≈ 2r, p′ ≈ 2r²). With constant 1/2 the same chain gives an asymptotic constant of about 60.
So 210 is reachable with the same ingredients; the owner's 210 is consistent. Certified here: 256 at threshold
1/512, with 256 · 1/512 = 1/2. The sharpened constant is not formalised yet.

Mass readout:
- (λ_1/λ_0)^{n_k} ≤ 2p_0(b_k), and p_0(b_k) ≤ Δ_k/8 by (I1) with time first.
- Hence (λ_1/λ_0)^{n_k} ≤ Δ_k/4 ≤ 2^{−2^k}/1024.
- So E_1(cross-section of b_k) ≥ (ln 2)/n_0 + (ln 1024)/n_k > (ln 2)/n_0.

## 6. The vacuum-energy defect V(L) — PROVED from the start condition (Satz 220, BEWIESEN given (S0′))

Here V(L) = E0(2L) − 8E0(L), as in T198/T199. The obligation is kept and discharged by proof.

(S0′) Δ(b_0) ≤ 1/512 for the cubic box b_0 = (L_0)⁴.

Proof. Let L_k = 2^k L_0 and Δ_k := Δ((L_k)⁴) ≤ 2^{−2^k}/256 by §4.
- Exact identity (T198 §3.2, refuter-confirmed):
  2L·V(L) = Δ(L) − 16 log(1 + S_L(L)) + log(1 + S_{2L}(2L)) ≤ Δ_k + S_{2L_k}(2L_k).
- S_{2L}(2L) ≤ e^{p_0(b_{k+1})} − 1 by §3.
- p_0(b_{k+1}) ≤ Δ_{k+1}/8 by (I1).
- Lean `vacuum_defect_bound` combines these:

      2L_k·V(L_k) ≤ 2^{−2^k}/256 + 2^{−2^{k+1}}/1024,
      i.e.  V(L) ≤ (9/8) e^{−(ln 2)L/L_0} / (512 L)    along L = L_k   (factor 1 + 2^{−2^k}/4 ≤ 9/8; refuter correction).

Consequences:
- T198's hypothesis (V) holds with μ = (ln 2)/(2L_0).
- T199's (Θ) is not needed for V on this route.
- V is now a proved consequence of (S0′). It is not an independent premise and it has not been eliminated.

## 7. Retractions (precise errors in my earlier derivations)

1. **T198 §3.2/§4 and T199 Satz 218 / §5.**
   - The claims "R3 is not derivable from RP data alone" and "(V) is the exact remaining IR input of gap strength"
     are WIDERLEGT.
   - The error: T198 normalised the excited sums S_L, S_{2L} by vacuum eigenvalues of different cross-sections.
     That introduced the ratio λ0(L)^8/λ0(2L) = e^{V}, which no single-direction positivity bound controls.
   - The rectangular identities (I1) and (I2) compare only same-direction defects, so V never enters. Satz 218's
     circularity is a property of that normalisation, not of RP.
   - The Gaussian M = 0 control remains correct as a statement about massless theories, which violate (S0′) at
     every scale.
2. **T199 refuter items.**
   - "Dominant term σ_C" → "all three terms comparable, ∝ e^{−ML}".
   - §2 "not needed" downgraded to BEDINGT.
   - (Θ′) WIDERLEGT as stated: it misses by a factor ~L³ and contains the infinite-volume gap.
   - "L_0 > 1/T_c" is heuristic.

## 8. Status of all obligations (nothing removed)

| Obligation | Status after T200 |
|---|---|
| 4D rectangular recursion Δ(2b) ≤ 256Δ², Δ ≤ 1/512 | BEWIESEN (RP, TM EXTERN; Lean: arithmetic layer only, identities and the squaring premises on paper) |
| V(L) along dyadic cubic L | BEWIESEN given (S0′) (Lean arithmetic). (S0) (time-only) ⇒ (V): OFFEN |
| Gap ≥ ln2/n_0 at every dyadic size, for fixed a | BEWIESEN given (S0′) at that a |
| Non-dyadic / rectangular volume interpolation (finite aspect family, [O3] prop:uniform-volume analogue) | OFFEN (adaptation not written) |
| (S0′) uniformly: sup_{a≤a_0} Δ_a(n_0) ≤ 1/512 along the asymptotically free trajectory | OFFEN — contains R1, R2, UV_Q, BF; not reachable by finite certified computation (T118 §4: (n_0/a)⁴ sites as a → 0) |
| R1 (4D stiffness/Ward/dim-6), R2 (comparison) | OFFEN |
| IR_Q, ρ_fib, AVG_G (Q-route of Theorem B) | OFFEN on the Q-route. On the RP route they are not used; that route needs (S0′) uniformly instead |
| O1 thermal clause | BEDINGT on uniform (S0′) (Satz 216) |
| O1 ψ_F clause, E1′, continuum identification | OFFEN |
| All compact simple G | Satz 219/220 group-independent; (S0′) per G OFFEN |

THEOREM A: NOT ESTABLISHED.

## Refuter (2026-12-10)
Verdict: confirmed for §2–§4, §6 and §7; KILL for the §5 sub-claim "210 unreachable" (corrected above). Confidence 0.88.
Remaining risk: EXTERN RP/TM (positive transfer matrix with Gauss-law projection in all four directions and all periods).
Additional statements marked WIDERLEGT: T198 §3.2 "Δ small at every dyadic scale does not close either"; T199 §4
"no RP-only closure exists / upper bound on σ must come from dynamics" (Satz 218 remains only as narrow algebra about
the chessboard insertion); the T199 status row "(Θ)/(Θ′) exact remaining IR estimate".
