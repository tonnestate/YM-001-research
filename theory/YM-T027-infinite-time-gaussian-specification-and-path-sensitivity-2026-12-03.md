# YM-T027 — Infinite-time Gaussian specification derived (DLR assumption removed); path sensitivity

Date: 2026-12-03. Labels as before. This is an independent check of the owner's derivation (proposed as
"T026"; T026 already holds the temporal localisation).
Input:
- the stationary two-sided ground-state process at fixed n, which is Markov (ZITAT Lőrinczi–Hiroshima–Betz
  2011; Simon, *Functional Integration*);
- its finite-interval Feynman–Kac bridges (elementary).

**Result:** the BEDINGT-technical label of T022 / T025 / T026 is removed.

## 1. Finite bridge — BEWIESEN

Fix ω_{≠i} and X_i outside [−L, L]. Then X_i on [−L, L] is a Brownian bridge with quadratic potential
½XᵀAX, so it is Gaussian.
- Mean: m_L = harmonic extension, −u″ + Au = 0 with u(±L) = X_i(±L).
- Covariance: G^{Dir}_{[−L,L]}.
- In particular X_i(0) | (ω_{≠i}, X_i|_{[−L,L]^c}) ~ N(m_L(0), Σ_L).

## 2. Uniform covariance tails without DLR — BEWIESEN

- **Monotonicity in L.** Σ_L ⪯ Σ_{L′} for L ≤ L′ (larger domain), so s_L increases with L.
- **Anderson/Jensen step.** For even convex Φ, E_{N(m,Σ)}Φ ≥ E_{N(0,Σ)}Φ: average over ±Z, then use
  convexity.
- **Uniform bound.** With Φ = e^{|x|^{3/2}}, T018/T022 2.1 and the T022 2.2 lower bound:
  sup_{n,i,L} E e^{s_L³/4} < ∞.
- **Limit.** Monotone convergence gives Σ_∞ = lim Σ_L (a.s. finite) with E e^{s_∞³/4} < ∞ uniformly. Σ_∞
  depends only on ω_{≠i}.

## 3. Boundary contraction — BEWIESEN

- **Splitting.** m = u_− + u_+, each with one boundary value equal to 0. Each |u_±|² is convex, ≥ 0 and
  vanishes at one end. Hence it is monotone toward that end:
  - if it had an interior minimum, it would vanish identically from there onward.
- **Contraction.** The T026 §2 step applies to u_± verbatim on the good event 𝒢_{L,S} = {sup_{|t|≤L} s_∞ ≤ S}
  (factor 1/6 per 16S, margin 4S). This gives |m_L(0)| ≤ (|X_i(−L)| + |X_i(L)|)e^{−c_0L/S}.
- **Constant.** c_0 = log6/64 is safe for L ≥ 16S. Any c_0 < log6/32 works for large L.
- **Bad event.** |m_L(0)| ≤ |X_i(−L)| + |X_i(L)| holds always (monotonicity).

## 4. The mean vanishes; infinite Gaussian specification — BEWIESEN

- **Tail of the good event.** P(𝒢^c) ≤ C(L+1)e^{−cS³}. Use √s regularity (T025 §1, valid for s_∞),
  stationarity and §2.
- **Mean in L^p.** Hölder, T018 moments and S = L^{1/4} give ‖m_L(0)‖_{L^p} ≤ C_p e^{−c_pL^{3/4}},
  uniformly in n and i.
- **Conditional characteristic function.** E[e^{iv·X_i(0)} | ω_{≠i}] = E[exp(iv·m_L − ½vᵀΣ_Lv) | ω_{≠i}]
  for every L. As L → ∞ this tends to exp(−½vᵀΣ_∞v), by dominated convergence along a subsequence.
- **Conclusion.** X_i(0) | ω_{≠i} ~ N(0, Σ_∞).
- **Independent sets.** The same holds jointly for an independent set: a product of centred Gaussians.

This replaces the infinite-time DLR assumption of T020 §1 / T022.
Caveat (owner): this proves finite point covariances Σ_∞. It does not prove a bounded inverse of P on
L²(ℝ), and it is not a gap statement.

## 5. Dirichlet difference — BEWIESEN (alternative proof of T026 §3)

- For M > L, set w = (G_M − G_L)(·,0)e. It is homogeneous in (−L, L), because the point sources cancel.
- Its boundary values satisfy |w(±L)| = |G_M(±L,0)e| ≤ √(s_M(±L)s_M(0)) ≤ S on 𝒢.
- Two-sided contraction: ‖Σ_M − Σ_L‖ ≤ 2S e^{−c_0L/S}.
- Limit and L^p: ‖Σ_∞ − Σ_L‖_{L^p} ≤ C_p e^{−c_pL^{3/4}}.

## 6. Path sensitivity — BEWIESEN

- Resolvent identity: D tr Σ_L[B] = −∫ tr(G_L(0,t)B(t)G_L(t,0)) dt.
- For δX_j(t) = y: B = 2(X_j·y)I − X_jyᵀ − yX_jᵀ, with ‖B‖ ≤ 4|X_j||y|.
- G_L(·,0)e has the same monotonicity and contraction (Dirichlet zero at ±L). So:
  ‖δ tr Σ_{i,L}/δX_j(t)‖_{L^p} ≤ C_p e^{−c_p|t|^{3/4}}, uniformly in n, i, L.
- Integrated: sup_{n,i,L} Σ_{j∼i}∫ E|δ tr Σ_{i,L}/δX_j(t)|² dt < ∞. ✓

**Use (remark, OFFEN).** Turning this sensitivity into spatial covariance decay needs a covariance
inequality on path space.
- A Helffer–Sjöstrand / Poincaré inequality on path space would itself be gap-type, which is circular.
- Non-circular routes:
  - a Dobrushin influence matrix C_{ij} = (KL or W₂ influence of path j on the conditional law of i).
    The sensitivity bounds C_{ij} in L^p, not in sup. Since ess sup s = ∞, an L^p version of Dobrushin
    (random-influence, "Dobrushin in expectation") is needed;
  - the spatial Markov structure of full paths (T026 §6).

## 7. Status

| item | status |
|---|---|
| finite bridges, uniform s_L tails, Σ_∞ = lim Σ_L | BEWIESEN |
| boundary contraction, mean m_L → 0 in L^p | BEWIESEN |
| infinite conditional Gaussian specification (former technical premise) | BEWIESEN |
| Dirichlet difference, L^p localisation | BEWIESEN |
| path sensitivity of tr Σ, uniform in L | BEWIESEN |
| OBL-SPACE / OBL-SCALE / OBL-MIX / OBL-ANG / gap | OFFEN |
