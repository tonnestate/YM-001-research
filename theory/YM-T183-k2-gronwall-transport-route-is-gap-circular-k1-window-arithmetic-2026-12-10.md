# YM-T183 — K2: the Grönwall/transport route is gap-circular (Satz 145); K1: the exact failed calculation (2026-12-10)

Status: Satz 145 PROVED (refuter 2026-12-10: confirmed for B, 0.88). Scope of the exclusion: prototype 0.80, now scoped as described below. §2 is an exact arithmetic statement about the two proved tools; it is not a no-go for K1 itself. Task: YM-FINAL-REPAIR-02.

## 0. Recovered inputs (no re-proof)
- **T152 Satz 62 / T13-P2 (ground-state transform).** On gauge-invariant L² at finite a, L: H − E₀ = κ·Ω(−L_μ)Ω⁻¹ with μ = Ω², L_μ = Δ − ∇V·∇, V = −2 log Ω, and κ = g²/(2a). Hence the physical gap is Δ_{a,L} = κ·λ₁(−L_μ) on invariant functions.
- **T160 Satz 94.** a ≤ √(C₁C₁′). K2 asks for C₁C₁′ ≤ 1 − ε₀ at some τ ≍ ℓ★, uniformly in a and L.
- **T160 Satz 95 (refuter: prototype on SU(N), 0.85).** C₁(τ) ≤ sup_x E_x|W_τe|². Here W is the damped parallel transport along the ground-state diffusion X (generator κL_μ):
  dW = −κ M(X_t) W dt, with M := Ric + Hess V.
  This is the only constructive bound for C₁ in the corpus.

## 1. Satz 145 (the Grönwall bound for C₁ cannot beat the gap) — PROVED
Let λ_min(x) := min eigenvalue of M(x) on horizontal directions. If W leaves the horizontal space, the Grönwall step needs λ_min^{all} ≤ λ_min^{hor}; B only gets larger and the bound below still holds. Note that λ_min is bounded on a compact manifold it is bounded. The Grönwall step, the one used to make Satz 95 quantitative, is |W_τe|² ≤ exp(−2κ∫₀^τ λ_min(X_s)ds). Define
  B(τ) := sup_x E_x exp(−2κ∫₀^τ λ_min(X_s)ds).
Then, for every finite a and L:
  **B(τ) ≥ e^{−2Δ_{a,L}τ}.**

*Proof.*
1. **Jensen.** B(τ) ≥ sup_x (E_x e^{−κ∫λ_min})² = ‖P_τ1‖²_∞, where P_τf(x) := E_x[f(X_τ)e^{−κ∫₀^τλ_min}].
2. **P_τ is a symmetric, positivity-preserving semigroup on L²(μ).** X is μ-reversible, and P_τ = e^{−τκ(−L_μ+λ_min)} (Feynman–Kac).
3. **Schur bound.** Cauchy–Schwarz on the positive kernel gives |P_τf|² ≤ P_τ(f²)·P_τ1. Hence ‖P_τf‖²₂ ≤ ‖P_τ1‖_∞⟨P_τ1, f²⟩ ≤ ‖P_τ1‖²_∞‖f‖²₂. So ‖P_τ1‖_∞ ≥ ‖P_τ‖_{2→2} = e^{−τκE₀}, where E₀ := inf spec(−L_μ + λ_min).
4. **Test function.** Let f₁ be an invariant eigenfunction, −L_μf₁ = λ₁f₁, and set u := |∇f₁| ∈ H¹ (Kato), u ≢ 0. The integrated Bochner formula and Kato's inequality |∇|∇f|| ≤ |Hess f| give
   λ₁∫u² = ∫|Hess f₁|² + ∫M(∇f₁,∇f₁) ≥ ∫|∇u|² + ∫λ_min u².
   Here ∇f₁ is horizontal because f₁ is invariant. Hence E₀ ≤ ⟨u,(−L_μ+λ_min)u⟩/‖u‖² ≤ λ₁.
5. **Combine.** B(τ) ≥ e^{−2τκE₀} ≥ e^{−2τκλ₁} = e^{−2Δ_{a,L}τ}. ∎

