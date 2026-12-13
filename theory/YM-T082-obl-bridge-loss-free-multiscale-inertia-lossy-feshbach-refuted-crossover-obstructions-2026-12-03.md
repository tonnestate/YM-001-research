# YM-T082 — OBL-BRIDGE: loss-free multiscale inertia, lossy Feshbach recursion refuted, crossover obstructions

Date: 2026-12-03. Owner order "Close the multiscale continuum bridge". Convention β = 4/(g²a) (standard KS, owner decision).
T079–T081 are unchanged. Reused: T046/T058 (Feshbach–Schur pencil, Haynsworth inertia; proofbook), the owner Feshbach bound
min{d/2, s/(1+2r²)} (memory 2026-12-03), T080 (strong-coupling gap), T081 (reference instability).

**Result in one line.** OBL-BRIDGE is NOT closed. Proved below:
- an exact, loss-free multiscale reduction (Thm 1);
- the refutation of the lossy recursion as a bridge mechanism (Thm 2, counterexample: massive free field);
- a rigorous Gaussian UV complement bound (Thm 3);
- two obstructions that every bridge proof must overcome (§4).

Obligations 4 and 5 remain OFFEN.

## 1. Exact multiscale reduction without loss (BEWIESEN)

Setting:
- H self-adjoint and bounded below with compact resolvent on the physical (gauge-invariant) space ℋ, finite volume.
- Nested gauge-invariant orthogonal projections I = P₋₁ ≥ P₀ ≥ P₁ ≥ … ≥ P_N.
- Fix z ∈ ℝ. Define recursively H₀(z) = H and, on P_kℋ,
  - D_k(z) = Q_k H_k(z) Q_k, with Q_k = P_{k−1} − P_k;
  - B_k(z) = P_k H_k(z) Q_k;
  - H_{k+1}(z) = P_k H_k(z) P_k − B_k (D_k − z)^{-1} B_k*,
  whenever D_k(z) − z ≥ δ_k > 0 on Q_kℋ.

**Theorem 1.** If D_k(z) − z > 0 for k = 0..N, then

    n_<(H − z) = n_<(H_{N+1}(z) − z),

where n_< counts eigenvalues below 0 with multiplicity. In particular

    σ(H) ∩ (E₀, z) = ∅ and E₀ simple   ⟺   n_<(H_{N+1}(z) − z) = 1.

*Proof.* Haynsworth inertia for the 2×2 block form of H_k(z) − z: In(H_k − z) = In(D_k − z) + In(Schur complement). The Schur
complement is H_{k+1}(z) − z, and D_k − z > 0 contributes no negative eigenvalues. Induct over k. For semibounded operators use
quadratic forms: D_k − z is boundedly invertible on Q_kℋ, which T058 §11 checked. ∎

Role (G2): Theorem 1 is an **equivalent reformulation**, not a solution. Its value is that the loss factor of §2 disappears. The bridge
splits into exactly two independent obligations at fixed z = E₀ + m:
- (C_k) complement bounds D_k(z) > z on every scale;
- (T) the terminal count n_<(H_{N+1}(z) − z) = 1.

## 2. The lossy Feshbach recursion cannot cross scales (WIDERLEGT as a bridge mechanism)

The owner bound gives the recursion Δ_k ≥ min{d_k/2, Δ_{k+1}/(1 + 2r_k²)}, with r_k = ‖(D_k − z)^{-1}B_k*‖. Iterating:

    Δ₀ ≥ min{ min_k (d_k/2) Π_{j<k}(1+2r_j²)^{-1},  Δ_{N+1} Π_{j≤N}(1+2r_j²)^{-1} }.

**Theorem 2 (counterexample, BEWIESEN).**
- Take the massive free field: one-particle operator h = −Δ_a + m² on ℓ²(aℤ^d).
- Use Haar block shells: P_k = projection onto functions constant on blocks of side a_k = 2^k a.
- Then r_k = r_* > 0 is independent of k (exact scale invariance of −Δ on the infinite lattice; B_k ≠ 0 because a Haar detail function
  and the coarse gradient overlap, e.g. in 1D ⟨δ₀ − δ₁, −Δf⟩ = F₁ − F₋₁ ≠ 0).
- With N(a) = log₂(1/(am)) scales, the iterated bound is ≤ max(m², …)·(1 + 2r_*²)^{−N(a)} = O((am)^{log₂(1+2r_*²)}) → 0 as a → 0.
- The true spectral bound is inf σ(h) = m² for every a.

So the lossy recursion fails on a gapped model. FAIL FAST: no bridge proof may iterate this inequality across N(a) → ∞ scales.
The loss-free Theorem 1 handles the free field exactly.

