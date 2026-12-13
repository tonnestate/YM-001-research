# YM-T123 — Explicit g⁴ remainder, coupled two-block cumulant, boundary-holonomy dependence, Feshbach–Schur on orthonormal spin networks

Date: 2026-12-04. Builds on T122 (Δ, M, c₂ = 2407/3072). New solvers: `solver/ym_remainder_c`, `solver/ym_blocks`, `solver/ym_spinnet_cert`, `solver/ym_coercive_probe`.

## 1. Explicit constant C (BEDINGT only on the supplied coercivity bound)
**Input (supplied).** S_g(X) ≥ (2/(51π²)) Σ_e |X_e|²_HS, with U_e = exp(gX_e), X_e = iA_e·σ/2 and |X_e|²_HS = |A_e|²/2. Equivalently S_t(A) ≥ κ|A|², κ = 1/(51π²).
- Falsification probe (not a certificate): random descent over 4000 starts finds min S/Σ|X|²_HS = 0.1747 > 0.00397. No counterexample.

**Setup.** G_t(A) = 1_{D_t} e^{S₂−S_t} J_t, with J_t = Π_e ρ(t|A_e|/2), ρ = (sin x/x)², and D_t = {t|A_e| ≤ 2π}. Then Z/Z_G = E_G[G_g].
- For A ∈ D_g the map t ↦ G_t(A) is smooth on [0, g].
- Taylor to order 3: E_G[T₃] = 1 + c₂g², because the odd orders vanish.

**Proven ingredients** (r = |A|):
- (i) |∂_t^j(S_t − S₂)| ≤ c_j r^{j+2} e^{tr}, with c_j = 4·3^{(j+2)/2}/((j+1)(j+2)).
  - From |P_{p,k}| ≤ σ_p^k/k!, where σ_p = ½Σ_{e∈p}|A_e| ≤ r_p.
  - Σ_p r_p² = 3r², because every free edge lies in exactly 3 plaquettes.
- (ii) |ρ^{(k)}| ≤ 2^{k+1}/((k+1)(k+2)) (the Fourier transform of the triangle function), hence |∂_t^m J_t| ≤ (√17 r)^m.
- (iii) |∂⁴(EJ)/E| ≤ Σ_k C(4,k) B_k(ψ) (√17 r)^{4−k}, with B_k the complete Bell polynomials.
- (iv) Small field (gr ≤ ε): |S_t − S₂| ≤ 2√3·t r³ e^{tr} ≤ θS₂, because S₂ ≥ r²/8 (Δ ⪰ ¼).
  - The exact Gaussian moments E[r^{2m}] come from the cumulants κ_j = 3·2^{j−1}(j−1)! tr(C^j), with tr(M^j) exact.
- (v) Large field (gr > ε): coercivity gives the weight e^{−κr²}. Together with the domain bound e^{tσ_p} ≤ e^{4π} this produces K e^{−ηκε²/g²}.
- (vi) The tail of T₃ outside D_g is bounded by e^{−π²/(4g²)} times Gaussian moments, using Δ ⪰ ¼.
- (vii) log step: if ξ = c₂g² + C₁g⁴ ≤ ½, then |log(1+x) − x| ≤ ξ².

**Result (certified, interval arithmetic without libm).**

| range | C in \|log(Z/Z_G) − (2407/3072)g²\| ≤ Cg⁴ |
|---|---|
| 0 < g ≤ 1.5·10⁻⁶ | 3.4134·10¹¹ (θ=0.02, η=0.9) |
| 0 < g ≤ 3·10⁻⁶ | 9.1027·10¹¹ |
| 0 < g ≤ 10⁻⁵ | 2.0570·10¹⁴ |

Z-level form for all 0 < g ≤ 1:

    |Z/Z_G − 1 − c₂g²| ≤ 3.41·10¹¹ g⁴ + 10^{121.0} g⁴ e^{−3.01·10⁻¹⁰/g²} + T(g),   T(g) ≲ e^{−π²/(4g²)}.

This is exactly the requested form Cg⁴ + C′e^{−c/g²}. Without the small-field split (coercivity alone) the bound would be C ≈ 10^{94.3}, and the log step would only hold for g ≲ 10⁻²⁴.
- Source of the size of the constants: the crude bound σ_p ≤ r inside the Bell polynomial (degree 12, E[r¹²] ~ 10¹⁰) and the small κ.
- Improvement path:
  - plaquette-local moments E[(Σ_p σ_p³)⁴] computed exactly instead of 3^{3/2}r³;
  - a sharper coercivity constant (the empirical minimum is 44× larger than κ).

## 2. Coupled two blocks (BEWIESEN, exact)
AB = {0,1,2}×{0,1}³: V = 24, E = 52, P = 42, axial tree with 23 edges, 29 free edges.
- det Δ_AB = 1021025250, tr Δ_AB⁻¹ = 3434/105.
- c₂(AB) = 65989891/44452800 ≈ 1.484493. It is identical for the axial tree and two random Kruskal trees, while tr Δ⁻¹ varies (992/21, 69031/1890).
- Face cube A∩B (3D, 6 plaquettes, 5 free edges): det 6, c₂ = 5/192.

