# YM-T121 — Anatomy of the Doeblin bound: exact kinetic spectrum, gauge projection, potential extensivity, U(1) no-go, Chebyshev filter

Date: 2026-12-04.

Owner messages covered, in order:
- (a) 17×17 covariance + large-field constants;
- (b) QSVT / Chebyshev filter;
- (c) a non-circular starting point from the Wilson kernel and the bound Δ_{a,L} ≥ −(1/a)log(1−b/B), with target λ₁/λ₀ ≤ e^{−am}
  volume-independently.

T079–T120 are unchanged.

Lean: `formal/YM001/KineticFilter.lean`. Theorems: cheb_closed, cheb_growth, base_lower, doeblin_exponent. All 4 compile with
standard axioms only.

Rust: `solver/ym_kinetic_cert/main.rs`.
- It uses IEEE +, −, ×, ÷ only, rounded outward with next_up/next_down. This gives dyadic-rational enclosures; **no libm**.
- Bessel series carry a geometric tail bound; log uses an atanh series with a rigorous tail.

## 0. Inputs

- **(a) The 17×17 rational covariance matrix was not supplied.** It is not in the message, and a file search found nothing. It is
  therefore **not verified**.
- The large-field constants were evaluated with certified arithmetic:
  - ln C′ = 24 + 153 ln2 + 25.5(ln170 − 1) ∈ [235.51437, 235.51438].
  - C′e^{−cβ/4} ≤ 1 **only for β ≥ β\* = 6280.38**.
  - From β\* down to β = 2.3 there are ≈ 24 380 one-loop steps.
  - So the large-field term of T120 Prop 4.1 is non-vacuous only from β ≈ 6.3·10³ upward. At β₁ = 2.3 the large-field part of Σε is
    of order 10^{104}.
- The small-field cumulant expansion through 4th order with a rigorous C is **not done** in this turn (OFFEN). The reason is §5: it
  would not touch the volume obstruction identified here.

## 1. Setup

- Temporal gauge, d_s = 3 spatial dimensions, torus of side L (lattice units, even).
- Transfer operator T = V^{1/2}KV^{1/2} on L²(SU(2)^{E_s}):
  - V(U) = exp(−βΣ_p(1 − ½tr U_p));
  - K = ⊗_l k_l with k(g) = e^{(β/2)tr g}.
- The kernel is strictly positive, and k is positive definite: Fourier coefficient (2/β)I_{2j+1}(β) > 0.
- Physical space H_phys = gauge-invariant functions; T commutes with gauge transformations.
- The Doeblin/Birkhoff bound is λ₁/λ₀ ≤ tanh(½log(B/b)) ≤ 1 − b/B, where b, B are the inf/sup of the kernel.

## 2. Where the bound deteriorates (BEWIESEN)

**Thm 2.1 (temporal-gauge kernel).** log(B/b) = 2β(N_l + N_p) = 12βL³ exactly (Lean `doeblin_exponent`).
- The sup is attained at U = U′ = 1.
- The inf is attained at U′ = −U with U the Z₂ configuration having every plaquette = −1:
  - σ_x = 1, σ_y(s) = (−1)^{s_x}, σ_z(s) = (−1)^{s_x+s_y};
  - all three plaquette types are checked to equal −1; L even.
- It needs U′U⁻¹ = −1 on every link and tr U_p = −2 on every plaquette on both sides; both hold.

**Thm 2.2 (physical kernel after gauge projection).** 2βN_p ≤ log(B_phys/b_phys) ≤ 2β(N_l + N_p).
- K_phys(U,U′) = ∫T(U, g·U′)dg.
- K_phys(1,1) = Z₊ and K_phys(σ,−σ) = e^{−2βN_p}Z₋, with Z_± = ∫Π_l e^{±β·½tr(g_{x+l}g_x⁻¹)}dg.
- **Z₊ = Z₋ exactly**: on the bipartite torus, g_x → −g_x on odd sites, −1 is central and Haar measure is invariant.
- So gauge elimination removes **at most the kinetic part** 2βN_l. **The potential part 2βN_p = 6βL³ always remains.**

**Thm 2.3 (exact kinetic spectrum on H_phys).** For L ≥ 4 (girth 4), λ₁/λ₀(K|_{H_phys}) = r(β)⁴ with r = I₂(β)/I₁(β).
- The eigenfunctions are gauge-invariant spin networks, with eigenvalue Π_l (I_{2j_l+1}/I₁).
- Every nontrivial invariant network has support containing a cycle: a leaf vertex with a single nonzero spin admits no invariant.
- The minimal cycle length is 4. I_{n+1} < I_n (standard).
- For L = 1, 2, 3 the exponent is L.
- This is **volume-independent**. Certified values of λ₁/λ₀ = r⁴ and a·m_K:

| β | λ₁/λ₀ = r⁴ | a·m_K = −4 log r | U(1): (I₁/I₀)⁴ |
|---|---|---|---|
| 0.5 | 2.3428·10⁻⁴ | 8.3590 | 3.458·10⁻³ |
| 1 | 3.3285·10⁻³ | 5.7052 | 0.039706 |
| 2.3 | 0.052766 | 2.94189 | 0.302101 |
| 4 | 0.18751 | 1.67391 | 0.556026 |
| 8 | 0.45047 | 0.79747 | 0.765040 |
| 32 | 0.82659 | 0.19045 | 0.938469 |

