# YM-T030 — Stretched-exponential radial contraction, angular obstruction, joint-rotation identity; strategic correction

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, NUMERISCH. No numerics used.
Source: owner derivation "T029 – Quantitative Influence Contraction" (renumbered: T029 already exists),
independently re-derived here. Notation as in T028.

## 1. Moment growth (BEWIESEN)

From sup E e^{c|X|^{3/2}} < ∞ (T022-P2.1) and sup E e^{s³/4} < ∞ (T022-P2.2), uniformly in n, i and
(by stationarity) t:
- ‖X_i(t)‖_p ≤ Cp^{2/3};
- ‖s_i‖_p ≤ Cp^{1/3};
- ‖‖A_i(t)‖‖_p ≤ 2‖X‖_{2p}² ≤ Cp^{4/3}.

## 2. Sharpened deficit (BEWIESEN, with a corrected window length)

Let B_q = (∫_{−1}^{1}‖A_i‖^q)^{1/q} with q ≥ 2, and a = q/(q−1) ∈ (1, 2].
- **Hölder:** |u′(t) − u′(0±)| ≤ s_i∫₀ᵗ‖A_i‖ ≤ s_iB_q|t|^{1/a}.
- **Window length (correction):** the owner's h = 4(1+sB)^{−a} must read h = (4(1+s_iB_q))^{−a} ≤ 1.
  On this window |u′| ≥ ¼, so ∫|u_a′|² ≥ h/16.
- **Deficit:** with trΣ ≤ 3s, d_i := 1 − Σ_jC_ij ≥ h/(16s_i). Since 4^a ≤ 16:
  d_i⁻¹ ≤ 256(1+s_i)(1+s_iB_q)^a, the owner's bound.
- **Moments:**
  - Take q = p ≥ 2. Then ‖B_p‖_r ≤ 2^{1/p} sup_t‖A(t)‖_r for r ≥ p, by Jensen and stationarity.
  - Hölder gives ‖d⁻¹‖_p ≤ C‖1+s‖_{3p}(1 + ‖s‖_{3pa}‖B‖_{3pa})^a ≤ Cp^{(1+5a)/3}.
  - Here (1+5a)/3 = 2 + 5/(3(p−1)), and p^{5/(3(p−1))} is bounded.

**Thm 2.1.** sup_{n,i}‖d_i⁻¹‖_p ≤ Cp² for all p ≥ 2. ∎
(q = ∞ is not available: sup_{|t|≤1}|X(t)|² has no stationarity bound. q = p is the right choice.)

## 3. Stretched-exponential contraction (BEWIESEN)

- **Small deficit is rare.** P(d_i < ε) ≤ (Cp²ε)^p. Optimising, p ≍ ε^{−1/2} gives
  P(d_i < ε) ≤ Ce^{−cε^{−1/2}}.
- **k steps.** Choose ε_k = k^{−2/3}. This is optimal: it balances e^{−k^{1−α}} against e^{−ck^{α/2}}.
  - On the good event the row sums are ≤ e^{−k^{1/3}}.
  - The bad event has probability ≤ C(2k+1)e^{−ck^{1/3}}.
- **Thm 3.1.** sup_{n,i} E Σ_j(Cᵏ)_ij ≤ Ce^{−ck^{1/3}}. No independence is used.
- **Cor 3.2 (resolvent localisation).** (Cᵏ)_ij = 0 for dist(i,j) > k, so
  E Σ_{dist(i,j)≥r}(I−C)⁻¹_ij ≤ Ce^{−cr^{1/3}}. ∎

**Caveat (window costs).** A window cost e^{aL} with L = k^θ, θ < 1/3, is absorbed **only if it is paid
once per pair (i, j)**. If each of the k spatial steps carries its own factor e^{aL}, the total is
e^{akL} and nothing is absorbed. The radial statement is proved; whether a law-level influence pays
per step or per pair is part of OBL-INFL.

## 4. Angular obstruction (BEWIESEN, deterministic counterexample)

- **Example.** Take time-constant neighbour paths of unit length with angle ϑ.
  - A = 2I − (x₁x₁ᵀ + x₂x₂ᵀ) has eigenvalues 1 − cos ϑ, 1 + cos ϑ and 2.
  - The soft direction 1 − cos ϑ is along x₁ + x₂, i.e. parallel to the neighbours.
- **Green function.** For constant A, Σ = ½A^{−1/2}.
  - For each eigenvalue λ, u = e^{−√λ|t|}/(2√λ), and the kinetic and potential parts are both 1/(4√λ).
  - So the deficit is exactly d = ½.
