# YM-T194 — Block-local coercivity without volume loss: exact tensorisation, return density, and the sup-influence obstruction to transfer

Date: 2026-12-10. Owner mission "YM-T194 Block-Local Coercivity Without Volume Loss".
Reuses: T041/T044 (column factorisation, Doeblin contraction), T084, T160, T171 (Satz 116: Gaussian Dobrushin row ratio ≥ 1), T184 §2, T189–T193 (Lemma 189 averaging, Satz 190, Lemma 191), and PNP T216 (interface separator, read only).

Status overview:
- Satz 195 BEWIESEN (known type).
- Lemma 196 BEWIESEN.
- Satz 197 BEWIESEN with explicit constant; uniform only for t ≥ t₀ > 0.
- Satz 198(a)/(b) BEWIESEN; 198(c) prototype.
- Result: obstruction to the specified transfer step. K2 remains OFFEN.
- Refuter: see the end.

Setting:
- Iterated blocking with a fixed ratio L.
- At step k: fine lattice a_k, blocks B of L⁴ sites, and the averaging variables of Lemma 189 (T193) restricted to the block, in the soft version with heat-kernel parameter t_k.
- Separator 𝒮 = links that cross block boundaries.
- Wilson plaquette action, Euclidean block-local conditionals.

## 1. Satz 195 (exact product tensorisation) — BEWIESEN
Let P_i be Markov operators on L²(μ_i), each self-adjoint and positive (P_i ≥ 0; time-τ Wilson channels satisfy this by RP), with λ₂(P_i) := sup spec(P_i|_{1⊥}). Then for P = ⊗_iP_i on ⊗L²(μ_i):
  λ₂(P) = max_i λ₂(P_i),  equivalently gap(P) = min_i gap(P_i), with no volume factor.

*Proof.*
- ⊗L²(μ_i) = ⊕_{S}⊗_{i∈S}(1⊥)_i⊗_{i∉S}ℂ1, and P respects this decomposition. On block S the spectrum is contained in Π_{i∈S}spec(P_i|_{1⊥}) ⊂ [0, Π_{i∈S}λ₂(P_i)].
- For S ≠ ∅ the supremum is ≤ max_i λ₂(P_i) because all factors are ≤ 1, and equality holds at |S| = 1. ∎

The maximal-correlation version ρ_product = max ρ_i is Witsenhausen (1975), EXTERN.

**Scope.** This applies only to **exactly conditionally independent** blocks. With the nearest-neighbour Wilson action, block interiors are conditionally independent given 𝒮 (Markov property). With the averaging variables this needs block-internal paths, otherwise tubes cross 𝒮.
- In the language of PNP T216: the separator exists trivially, and **its cost is the only question**. Here the cost is the control of the separator variables and of the inter-block influence (§3).

## 2. Lemma 196 (b-dependence in Lemma 191) — BEWIESEN
- Lemma 191 (δμ(U^c) ≤ μ(U)) uses **only** the drift on U^c. It is **independent of b**, and it is sharp: two-state chain with U = {0}, P(1,0) = δ, W ≡ 1 on U^c.
- b enters only Satz 190, where λ ≥ δ/(1+(δ+b)C) is monotonically decreasing in b and b ≥ −δ is admissible.
- Integrating the drift against μ gives δ∫_{U^c}W ≤ b∫_U W. So b > 0 is forced whenever μ(U^c) > 0, and b ≥ δ·∫_{U^c}W/∫_U W.

## 3. Satz 197 (return-density mismatch, explicit) — BEWIESEN
Let P_c be the restricted pair kernel of the time-τ Wilson pair law on F_c×F_c. Its stationary measure is m_c = ρ_τμ_c/Z, with ρ_τ(U) = ∫Π_{b∈B}k_t(c_b·A_b(U′)⁻¹)π_τ(U,dU′).
- (a) R_ρ := sup ρ_τ/inf ρ_τ ≤ R_t^{m_B}, where R_t = sup k_t/inf k_t and m_B is the number of coarse variables of the block (independent of a, L_vol and the configuration).
- (b) Holley–Stroock: Var_{μ_c} ≤ R_ρ·Var_{m_c} and E_{μ_c}(f) ≥ R_ρ⁻¹·E_{m_c}(f) for the same kernel. So spectral gaps move between m_c and μ_c with a factor ≤ R_ρ².