- β·a·m_K → 6. Along a → 0 (β ≍ (11/3π²)ln(1/aΛ)), m_K ≍ 6/(βa) → ∞ in physical units.

**Identification (answer to (c)).**
1. **Redundant volume deterioration:**
   - the kinetic exponent 2βN_l in Doeblin, which comes from non-tensorization, since the Birkhoff coefficient multiplies over the
     tensor factors;
   - the gauge-variant states.

   Both are removed exactly by the spin-network diagonalisation of Thm 2.3, which leaves the whole physical spectrum of K intact. The
   true kinetic ratio is r⁴, versus 1 − e^{−2βN_l} from Doeblin.
2. **Refinement:** the electric part never deteriorates in physical units, since m_K → ∞.
3. **The only genuine physical source** is the magnetic potential V, local and bounded per plaquette. Its sup/inf cost 2βN_p is
   extensive (Thm 2.2) and survives every gauge projection.

## 3. No-go for the available structural inputs (BEDINGT on ZITAT: Guth 1980; Fröhlich–Spencer 1982, U(1)₄ Coulomb phase)

**Thm 3.1.** Compact U(1) in 4D satisfies verbatim:
- a strictly positive transfer kernel;
- an exact volume-independent kinetic spectrum (I₁/I₀)⁴ (same girth argument; values in the table);
- identical Doeblin exponents (Thm 2.1, 2.2);
- the same local, bounded potential;
- the same gauge elimination.

Yet for large β, λ₁/λ₀ → 1 as L → ∞ (massless photon).

Hence **no argument whose only inputs are these properties**, plus any spectral filter (§4), can give λ₁/λ₀ ≤ e^{−am} with m > 0
volume-independently. The missing input must fail for U(1): non-abelian CG/Casimir structure of the plaquette operator in the
spin-network basis, centre Z₂ versus U(1), or asymptotic freedom.

This is a rigorous classification of what is missing. It is a method-class obstruction, not a reformulation.

## 4. Quantum-inspired filtering (answer to (b))

**Prop 4.1** (BEWIESEN; Lean cheb_closed, cheb_growth, base_lower).
- Let p_d = T_d(ℓ(x))/T_d(ℓ(1)), where ℓ maps [0, 1−δ] → [−1, 1].
- Then |p_d| ≤ 2(1 + √(2u))^{−d} ≤ 2(1 + 2√δ)^{−d} on the discarded window, with u = 2δ/(1−δ).
- So ⟨f, p_d(T)f⟩ = μ_f([1−δ, 1]-weighted) ± 2(1 + 2√δ)^{−d}‖f‖², **without a gap assumption**.
- Optimal degree d ≍ log(1/ε)/√δ (Chebyshev extremality, ZITAT).
- Implementation from Euclidean moments costs ℓ¹ amplification T_d(3) ≥ (3 + 2√2)^d/2: the shifted Chebyshev coefficients alternate
  in sign, so their ℓ¹ norm equals |T_d(2·(−1) − 1)|.

**Limit.** The filter is spectral calculus (σ(p(T)) = p(σ(T))). It cannot create a gap or remove a physical eigenvalue. Its only role
is computational: localising the edge with Krylov dimension ≍ 1/√δ. Thm 3.1 applies to it unchanged.

## 5. Consequence for the RG / cumulant line (T119, T120)

- The large-field constants of (a) make the induction non-vacuous only for β ≥ 6280.
- Even a complete 4th-order small-field expansion with rigorous C acts on the potential term alone. By §3 it must use non-abelian
  structure explicitly to say anything about m. The formal and rigorous constants are therefore not the bottleneck.

## 6. Status

| part | status |
|---|---|
| 17×17 covariance verification | not possible: matrix not supplied |
| ln C′ = 235.5144, threshold β\* = 6280.38 | BEWIESEN (certified) |
| log(B/b) = 12βL³ exactly (temporal gauge) | BEWIESEN (Lean arithmetic + explicit configurations) |
| physical kernel: 2βN_p ≤ log(B_phys/b_phys) ≤ 2β(N_l + N_p) (Z₊ = Z₋) | BEWIESEN |
| exact kinetic spectrum on H_phys, λ₁/λ₀ = (I₂/I₁)⁴, volume-independent | BEWIESEN (+ certified values) |
| identification: kinetic and gauge parts redundant; potential the only source | BEWIESEN |
| U(1) no-go for the structural input class + filters | BEDINGT (ZITAT Guth / Fröhlich–Spencer) |
| Chebyshev filter complement 2(1 + 2√δ)^{−d}, amplification T_d(3) | BEWIESEN (Lean growth) |
| volume-independent λ₁/λ₀ ≤ e^{−am} for SU(2) | OFFEN |
| 4th-order cumulant expansion with rigorous C; conditional blocks; polymer norm | OFFEN (not started) |
