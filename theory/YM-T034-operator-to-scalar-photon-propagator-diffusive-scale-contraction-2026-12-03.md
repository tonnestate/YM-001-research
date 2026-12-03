# YM-T034 — Block model: operator photon propagator reduced to scalar factors; contraction up to the diffusive scale; the remaining obstruction is the global Cartan mode

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT. No numerics used as proof.
Source: MISSION-YM-BLOCKGRAD-001 wave 1 (routes B and C, each with an adversarial referee) and Claude's combination
with T032 (§3, separate adversarial referee, see §6). Notation of T031/T032; μ² = 4κg², λ_i(t) = λ_min(A_i(t)).

## 1. Operator → scalar (BEWIESEN; route B, refereed)

- **B1 (kernel domination).** |G_A f|(t) ≤ (g_λ|f|)(t) pointwise, with G_A = (−d² + μ² + A)⁻¹ on L²(ℝ; ℝ³) and
  g_λ = (−d² + μ² + λ_min(A))⁻¹. Hence |m_i(t)| ≤ ½K_i(|x_{i−1}| + |x_{i+1}|)(t), K_i := μ²g_{λ_i}, with
  0 ≤ K_i(t, ds) ≤ (μ/2)e^{−μ|t−s|}ds (localised at time scale 1/μ, deterministically).
- **B2 (windowed mass).** φ_i = K_i1 ≤ q_win,i(t) := 1 − min(h₀/2, γΛ_i(t)/2), Λ_i(t) = ∫_{t−L}^{t+L}λ_i,
  h₀ = sinh(2μL)/sinh(3μL), γ = sinh(μL)/(2μcosh(2μL)). With L = 1/μ: φ ≤ 1 − min(0.1810, 0.1561 λ̄/μ²). No
  localisation error term.
- **B3 (the valley is the commutator).** |X^b × X^c|²/(8M²) ≤ λ_min(A^a) ≤ |X^b × X^c|²/M², M = max(|X^b|, |X^c|).
- **B6 (reduction to a walk-averaged product).** For every environment and every site sequence j₁, …, j_d:
  Q_d(0) := (K_{j₁}⋯K_{j_d}1)(0) ≤ (E_free Π_k q_win,j_k(s_{k−1}))^{1/2}, where (s_k) is a Laplace(μ) random walk in
  time, independent of the environment. The fixed-time version for repeated sites is false (B6 caveat).
- **B7 (WIDERLEGT as an abstract implication).** A single-site small-ball bound without decorrelation does not give
  geometric product contraction (perfectly correlated environment). This refutes only the abstract implication, not
  OBL-BLOCKGRAD-0.

## 2. Photon sum rules and the centre of mass (BEWIESEN; route C, refereed)

- **Sum rules.** For F = Σw_i·X_i: m₁ = (g²/2)Σ|w_i|², m₃/m₁ = m_ph² + 2κg²Σ|w_i − w_{i+1}|²/Σ|w_i|² (ring), with
  m_ph² = (4/9)E|X_i|² (isotropy: E Hess V = (4/(9g²))E|X|²·I₉, including the valley directions).
- **Uniform photon mass.** m_ph² ≥ g^{4/3}/(1 + 2κg^{2/3}) for all n (ring). Abelian control: m_ph = 0.
- **Direction.** Sum rules bound the gap from **above**: gap ≤ √(m₃/m₁) ≤ m_ph. No set of positive moments gives a
  lower bound on the support of the spectral measure (two-atom example). The q = 0 photon is the softest channel
  at sum-rule level.
- **Centre of mass.** With Z_n = √n X̄: γ_cm(n) = (g²/2)/C_P(law Z_n). Uniform gap γ ⇒ C_P(Z_n) ≤ g²/(2γ). The
  harmonic Born–Oppenheimer law is the extremal case of Var(v·Z_n) ≥ g²/(2m_ph).
- **WIDERLEGT:** a uniform q = 0 excitation energy does not imply a gap (abelian chain + centre-of-mass oscillator).

## 3. Contraction of the frozen photon propagator up to the diffusive scale (BEWIESEN, Claude; refereed §6)

**(S1) Concavity.** With c₂ = h₀/(2γL): q_win(t) ≤ (2L)⁻¹∫_{t−L}^{t+L} q̃(λ(s))ds, q̃(λ) = 1 − γL·min(λ, c₂) ∈ [1 − h₀/2, 1].
(Since (γ/2)∫min(λ, c₂) ≤ γLc₂ = h₀/2.)

**(S2)** q̃ is ≤ 1 and ≤ 1 − γL·min(η, c₂) when λ ≥ η. These are the only properties of q used in T032 Thm 4.1, so
that theorem holds for products over distinct sites of time averages of q̃ (modified constants).

