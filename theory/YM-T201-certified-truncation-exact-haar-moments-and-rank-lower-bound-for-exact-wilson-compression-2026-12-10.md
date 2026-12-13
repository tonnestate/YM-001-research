# YM-T201 — Certified truncation of the Wilson partition function, exact SU(2) Haar moments, and a rank lower bound for exact interface compression (T76 §4)

Date: 2026-12-10. Group SU(2), d = 4, Wilson action. This note was requested as "YM-T199 Exact Wilson Partition
Function Compression"; it is numbered T201 because T199 already exists. Labels: BEWIESEN, EMPIRISCH, OFFEN.
PNP-001 was used read-only.

## 1. Owner's truncation bound — checked, with one correction

Setup: x_p = ½ Re tr U_p ∈ [−1, 1], t_p = β(1 + x_p) ∈ [0, 2β], P_{k−1}(t) = Σ_{j<k} t^j/j!.

(a) Tail bound. 0 ≤ e^t − P_{k−1}(t) ≤ 2^{1−k} for k ≥ max(1, 12β). **BEWIESEN.**
- e^t − P_{k−1} ≤ ((2β)^k/k!) Σ_{i≥0} (2β/(k+1))^i ≤ 1.2 · (2β)^k/k!.
- With k! ≥ (k/e)^k: (2β)^k/k! ≤ (2eβ/k)^k ≤ (e/6)^k ≤ 2^{−k}.
- The case k = 1, β < 1/12 is direct.
- So the statement is true; the constant 2 in the owner's bound is slack.

(b) Owner's log bound "0 ≤ log Z − log Z_k ≤ N·2^{1−k}" is **slightly wrong**.
- W_p ≥ 1 and W_p − P ≤ ε := 2^{1−k} give P ≥ W(1 − ε).
- Hence log Z − log Z_k ≤ −N log(1 − ε) ≤ Nε/(1 − ε) =: Nε′.
- This exceeds Nε, so the corrected statement is 0 ≤ log Z − log Z_k ≤ N·ε′. The constant shift e^{βN} cancels
  in X.

(c) |X − X_k| ≤ 16N ε′, where N is the number of plaquettes in b. **BEWIESEN.**
- Both one-sided errors are ≥ 0: they are ≤ Nε′ for b and ≤ 16Nε′ for 2b.
- X − X_k = 16δ_b − δ_{2b} therefore lies in [−16Nε′, 16Nε′].

## 2. Haar moments on S³ — checked

The formula E[∏ q_i^{2r_i}] = ∏(2r_i)! / (4^R (R+1)! ∏ r_i!), with odd moments vanishing, is **BEWIESEN**.
- It is the Dirichlet formula E∏x_i^{2r_i} = Γ(n/2)∏Γ(r_i+½) / (Γ(½)^n Γ(R+n/2)) at n = 4, using
  Γ(r+½)/Γ(½) = (2r)!/(4^r r!).
- Exact-rational check (solver/ym_haar_exact, results/ym_haar_exact.txt):
  - E[q0²] = 1/4, E[q0⁴] = 1/8, and the normalisation is 1;
  - the identity Σ_i E[q_i² M] = E[M] holds exactly for 1085 monomials with 2R ≤ 22.
- EMPIRISCH confirmation of the closed formula.

## 3. Rank lower bound for exact interface compression (Satz 221, BEWIESEN)

### Setting

- Λ is a spatial periodic cube of side L, with L even.
- T_k is the time transfer operator of the truncated weights, on the gauge-invariant Hilbert space, in temporal
  gauge with the residual static gauge group.
- T_k = D^{1/2} (⊗_ℓ K_ℓ) D^{1/2} P_G, where:
  - K_ℓ(U, V) = P_{k−1}(β(1 + ½ tr UV†)) is the single-link kernel;
  - D = ∏_{spatial p} P_{k−1}(t_p) ≥ 1 is a multiplication operator;
  - P_G is the projection onto gauge-invariant states.

### Claim

For every k ≥ 2 and β > 0:

    rank T_k ≥ 2^{L³/4}.

### Proof

