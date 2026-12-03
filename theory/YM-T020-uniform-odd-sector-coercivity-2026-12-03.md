# YM-T020 — Uniform coercivity of all non-trivial ℤ₂ⁿ sectors; the even quotient sector

Date: 2026-12-03. Labels as before. This is an independent check of the owner's derivation (requested
under the name "YM-T019"; T019 already exists). Chain: open or periodic, g = 1.
D is the T018 2.3 constant: ≤ 30.85 open, ≤ 29.43 periodic.

## 1. Conditional Gaussian representation — BEWIESEN (standard Feynman–Kac; ZITAT Simon, *Functional Integration and Quantum Physics*)

- Fix n. H_n has compact resolvent and a simple ground state (T014 8.2).
- Take the path measure on [−T, T]: Wiener measure for every site, weight exp(−∫V), and boundary density g
  at ±T with g a centred Gaussian product. Its time-0 marginal is (e^{−TH}g)²/‖·‖². This converges to
  Ω² = μ as T → ∞, by the spectral gap at fixed n and ⟨g,Ω⟩ > 0.
- Fix the paths of all sites j ≠ i. The action in X_i(·) is ½∫|Ẋ_i|² + ½∫X_iᵀA(t)X_i, with
  A(t) = Σ_{j∼i}(|X_j|²I − X_jX_jᵀ) ⪰ 0. It is quadratic with no linear term, and g is centred.
- So conditionally X_i(0) ~ N(0, Σ_ω). μ_T is therefore a mixture of centred Gaussians in X_i, and so is
  μ in the limit.
- Weak convergence is enough: the inequality in 2 holds for each μ_T with an n-independent constant.
  Pass to the limit for bounded smooth f, then take closure in the form domain.

## 2. Odd Poincaré inequality on balls — BEWIESEN (better constant than the owner's)

- γ|_{B_R}, a centred Gaussian restricted to a ball, is log-concave on a convex set of diameter 2R.
- Weighted Payne–Weinberger (ZITAT Payne–Weinberger 1960; Bakry–Qian 2000; Andrews–Clutterbuck 2011):
  ∫_{B_R}(f − f̄)²dγ ≤ (2R/π)² ∫_{B_R}|∇f|²dγ.
- If f is odd in X_i, then f̄ = 0, because both γ and B_R are symmetric. Hence for every Σ_ω:
  ∫_{B_R}f²dγ ≤ (4/π²)R² ∫_{B_R}|∇_if|²dγ.
- Integrating over ω gives the same bound for μ.
- The owner's Brascamp–Lieb route with constant e^{1/2}R² is also valid (weaker). Only the constant
  changes.

## 3. Theorem — BEWIESEN

**Thm 3.1.** For every n, every σ ∈ 𝔽₂ⁿ∖{0} and every ψ ∈ Ran Π_σ:
⟨ψ,(H−E_0)ψ⟩ ≥ δ‖ψ‖², with δ = 1/((27/2)c D² + 2/D) and c = 4/π².
So δ ≥ 1.92·10⁻⁴ (open) and δ ≥ 2.11·10⁻⁴ (periodic), uniformly in n and σ.
With the owner's constant c = √e: δ ≥ 4.7·10⁻⁵.

Proof.
- Write ψ = Ωf. Pick i with σ_i = 1; then f is odd in X_i.
- Set N = ∫f²dμ and 𝓔 = ½∫|∇f|²dμ = ⟨ψ,(H−E_0)ψ⟩.
- T018 2.3 holds for every f, not only f(X_i), since H ≥ H_l + H_r + |X_i| as operators. It gives
  ∫|X_i|f² ≤ DN + 𝓔, hence ∫_{|X_i|>R}f² ≤ (DN + 𝓔)/R.
- By §2: ∫_{B_R}f² ≤ 2cR²𝓔.
- Together: (1 − D/R)N ≤ (2cR² + 1/R)𝓔. The optimum R = 3D/2 gives the claim.
- The owner's R = 2D gives 1/(16cD² + 1/D), which is correct but slightly weaker. ∎

**Cor 3.2.** Δ_n = min(Δ_n^{(0)}, ≥ δ), using T019 1.3. A uniform gap of the full chain is therefore
**equivalent** to a uniform gap of the even sector H_0.

## 4. Even quotient sector σ = 0 — exact transfer and what remains

**4.1 (BEWIESEN) Exact transfer.**
- Even f is a function f(X) = F(P_1, …, P_n), with P_i = X_iX_iᵀ.
- ∇_{X_i}f = 2(∂_{P_i}F)X_i, so |∇_{X_i}f|² = 4 tr(P_i(∂_{P_i}F)²).
- Dirichlet form: 𝓔(F) = 2Σ_i ∫ tr(P_i(∂_{P_i}F)²) dμ. The metric degenerates at P_i = 0. In partial
  waves this is the cone over ℝP² (T019 1.2).
- Potential: V = ½Σ(trP_i trP_{i+1} − tr P_iP_{i+1}).
- Δ_n^{(0)} = inf{𝓔(F)/Var_μF}.

**4.2 Why §3 does not carry over (exact obstruction).**
- For even f, §2 gives only ∫_{B_R}(f − m_{i,ω})² ≤ 2cR²𝓔. Here m_{i,ω} is the conditional ball mean.
- m_{i,ω} depends on the **paths** of the other sites, not on their time-0 configuration.
- The single-site gap therefore holds only modulo a path-space conditional expectation.

**4.3 OFFEN (precise target).** Approximate tensorisation for the projections E_i[·|ω_{≠i}] onto path
space: Var_μF ≤ K·Σ_i E Var_i(F | ω_{≠i}), with K uniform in n.
- Together with §2 and T018 2.3 this would give Δ^{(0)} ≥ δ/K.
- K < ∞ is a decay of correlations between the conditional means, i.e. OBL-ANG in path-space form.
  This is the only remaining open point for the chain gap.

## 5. Status

| item | status |
|---|---|
| conditional Gaussian mixture of μ in each X_i | BEWIESEN (Feynman–Kac, fixed n) |
| odd ball Poincaré inequality, constant (4/π²)R² | BEWIESEN (ZITAT Payne–Weinberger, log-concave) |
| all non-trivial sectors: gap ≥ 1.92·10⁻⁴ (open), 2.11·10⁻⁴ (periodic) | BEWIESEN |
| full gap ⇔ gap of the even sector | BEWIESEN |
| exact quotient Dirichlet form and potential | BEWIESEN |
| uniform approximate tensorisation (K < ∞) | OFFEN |
