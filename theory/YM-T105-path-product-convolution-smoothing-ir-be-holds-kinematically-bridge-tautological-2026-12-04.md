# YM-T105 — Path-product blocking: conditional variance without fibre convexity; IR-BE holds, but kinematically; B2/B3 are the original problem

Date: 2026-12-04. Scope: owner order — prove
Ric + βE[Hess A | V] − β²Cov(DA | V) ≥ κI uniformly at a fixed physical scale; conditional Brascamp–Lieb without fibre
convexity; B2 and B3 for the same blocking.
- Nothing in T079–T104 is changed. The blocking is the one of T104 (straight paths of length ℓ).
- By T104 Lemma 1.3 the owner's operator **equals** Ric + Hess S★ (any lift; take first links of all paths).
- Lean: `formal/YM001/ConvolutionSmoothing.lean` (shift_off_grid, interior_off_grid, rho_half, rho_high, geom_exp,
  prod_ratio, sum_sq_bound, kappa_bound). All compile with standard axioms only.

**Result.**
1. **Estimate (BEWIESEN, non-perturbative, every β):**
   - Ric + Hess S★ ≥ (2 − δ₂ − δ₁² min(4N_b, χ_V))I.
   - Here δ_k ≤ K_k(β)·exp(−(ℓ−5)/(4β+1)), and χ_V is the conditional susceptibility (§3).
   - At fixed physical scale ℓ★ and fixed physical volume, along **any** trajectory with aβ(a) → 0 (in particular
     asymptotic freedom), κ → 2 as a → 0.
2. **Rigorous obstruction (BEWIESEN):** for the same blocking, the block variables become independent of the fine field.
   - Total variation ≤ e^{γ} − 1 with γ = O(N_b exp(−ℓ/(4β+1))).
   - (B3) is then the unconditional Euclidean decay itself, up to O(γ).
   - The block term of the bridge is O(γ²).
   - So κ > 0 is purely kinematic, coming from Ric(SU(2)) (for U(1) the same estimate gives κ = 0).
   - The bridge (T104 Thm 4.2) is tautological for this blocking.
   - Dichotomy: path-product blocks carry information only at ℓ ≲ (4β+1)log K₀(β), i.e. at sub-physical scales.

## 1. Conditional independence of interior path links (BEWIESEN; Lean `shift_off_grid`, `interior_off_grid`)

- Interior links of path b = (x, μ) are e_k = (xℓ + kμ, xℓ + (k+1)μ) with 1 ≤ k ≤ ℓ−2. Let ω′ be all other links.
- **No fine plaquette contains two interior links:**
  - the parallel partner of e_k has a transverse coordinate shifted by ±1, so it is off the path grid ℓZ³;
  - the transverse links at e_k's endpoints have μ-coordinate xℓ + k or xℓ + k + 1, which is not in ℓZ.
- Hence, given ω′, all interior links are **independent**, with von Mises–Fisher densities

      p_e(u) = e^{s_e Re(u M̂_e)}/Z(s_e),   M_e = Σ_{p∋e} staple_p(ω′),   s_e = β|M_e| ≤ 6β.

- Given ω′, the block link is V_b = a_b W_b c_b, where a_b, c_b are the first and last links (functions of ω′) and W_b has
  density q_b = p_{e_1} ∗ ⋯ ∗ p_{e_{ℓ−2}}.
- The block links are conditionally independent, and

      e^{−S★(V)}/Z = E_{ω′}[ Π_b r_b(V_b | ω′) ],   r_b(V | ω′) = q_b(a_b⁻¹ V c_b⁻¹).

This replaces fibre convexity: the fibre measure is a product of independent compact factors, whatever the sign of the
fibre Hessian.

## 2. Fourier smoothing on SU(2) (BEWIESEN; Lean `rho_half`, `rho_high`, `geom_exp`)

**Setup.**
- p̂(j) = ∫p π_j = ρ_j(s)·π_j(M̂⁻¹), with ρ_j(s) = E_s[χ_j/(2j+1)] for the centred law ∝ e^{s x₀} on S³.
- Convolution multiplies Fourier coefficients, so ‖q̂_b(j)‖ ≤ Π_i |ρ_j(s_i)|.