*Proof.* (a) ρ_τ is an average of Π_bk_t, so it lies between inf Π k_t and sup Π k_t. (b) is the standard density-ratio comparison of variances and Dirichlet forms. ∎

This is the explicit resolution of the T193 mismatch: **block-local** fibres lose only R_t^{2m_B}, not a volume factor.
- **Not uniform across scales.** R_t grows at least like e^{c/t} as t → 0. Keeping the soft noise below the coarse fluctuation size at UV steps needs t_k ~ g_k² → 0, and then R_ρ ≥ e^{c·m_B/g_k²}. This is heuristic about the necessity of t_k → 0, so OFFEN.
- With a fixed t ≥ t₀ at all steps, Satz 197 is uniform. Whether Π_avg then retains the low states (T192 Satz 186(a)) is OFFEN.

## 4. Satz 198 (transfer to interacting blocks: the sup-influence obstruction)
Transfer without volume loss (Dobrushin/Zegarlinski type) needs influence coefficients C_{ij} with sup_iΣ_jC_{ij} < 1, uniformly over **all admissible configurations, including large-field islands** (owner requirement).
- **(a) TV version, Maxwell control — BEWIESEN.**
  - Non-compact lattice Maxwell: the conditional law of block i given the exterior is Gaussian, with covariance independent of the exterior and mean linear in it.
  - If block j enters block i's specification at all (common plaquettes), the TV coefficient is C_ij^{TV} = 1 (shift the exterior on j by λv with Kv ≠ 0 and let λ → ∞). So Σ_jC_ij ≥ 2 and the TV-Dobrushin transfer fails.
  - Yet T084's Gaussian K2 holds there. The TV route therefore cannot be the mechanism.
- **(b) W₁ version, SU(2), link scale — BEWIESEN.**
  - Single link u with conditional density ∝ exp(β⟨u,X⟩) on S³, where X = Σ_{π∋u} s̄_π is the quaternion staple sum. Then:
    - E[u] = (A(β|X|)/|X|)X, with A(κ) = I₂(κ)/I₁(κ) and A(κ) = κ/4 + O(κ³);
    - at X = 0, ∂E[u]/∂X = (β/4)·Id.
  - A staple s_π depends isometrically on each of its links v (multiplication by unit quaternions). So for f(u) = ⟨e,u⟩ (1-Lipschitz):
    C_{uv}^{W₁} ≥ |∂_ξE⟨e,u⟩| = β/4   at every configuration with X = 0.
  - X = 0 is attained, for example by pairwise opposite staples, which is a large-field configuration. So sup_config C^{W₁} ≥ β/4 → ∞ as β(a) → ∞.
  - In Maxwell, by contrast, the W₁ influence is linear and configuration-independent, so sup = typical. **The divergence is nonabelian and lives exactly on large-field islands.**
- **(c) Fixed-L blocks — prototype.**
  - With L⁴ blocks, choose a boundary configuration such that the interior is pinned at β ≫ 1 (κ ~ β) except for one link adjacent to the boundary with X ≈ 0.
  - Then C_{Bv}^{W₁} ≥ β/4 − O(β^{1/2}) is expected: interior fluctuations correct the staple sum by O(β^{−1/2}).
  - Not carried out rigorously.

**Consequence.** Every transfer that bounds the inter-block influence **uniformly over admissible configurations** fails:
- the TV version already in Maxwell, by (a);
- the W₁ version in SU(2) at large-field islands as a → 0, by (b), and (c) for blocks.

A transfer without volume loss would therefore have to use **averaged** influences, weighted by the probability of the large-field islands. That is exactly the substitution the owner rule forbids ("rare configurations can still support low-energy states"), or its rigorous version, the large-field polymer control (Bałaban type, EXTERN, OFFEN).
- Multiplying contraction constants across blocks or scales is not used.

