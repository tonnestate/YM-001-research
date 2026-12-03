# YM-T037 — Block model: temporal small-ball amplification, products with arbitrary repetitions, uniform centre-of-mass variance

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN. No numerics used.
Source: owner derivation 2026-12-03 ("T035 temporal small-ball amplification", renumbered), checked by Claude, then
reviewed by an independent adversarial referee: not refuted, minor fixes applied below.
**Scope (T038):** block-model mathematics (contributes to OBL-GLOBAL), no 4D statement.

## 1. Temporal amplification (BEWIESEN)

**Thm 1.1.** For every m ∈ ℕ: sup_{n,i,t} P(Λ_i(t) ≤ η) ≤ C_mη^m, where Λ_i(t) = ∫_{t−L}^{t+L}λ_min(A_i(s))ds.

Proof:
- **Markov step.** Split [t−L, t+L] into m disjoint J_k of length l_m = 2L/m, and take an inner part I_k with
  |I_k| = l_m/2. Draw S_k uniform on I_k, independently. On {Λ ≤ η}, with u = 2η/|I_k|, we have
  P_S(λ(S_k) ≤ u) ≥ 1/2. So 1_{Λ≤η} ≤ 2^m P_S(∩_k{λ(S_k) ≤ u}).
- **Type choice.** For deterministic S_k, T032 3.1 gives {λ_min < u} ⊂ {|proj_{x⊥}y|² < 2u} ∪ {|proj_{y⊥}x|² < 2u}.
  Choose a type per k (2^m choices).
- **Conditional independence.** Condition on all components at all times except the freed component (x or y, possibly
  different for different k) on windows W_k ⊂ J_k with disjoint closures. The finite-n ground-state process is Markov,
  and V couples components only at equal times. So the freed pieces are independent conditionally Gaussian pieces.
- **Per-window bound.** The covariance lower bound comes from the triangle test function of half-width h = l_m/4:
  B_k ≤ C/(g²h) + 8κ + g⁻²∫_{W_k}Σ|X^b|². B_k is measurable with respect to the conditioning, and the density bound does
  not depend on the mean. So P(∩E_k | 𝒢) ≤ Π_kB_ku.
- **Hölder.** With the uniform moments of T032 §2: total ≤ 2^m·2^m·u^m·Π‖B_k‖_m ≤ C_mη^m.
∎

## 2. Arbitrary products and the full annealed Neumann series (BEWIESEN)

- **Moments.** E q_i(t)^d ≤ e^{−dh₀/2} + E e^{−dγΛ/2}. By the layer-cake formula, E e^{−aΛ} ≤ C_m m! a^{−m}. Hence
  E q^d ≤ C_m d^{−m}.
- **AM–GM.** Π_{k≤d}q_k = (Π_kq_k^d)^{1/d} ≤ (1/d)Σ_kq_k^d, so E Π_kq_{i_k}(t_k) ≤ C_m d^{−m}.
  - This holds for arbitrary sites and times, repetitions included, and needs no independence.
  - Walk times are handled by Fubini and stationarity.
  - The decay is faster than any power but not geometric, consistent with T034 B7 and T038 §4.
- **Propagator.** With B6, Jensen and the per-path Hölder S4: E|(M^dx)_i(0)| ≤ C d^{−m(1−1/p)/2} for every m, uniformly
  in n and for all d. The ring needs no extra step. On the open chain, B2 needs its end-block variant with mass μ/√2; only
  constants change.
- This removes the stall of T034 S6. That stall was a limitation of the method, not of the model.

## 3. Uniform centre-of-mass variance (BEWIESEN)

- **(a) No linear term.** Given all components b ≠ a, the a-field is jointly Gaussian with no linear term: kinetic,
  commutator and bond terms are all homogeneous quadratic in X^a.
- **(b) Dirichlet bridges.** Condition on F_T = (environment on ℝ, X^a outside (−T, T)). The conditional law is the
  Gaussian bridge (Markov property at finite n) with precision P_T = D − N.
  - The series converges pathwise: ⟨Nv,v⟩/⟨Dv,v⟩ ≤ μ²/(μ² + (π/2T)²) < 1, and also at kernel level.
  - B1, B2 and B6 hold in their Dirichlet versions, by domination by the line kernels.
  - Σ_j‖[P_T⁻¹]_ij(0,0)‖ ≤ (g²/(2μ))Σ_dE_πQ_d^π(0). Its expectation is finite once m ≥ 3, uniformly in T and n.
- **(c) Bridge mean.** h = Σ_dM_T^du₀ with |u₀,j(s)| ≤ e^{−μ(T−|s|)}|X_j(±T)|. Free domination with λ = 0 does **not**
  work: on the ring the abelian harmonic measure of the q = 0 mode is about 1/2. Instead:
  - Use Minkowski over d and paths.
  - For d ≤ D, the Laplace-walk tail is ≤ 2^de^{−μT/2}.
  - For d > D, use per-path Hölder with fractional moments E Q^s ≤ (E Πq)^{s/2} ≤ Cd^{−ms/2} (s ≤ 1). This is why
    Thm 1.1 is needed for all m.
  - Let T → ∞, then D → ∞, at fixed n. Then E(E[ΣX_i^a(0) | F_T])² → 0.
- **(d) No order-of-limits problem.** E|Σ_iX_i^a(0)|² = E Var(·|F_T) + E(E[·|F_T])² holds exactly for every T. The
  infinite-time conditional law and the mean-zero property are not needed.

**Thm 3.1.** sup_n E|√n X̄|² < ∞. This holds on the ring, and on the open chain with the end-block fix. ∎

Abelian control: λ ≡ 0, q ≡ 1, and every step fails, as it must.

## 4. What this does not give (OFFEN)

- **OBL-CM is not closed.** C_P(Z_n) ≥ Var(v·Z_n): bounded variance is necessary for a uniform Poincaré inequality,
  not sufficient.
- **No spectral gap.** The steps mean map → laws → gap (T028 §5(b)(c)) and the nonlinear coupling of the three
  component fields remain OBL-GLOBAL.
- **Consistency.** Var(v·Z_n) ≥ g²/(2m_ph) (T034 §2) is a lower bound and fits.

| item | label |
|---|---|
| P(Λ_i ≤ η) ≤ C_mη^m for every m, uniform | BEWIESEN |
| E Πq ≤ C_md^{−m} for arbitrary repetitions (AM–GM); annealed Neumann series summable for all d | BEWIESEN |
| uniform conditional covariance row sums; bridge means vanish; sup_n E|√nX̄|² < ∞ | BEWIESEN |
| S6 heuristic "late repeated visits break second-moment control" | WIDERLEGT |
| uniform Poincaré for Z_n (OBL-CM); block-model gap (OBL-GLOBAL); 4D | OFFEN / OFFEN / WIDERLEGT for this model (T038) |