1. x^m is a positive combination of the characters χ_j with j ≤ m/2, because χ_{1/2}^m decomposes with positive
   multiplicities. So K_ℓ = Σ_{j ≤ (k−1)/2} c_j χ_j(UV†) with every c_j > 0.
2. By Peter–Weyl, K_ℓ is positive definite on R_k := span{D^j_{mn} : j ≤ (k−1)/2} and vanishes on R_k^⊥.
3. ⊗K_ℓ commutes with gauge transformations. D is invertible, so rank T_k equals the dimension of the gauge-invariant
   functions whose every link spin is ≤ (k−1)/2.
4. Let F be the family of (1,2)-plaquettes based at points with x1 and x2 both even, for every x3. Then
   |F| = L³/4 and its plaquettes are pairwise link-disjoint.
5. The 2^{|F|} products ∏_{p∈A} tr U_p, for A ⊆ F, are gauge-invariant and nonzero. They are pairwise orthogonal
   because their link-spin patterns differ. Every link spin is ≤ ½ ≤ (k−1)/2.

### Consequence via T76 §4 (ZITAT: PNP-001/theory/T76 §4, dim Q = rank(VᵀU))

- Exact compression is the reduced-interface quotient of the time cut. Its dimension equals the rank of the cut
  pairing, which is ≥ rank T_k ≥ 2^{L³/4}.
- This does not depend on how the internal integrations are organised. Integrating the quaternions analytically
  first changes the cost of building the boundary tensors, not their rank.
- Along the trajectory L = n_0/a. The exact interface for X_a(n_0) needs the box 2b, i.e. L = 2n_0/a, so its
  dimension is ≥ 2^{2(n_0/a)³} → ∞.
- Hence sup_{a ≤ a_0} X_a(n_0) ≤ 1/512 **cannot** be obtained by exact compression plus certified truncation.
- This complements T118 §4, which shows that finite coverage fails for bounded boxes.
- At fixed a, even the smallest cubic test, L_0 = 2 with Z on the L = 4 torus, has interface dimension
  ≥ 2^{16}. The true dimension is far larger, since every gauge-invariant spin network with link spins ≤ (k−1)/2
  counts.

### Scope of the bound

The bound covers exact linear interface methods (tensor-Gram, T76 quotient, transfer-matrix contraction). It is
not a lower bound for every conceivable algorithm. Approximate (non-exact) compression needs spectral decay of T_k
across the cut. That decay is itself a mixing statement of R1 type.

## 4. Consequences for the obligations (nothing removed)

| Item | Status |
|---|---|
| Truncation tail (a), X error bound (c) | BEWIESEN; (b) corrected to Nε/(1−ε) |
| Exact Haar moments | BEWIESEN (Dirichlet) + exact check |
| Exact compression of Z_k: interface dimension ≥ 2^{L³/4} | BEWIESEN (Satz 221) |
| sup_a X_a(n_0) ≤ 1/512 via exact compression | Not achievable by this method (Satz 221); remains OFFEN as (S0′) |
| R1, R2, UV_Q, BF, IR_Q, ρ_fib, O1, E1′, AVG_G | unchanged, OFFEN (Satz 221 does not touch them) |

THEOREM A: NOT ESTABLISHED.

## Refuter (2026-12-10) and corrections
- §1(b) KILLED: the owner's bound is correct. P_{k−1}(t) ≥ 1 gives W/P ≤ 1 + ε, so log Z − log Z_k ≤ N log(1+ε) ≤ N·2^{1−k}
  (BEWIESEN). My "correction" Nε/(1−ε) only proved something weaker. Retracted. Hence |X − X_k| ≤ 16N·2^{1−k}.
- §3 Satz 221: confirmed. Moreover the proof gives equality: rank T_k = dim(gauge-invariant part of ⊗_ℓ R_k).
- §3 consequence narrowed (PROTOTYPE): the bound applies to exact linear-interface methods whose contraction crosses
  a time hyperplane. Other contraction orders would need a rank bound for every balanced cut (open; plausible via
  link-disjoint plaquettes along ∂A). The statement that sup_a is unreachable rests on T118 §4; Satz 221 adds
  exponential cost per a for time-cut methods.
Confidence 0.88.
