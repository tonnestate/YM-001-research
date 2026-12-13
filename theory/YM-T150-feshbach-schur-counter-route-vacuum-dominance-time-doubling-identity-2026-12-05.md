# YM-T150 — Feshbach–Schur counter-route to T148: vacuum dominance and the time-doubling identity

Date: 2026-12-05. Probe proposed by the T148 refuter: an isospectral Feshbach–Schur map keeps λ₀ exactly even when F < 1. Does its certificate escape the N·n·(1−F) leakage scaling of T148 Satz 55(a)?

## 1. Feshbach fixed point: BEWIESEN (standard), confirmed numerically
- For a projection P with ⟨Ω,ranP⟩ ≠ 0, F_P(λ) = PTP − PTQ(QTQ−λ)⁻¹QTP has λ₀ as a fixed point.
- On the 2-level mode T = diag(1, e⁻¹), the fixed point equals λ₀ = 1 to 10⁻¹⁵ for F = 0.5, 0.9 and 0.999 (`feshbach_probe` §1). The value of F plays no role.

## 2. Its certificate is the vacuum-dominance bound: Satz 56, BEWIESEN
- Take B := λ₀^n·P_Ω. Then 0 ≤ B ≤ T^n, because P_Ω is a spectral projection of T^n.
- Hypotheses (corrected after REFUTE): T = T*, T^n ≥ 0 (T ≥ 0 holds for the Wilson transfer matrix by reflection positivity), λ₀ = spectral radius, T^n trace class. Simplicity of λ₀ is **not** needed.
- The bound needs one line, not Satz 53: Z(2n) ≥ λ₀^{2n}.
- Satz 53(a) then gives P(T^n) ≥ (λ₀^n/Tr T^n)² = (1+R_exc(n))⁻², where R_exc(n) = Σ_{i≥1}(λ_i/λ₀)^n.
- Only Tr B = λ₀^n is needed. Neither Ω nor the fidelity F enters, so there is **no leakage term**.
- In the T148 model (N modes, n = 32) the certificate equals the exact value to 4 digits:

| N | exact −ln P | 2 ln(1+R_exc) | T148 isometric certificate (1−F = 10⁻⁹) |
|---|---|---|---|
| 1e4 | 2.5313e−10 | 2.5313e−10 | — |
| 1e6 | 2.5313e−8 | 2.5313e−8 | 4.0e−2 |

- **Consequence for T148.** The refuter's counter-route is real. The dichotomy of T148 Satz 55 is **not exhaustive**, and "no bypass" holds only within isometric/contractive linear compressions; that restriction was already applied.
- This is the residual of T147 Satz 48 evaluated at the exact vacuum.

## 3. The time-doubling identity: Satz 57, BEWIESEN, exact
Assume T ≥ 0, |λ_i| ≤ λ₀ and T^n trace class (finite volume). Simplicity is not needed: with multiplicity d the extra term is 2^{−J}ln d → 0. Then
  2 ln(1+R_exc(n)) = Σ_{j≥0} 2^{−j}·(−ln P(T^{2^j n})).
- **Proof.**
  - Write ln Z(m) := ln Tr T^m. Telescoping gives ln(1+R_exc(n)) = ln Z(n) − n ln λ₀ = Σ_{j≥0} 2^{−j}[ln Z(2^j n) − ½ ln Z(2^{j+1}n)], because 2^{−J}ln Z(2^J n) → n ln λ₀.
  - Each bracket equals −½ ln P(T^{2^j n}), since P(T^m) = Z(2m)/Z(m)². ∎
- **Numerical check.** On 200 random spectra the worst relative error is 3.9e−16 (`feshbach_probe` §3).

