# YM-T139: Global truncation, two-copy certificates, certified 3D spectra

Date: 2026-12-05.

**Labels and method.**
- Labels BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, EXTERN, ZITAT.
- Scientific method as in `/root/.claude/CLAUDE.md`.

**Inputs.**
- T138 (Satz 17/18, §8 corrections).
- Owner directives "Continue beyond T138" and "Certified Two-Copy Spectral Reconstruction" (2026-12-05).

**Conventions.**
- Π_n keeps all edge depths < n. The excluded part is I − Π_n.
- t_k bounds ‖Q_{≥k,e}P_δ‖ for every e (Satz 17).
- N_e = number of links, N_p = plaquettes per link, ‖W‖ = sup‖W_p‖ (SU(2): 2, U(1) with cos: 1).

## 1. Global projection estimate (BEWIESEN)

**Satz 20a.**

  ‖(I − Π_n)P_δ‖² ≤ Σ_e ‖Q_{≥n,e}P_δ‖² ≤ N_e t_n².

*Proof.*
- All Q_{≥n,e} are diagonal in the spin-network basis.
- I − Π_n projects onto the basis vectors with at least one e at depth ≥ n.
- For every ψ: ‖(I−Π_n)ψ‖² = Σ_{b: ∃e} |ψ_b|² ≤ Σ_e Σ_{b: d_e(b) ≥ n} |ψ_b|² = Σ_e ‖Q_{≥n,e}ψ‖².
- Take the supremum over unit ψ ∈ Ran P_δ termwise. ∎

This sharpens T138 (η ≤ Σ_e ε_e) to η² ≤ Σ_e ε_e², so the volume dependence is √N_e instead of N_e.

## 2. The eigenvalue error bound

**Proposed:** 0 ≤ E_k^{(n)} − E_k ≤ B_n = (2δN_e t_n² + 4γN_p t_{n−1}t_n)/(1 − N_e t_n²).

**Lower side: BEWIESEN** (Cauchy interlacing).

**Proposed upper side: WIDERLEGT.**

*Counterexample* (Rust `ks_graph cube 3 bn 8 1`):
- Setting: SU(2) cube, g² = 8, κ = 4, γ = 1/4; truncation j ≤ ½ (n = 2); k = 0; t_k chosen as the **exact** edge norms of the ground state (admissible).
- Exact shift (rigorous direction: θ_ref ≥ E₀ by interlacing): E₀^{(2)} − E₀ ≥ 4.248e−5. Here E₀^{(2)} = −0.031200446772 (dense) and the reference E₀ ≤ −0.031242927637.
- t₁ = 2.945e−2, t₂ = 4.161e−4.
- Proposed B₂ = 4γN_p t₁t₂/(1 − 12t₂²) = **2.451e−5 < 4.248e−5**.

*Structural cause:*
- The cross term has no volume factor, but the truncation shift is extensive.
- On M disjoint copies, E₀ and E₀^{(n)} are additive while t is unchanged. The proposed B stays constant (2.45e−5 … 3.1e−5 for M = 1 … 10⁵) while the shift is M·4.25e−5.

**Corrected bound, Satz 20b (BEWIESEN).** For E_k − E₀ ≤ δ and N_e t_n² < 1:

  0 ≤ E_k^{(n)} − E_k ≤ B′_n := (2δ N_e t_n² + γ‖W‖ N_p N_e t_{n−1} t_n)/(1 − N_e t_n²).

*Proof.*
- Min–max on Π Ran P_{k+1}.
- For unit ψ ∈ Ran P_{k+1}, with K = H − E₀:
  ⟨ψ, ΠKΠψ⟩ = ⟨ψ, Kψ⟩ − ⟨Π̄ψ, Π̄Kψ⟩ − ⟨Πψ, HΠ̄ψ⟩.
  - The middle term is ≤ η²δ, because Kψ ∈ Ran P_{k+1}, so ‖Π̄Kψ‖ ≤ ηδ.
  - In the last term only plaquettes with one edge at depth n−1 (inside) and one at depth n (outside) contribute.
  - Cauchy–Schwarz over p, together with ‖R′_pψ‖² ≤ Σ_{e∈p}‖Q_{≥n−1,e}ψ‖² and ‖R_pψ‖² ≤ Σ_{e∈p}‖Q_{≥n,e}ψ‖², gives ≤ γ‖W‖ √(Σ_e N_p t_{n−1}²) √(Σ_e N_p t_n²).
  - ‖Πψ‖² ≥ 1 − η².
- Subtract E_k − E₀ ≤ δ. ∎

Numerical check: B′ = 1.47e−4 ≥ 4.25e−5 in the counterexample, and it holds for all M (table in the `bn` output).

The proposed form with 4γ is also correct **with** the factor N_e, because 4γ ≥ γ‖W‖ = 2γ for SU(2).

