# YM-T118 — Boundary sensitivity χ_F(B_R): certified Dobrushin anchor, brute-force cost, no finite coverage along a scaling trajectory

Date: 2026-12-04.

Task (owner): certified upper and lower bounds on χ_F(B_R) via replicas, T116, truncation and Rust (brute force authorised); target
χ_F ≤ C_Fe^{−mRa}; a finite coverage theorem. T079–T117 are kept unchanged.

Lean: `formal/YM001/BoundarySensitivity.lean`. Theorems: tv_two_point, dobrushin_tail, alpha_small. All 3 compile with standard
axioms only.

## 1. Replica identity (BEWIESEN, elementary)

Let g = E[F | U_{B_Rᶜ}]. If the replicas U¹, U² agree outside B_R and are conditionally independent inside, then E[F₁F₂] = E[g²].
Hence χ_F(B_R)² = E[F₁F₂] − μ(F)².

## 2. Certified upper bound at strong coupling (genuine estimate, BEWIESEN)

**Lemma 2.1 (influence of one link).** For SU(2) Wilson, changing one link e′ changes one staple of h_e by |Δh| ≤ 2. So
osc(βRe(UΔh)) ≤ 4β. For densities ∝ e^f and ∝ e^g with osc(f − g) ≤ δ:

    TV ≤ tanh(δ/4).

The extremal case is the two-point case (Lean `tv_two_point`: (t(y+1) − 1)² ≥ 0). Hence the Dobrushin coefficient satisfies
C_{ee′} ≤ tanh β.

**Thm 2.2.** Each link has 18 interacting neighbours (6 plaquettes × 3), so α := Σ_{e′}C_{ee′} ≤ 18 tanh β. If

    β < ½ log(19/17) ≈ 0.0556   (Lean `alpha_small`),

then α < 1 and, for every local F with support S_F, uniformly in the volume and in all sectors:

    χ_F(B_R) ≤ sup_{ω,ω′}|μ_ω(F) − μ_{ω′}(F)| ≤ 2‖F‖·|S_F|·α^{d}/(1 − α),   d = dist(S_F, B_Rᶜ).

This uses the row sums of C^k and the tail Σ_{k≥d}α^k = α^d/(1−α) (Lean `dobrushin_tail`; Dobrushin's uniqueness theorem, ZITAT,
standard).

The lattice mass is m_lat ≥ log(1/(18 tanh β)). This holds for all compact G with the corresponding constant; the center is not used.

**Lower bound.** χ_F ≥ 0 is trivial. A positive lower bound needs a concrete non-vanishing covariance and is not attempted.

## 3. Brute-force cost of the T116 route (estimate for this method, BEWIESEN)

For a box or torus with n links, T116 needs degree N ≥ e³·2β|P|, with at least N^{3n} Peter–Weyl monomials.

The smallest box on which a finite-size condition is even plausible in the scaling window has ℓ ≳ ξ_lat ≥ 1. Example ℓ = 4, β = 2.3:
- n = 1024 links, |P| = 1536, z = 7066;
- N ≥ 1.42·10⁵;
- ≥ 10^{15800} monomials.

Adaptive spin truncation and PNP compression act on the same polynomial space (T114 §2, T117 §1); they cannot reduce this by more
than a factor polynomial in the box. This is not a general complexity lower bound; it is the cost of the authorised method.

**No Rust run.** The only certified number needed for §2 is the rational condition e^{2β} < 19/17. It is proved in Lean, so no
computation is needed.

## 4. No finite coverage theorem along a scaling trajectory (BEWIESEN / BEDINGT)

**Prop 4.1 (structure of finite-size criteria).**
- Dobrushin–Shlosman / Martinelli–Olivieri-type criteria (ZITAT) verified in a box of side ℓ with margin η imply decay with lattice
  mass m_lat ≥ m₀(ℓ, η) > 0.
- Therefore finitely many verified pairs (β_i, ℓ_i) give ξ_lat(β) ≤ max_i 1/m₀(ℓ_i, η_i) =: Ξ on the β they cover.

**Cor 4.2.** Suppose a finite coverage theorem gave χ_F ≤ C_Fe^{−m_lat R} with m_lat ≥ 1/Ξ for all β ≥ β₀. Then the physical mass would
be m = m_lat/a ≥ 1/(Ξa) → ∞.
- Consequence: either the continuum limit has no finite-energy excitations, or Δ_phys = ∞. This contradicts a finite physical mass gap
  (BEDINGT on Δ_phys < ∞).
- So the target χ_F ≤ C_Fe^{−mRa} with **physical** m requires boxes ℓ(β) ≳ ξ_phys/a → ∞: infinitely many verifications, each of cost
  ≥ (§3) N^{3n} with n ∝ ℓ⁴.
- A finite coverage is possible only with a scale-mapping theorem, i.e. an RG step (Bałaban-type) that turns the condition at
  (β, ℓ) into one at (β′, ℓ). That is OFFEN, and it is not a computation.

**Structural remark (heuristic).** The standard DS criterion in total variation over all observables also fails for gauge theories at
large β. The influence of a single boundary link on interior holonomies between boundary vertices is O(1); this is the mechanism of
T113. Any criterion must be formulated for gauge-invariant observables.

## 5. Status

| part | status |
|---|---|
| χ_F² = E[F₁F₂] − μ(F)² | BEWIESEN |
| χ_F(B_R) ≤ 2‖F‖\|S_F\|α^d/(1−α), α ≤ 18 tanh β < 1 for β < ½log(19/17), volume-uniform | BEWIESEN (Dobrushin ZITAT) |
| T116 brute-force cost ≥ N^{3n}, e.g. ≥ 10^{15800} at ℓ=4, β=2.3 | BEWIESEN (method-specific) |
| finite coverage with bounded boxes ⇒ m_phys → ∞ | BEWIESEN / BEDINGT (finite Δ_phys) |
| χ_F ≤ C_F e^{−mRa} with physical m along the trajectory; RG coverage step | OFFEN |