**Consequence (BEWIESEN).**
- The Feshbach/vacuum certificate is **exactly** the original purity defect plus a geometric tail of the same defect at times 2n, 4n, …: 2 ln(1+R_exc(n)) = −ln P(n) + ½(−ln P(2n)) + ¼(−ln P(4n)) + ….
- Certifying it is therefore **at least as hard** as certifying −ln P(n) itself.
- **Corrected after REFUTE.** The absolute-precision obstruction applies only if Z(n) and λ₀ are computed **separately**. ln(1+R_exc) = ln Σe^{−n(E_i−E₀)} depends only on excitation energies relative to E₀: a gap bound plus an excitation-counting bound control it, with no knowledge of the extensive ln λ₀. By Satz 58 the same relative route then also bounds −ln P(n) directly. T148 §3's obstruction claim therefore holds only for naive separate evaluation.
- The route therefore avoids the leakage but **reduces exactly to the original time-direction purity problem**. It is neither a bypass nor a new obligation.
- **Satz 58 (BEWIESEN, from the REFUTE).** f(m) := −ln P(T^m) = 2 ln Z(m) − ln Z(2m) is non-increasing in m.
  - Proof: f′(m) = 2(⟨E⟩_{2m} − ⟨E⟩_m) ≤ 0, since d⟨E⟩_β/dβ = −Var(E) ≤ 0 for the Gibbs weights e^{−mE_i}, E_i = −ln λ_i.
  - Hence f(n) ≤ 2 ln(1+R_exc(n)) ≤ 2 f(n): the certificate equals the purity defect **up to a factor of 2**.
  - Check: 2000 random spectra, some with a degenerate top eigenvalue; 0 violations (`feshbach_probe` §4).

## 4. Status
| Item | Status |
|---|---|
| Feshbach fixed point = λ₀ for F < 1 | BEWIESEN (standard); numerics confirm |
| Satz 56: P(T^n) ≥ (1+R_exc)⁻², leakage-free | BEWIESEN |
| Satz 57: time-doubling identity | BEWIESEN (exact) + numerics |
| T148 "no bypass" in general | the Feshbach route does not bypass either: it is equivalent (Satz 57); the general question beyond linear/Feshbach maps stays OFFEN |
| Satz 58: monotonicity of −ln P(T^m), factor-2 equivalence | BEWIESEN (+ numerics) |

Reproduce: `cd compute/ym_barrier && cargo build --release --bin feshbach_probe && ./target/release/feshbach_probe` (2026-12-05).

REFUTE 2026-12-05 (fresh context): Satz 56/57 confirmed 0.95 (hypotheses corrected); monotonicity proved (Satz 58); absolute-precision claim downgraded; the §2 Rust assert was vacuous and has been replaced by the §4 sandwich test.

## 5. Consequence for the bootstrap: a purely spectral target
- By Satz 56 and 58, the purity obligation for each geometry is equivalent, within a factor of 2, to
  ln(1+R_exc) = ln Σ_{i≥1} e^{−ℓ(E_i−E₀)}
  on the spatial box with time extent ℓ. This is the excitation partition function of the torus Hamiltonian at temperature 1/ℓ.
- Sufficient condition: a gap Δ and a counting bound N(E) for excitations with E_i − E₀ ≤ E. Then
  R_exc ≤ ∫ e^{−ℓE} dN(E).
  Example target: −log Q ≤ 2.2247e−3 needs Σ_i weights × R_exc,i ≲ 1.1e−3.
- **[Withdrawn in T151: the argument for "high states harmless" is invalid; statement OFFEN]** The UV question in this form (Vermutung, OFFEN): the a-uniformity of R_exc. In the continuum, Tr e^{−ℓ(H−E₀)} on a torus of size ~ℓ is finite. On the lattice, the doubler and high-energy states have E − E₀ ≳ 1/a, so they contribute e^{−ℓ/a}·(ℓ/a)^{O(1)}, which is harmless.
- The real burden is the counting function N(E) for E ≲ few/ℓ, uniformly in a. That is a spectral statement about the IR plus the "UV-light" band. This is the reformulated target for level 0, and the cube Kogut–Susskind spectra (T138/T139) provide its first data points (Δ only, not yet N(E)).
