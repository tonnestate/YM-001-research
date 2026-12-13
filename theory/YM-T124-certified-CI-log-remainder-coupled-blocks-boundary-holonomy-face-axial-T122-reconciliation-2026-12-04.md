# YM-T124 — Certified C_I, rigorous log remainder, coupled blocks, boundary holonomies, T122 reconciliation (2026-12-04)

Solver: `solver/ym_ci_cert/main.rs` (Rust; interval arithmetic with outward rounding; exact i128 rationals). Runtime 10 s.
Hypothesis H (user-supplied, not certified here): S_t(A) ≥ |A|²/256 on the principal domain D_t = {t|A_e| < 2π ∀e}, A ∈ ℝ^51.

## 1. Derivation of C_I (checked step by step)
Define f(t) = Z_G⁻¹ ∫_{D_t} h(t,A) dA, with h = e^{−S_t} J_t and S_t(A) = S(tA)/t². The normalisation constants (c t³)^n are taken out of Z and Z_G alike.

- **Principal domain.** exp: {|x|<2π} → SU(2)∖{−1} is a diffeomorphism. The Haar density is sinc²(|x|/2), and ∫ = 16π² = vol SU(2) in these coordinates. For A ∈ D_g we have A ∈ D_t for all t ≤ g, since D_t shrinks as t grows.
- **Wilson majorant (unitarity).** Let φ_p(t) = 1 − Re U_p(tA). Then |φ_p^{(k)}(t)| ≤ ρ_p^k uniformly in t, with ρ_p = ½Σ_{e∈p}|A_e|. Each derivative pulls out one generator of norm |A_e|/2; the rest is unitary.
  - Hence φ_p/t² = ∫₀¹(1−u)φ_p''(tu)du and |∂_t^j(4φ_p/t²)| ≤ 4ρ_p^{j+2}/((j+1)(j+2)). There is **no factor e^{tr}**; the factor in T123 was superfluous.
  - Σ_p ρ_p^{j+2} ≤ (c_geo r²)^{(j+2)/2}, with c_geo = max_e Σ_{p∋e} n_p/4 = 5/2 (exact).
  - The user majorant D_j = 48(2r)^{j+2}/((j+1)(j+2)) is a valid special case.
- **Haar majorant.** j(u) = sinc²(u/2) = ∫₀¹2(1−v)cos(uv)dv. Hence |j| ≤ 1 and |∂_t^m j(t|A_e|)| ≤ |A_e|^m. The product gives (Σ_e|A_e|)^m ≤ (√17 r)^m ≤ (6r)^m.
- **Faà di Bruno/Leibniz.** |∂_t^k h| ≤ e^{−S_t}·B_k(c_J r + D₁, D₂, …, D_k) = e^{−S_t} P_k(r).
- **Remainder.**
  - Pointwise Taylor to 4th order is valid on D_g.
  - On D_g^c we have h(g,·) = 0, while the Taylor polynomial T ≠ 0. Since D_g^c is symmetric under A → −A, the odd orders drop out.
  - On D_g^c: 1_{D^c} ≤ (gr/2π)⁴ and e^{−S₂} ≤ e^{−λ_min r²/2} ≤ e^{−r²/256}, with λ_min ≥ 0.258943 certified by interval Cholesky.
  - ∫_{ℝ^51} T dA / Z_G = 1 + c₂g², and odd moments vanish.
  - Result: |Z/Z_G − 1 − c₂g²| ≤ C_I g⁴ for 0 < g ≤ 1. This is exactly the user formula; the (2π)⁻⁴ factor is dropped only in the literal version.

## 2. Certified values (BEDINGT on H, otherwise BEWIESEN)

| quantity | enclosure |
|---|---|
| prefactor 82944^{3/2}(2π)^{−51/2}·(256π)^{51/2} | 1.294290e61 |
| C_I (user formula, literal) | **1.213645e90** (Taylor 1.2136e90, tail 4.55e83) |
| C_I tightened (unitarity + Cauchy–Schwarz, √17 r, (2π)⁻⁴) | **3.491957e84** |

Radial moments are exact: Γ((51+k)/2)/Γ(51/2), with √π enclosed for odd k.

**Log conversion.**
- With y = Z/Z_G − 1 and |y| ≤ ½, we have |log(1+y) − y| ≤ y². Hence C_log = C + (c₂ + Cg₀²)² on g ≤ g₀, where Cg₀⁴ = 0.45.

| | g₀ | C_log (g ≤ g₀) | C_glob (0 < g ≤ 1) |
|---|---|---|---|
| user | 2.4676e−23 | 1.759786e90 | 3.816219e92 |
| tight | 5.9915e−22 | **5.063338e84** | **1.098020e87** |

**Global form for 0 < g ≤ 1.**
- Upper bound: log(Z/Z_G) ≤ log prefactor = 140.716, using J ≤ 1 and H.
- Lower bound: log(Z/Z_G) ≥ −138.612. It combines
  - P_G(r ≤ π) ≥ P(χ²₅₁ ≤ π²/4), since Δ ⪰ ¼;
  - |S_g − S₂| ≤ g·D₁(π);
  - log J ≥ −g²r²/(12(1−π²/24)).

  The domain is satisfied because gr ≤ π.
- Hence C_glob = max(C_log, M/g₀⁴), with M = 141.50.

**Assessment.** The constant is explicit, but the prefactor (2κ)^{−3n/2}·det^{3/2} grows exponentially in the block volume. This route does not yield an extensive (volume-proportional) remainder.

