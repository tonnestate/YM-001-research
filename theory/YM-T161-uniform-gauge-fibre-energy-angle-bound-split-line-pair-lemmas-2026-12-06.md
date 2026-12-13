# YM-T161 — Uniform lower bound on the energy angle in the transverse gauge fibre (closes the Gaussian part of K1′ for the gauge field)

Date: 2026-12-06. Builds on T159 §3 (fibre formula, setting) and T160. The proof was produced by a research subagent and checked here.
Status of each step: see §3.

Rust: `compute/ym_barrier/src/bin/gauge_fibre_bound.rs` (constants and per-step slacks).
- Usage: `gauge_fibre_bound 2 3 4 8 16 32`. ℓ ≤ 8 takes about 1.5 min.
- Cross-check: `energy_angle gauge|gfine|gpoint`.

## 1. Satz 96 (candidate)

**Claim.** For d = 3, every block side ℓ ≥ 2 and every coarse momentum K ≠ 0, the transverse lattice Maxwell fibre (T159 §3) satisfies

    1 − θ²_K ≥ c* := min_κ max(A(κ), B(κ)) ≈ 9.47·10⁻⁸,

with
- A(κ) = (√α₀·κ − √(1−α₀))₊²/(1+κ²);
- B(κ) = ρ₀²/(1+κ²)²;
- α₀ = (4/π²)³;
- ρ₀² = 1/(3√3·(1+C_B));
- C_B = 3C₁ + (3C₂² + C₂³)/γ₀ = 8966, where C₁ = 98.27, C₂ = 6.747, γ₀ = 1 − √325/19 = 0.0512.

For ℓ ∈ {2, 3} there are no far modes, so C_B = 0.

Combined with T159 Satz 87/88, the Gaussian K1′ statement (θ < 1 uniformly in a, L) holds for the **transverse gauge field**, including
the zero and harmonic modes (B = 0, T159 §3). The constant is about 10⁷ times below the numerical value (≈ 0.78).

## 2. Proof outline

**S0 (fibre form).** In coordinates c ∈ ℂ³:
- 1 − θ² = λ_min(A₁A₀⁻¹A₁, A₂), with A_p = Σ_n w_n σ_n^p M_n and M_n = Φ_nᴴP_nΦ_n.

**S1 (curl form).** With z_j = 1 − e^{−ik_j}:
- M_n = I − zzᴴ/|z|²;
- cᴴM_nc = |z ∧ c|²/|z|²;
- σ_n = 1/(2|z|).

**S2 (split lemma).** Split the fibre into V₀ = {n = 0} and V₁ = the rest. Set a = σ₀|w₀|, b = |Σ₁w₁| and κ′ = a/b. Two test vectors give
two bounds.
- (i) The test vector w(Π₀c/|Π₀c|) reproduces w₀ exactly and has |w₁′|² ≤ ((1−α)/α)|w₀′|². This gives |P_WΣw| ≥ √α·a − √(1−α)·b, i.e.
  A(κ′).
- (ii) w itself gives ⟨w, Σw⟩ ≥ ρ|w₁|b. The step left implicit in the first version: b² ≤ σ₁*·Σσ_n|w_n|² and Σσ_n|w_n|² ≥ λ|w₁|²,
  hence ρ² = λ_min(R₁,R₀)/σ₁*. Without it one gets only ρ ≥ λ/σ₁*. Since σ₀ is maximal (T159 Satz 88 step 2), |w₀|/|w₁| ≤ κ′. This gives B(κ′).

**S3.** Let R_p be A_p without the n = 0 term, N′ = {−1,0,1}³∖{0} the near modes, and call the remaining modes far. Then
ρ² ≥ λ_min(R₁, R₀)/σ₁* ≥ (σ_min(N′)/σ₁*)·m(N′)/m(V₁).

**S4 (σ ratio).** σ_min(N′)/σ₁* ≥ 1/(3√3) for every ℓ ≥ 2.
- For ℓ ≥ 3 this follows from σ_min(N′)/σ₁* ≥ sin(π/2ℓ)/(√3·sin(3π/2ℓ)).
- Refuter correction: for ℓ = 2 that intermediate inequality is false (its value would be 0.577, but the measured minimum is 0.448).
  Use the crude bounds |z|²_max ≤ 12 and |z|²_min ≥ 2 instead, giving ≥ 0.408 ≥ 1/(3√3).