**(a) ρ_{1/2}(s) ≤ 2s/(2s+3).**
- Integrating by parts against e^{s x₀} on S³, with Δx₀ = −3x₀ and |∇x₀|² = 1 − x₀², gives E x₀ = (s/3)E(1 − x₀²).
- Since 1 − x₀² ≤ 2(1 − x₀), the bound follows. It is asymptotically sharp (1 − 3/(2s)).

**(b) |ρ_j(s)| ≤ ρ_{1/2}(s) for all j ≥ ½.**
- Write f_j = U_{2j}(x₀)/(2j+1), with Δf_j = −λ_j f_j and λ_j = 4j(j+1). Integration by parts gives
  λ_jρ_j = s E[f_j′(x₀)(1 − x₀²)].
- Bound on the derivative:
  - U_n′ = 2Σ_{k≡n−1 (2), k<n}(k+1)U_k has non-negative coefficients, and |U_k| ≤ k+1;
  - so |U_n′| ≤ U_n′(1) = n(n+1)(n+2)/3, which gives |f_j′| ≤ λ_j/3.
- Hence |ρ_j| ≤ (s/3)E(1 − x₀²) = ρ_{1/2}. No Bessel monotonicity is needed.

**(c) |ρ_j(s)| ≤ 6s/λ_j.**
- Integrate by parts twice: Δe^{sx₀} = e^{sx₀}(s²(1−x₀²) − 3sx₀).
- Use |f_j| ≤ 1 and s²E(1−x₀²) = 3sρ_{1/2}.

**(d) Smoothing bound.** For ℓ ≥ 5, s_i ≤ 6β and r = 4β/(4β+1) ≥ 2s/(2s+3):
- ‖∂^k π_j‖ ≤ (2j)^k, and 6s/λ_j ≤ 48β/N² with N = 2j+1.
- Hence for k = 0, 1, 2:

      ‖r_b − 1‖_{C^k} ≤ ε_k := K_k(β) r^{ℓ−5} ≤ K_k(β) e^{−(ℓ−5)/(4β+1)},
      K_k(β) = Σ_{N≥2} N^{2+k} min(1, 48β/N²)³ ≤ c_k(1+β)^{(3+k)/2}.

- The bound is uniform in ω′, because translation by a_b and c_b is an isometry.

## 3. The owner's operator (BEWIESEN; Lean `prod_ratio`, `sum_sq_bound`, `kappa_bound`)

**Formula.**
- Write Φ = Σ_b log r_b. Then F(V) = log E_{ω′}[e^Φ] = −S★ + const.
- Along geodesics e^{tY}V:

      Hess S★(Y, Y) = −E_V[∂²_YΦ] − Var_V(Σ_b h_b),   h_b = ∂_{Y_b} log r_b,

  where E_V and Var_V refer to the law of ω′ given V.
- The bounds of §2 give |h_b| ≤ δ₁|Y_b| and |∂²_{Y_b} log r_b| ≤ δ₂|Y_b|², with δ₁ = ε₁/(1−ε₀) and δ₂ = ε₂/(1−ε₀) + δ₁².

**Thm 3.1.** In every direction, including vertical (gauge) ones, uniformly in V:

    Ric + βE[Hess A|V] − β²Cov(DA|V) = Ric + Hess S★ ≥ (2 − δ₂ − δ₁²·min(4N_b, χ_V))·I,

where χ_V := sup_b Σ_{b′} sup_{|Y|=1}|Cov_V(h_b, h_{b′})|/δ₁² (Schur test). We always have χ_V ≤ 4N_b by Cauchy–Schwarz.

This is the conditional Brascamp–Lieb substitute: the conditional variance of the force is bounded by Fourier smoothing of
a product of independent compact factors, not by convexity.

**Cor 3.2 (fixed physical scale, uniform in a).**
- Set ℓ = ⌊ℓ★/a⌋ and N_b = (L_phys/ℓ★)⁴.
- If aβ(a) → 0 (true for every β = O(log 1/a), in particular asymptotic freedom), then δ₁, δ₂ → 0 faster than any power
  of a, and κ(a) → 2.