**(S3)** For a fixed spatial path with m distinct sites, keep only the first visit to each site (all factors ≤ 1) and
use Fubini over the walk times (independent of the environment): E_{free×env}Π_k q_win ≤ Ce^{−cm^{3/8}}.

**(S4)** (M^dx)_i(0) = Σ_π 2^{−d}(K_iK_{π_1}⋯K_{π_{d−1}}x_{π_d})(0) over nearest-neighbour paths π (ring: SRW on ℤ_n;
open chain: SRW reflected at the ends, where the neighbour weight is 1 and K_end1 ≤ 1). Per-path Hölder and joint
Hölder over (π, environment). E[K^π|x|^p] ≤ sup_t E|x(t)|^p because B1 dominates K^π kernel by kernel by the
deterministic free Laplace kernel of mass ≤ 1 (after that the dependence between K^π and x plays no role):
E|(M^dx)_i(0)| ≤ (E_πE Q^π)^{1−1/p}‖x‖_p. Moments are uniform by T032 §2.

**(S5) Thm 3.1.** E_πE Q^π ≤ (C E_π e^{−cR_d^{3/8}})^{1/2}, R_d = range of the SRW. With P(R_d ≤ r) ≤ Ce^{−cd/r²} and
r = d^{8/19}: E|(M^dx)_i(0)| ≤ Ce^{−cd^{3/19}}, uniformly in n, for all d with d^{8/19} < n, i.e. d ≲ n^{19/8}
(referee: for r < n the ring range equals the lifted range for every d), and for all d on the infinite line. ∎

**(S6) What stalls.** On the ring for d ≳ n^{19/8} the range saturates at n; the bound stalls at e^{−cn^{3/8}} and is not
summable in d. Iterating does not help: the bound is annealed and E‖M^{2d}‖ ≠ (E‖M^d‖)² (same environment).
That repeated visits at late times are the global (centre-of-mass) Cartan mode — the channel §2 identifies as softest
at sum-rule level — is a heuristic (OFFEN), not proved.

## 4. Consequence and the exact open problem (OFFEN)

- **OBL-BLOCKGRAD-1** (T032 §5) is closed for the frozen-coefficient mean propagator up to d ≲ n^{19/8} (interior/ring).
- **OBL-CM (new, precise).** Uniform-in-n Poincaré inequality for Z_n = √n X̄ (equivalently a time-decorrelation bound
  for repeated visits at the same site). Necessary for the gap (§2), not sufficient alone (§2, WIDERLEGT).
- **What M is exactly (referee, BEWIESEN).** Conditional on all components b ≠ a of all blocks, the whole field
  {X_i^a}_i is jointly Gaussian (commutator term quadratic in X^a; bonds couple equal indices only), with precision
  g⁻²(−d² + μ² + A_i) on the diagonal and μ²/2 between neighbours. M is its Jacobi map; the conditional mean given
  data outside a region is the killed Neumann series Σ_{d≥dist}M^d.
- **Caveats.** (i) That series needs the tail d > n^{19/8}, which is not controlled (S6). (ii) This is the a-field
  given the environment, annealed; decay for the full measure also needs the environment (b ≠ a) to mix — a shared
  slow mode across components is not excluded. Mean map → laws → gap stays OFFEN (T028 §5(b)(c)).
  Abelian control: λ ≡ 0, q̃ ≡ 1, no contraction anywhere.

## 5. Status

| item | label |
|---|---|
| matrix Green operator dominated by scalar kernel; windowed mass bound; λ_min ≍ normalised commutator | BEWIESEN |
| mean-propagator mass ≤ (walk-averaged scalar product)^{1/2} | BEWIESEN |
| sum rules; m_ph² ≥ g^{4/3}/(1+2κg^{2/3}); gap ≤ m_ph | BEWIESEN |
| sum rules give a lower bound; q = 0 energy ⇒ gap | WIDERLEGT |
| E|(M^dx)_i(0)| ≤ Ce^{−cd^{3/19}} for d ≲ n^{19/8} (interior/ring) | BEWIESEN |
| repeated visits = centre-of-mass Cartan mode | OFFEN (heuristic) |
| OBL-CM: Poincaré for Z_n uniform in n; mean map → laws → gap | OFFEN |

## 6. Verification

Routes B, C: separate adversarial referees per route (B: nothing refuted; C: C5 overclaim corrected to "no finite set of
positive moments"). §3: independent adversarial referee (2026-12-03): S1–S3, S5 OK; S4 OK with indexing slip, open-chain
ends and the domination argument fixed above; S5 range condition improved to d ≲ n^{19/8}; S6 interpretation OFFEN.
Claude checked all steps.