**Consequence (exclusion of the mechanism).**
- The Satz-95 estimate gives C₁ ≤ B(τ), and B(τ) ≥ e^{−2Δτ}.
- By reversibility, k(x,y)μ(dx) is symmetric, so the same synchronous-coupling estimate is the available bound for C₁′. It obeys the same lower bound (BEDINGT: same Satz-95 hypotheses for the backward kernel).
- The route therefore certifies K2 at τ ≍ ℓ★ only if e^{−4Δ_{a,L}τ} ≤ 1 − ε₀, that is only if Δ_{a,L} ≥ −log(1−ε₀)/(4τ) for every a and L.
- Even without the C₁′ symmetry step, C₁′ ≤ 1 forces B ≤ 1−ε₀, i.e. Δ ≥ −log(1−ε₀)/(2τ). The C₁′ step is not load-bearing.
- This is a uniform gap of order 1/ℓ★, the statement to be proved. **The Grönwall/Feynman–Kac majorant for K2 is circular**, even in its averaged (non-pointwise) form. The same holds for the operator-norm form: from ∇P_tf₁ = e^{−Δt}∇f₁ = E[W_tᵀ∇f₁(X_t)] follows sup_x E_x‖W_t‖²_op ≥ e^{−2Δt} (refuter).
- **Open: the fixed-direction form.** Is sup_x E_x|W_τe|² for *fine* e bounded by 1−ε uniformly? Only the bound ≥ r_e²e^{−2Δτ} with r_e = sup_x⟨∇f₁,e⟩/‖∇f₁‖_∞ holds, and r_e is small when f₁ is coarse. Cancellations, i.e. fast UV decay without leakage into coarse directions, would have to live here. This is the exact remaining content of K2, and it is equivalent to K1′ leakage control.
- **Maxwell control.** As L → ∞, Δ → 0 (at finite L, Δ ≈ 1/L), so B → 1 and the route gives nothing, as required.

## 2. K1: the exact failed calculation
**Tool A (T165 Satz 103; refuter 0.85).** Take ν★ on (S³)^{links} of the form −β★Σ_p x_l·w_p + R, i.e. (β★/2)Σ Re tr U_p for SU(2). On a d_s = 3 spatial lattice each link lies in 2(d_s−1) = 4 plaquettes, each with 3 other links, so the κ row sum is 12β★. Then
  gap(ν★) ≥ 3e^{−o} − 12β★ − r₂.
Positivity needs β★ < e^{−o}/4 ≤ 1/4. For SU(2), β★ = 4/g★², so this means **g★² > 16·e^{o}** (16 when o = r₂ = 0).

**Tool B (Bałaban, under (H_traj); T088 §2, EXTERN).** It controls the effective action at scale k, giving small-field Wilson form with bounded R and o, only while g_k ≤ ε_B ≪ 1. That means β_k = 4/g_k² ≥ 4/ε_B².

**The calculation.**
- Tool A needs β★ < 1/4. Tool B gives an effective action of Tool-A form only at β★ ≥ 4/ε_B².
- These overlap iff 4/ε_B² < 1/4, i.e. ε_B > 4. Bałaban's ε_B is a small constant, so the scale windows are disjoint.
- At the last controlled scale, 12β★ ≥ 48/ε_B² ≫ 3. The Satz-103 bound is then 3 − 48/ε_B² − r₂ < 0, missing by the factor 16/ε_B².
- This is the exact failed step of K1, and of K1′, which uses the same effective action.
- **Caveats (they do not bridge a factor 16/ε_B²).** Bałaban controls the 4D Euclidean block action, while ν★ is a 3D spatial ground-state marginal, and no map between them is supplied. The normalisation of the coarse-variable metric is open (T165), so the "3" is specific to unit S³.

**What a closing argument would have to supply.** A map of the effective action from scale k(ε_B) to the scale where g★² > 16 with **controlled o and r₂** through the crossover. No proved estimate in the corpus or in the cited literature gives o or r₂ for g_k ∈ (ε_B, 4).

**Why the existing alternative tools do not help (recovered, not re-proved):**
- Satz 141, independent holonomies: it needs the same minorisation e^{−o}.
- T044 §1, Doeblin: degenerates as a → 0.
- T080/T141, strong coupling: needs g⁴ > 163400 at the *bare* scale.
