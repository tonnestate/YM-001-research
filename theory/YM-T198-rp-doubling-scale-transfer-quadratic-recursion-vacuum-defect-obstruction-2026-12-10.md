# YM-T198 — Scale transfer L → 2L for 4D SU(2) Wilson theory: exact RP-doubling recursion, closure theorem, and the exact obstruction (vacuum-energy doubling defect)

Date: 2026-12-10. Group SU(2), d = 4, Wilson action, coupling β, lattice units (spacing a = 1 unless stated).
Labels: BEWIESEN (given the EXTERN inputs named), BEDINGT, OFFEN, EXTERN, EMPIRISCH.

EXTERN inputs (only these):
- (RP) Osterwalder–Seiler: the Wilson action is reflection-positive for reflections in lattice planes in every
  coordinate direction.
- (TM) Lüscher / T190 Satz 171: in each direction μ, on a periodic torus, the transfer matrix U_μ is ≥ 0 and
  trace-class on the gauge-invariant Hilbert space of the cross-section.

Notation:
- Z(t; L) is the partition function on the torus with time extent t and spatial extents L×L×L.
- T_L is the time transfer matrix on cross-section L³, with eigenvalues λ0(L) ≥ λ1(L) ≥ … ≥ 0.
- Z(t; L) = Σ_j λ_j^t = λ0^t (1 + S_L(t)), where S_L(t) := Σ_{j≥1} (λ_j/λ0)^t.
- E_1(L) := log(λ0/λ1) is the gap of H_L = −log T_L.

## 1. Exact scale-transfer inequality (Satz 214, BEWIESEN given RP, TM)

(a) Spatial chessboard. Z(t; 2L) ≤ Z(t; L)^8 for every t ≥ 1.

Proof. In direction x1, Z(t; L1, L2, L3) = Tr U_1^{L1} with U_1 ≥ 0. Hence Z(…, 2L1, …) = Tr U^{2L1} ≤ (Tr U^{L1})².
Apply this in x1, then x2, then x3.

(b) Vacuum defect. Define V(L) := 8 log λ0(L) − log λ0(2L). Then V(L) ≥ 0.

Proof. Take (1/t) log of (a) and let t → ∞; trace class gives (1/t) log Z(t; L) → log λ0(L).

(c) Transfer of the excited-state sum. For every t:
    1 + S_{2L}(t) ≤ (1 + S_L(t))^8 · e^{t V(L)}.

Proof. Divide (a) by λ0(2L)^t and use λ0(L)^{8t} / λ0(2L)^t = e^{tV(L)}.

(d) Time doubling. S_L(2n) ≤ S_L(n)², since the terms (λ_j/λ0)^n are ≥ 0.

(e) Scale-transfer inequality. Combine (c) at t = 2n with (d) and log(1+x²) ≤ x²:

    S_{2L}(2n) ≤ exp( 8 S_L(n)² + 2n V(L) ) − 1.        (ST)

(Step used: log(1+S_L(2n)) ≤ S_L(2n) ≤ S_L(n)².)

(f) Gap readout. If S_L(t) < 1, then λ0 is simple and E_1(L) ≥ (1/t) log(1/S_L(t)).

Proof. S_L(t) ≥ (λ1/λ0)^t.

(g) Exact identity. Let D(t; L) := 8 log Z(t; L) − log Z(t; 2L) ≥ 0. Then

    log(1 + S_{2L}(t)) = 8 log(1 + S_L(t)) + t V(L) − D(t; L).

Necessity. For S_{2L}(2n) to be small, the finite-time spatial defect D must cancel the vacuum term 2nV(L) up to
8 log(1 + S_L(2n)). This is the exact content that any L → 2L transfer must reproduce.

## 2. Closure theorem (Satz 215, BEWIESEN given RP, TM)

Setup. Fix L_0, n_0 ≥ 1. For k ≥ 0 put L_k = 2^k L_0, n_k = 2^k n_0, s_k := S_{L_k}(n_k) and v_k := 2 n_k V(L_k).

Hypotheses. For some μ > 0:
- (S0) s_0 ≤ (1/32) e^{−μ n_0};
- (V) v_k ≤ (1/128) e^{−2μ n_k} for all k ≥ 0.

Conclusion. s_k ≤ (1/32) e^{−μ n_k} for all k. Hence E_1(L_k) ≥ μ + (log 32)/n_k > μ for every k, uniformly in the
volume.