**Mixed cumulant**

    c₂(AB) − 2c₂(A) + c₂(A∩B) = −20100547/355622400 ≈ −0.056522      (SU(2))
                               = +2753/151200 ≈ +0.018208            (U(1))

The block coupling at order g² has opposite sign in SU(2) and U(1).

## 3. Boundary-holonomy dependence (BEWIESEN, exact)
**Setup.**
- Hypercube with the links on the face x₀ = 0 prescribed, B_e = exp(g s β_e).
- Gauge: x₀-edges = 1. 12 free edges; det Δ_ff = 6125.
- The free field has mean −Δ_ff⁻¹Δ_fb β. The polynomials in s are exact.

**Pure-gauge background** β_e = (λ(v) − λ(v+μ))e₃: the classical part, c₁ and c₂ are all exactly independent of s. This is an exact gauge-invariance check of the full nonabelian computation.

**Single-edge abelian flux** s e₃:
- −S_cl = −(41/35)s², c₁ = 0;
- c₂(s) = 21843/49000 + (110133/1715000)s² + (1515517/72030000)s⁴.

Decomposition of the s² coefficient a:
- abelian part = (5/12)·a_{U(1)} = 4867/205800;
- nonabelian part (cubic vertex with background, BCH, Haar with background) = 52181/1286250 ≈ 0.04057.

Effective block coupling: 1/g_eff² = 1/g² − (35/41)a, so δ(1/g²) = −110133/2009000 ≈ −0.0548. The nonabelian share is −0.0346; U(1) gives −0.0485. These numbers are for one background family on a single block, not a β-function.

**Noncommuting pair** s₁e₁ on (0000,1), s₂e₂ on (0000,2):
- cross term (8114103/120050000)s₁²s₂²;
- U(1) sees none of it: only the e₃ component is abelian.

**Commuting pair** (both e₃): cross terms s₁s₂, s₁³s₂, s₁s₂³ with coefficients tied to the abelian structure.

## 4. Feshbach–Schur on orthonormal spin networks (BEWIESEN for the stated system)
**Basis.** |m₁, m₂, k⟩, with m = 2j and k ∈ [0, min(m₁, m₂)] the conjugation spin of U₁:

    ψ = (2k+1)^{−1/2} Σ_q F^{j₁}_{kq}(U₁) conj F^{j₂}_{kq}(U₂),   F^j_{kq} = √(2j+1) tr(T^j_{kq}† D^j).

- Exactly orthonormal: G = I. This removes the cond ≈ 10¹² problem of T122.

**Operators.**
- t₁, t₂: Wigner–Eckart with the highest-weight tensor J₊^k gives the closed form γ(m→m+1, k)² = (m+1−k)(m+k+2)/((m+1)(m+2)).
- t₃ = ½t₁t₂ + (√3/2)ψ_{½½1}. The sign is spectrally irrelevant because of the U₂ → U₂⁻¹ symmetry.
- The ψ_{½½1} matrix comes from tensor operators (lowering by [J₋, ·]), the CG isometry j⊗½, and contraction over (q, σ, q′). All of it is in interval arithmetic.
- C₁ + C₂ is diagonal.
- BB* = PWQWP is computed exactly as a sum over the states outside P.

**Checks.**
- tensor-operator orthonormality: 1e−14;
- numerical γ against the closed form: 1.2e−15;
- t₃ symmetric to 7e−16;
- ‖t₃‖² ∈ [1 − 3e−14, 1 + 3e−14];
- ⟨W⟩ = 3/2;
- the n=6 enclosures reproduce T122 digit for digit.

**Results n=14** (j ≤ 7; certified):

| g² | E₀ (zero flux) ∈ | flux gap ≥ | glueball gap ≥ |
|---|---|---|---|
| 0.25 | [0.9142227, 0.9142246] | 0.0007546 | 0.44234 |
| 0.35 | [0.9767252, 0.9767253] | 0.0046360 | 0.42964 |
| 0.5 | [1.0189428, 1.0189428] | 0.0202248 | 0.44202 |

- The lowest excitation is the Z₂ flux state; λ₁ ≥ min over all sectors.
- ln(flux gap) has slope about 1.6–1.7 in 1/g² on [2, 4]. This is consistent with tunnelling (ZITAT Koller–van Baal).
- The zero-flux gap stays at about 0.43–0.44 in lattice units, against the U(1) value g²/2 (0.125 at g² = 0.25).
- Runtime at n=14 is 3.3 minutes. The remaining cost is f64 Jacobi plus interval congruence of order N³; the conditioning is fine.

## 5. Status
| item | status |
|---|---|
| explicit C (log level), g ≤ 1.5·10⁻⁶: 3.41·10¹¹ | BEDINGT (supplied coercivity), otherwise certified |
| Z-level form Cg⁴ + C′g⁴e^{−c/g²} for g ≤ 1 | BEDINGT (same) |
| c₂(AB), mixed cumulant, tree invariance | BEWIESEN |
| boundary dependence, pure-gauge invariance, nonabelian s² part | BEWIESEN |
| orthonormal spin-network Feshbach certificate to g² = 0.25 | BEWIESEN |
| interacting-block RG inequality with α < 1 | OFFEN |
| coercivity constant itself | supplied, probe consistent, not certified |