**Schedules (Rust `ks_schedule`, B′ with N_e).**
- d = 3, N_p = 4, δ = 1 lattice unit, target η² ≤ 1e−6 and R ≤ 1e−6.
- On the one-loop trajectory (EXTERN) in a fixed physical box LaΛ = 4, as aΛ runs from 2⁻² to 2⁻²⁰:
  - SU(2): N* = 6 → 40.
  - SU(3): 8 → 59.
  - G₂: 13 → 99.
  - For U(1) at fixed g² the schedule is in the table.
- N* grows linearly in log(1/aΛ), i.e. ∝ 1/g², and only logarithmically in N_e.
- Correction to T138 §5 (refuter): γ = 2/g² for SU(N)/G₂ with Re tr; U(1) γ = 1/g² with cos.

## 3. Two-copy antisymmetric filter

**Identity (BEWIESEN, elementary).**
- K_n = H_n⊗I + I⊗H_n restricted to ∧²H_n has eigenvalues E_i + E_j (i < j), so λ_min = E₀ + E₁.
- Checked by dense diagonalisation on ∧² (dim 496, SU(2) cube j ≤ ½): deviation −3.6e−14 at g² = 8 and 5.3e−15 at g² = 2.

**Gap inequality (BEWIESEN, finite lattice).** For ℓ ≤ E₀^{(n)} + E₁^{(n)}, u ≥ E₀^{(n)} and δ as in Satz 20b:

  Δ := E₁ − E₀ ≥ min{δ, ℓ − 2u − B′_n}.

*Proof.* Either Δ > δ, or Satz 20b applies to E₁. In the second case Δ ≥ E₁^{(n)} − B′ − E₀^{(n)} (using E₀ ≤ E₀^{(n)}) ≥ ℓ − 2u − B′. ∎
- The proposed version with B_n inherits the error from §2. With B′_n it is correct.

**Reduction (BEWIESEN).** The two-copy certificate is equivalent to a single-copy deflation certificate, and neither needs the exact vacuum.
- For any unit v and σ > 0, rank-one interlacing gives E₁^{(n)} ≥ λ_min(H_n + σvvᵀ) =: ℓ′, and u = ⟨v, H_n v⟩ ≥ E₀^{(n)}.
- Then ℓ := ℓ′ + λ_min(H_n) ≤ E₀ + E₁ satisfies the two-copy hypothesis. Conversely any ℓ for ∧² gives E₁ ≥ ℓ − E₀.
- Implemented with a Cholesky bisection (positive definite ⇔ success, plus a rounding margin of 4(D+1)ε‖H‖).
- Cube j ≤ ½, with v = ground vector **deliberately perturbed** (relative 1e−3):
  - g² = 8: GAP^{(n)} ≥ 12.015399, true 12.015602.
  - g² = 2: GAP^{(n)} ≥ 3.605505, true 3.605567.
- **Consequence:** ∧² gives no computational advantage. The dimension is D(D−1)/2 instead of D, with the same information content.
- The factorisation S = Π_e S_e of the exchange operator holds in the product basis of the two copies. ∧² is however the −1 eigenspace of the **global** S, not a product of local spaces, so local interface contraction does not split it.

## 4. Certified 3D computations

**Engine** `ks_graph.rs`: an arbitrary graph, vertices resolved as trivalent caterpillars (virtual edges), with W_p through the 6j vertex factors.

*Validation:*
- W_p Hermitian: 3e−16.
- Vacuum moments ⟨W⁴⟩ = 2 and ⟨W₀²W₁²⟩ = 1.
- Closed-surface Haar integral ⟨Π_f W_f⟩ = Σ_ρ dim ρ^{χ(S²)} (1/dim ρ)^F = 4/64 = **0.0625 exact**. This tests all recoupling signs of the six faces together.
- Basis enumeration on the 3-torus 2³ (6-valent, 24 virtual edges) = **13 251 039**. This agrees exactly with the independent interface contraction (`ks_dim3d`: Σ_z F₀(z)F₁(z) with vertex multiplicities), so the vertex resolution is confirmed.

**Exact dimensions of the gauge-invariant truncated space on the 3-torus L = 2 (`ks_dim3d`):**

| Group | N = 1 | N = 2 |
|---|---|---|
| SU(2) | 1.325e7 | 3.529e13 |
| U(1) | 5.757e6 | — |

**Satz 21 (BEWIESEN; limit of the brute-force filter on the torus).**
- Satz 17 certifies E₁ only if κc(n) > δ ≥ E₁ − E₀ for the excluded levels.
- In strong coupling, E₁ − E₀ → 4κc(1) = 3κ (one excited plaquette). So n ≥ 3 is needed, i.e. a cutoff j ≤ 1.
- On the 3-torus 2³ that is dim ≥ 3.5·10¹³.
- **A certified gap on the 3-torus is impossible by exact diagonalisation at any coupling. This is a limit of the method, not of the theory.**
- At weak coupling the requirement is N* ≥ 9 (g² = 4) to 22 (g² = 1) by §2.

