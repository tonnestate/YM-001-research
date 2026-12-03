# YM-T033 — Bridge foundations: exact transfer reduction, mixture criterion, phase structure of the external construction, Shen obstruction

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, EXTERN BEHAUPTET. No numerics used as proof.
Source: MISSION-YM-CONTINUUM-001 wave 3 (three provers, three adversarial referees; corrections below are the referees'),
checked by Claude. External content was read as untrusted data; nothing was built or executed.
Pinned sources: yang-mills-group/YM @319ecd5 (submission openai-20261028, written P); Shen arXiv:2611.39042.

## 1. Transfer reduction (BEWIESEN; it is an identity)

Setup: physical Hilbert space = gauge-invariant L² at finite spatial volume L (or the OS space), T bounded self-adjoint,
Ω the top eigenvector, T̂ = T/‖T‖, Π₀ = |Ω⟩⟨Ω|.
- ‖T̂^k(1−Π₀)‖ = r^k with r = sup spec(T̂|Ω⊥) (spectral theorem), so r^k ≤ q ⇔ Δ_phys ≥ −log q/(ak). Tautological:
  **all content is in q, l being independent of a (and L)**.
- With k = ⌈l/a⌉: Δ_phys(a) > −log q/(l+a), so liminf_{a→0}Δ_phys ≥ −log q/l (BEDINGT on uniform q, l).
- Continuum passage (referee correction, sufficient only): if continuum F are limits of lattice F_a with
  sup_a‖ψ_{F_a}‖ < ∞ **and** C^a_{F_a}(t) → C_F(t), then C_F(t) ≤ C q^{t/l−1}: gap ≥ −log q/l on the cyclic subspace
  of those F. A full gap needs these F to be total in the continuum OS space.

**Positivity of T (Wilson action; referee-corrected).** With the temporal-gauge factorisation
T = P_G V^{1/2} K V^{1/2} P_G (ZITAT from memory: Lüscher 1977, Osterwalder–Seiler 1978), K ≥ 0 compact injective when
every temporal coupling β₀ᵢ > 0. P_G commutes with K and V (K need not commute with V). Hence 0 < T̂ ≤ 1 on
gauge-invariant L² at finite L. If some β₀ᵢ = 0, T has a kernel. If spec T had a negative part, the norm bound still
controls |λ| but −(1/a)log T̂ is undefined.

## 2. Decay ⇔ gap on the cyclic subspace (BEWIESEN)

For T ≥ 0 and a family 𝒜 of observables: diagonal decay C_F(na) ≤ C_F e^{−man} for all F ∈ 𝒜 ⇔ spec(T|H_𝒜) ⊂
[0, e^{−ma}] ∪ {1} on the closed reducing span H_𝒜 (spectral measure argument; converse by Cauchy–Schwarz).
- Totality: at finite volume the *-algebra of time-zero Wilson loops is total (Markov property + Stone–Weierstrass;
  loops separate gauge orbits). **For the infinite-volume limit measure totality is OFFEN.**

## 3. Mixture criterion (BEWIESEN)

For ω = ∫ω_α dπ(α) with θ-invariant components:
- C_F(t) = ∫C_{F,α}(t)dπ + Var_π(ω_α(F)) (linearity).
- T^n → P_inv strongly (T ≥ 0, ‖T‖ ≤ 1, no Cesàro mean), so clustering ⇔ ker(1−T) = ℂΩ ⇔ unique vacuum; relative to
  a θ-invariant clustering decomposition this is equivalent to extremality.
- If the limit may be a mixture, the strongest correct gap statement is spec(H) ∩ (0, m) = ∅ above ker H; this is
  equivalent to: π-a.e. component has gap ≥ m, and to exponential decay of C_F(t) − Var_π (with C_F = ‖F‖²_∞).
- **Uniform-in-L bound.** q < 1 uniformly in L ⇒ every weak limit at fixed a clusters in time and has a unique vacuum
  in its OS space, with gap ≥ −log q/(ka). It does **not** show that different limit points coincide (OFFEN).

## 4. Structure of the external construction (EXTERN BEHAUPTET; read in source, compile status not reproduced)

All items were re-checked line by line by the referee (P/checks/AcceptanceSpec.lean, P/submission/YM/Phase/Mixture.lean,
EveryPhase/Vacuum.lean, ClusterCore.lean, TwoPointPhysicalObservable.lean; assessment-1.pdf).
- UV limit along the full sequence at fixed physical volume (periodic Wilson lattices); infinite-volume limit along a
  compactness subsequence. The resulting table S depends on the extraction order; no uniqueness, rate or limit
  interchange is asserted. "IR uniqueness, intrinsic scale setting … are not clauses."
- S is decomposed into phases by the Gelfand spectrum of the compressed slab-word algebra on H0 = ker(heat generator):
  S = ∫ω_i dμ, μ of full support. Every phase has a unique time-invariant vacuum (qualitative time clustering, no rate).
  Full OS E0–E4 (qualitative E4) only for the centred stress-trace scalar family of **one selected phase**. Nothing
  forces dim H0(S) = 1.
- Var_μ(ω_i(w)) = ‖(P0 − |Ω⟩⟨Ω|)A_wΩ‖² and C^mix_w(t) → Var_μ (BEWIESEN from the stated fields). |X| = 1 ⇔ dim H0 = 1
  is BEDINGT on density of {P0A_wΩ} in H0.
- The "mass probe" MassLimit is the 8th root of |one smeared two-point value|: positive, but **not** a decay rate or a
  spectral quantity. No mass-gap predicate exists in the source.
- **Plug-in form (BEDINGT).** A lattice exponential-clustering bound with rate m uniform in (N, p) along the extraction
  would force Var_μ = 0 for that subsequence and, given GNS density, σ(H) ⊂ {0} ∪ [m, ∞).

## 5. Shen's anisotropic gap: where smallness enters and why it does not reach isotropic weak coupling

- ZITAT (re-checked in the PDF, constants recomputed): smallness enters only through (2.4)/(7.1),
  P(R ⊇ S) ≤ q^{|S|} with q = 1 − exp(−4N² max β_r), needing D·q ≤ ½ (3D: D₀ = 30,233,088, b_* ≈ 4.1·10⁻⁹;
  4D: D₄ ≈ 4.35·10⁹, b_* ≈ 2.9·10⁻¹¹). Decay constants are independent of the large couplings; the uniqueness rate of
  Thm 6.1 is not (δ = exp(−4N² max β)). Rate m = ½ log 2. The paper derives no spectral gap (0 hits for
  transfer/spectral); with T ≥ 0 (§1) its decay gives a gap on the cyclic subspace by §2.
- **Structural obstruction (BEWIESEN).** Lemma 3.1 is a disagreement-percolation bound: any pointwise marking has
  q ≥ 1 − e^{−2 osc V}, so (2.4) with q < 1/D fails on every direction whose plaquettes have Re w near 1. Weak coupling
  in all orientations is therefore out of reach of pointwise marking. In the layer/dual-tree scheme at most ⌊n/2⌋
  orientations can be large; other schemes: OFFEN (paper's remark 4).
- Multiscale replica switching reduces to the strong-coupling crossover: plausible, OFFEN.

## 6. Consequence for the bridge (BEWIESEN as logic; the input is OFFEN)

- The target of YM-CONTINUUM-01 is exactly: q < 1 and l > 0 **uniform in a and L**, for one sector. Then §1–§3 give a
  continuum gap with unique vacuum for each limit point (and Var_μ = 0 in the external construction, §4).
- The Cartan mechanism must be **non-pointwise**: Shen-type pointwise disagreement bounds fail exactly at weak coupling
  (§5), while the fluctuation-induced suppression of T031/T032 is an averaged statement (small-ball + expected products).
  This matches the block-model route and excludes pointwise marking as the bridge.

## 7. Status

| item | label |
|---|---|
| ‖T̂^k(1−Π₀)‖ ≤ q ⇔ Δ ≥ −log q/(ak); liminf bound under uniform q, l | BEWIESEN / BEDINGT |
| continuum passage (bounded OS norms + convergent correlations; cyclic subspace) | BEDINGT (sufficient) |
| 0 < T̂ ≤ 1 on gauge-invariant L² (all β₀ᵢ > 0) | BEWIESEN given ZITAT factorisation |
| decay ⇔ gap on cyclic subspace; finite-volume totality of loop algebra | BEWIESEN |
| totality in the infinite-volume limit; uniqueness across limit points | OFFEN |
| mixture identity; clustering ⇔ unique vacuum; uniform q in L ⇒ unique vacuum per limit | BEWIESEN |
| external construction: mixture, per-phase vacua, no gap predicate | EXTERN BEHAUPTET |
| pointwise-marking obstruction q ≥ 1 − e^{−2 osc V} | BEWIESEN |
| uniform Cartan-channel contraction in 4D | OFFEN (YM-CONTINUUM-01) |