- **Small angles.** trΣ ~ 1/(√2ϑ) and ∂_ϑ log trΣ ~ −1/ϑ.
- **Conclusion.** The radial deficit stays ½ while the angular sensitivity diverges, so the angular
  influence is not deterministically dominated by the radial deficit (WIDERLEGT).
- **Consistency with T028.** This example realises the obstruction of T028 §5: the soft mode is the
  parallel component, so R_ij ≈ trΣ is large.
- **No contradiction with averaged control.** In the example s ≥ trΣ/3 ≳ ϑ⁻¹, and s has e^{−s³/4} tails.
  On configurations of this type, small angles are therefore exponentially rare. This is a candidate
  mechanism for averaged angular control, not a proof for general paths.

## 5. Joint-rotation identity (BEWIESEN)

- **Constant rotation.** Rotate both neighbour paths by the same R ∈ SO(3). Then A_i → RA_iRᵀ and
  Σ_i → RΣ_iRᵀ, so trΣ_i is invariant. Hence D_left,W trΣ_i + D_right,W trΣ_i = 0.
- **Time-dependent rotation.** Let W(t) be skew and compactly supported, and δA = [W, A].
  - δ trΣ = −Σ_a∫u_aᵀ[W,A]u_a = −2Σ_a∫u_aᵀWAu_a.
  - Use Au = u″ + δ₀e (distributional) and integrate by parts. Then u′ᵀWu′ = 0 because W is skew, and
    Σ_a e_aᵀΣWe_a = tr(ΣW) = 0.
- **Thm 5.1.** D_W trΣ_i = 2Σ_a∫u_aᵀW′(t)u_a′dt. Joint rotations couple only through W′, i.e. to the
  kinetic energy. **Only relative angle changes remain uncontrolled.** ∎
- **Caution (owner).** The anti-monotone radial response does **not** imply an FKG property of the
  path measure. The "FKG via sign flip" hint in the T028 discussion is unproved and must not be used.

## 6. Strategic correction (owner, 2026-12-03; accepted)

- **The chain is not a proved reduction.** The chain H_n = −½ΣΔ + ½Σ|X_i×X_{i+1}|² (T014 §8) is not a
  proved reduction of 4D Yang–Mills. A uniform chain gap would neither imply nor be implied by the
  Yang–Mills gap without a transfer theorem.
- **The chain does not contain the identified 4D obstruction (BEWIESEN by inspection; T013 §27.4/§28.2).**
  - The physical block model (Lüscher zero modes) has inter-block **gradient** coupling
    |X_i − X_j|²/(g²ℓ). Along the abelian valley this gives free Cartan photons.
  - That valley-photon channel is exactly the open point H15.3.
  - The chain has no gradient term: its coupling is the commutator itself. So the chain gap does not
    test the mechanism that the 4D gap needs.
- **Smallest model that contains the obstruction.** Lüscher blocks with gradient coupling:
  H = Σ_i[−(g²/2)Δ_{X_i} + (1/2g²)Σ_{a<b}|[X_i^a, X_i^b]|²] + κΣ_i|X_i − X_{i+1}|².
  - **Abelian negative control:** a harmonic chain with a massless phonon (gapless).
  - **The decisive question:** do non-commuting transverse fluctuations give the Cartan modes a
    volume-uniform mass?
- **New priorities (owner):**
  1. Transfer theorem: a gauge-invariant coarse map Q with
     Var F = E Var(F|Q) + Var E(F|Q), both terms bounded by the Yang–Mills energy form in physical units.
  2. The chain gap only via the queued master mission; no new auxiliary obligations.
  3. Scaling of the stabilisation mechanism in the continuum limit.
  4. OBL-Omega.
- **Realistic assessment.** Priority 1 is the core of the Millennium problem (Balaban's renormalisation
  programme: UV stability, not a gap). The first verifiable step is the block-gradient model above:
  prove or refute a volume-uniform gap there, with the abelian control failing.

## 7. Status

| item | label |
|---|---|
| ‖d_i⁻¹‖_p ≤ Cp² (window length corrected) | BEWIESEN |
| E Σ(Cᵏ)_ij ≤ Ce^{−ck^{1/3}}; resolvent tail ≤ Ce^{−cr^{1/3}} | BEWIESEN |
| window cost absorbed if paid once per pair (L = k^θ, θ < 1/3) | BEWIESEN (radial); per-step cost OFFEN |
| angular influence deterministically dominated by the radial deficit | WIDERLEGT |
| joint-rotation identity D_W trΣ = 2Σ∫uᵀW′u′ | BEWIESEN |
| relative-angle contraction; OBL-INFL; OBL-MIX; chain gap | OFFEN |
| chain contains the valley-photon obstruction of 4D YM | WIDERLEGT (no gradient term) |