## 3. T122 reconciliation (BEWIESEN, exact)
- Δ rebuilt from the geometry equals the file Δ (after edge relabelling).
- σ_p² = (DΔ⁻¹Dᵀ)_pp = 17/24 for **all** 24 plaquettes. The plaquette field covariance is a projector, so these values are tree-invariant. Σσ_p⁴ = 289/24.
- What did not fit in T122:
  - The labels "3-colour abelian part" and "nonabelian invariant = c₂ − abelian part" did not match.
  - Nor did "abelian part = 5/4·c₂(U(1))". T122's c₂(U(1)) = 289/192 uses charge 1 at coupling g, i.e. ⟨F⁴⟩/24.
  - The correct embedding (the Cartan direction of SU(2)) is charge ½, i.e. U(1) at coupling g/2. Its value is 289/768 per colour.
- Consistent decomposition, with each term gauge-invariant and exact:

      c₂ = 2407/3072 = 289/256   [U(1)³ at matched coupling]
                     + 289/384   [colour cross term (|F|⁴ − Σ_c F_c⁴)/96, vanishes in U(1)³]
                     − 3373/3072 [commutator + S₃ + Haar; individually tree-dependent]

- Check: 3468 + 2312 − 3373 = 2407 ✓.
- **Corrected nonabelian content relative to U(1)³: c₂ − 289/256 = −1061/3072.** The old value −3373/3072 counted the colour cross term as abelian.
- Consequence for T123: its U(1) numbers (mixed +2753/151200, boundary U(1) coefficients) are also in the charge-1 convention. The matched U(1)³ values are ¾ of these. All sign statements remain valid.

## 4. Coupled blocks (BEDINGT on H_B for each block)
In each case: axial gauge; det via Bareiss; λ_min certified by interval Cholesky; tightened C. The coercivity probe is floating-point only, not a certificate.

| block | free | plaq | det Δ | λ_min ≥ | c_geo | C | probe min s/\|Y\|² |
|---|---|---|---|---|---|---|---|
| A | 17 | 24 | 82944 | 0.25894 | 5/2 | 3.49e84 | 0.0889 |
| AB | 29 | 42 | 1021025250 | 0.14840 | 3 | 2.40e130 | 0.0729 |
| A∩B | 5 | 6 | 6 | 0.48586 | 3/2 | 2.27e36 | 0.1354 |

- Mixed remainder: |mixed log Z − (mixed c₂)g²| ≤ (C_AB + 2C_A + C_{A∩B})g⁴ ≈ 2.4e130·g⁴.
- Assessment: this is formally correct but useless next to |mixed c₂| ≈ 0.057 unless g ≲ 1e−33. The cancellation of the volume factors in the mixed term is not captured by global Taylor bounds.

## 5. Boundary holonomies (BEDINGT on H, the same hypothesis as the single block)
**Face-axial reduction (BEWIESEN).**
- The axial tree is the x₀-edges plus the axial tree of the face x₀=0.
- Gauge transformations on face 0 extended along x₀ keep the x₀-edges at 1 and preserve every |A_e|.
- Hence Z(boundary) depends only on the 5 free face links b′. These are the gauge-invariant boundary data, and pure gauge corresponds to b′ = 0. This proves the T123 pure-gauge invariance exactly, nonperturbatively.
- The Dirichlet block is therefore the hypercube with b′ fixed, and H applies to (A, b′) jointly.

**Independent check of T123.**
- det Δ_ff = 6125 ✓.
- The T123 flux (s e₃ on edge (0000,1)) becomes b′ = s(e_(0100,2) + e_(0100,3)).
- Schur complement: S_cl = 24 b′ᵀ M_bb⁻¹ b′ = **(41/35)s²**, the same as T123 in a different gauge ✓.

**Remainder with background.**
- Odd orders no longer vanish, so the statement is at order g³:

      |Z(b)/Z_G(b) − 1 − z₁g − z₂g²| ≤ C₃(s) g³,
      C₃(s) = e^{S_cl − κ|b′|²} det_ff^{3/2} (2κ)^{−18} ∫ e^{−κ|A|²}[P₃/6 + r³(1+P₁+P₂/2)/(2π)³] dA,

  with r² = |A|² + |b′|², valid for gs < 2π.
- Values: s = 0 (order g⁴): 1.68e66. s = 0.25 / 0.5 / 1 / 2: 2.34e62 / 2.91e62 / 6.97e62 / 2.30e64.
- The s-growth comes from e^{(41/35 − 2/256)s²}, i.e. the crude coercivity relative to the classical solution.

## Status

| item | status |
|---|---|
| derivation of C_I (domain, Wick, majorants, tail) | BEWIESEN, modulo H |
| H: S ≥ \|A\|²/256 | BEDINGT (user-supplied; probe 0.0889 ≫ 0.0039) |
| C_I = 1.2136e90, tight 3.49e84, C_log 5.06e84 (g ≤ 6e−22), C_glob 1.10e87 (g ≤ 1) | BEDINGT on H |
| T122 decomposition: U(1)³ + colour cross + nonabelian; −1061/3072 | BEWIESEN |
| face-axial reduction, nonperturbative pure-gauge invariance, S_cl = 41/35 s² | BEWIESEN |
| AB / A∩B constants, mixed remainder | BEDINGT on H_B (probe only) |
| volume-independent (extensive) remainder, interacting RG inequality with α < 1 | OFFEN |

## Proposal
- Replace the global Taylor bound with a polymer/cluster bound for log Z: per-plaquette activities e^{−S_p}−1 with their own local coercivity.
- Only an extensive bound C_loc·|V|·g⁴ makes the mixed term (and hence α) controllable.
- First concrete step: certify local coercivity per plaquette (1 − Re U_p ≥ θ_p²/π² with θ_p = |log U_p|), and estimate the BCH distortion θ_p vs |Σ±A_e| in intervals.