## 5. Result
- **Proved:**
  - exact product tensorisation (195);
  - b-independence and sharpness of Lemma 191 (196);
  - explicit, volume-free resolution of the return-density mismatch for block-local fibres with fixed t (197);
  - failure of every sup-influence transfer: TV in Maxwell, W₁ ≥ β/4 in SU(2) at the link scale (198a/b).
- **Not proved:** K2 (q_W ≥ (c_G/ℓ★)‖(I−Π_avg)F‖²).
- **Obstruction to this mechanism:** local contraction plus exact tensorisation plus a sup-uniform separator transfer cannot be uniform in a, because the nonabelian inter-block influence diverges like β/4 at large-field islands.
- **The remaining route is OFFEN:** averaged influence control, i.e. large-field polymer estimates.

| statement | status |
|---|---|
| ρ_prod = max ρ_i / gap_prod = min gap_i | BEWIESEN (known) |
| Lemma 191 independent of b, sharp | BEWIESEN |
| return density, block-local: factor ≤ R_t^{2m_B} | BEWIESEN (uniform only for t ≥ t₀) |
| TV-Dobrushin = 1 (Maxwell) | BEWIESEN |
| W₁ influence ≥ β/4 at X = 0 (SU(2), link) | BEWIESEN |
| the same for fixed-L blocks | prototype |
| K2 uniform | OFFEN |

## Refuter 2026-12-10 (fresh context): **research, 0.75**. Individual computations correct; headline overclaimed. Corrections, binding:
1. **Satz 195, scope:** the crossing links alone do **not** separate. A plaquette on the boundary face contains a tangential link from B, one from B′ and two crossing links. Correct separator: the whole link layer at a site hyperplane (crossing plus tangential links). The spectral statement is confirmed (0.93).
2. **Lemma 196:**
   - b-independence confirmed.
   - The sharpness example is wrong as stated, since with W(0) > 0 the drift fails. Correct: only **asymptotically sharp** (W(0) → 0⁺, P(0,1) = 1, infimum not attained). That chain has eigenvalue −δ and is not positive.
   - δ∫_{U^c}W ≤ b∫_UW needs W ∈ L¹(μ).
   - The phrase "b ≥ −δ admissible" is struck.
3. **Satz 197: prototype.** P_c is not μ_c-reversible. E_{μ_c} means the form of the symmetrised jump measure ½[μP + (μP)*], not the same kernel. The factor is R_ρ, not R_ρ²: gap_μ ≥ (inf ρ/sup ρ)·gap_m. Stationarity of m_c was not re-derived.
4. **Satz 198:**
   - (a) is textbook (TV for unbounded Gaussian spins), with a zero-mode/gauge-fixing caveat. It refutes only TV transfer.
   - (b) confirmed (scipy: A(κ)/κ → 0.25000, I₂/I₁ to 1e-12).
   - **Missed point:** at the vacuum (|X| = 6) the link-scale W₁ row sum over 18 neighbouring links is already 2.29 / 2.81 / 2.95 (β = 1 / 4 / 16), and in Maxwell it is 1. Link-scale W₁-Dobrushin therefore fails even for small fields. The β/4 divergence at X = 0 is real but **does not separate** small from large fields at link scale.
   - (c) prototype, label fair.
5. **Withdrawn:** "every sup-uniform transfer fails ⇒ averaged = forbidden substitution or Bałaban" is withdrawn.
   - Proved is only: Dobrushin/Zegarlinski criteria with **unweighted, configuration-uniform** influence coefficients fail at link scale.
   - Not excluded:
     - Lyapunov-weighted W₁ contraction (Hairer–Mattingly/Eberle, EXTERN; volume uniformity OFFEN);
     - disagreement percolation and random-boundary mixing (van den Berg–Maes, Martinelli school, EXTERN). These are rigorous averaged methods, **not** the forbidden substitution;
     - Bakry–Émery fails for other reasons (non-convexity, EXTERN, not shown here).
   - Net gain: the link-scale W₁ computation and the block-local return-density bound. **No progress on K2.**