- At fixed a, κ ≥ 1 holds for all physical volumes with N_b ≤ 1/(4δ₁²), a bound that is doubly exponential in β along
  asymptotic freedom.
- Full volume uniformity holds iff χ_V stays bounded, i.e. under summable decay of **conditional** correlations. This is
  B3-type.

**Maxwell.**
- For U(1) the same smoothing holds: Fourier on S¹, ρ₁ ≤ 2s/(2s+1), |ρ_n| ≤ ρ₁. So |Hess S★| ≤ δ₂ + δ₁²χ_V → 0.
- But Ric(U(1)) = 0, so κ ≤ 0 (T104 Prop 2.4).
- Thus the positivity in Thm 3.1 is exactly the Ricci curvature of the group: **kinematic, not dynamical**.

## 4. B2, B3 for the same blocking: rigorous obstruction (BEWIESEN)

**Prop 4.1 (blocks decouple).**
- By §1–2 and `prod_ratio`, dμ(ω′ | V)/dμ(ω′) = Π_b r_b / E[Π_b r_b] lies in [e^{−γ}, e^{γ}], with
  γ = 8N_b·artanh(ε₀) ≈ 8N_bε₀.
- Hence the total variation between law(ω′, V) and law(ω′) ⊗ Haar is ≤ e^{γ} − 1.

**Prop 4.2 (B3 ≡ the problem).**
- Choose the block-lattice offset so that the time-0 slice has time coordinate ∉ ℓZ. Then every function of the time-0
  spatial links is ω′-measurable (§1). This class is dense in ℋ_L, as required in T104 Thm 4.3.
- For such F, G:
  - |Cov_μ(F, G | V) − Cov_μ(F, G)| ≤ 3(e^{2γ} − 1)‖F‖_∞‖G‖_∞;
  - |∇_bF̄| ≤ 2δ₁‖F‖_∞ (B2 in size), and |Cov_ν★(F̄, Ḡ)| = O(γ²)‖F‖‖G‖.
- In Lemma 4.1 of T104 the block term is therefore O(γ²), and the conditional term equals the unconditional covariance
  up to O(γ).
- Consequences:
  - **(B3) for this blocking is equivalent to the Euclidean decay that OBL-BRIDGE is meant to produce.**
  - The decay part of (B2) needs the same input.
  - The bridge with this blocking is tautological: no reduction.

**Prop 4.3 (information dichotomy).**
- The per-link information of path-product blocks is ≤ ε₀ ≤ K₀(β)e^{−(ℓ−5)/(4β+1)}.
- Blocks are informative (ε₀ ≳ 1) only if ℓ ≤ 5 + (4β+1)log K₀(β). In physical units this is a(4β+1)log K₀ → 0.
- **Path-product blocks at a physical scale are information-free, and informative ones are sub-physical.**
- An informative blocking at a physical scale must average many paths (Bałaban type). There S★ stays β★-Wilson-like, and
  T104 Prop 3.3 obstructs IR-BE at all perturbative scales.

## 5. Status

| item | status |
|---|---|
| interior path links conditionally independent (no fibre convexity) | BEWIESEN (Lean grid lemma) |
| ρ_{1/2} ≤ 2s/(2s+3), \|ρ_j\| ≤ min(ρ_{1/2}, 6s/λ_j); ‖r_b−1‖_{C²} ≤ K(β)e^{−(ℓ−5)/(4β+1)} | BEWIESEN (Lean arithmetic cores) |
| owner's operator ≥ 2 − δ₂ − δ₁²min(4N_b, χ_V); κ → 2 at fixed physical scale and volume, uniform in a | BEWIESEN |
| volume-uniform κ > 0 | ⟺ bounded conditional susceptibility χ_V: OFFEN (B3-type) |
| positivity is Ric(SU(2)); U(1) gives κ = 0 | BEWIESEN |
| B3 (this blocking) ≡ unconditional Euclidean decay up to O(γ); bridge tautological | BEWIESEN (obstruction) |
| path-product information dichotomy | BEWIESEN |
| OBL-BRIDGE / neutral gap | OFFEN; requires an informative averaging blocking, where IR-BE is obstructed (T104 Prop 3.3) |