**Certified cube spectra** (3D cell with open boundary; Lanczos θ ± residual; a-priori enclosure from §2 using only κ, γ, c(n) and spec(ΠHΠ)):

| g² | N | SU(2) GAP certified | U(1) GAP certified | ratio | E₀ SU(2) / U(1) |
|---|---|---|---|---|---|
| 20 | 3 | [29.99954, 30.00009] | [39.99984, 39.99996] | 0.7500 | −0.0020000 / −0.0001875 |
| 8 | 4 | [12.00042, 12.00124] | [15.99843, 15.99848] | 0.7501 | −0.0312429 / −0.0029296 |
| 4 | 3 | no certificate (η² = 1.37) | [7.98725, 7.98798] | 0.751 (uncertified) | −0.2491 / −0.02343 |

**Status of the cube certificate:**
- It is Lanczos-based: random start, residual bound. Completeness, i.e. no lower eigenvalue missed, is not inertia-certified.
- Rigorous inertia (Cholesky) was done only for D ≤ 1013.

**Physical reading (BEWIESEN to 2nd order, strong-coupling perturbation theory; numerically confirmed).**
- *Gap ratio:* SU(2)/U(1) → 0.75 = c_{SU(2)}(½)/c_{U(1)}(1). This is purely kinematic (Casimir).
- *Vacuum shift:* E₀ ≈ −N_p γ²‖W_p|0⟩‖²/ΔE_p.
  - SU(2): −6·(1/16)·1/12 = −0.03125. Measured −0.031243.
  - U(1): −6·(1/64)·(1/2)/16 = −0.00293. Measured −0.0029296.
- The genuinely nonabelian recoupling (shared edge ½⊗½ = 0 ⊕ 1, 6j signs) only enters at 4th order. In strong coupling both theories are gapped and confined; the difference is only quantitative.

## 5. Volume, cutoff, continuum

- **Finite lattice (BEWIESEN):** Δ ≥ min{δ, ℓ − 2u − B′} is a certificate for the lattice operator at fixed L and a, in lattice units. The physical mass is Δ/a. A Clay statement needs Δ/a ≥ m₀ > 0 uniformly as L → ∞ and a → 0.
- **Satz 22 (BEWIESEN; volume limit of separately computed extensive bounds).**
  - ℓ and u are extensive (≈ N_e·e₀), while Δ is intensive.
  - Any method that bounds ℓ and u separately needs relative precision Δ/(N_e|e₀|), which goes to 0 with volume.
  - In particular, **local positive decompositions** (Anderson bounds E₀ ≥ Σ_x λ_min(h_x)) carry an error N_p·f, where f is the frustration per local term.
- **KS is not frustration-free** (measured, `ks_graph cube 3 frust`):
  - g² = 20: f = 3.3e−4 per plaquette, f/Δ = 1.1e−5. So a local certificate fails from N_p ≳ 10⁵.
  - Cube, nmax = 3; Lanczos; the g² = 2 value is not cutoff-converged:

    | g² | f per plaquette | f/Δ | N_p from which a local certificate fails (≈ Δ/f) |
    |---|---|---|---|
    | 20 | 3.3e−4 | 1.1e−5 | ~9·10⁴ |
    | 8 | 5.2e−3 | 4.3e−4 | ~2.3·10³ |
    | 4 | 4.0e−2 | 6.7e−3 | ~150 |
    | 2 | 0.23 | 8.1e−2 | ~12 |

  - f/Δ grows rapidly towards the continuum: locally decomposed energy certificates break down at ever smaller volumes.
- **Consequence:** A volume-uniform gap needs a *finite-size criterion* (local gap on patches ⇒ global gap).
  - Such criteria exist for frustration-free Hamiltonians (Knabe 1988; Gosset–Mozgunov 2016; EXTERN, not read).
  - **For non-frustration-free Hamiltonians such as KS it is OFFEN.** This is the precise mathematical gap the programme would have to close: a "non-frustration-free spectral certificate hierarchy".
- **Next probe:** Test numerically on the cube whether H − E₀ = Σ_p h′_p with h′_p ≥ 0 and finite range can be found (SDP / positive decomposition). The minimal locality of such h′_p decides whether a Knabe-type argument is even possible.

## 6. Open items and results still running

- Cube N = 5 at g² ∈ {4, 3} for SU(2) (running): `scratchpad/cube5.txt`.
- G₂ on the lattice needs G₂ recoupling symbols (multiplicities > 1). Not available, so this is OFFEN. G₂ exists only at the single-plaquette level (T138).

## 7. Reproduce