Proof, by induction.
- Under the hypotheses, x := 8 s_k² + v_k ≤ 8/1024 + 1/128 < 1, so e^x − 1 ≤ (e − 1)x ≤ 2x.
- By (ST), s_{k+1} ≤ 16 s_k² + 2 v_k ≤ (16/1024 + 2/128) e^{−2μ n_k} = (1/32) e^{−μ n_{k+1}}.
- The gap bound then follows from §1(f).

Remarks.
- The recursion is quadratic: the excited-state sum squares at each doubling. All loss sits in the additive
  vacuum term v_k.
- Infinite volume: the bound gives clustering with rate μ in every L_k-torus, uniformly in k. Taking a
  subsequential limit of the measure therefore preserves the rate-μ exponential clustering.
- Volumes that are not dyadic: apply the theorem to every base L_0 ∈ [L_*, 2L_*).

## 3. Logical relations between R1, R2, R3 and (V) (BEWIESEN unless marked)

1. Δ(L) := 16 log Z(L; L) − log Z(2L; 2L) splits as the time defect p plus three spatial defects, each ≥ 0 (RP).
   Hence p ≤ Δ, and with the T197 trace-concentration bound s_0 ≤ e^{p} − 1 ≤ e^{Δ} − 1.
   With n_0 = L_0 (cubic boxes), the R3 hypothesis "Δ(L_0) ≤ δ" at one box gives (S0), with μ = n_0^{−1} log(1/(32(e^δ − 1))).
2. Exact identity with n = L:
       2L·V(L) = Δ(L) − 16 log(1 + S_L(L)) + log(1 + S_{2L}(2L)).
   - Hence 2L·V(L) ≤ Δ(L) + S_{2L}(2L).
   - Conversely, Δ at a single scale controls V only at that scale.
   - Δ small at every dyadic scale does not close either: substituting into (ST) puts s_{k+1} on both sides with
     coefficient ≥ 1.
   - Hence R3 as a single-box criterion is not derivable from RP data alone. It follows from Satz 215 exactly when
     (V) is added: R3 ⟸ (S0) ∧ (V).