The same holds under the perturbative hypothesis r_k ≥ c g_k alone: Σ_k g_k² diverges like (1/(2b₀ ln 2)) log(g_N²/g₀²), so the
product diverges as g₀ → 0.

## 3. Gaussian complement bound on all UV scales (BEWIESEN)

**Theorem 3.**
- For f in the shell Q_kℓ² (constant on a_k-blocks, zero mean on every a_{k+1}-block):

      ⟨f, −Δ_a f⟩ ≥ (2/a_k²) ‖f‖².

- *Proof.* On block-constant functions, −Δ_a reduces exactly to −Δ_{a_k} on the block lattice (crossing-edge count 2^{k(d−1)},
  norm 2^{kd}, ratio a_k^{−2}). Keep only the edges inside the a_{k+1}-blocks. Each such block is a hypercube Q_d with zero mean, and
  λ₂(Q_d) = 2. ∎
- Consequence: at the one-particle (Gaussian, transverse-gauge) level, the complement frequencies are ω ≥ √2/a_k. Hence (C_k) holds at
  z = E₀ + m for every scale with a_k ≤ √2/m, i.e. for all k ≤ N(a) = log₂(√2/(am)).
- G4 check: Maxwell satisfies all (C_k) as well, and its gaplessness sits entirely in (T): there are modes |p| < m beyond scale N.
  So **the whole bridge content is (T) plus the interacting corrections to (C_k)**.
- Interacting (C_k): needs small-field control of the scale-k corrections (Bałaban-type, external, constants not explicit, finite
  physical volume). Not proved here: OFFEN, OBL-8 (theorem-level reading of Bałaban CMP 1984–89 pending).

## 4. Obstructions to (T) (BEWIESEN as implications; external input marked)

**Obstruction A (abelian blindness).**
- Suppose a proof of (T) uses only inequalities whose proofs hold verbatim for gauge group U(1) (f^{abc} = 0). Then it proves a gap
  for 4D compact U(1) at weak coupling.
- That is false: Coulomb phase, Guth 1980, Fröhlich–Spencer 1982, Euclidean isotropic lattice. The power-law decay of gauge-invariant
  correlations excludes a gap of the transfer matrix (EXTERN, cited from memory, OBL-8).
- Hence every bridge proof needs an estimate that depends **nonperturbatively** on f^{abc} ≠ 0 in the window where g_k = O(1).

**Obstruction B (T080 cannot be the terminal mechanism under perturbative control).**
- At a scale where the effective operator is KS-like with coupling g_k, T080 needs roughly β_k/λ_k ≤ 1/(340(N_P + c_P)).
  For β = 4/(g²a) this means g_k⁴ ≳ 1.8·10⁴ (ladder) or 1.6·10⁵ (3D).
- By T081 the strong-coupling reference is unstable once g_k⁸ < 2/3, and every perturbative (small-field) control needs g_k ≤ ε_B ≪ 1.
- So the regimes "controlled flow" (g ≤ ε_B) and "T080 applicable" (g⁴ ≳ 10⁴–10⁵) are disjoint. The crossing window
  g ∈ (ε_B, g_SC) has **no small parameter**.
- The one-loop step count to cross is K ≈ (1/ε_B² − 1/g_SC²)/(2b₀ ln 2), with b₀(SU(2)) = 22/(48π²) and 2b₀ ln 2 = 0.0644.
  This count is heuristic but **independent of a**.
- A crossing is not supplied by T080 itself. Claiming "the flow reaches the T080 regime" is equivalent to confinement at that scale
  (G8: equivalent reformulation, no independent energy source).

**Consequence (structural, CONDITIONAL on interacting (C_k) via Bałaban).**
- OBL-BRIDGE reduces to an **a-independent finite-scale problem**: a volume-uniform gap/clustering statement for the
  (non-KS-form) effective operator at one fixed intermediate coupling.
- It must be strong enough (complete-analyticity type) to survive the small irrelevant corrections of the flow.
- This is OBL-1 in robust form. It is not closed by anything in the ledger.

## 5. Obligations 1–5 of the order

1. Stable scale-dependent reference vacuum: Gaussian (flat-connection) references are stable and satisfy (C_k) (Thm 3). The Haar-constant
   reference is unstable at weak coupling (T081). No reference is stable through the crossover window: OFFEN.
2. Exact reconstruction: Theorem 1. Complementary bounds: Theorem 3 (Gaussian). Interacting part OFFEN.
3. Extending T080 to renormalised operators: obstructed (Obstruction B). Needs a nonabelian, nonperturbative estimate (Obstruction A).
4. liminf gap ≥ m_G > 0: OFFEN.
5. Jaffe–Witten identification (OS/Wightman, all compact simple G): OFFEN. The external construction claim (yang-mills-group/YM) explicitly
   does not prove the gap or uniqueness (memory 2026-12-03).