**S5 (far mass ≤ C_B · near mass, for every c).**
- *One far axis (line lemma).*
  - Exactly z_n = αz₊ + βz₋, with |α| = |sin((m+1)π/ℓ)|/sin(2π/ℓ).
  - Hence f(n) ≤ ρ_bd(m)(f(n₊) + f(n₋)), where ρ_bd(m) = (|m|+1)²·3t⁴/(2t²+1) and t_m = min(1, sin(3π/(2(2|m|−1)))).
  - The weight ratio is ≤ t_m², by monotonicity of sin(Ax)/sin(Bx).
- *Two or more far axes (pair lemma).*
  - f(n) ≤ W(n)|c|².
  - The near pair that differs in one axis satisfies |⟨û₊, û₋⟩| ≤ √(r²+1)/(r+1) with r ∈ [1/9, 18], so F₊ + F₋ ≥ γ₀|c|².
- Summing the coefficients gives C_B.

## 3. Verification and status

**Rust slacks** (K-grid in all 8 sign octants, plus rays; slack ≥ 0 means the step holds):

| ℓ | exact min | α min | σ ratio (≥ 0.192) | ρ² min | C_B actual | pair slack | S2 slack |
|---|---|---|---|---|---|---|---|
| 2 | 0.946 | 0.125 | 0.447 | 0.607 | 0 | – | 0.618 |
| 3 | 0.906 | 0.088 | 0.316 | 0.514 | 0 | – | 0.618 |
| 4 | 0.882 | 0.078 | 0.281 | 0.453 | 0.385 | 0.143 | 0.614 |
| 8 | 0.827 | 0.069 | 0.252 | 0.358 | 0.872 | 0.248 | 0.566 |
| 16 | 0.798 | 0.067 | 0.245 | 0.371 | 0.966 | 0.277 | 0.519 |
| 32 | 0.772* | 0.067 | 0.243 | 0.641 | 0.703 | 0.284 | 0.442 |

- Line slack 0 on axis-parallel K is trivial (M_n and M_± share the kernel e_j), not tightness; generic K gives slack ≥ 1. The weight-ratio slack 0 at m = 2 on the zone boundary is genuine equality.
- The verifier's "exact" column and S2 slack use eigen-whitening of A₀, which is unreliable near the axis in both directions. The refuter found 0.99999919 vs the MGS/mpmath value 0.913481 at ℓ = 8. The proof does not use these columns.
- *Anomaly, resolved (\*).* 0.7724 at ℓ = 32 comes from K·ℓ/π = (−0.001, 5·10⁻⁵, 0) and is an f64 conditioning artefact of the
  eigen-based orthonormalisation in this verifier. The same point with double MGS (`energy_angle gpoint 32 -0.001 0.00005 0`) gives
  0.82679, stable for t = 10⁻¹…10⁻⁴. This is the same class of artefact as T159's 0.729.
- mpmath with 60 digits (subagent) confirms this kind of artefact at another near-axis point: 0.108 (f64) vs 0.99999927.

**The ν-reduction of T159/T160 is a dead end.** The inequality 1−θ² ≥ inf_c(E_νσ)²/E_νσ² is valid but useless. At ℓ = 2,
K = (0.01, 0.0018, 0)π/ℓ it gives 0.031, while the exact value is 0.9999. The second test vector in S2 is what fixes this.

**Status.**
- Satz 96: **BEWIESEN (prototype → confirmed after the corrections; refuter confidence 0.85)**. Residual risk: the T159 fibre setting is only cross-checked numerically (mpmath 1e-9), and no Lean or interval-arithmetic formalisation exists.
- Refuter, independent: constants recomputed (C_B = 8965.96, c* = 9.4675e-8); 272 K per ℓ ∈ {4,…,9,12,16}, odd ℓ included; actual C_B at ℓ = 16 is 1.010 (grid under-estimate).
- Lean: not formalised. These are finite trigonometric inequalities and could be targeted with interval arithmetic.

**Correction to T159 §2/§3 (grid values).** The tabulated infima are minima over a finite K-grid, so they over-estimate the true
infimum.
- With refinement, ℓ = 32 gives: scalar 0.7799 (g = 8, previously 0.7815); gauge 0.7824 (g = 8).
- At ℓ = 16, g = 12: gauge 0.7963, scalar 0.7923.
- The proved bounds (scalar (4/π²)³, gauge c*) are unaffected.

## Reproduce

Working tree on commit 544c9aa, rustc 1.100.1. sha256 prefixes: gauge_fibre_bound.rs 727e30788561a2ee, energy_angle.rs 6b320f9d70a1321b.

    cargo build --release --bin gauge_fibre_bound --bin energy_angle
    ./target/release/gauge_fibre_bound 2 3 4 8
    ./target/release/energy_angle gfine 32 8
    ./target/release/energy_angle gpoint 32 -0.001 0.00005 0