- `cd compute/ym_barrier`
- `~/.cargo/bin/cargo build --release --bin ks_graph --bin ks_dim3d --bin ks_schedule`
- `target/release/ks_graph cube 4` runs the validation.
- `target/release/ks_graph torus2 1 count`
- `target/release/ks_dim3d su2 1`, `target/release/ks_dim3d su2 2`, `target/release/ks_dim3d u1 1`
- `target/release/ks_schedule`
- `target/release/ks_graph cube 3 bn 8 1`
- `target/release/ks_graph cube 1 twocopy 8`, `target/release/ks_graph cube 1 twocopy 2`
- `target/release/ks_graph cube 4 spec 150 8 4 2.5`
- `target/release/ks_graph cube 3 frust 20 8 4 2`
- No git commit. Date: 2026-12-05.

## 8. REFUTE corrections (independent refuter, 2026-12-05; these override the text above)

| Item | Verdict | Correction |
|---|---|---|
| Satz 20a, Satz 20b, §3 identity and gap inequality, §4 perturbation formulas, Cat::path and torus plaquettes | confirmed | `certify()` uses the sharper, valid form [(μ₁−E₀lo)(1−η²)−R]/(1+η²). |
| B_n counterexample | confirmed (kill), robust via M copies | Alternative reading: if t_k means the **global** weight ‖(I−Π_k)P‖, the proposed formula holds here numerically (B ≈ 2.9e−4). It is still unproven, because it needs Σ_e‖Q_eψ‖² ≲ η², which is false in general. |
| "4γ form correct with N_e" | restricted | Holds only for ‖W‖ ≤ 4, i.e. SU(2), SU(3), U(1). **Not for G₂ (‖W‖ = 7).** |
| "rigorous Cholesky" (§3) | → numerically validated | The margin 4(D+1)ε‖H‖ is not a proven floating-point PD criterion (Rump: γ_{n+1}·tr). H is assembled in f64. Interval certification is OFFEN. |
| "local contraction does not split ∧²" | unproven | Downgraded to an interpretation. |
| Satz 21 | BEWIESEN → **BEDINGT** (on Satz 17 with Lemma B in its present form) | Gauss law forces more electric energy than c(n): on the cube an edge at 2j = 2 forces ≥ 6.5κ > 3κ. T138 measured E′(n) − E′(0) ≈ 2c(n). A gauge-sharpened Lemma B could certify E₁ at j ≤ ½ in strong coupling, where the torus has dim 1.3e7 and is Lanczos-feasible. ~~"impossible at any coupling"~~ is struck. |
| Cube "certified" (§4 table) | → **BEDINGT** | Conditional on Lanczos completeness and floating point. Inertia check at D = 14879 is missing. |
| Satz 22 | tautological | It states only that absolute error compares against an extensive scale. |
| "KS not frustration-free" | → "**this** decomposition (κ/2 per face) is frustrated" | Frustration-freeness depends on the decomposition. |
| "OFFEN for non-FF" | overstated | At **strong coupling** a volume-uniform gap is known from the literature via cluster expansion (Osterwalder–Seiler 1978) and perturbations of classical Hamiltonians (Yarotsky 2006). EXTERN, not read, from the refuter's memory; check against the primary sources. Genuinely OFFEN: weak coupling and the continuum. |
| Torus W_p | not validated | The count test does not exercise W_p. A torus Haar/commutation test is missing. |
| G₂ N* in `ks_schedule` | convention-dependent | The C/6 normalisation is not checked against KS. |

**Revised verdict:**
- Satz 20a/20b and §3 are correct (0.85). The B_n kill holds (0.9).
- Satz 21 is BEDINGT.
- Strong coupling: a uniform gap is EXTERN-known.
- The open core is unchanged: a volume- and a-uniform gap at weak coupling.
- **Next probes:**
  1. Gauge-sharpened Lemma B: the minimal gauge-consistent electric energy when one edge is at depth n, as a rigorous lower bound for E′(n) − E′(0) including the magnetic term.
  2. With that, E₁ certificate on the 3-torus at N = 1 (Lanczos, dim 1.3e7).
  3. Torus Haar/commutation validation.

**Torus W_p validation** (`ks_graph torus2 1`, run after the refuter):
- Hermiticity: 6.7e−16.
- ⟨W₀²⟩ = 1.
- ⟨W₀W₁W₁W₀⟩ = ⟨W₀W₁W₀W₁⟩ = 0.25 for two plaquettes sharing a link. With j ≤ ½ only the ½⊗½ → 0 channel survives, whose weight is (2·0+1)/4 = 1/4 (the untruncated value is 1 = 1/4 + 3/4). This agrees exactly.
- ⟨W₀⁴⟩ = 1 (untruncated value 2) is the expected truncation effect.
- This confirms the 6-valent caterpillar recoupling on the torus.