3. R1 ∧ R2 (fixed boxes, uniform in a; T197/§12) ⇒ (S0) at the physical reference box, uniformly in a, with μ in
   physical units. They say nothing about V at larger scales.
   - Hence R1 ∧ R2 ∧ (V_unif) ⇒ volume- and a-uniform lattice gap (Satz 215).
   - R1 ∧ R2 ⇏ uniform gap (owner's two-level family); by item 4 that family needs V > 0. Whether (V) ⇒ (S0) or
     (S0) ⇒ (V) in 4D SU(2): OFFEN, not assumed.
4. The owner's counterexample is not RP-embeddable with V ≡ 0. With m(2w) < m(w), (c) at V = 0 reads
       1 + e^{−t m(2w)} ≤ (1 + e^{−t m(w)})^8,
   which fails for t > log 255 / (m(w) − m(2w)), since (1+y)^8 − 1 ≤ 255y for 0 ≤ y ≤ 1.
   So in 4D RP the counterexample's mechanism (gap shrinking with spatial size) requires V > 0; (c) forces only
   V ≥ sup_t t⁻¹[log(1+e^{−t m(2w)}) − 8 log(1+e^{−t m(w)})], which can be small. (V) controls it quantitatively.

## 4. Where the RP-only construction stops (EMPIRISCH/heuristic; refuter verdict: research)

The RP/chessboard inequalities give only lower bounds: V ≥ 0, D ≥ 0, Δ ≥ 0.

(V) is not a consequence of RP and trace class. A reflection-positive Gaussian lattice model without a mass gap
violates it. Empirical check (solver/ym_vacuum_defect/main.rs, results/ym_vacuum_defect.txt, deterministic sum):
- Free Euclidean-lattice scalar, M = 0, zero mode excluded: L·V(L) = 7.28, 6.45, 6.32, 6.291, 6.2839, 6.2821 for
  L = 4, …, 128.
  - This tends to the T³ Casimir constant 15·Z_{ℤ³}(4)/(4π²) ≈ 6.2817 (Epstein zeta; refuter, from memory; Richardson
    extrapolation 6.2815). The closeness to 2π is a coincidence.
  - Caveat: the zero-mode-excluded model is not trace class and its spatial RP is unproven (mean-zero per slice).
    Trace-class check, M = 10⁻³ with zero mode: L·V = 7.27, 6.43, 6.26, 6.18, 6.06, 5.85 for L = 4..128
    (Casimir regime while ML ≪ 1). So "RP + trace class ⇏ (V) uniformly" is shown only in the sense that
    gapless limits violate it; for each fixed M > 0, (V) holds for large L_0.
  - So v_k = 2L_k V(L_k) ≈ 12.6 does not decay. This is the Casimir regime.
- M = 0.5: L·V = 2.57, 0.474, 0.0176, 1.5·10⁻⁵ for L = 4, 8, 16, 32. This is exponential decay, so (V) holds.
  For L ≥ 64 the value is below double precision (cancellation), so those rows carry no information.

Exact failing mechanism.
- The L → 2L transfer closes quadratically in the excited-state sum.
- The one quantity it cannot transfer is the finite-size defect V of the ground-state energy (free energy).
- RP bounds V only from below. An upper bound V(L) ≲ e^{−2μL} is a statement about vacuum energies at all scales
  ≥ L. The doubling map does not produce it: V(2L) involves λ0(4L).
- For SU(2) at weak coupling and L ≪ ξ/a, the perturbative gluon field is in the Casimir regime, so L·V(L) = O(1).
  This is EMPIRISCH/heuristic: ≈ 6 transverse colour-polarisation modes, analogous to M = 0 above.
- Refuter note: (V) (exponentially small finite-size vacuum-energy corrections at all scales ≥ L_0) is, by
  Lüscher-type reasoning, of mass-gap strength. Satz 215 isolates the IR input; it does not make it easier.
- Therefore the reference scale L_0 of Satz 215 must lie beyond the crossover scale ξ.
- The UV part (lattice scale → L_0) enters only through (S0), i.e. through R1 ∧ R2. The IR part (L_0 → ∞) enters
  only through (V).

## 5. UV part: accumulated errors along the running coupling (BEDINGT)

Hypothesis (P_p). A block-RG step at coupling g_k has error ≤ C g_k^p for some p > 2. This is of Bałaban type;
EXTERN, not verified here.

One-loop flow (SU(2), b_0 = 11/(24π²)): 1/g_{k+1}² = 1/g_k² − 2 b_0 log 2.

Accumulated error. Σ_{k ≤ k*} C g_k^p ≤ C/(2 b_0 log 2) · ∫_0^{g_*²} u^{p/2−2} du + C g_*^p
= C (g_*²)^{p/2−1} / ((p/2 − 1) · 2 b_0 log 2) + C g_*^p   (exact for p ≥ 4; for 2 < p < 4 times 1 + O(g_*²)).
- The sum is uniform in β (equivalently in a): the number of steps grows like β, but the errors decay along
  the flow.
- Large-field regions: per-block suppression exp(−c p(g_k)²/g_k²) enters a polymer activity per block, not per
  fine site. It is small iff g_k is small.
- So all UV bounds are of size O(g_*^{p−2}) at the crossover coupling g_*. They are not small where the
  perturbative regime meets the regime in which (V) must start.
- This is the same window as in T196: strong-coupling Dobrushin needs g² = 4/β > 72; the perturbative step needs
  C g_*² < 1 − 2^{−2}.

## 6. Status

| Statement | Status |
|---|---|
| (ST) S_{2L}(2n) ≤ exp(8S_L(n)² + 2nV(L)) − 1, identity (g) | BEWIESEN (RP, TM EXTERN) |
| Satz 215: (S0) ∧ (V) ⇒ E_1(L_k) > μ for all k | BEWIESEN (RP, TM EXTERN) |
| R3 ⟸ (S0) ∧ (V) | BEWIESEN (RP, TM EXTERN) |
| R3 not derivable from RP data alone | EMPIRISCH/heuristic (gapless limits only) |
| Owner counterexample not RP-embeddable with V ≡ 0 | BEWIESEN |
| (V) fails in the Casimir regime (M=0 excl. zero mode; M=10⁻³) | EMPIRISCH (Rust, deterministic) |
| Lean: closure induction of Satz 215 (`scale_transfer_closure`) | BEWIESEN (FinalChain.lean, std. axioms) |
| (V) for SU(2) uniformly in a, for L ≥ L_0 = κξ | OFFEN, the exact remaining IR input |
| (S0) at L_0 uniformly in a (R1 ∧ R2) | OFFEN |
| UV accumulated error uniform in β under (P_p) | BEDINGT |

THEOREM A: NOT ESTABLISHED.

## Nachtrag 2026-12-10 (T200)
WIDERLEGT: §3.2 "Δ small at every dyadic scale does not close either"; §3 "R3 not derivable from RP data alone"; §4 "(V) is the exact remaining IR input". Error: S_L and S_{2L} were normalised by vacuum eigenvalues of different cross-sections. The 4D rectangular criterion (T200 Satz 219) closes on Δ alone, and V follows from (S0′) (T200 Satz 220). Satz 214/215 remain correct.
