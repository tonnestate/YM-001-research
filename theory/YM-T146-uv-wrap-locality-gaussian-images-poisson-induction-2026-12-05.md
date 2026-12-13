# YM-T146 — UV wrap-locality: Gaussian part proved (Poisson/images), induction scheme over levels (2026-12-05)

Task: prove H-W from T145 instead of assuming it. Both tori, Λ(ℓ) and Λ(2ℓ), are taken at the **same bare coupling**; no separately tuned trajectories are substituted. Notation: side_m = ℓD_m is the level-m side of the ℓ-torus. π: Λ(2ℓ) → Λ(ℓ) is the 16-to-1 covering map.

## 1. Gaussian normalization, covariances, determinants

**Satz 37 (BEWIESEN).**
- Setting: A is a translation-invariant, finite-range quadratic form on the fine torus of side n = Lℓ that is equivariant under the block structure (for example −Δ + κP, or a gauge-fixed Gram form at flat background plus a blocking penalty), with A ≥ c > 0 uniformly in ℓ.
- (a) Per-site log det: (1/n⁴) log det A_ℓ = (2π)^{−4}∫F + R(ℓ), with |R(ℓ)| ≤ C e^{−sℓ}. Hence |f(2ℓ) − f(ℓ)| ≤ 2C e^{−sℓ}.
- (b) Covariance (method of images): A_ℓ^{-1}(x,y) = Σ_{m∈Z⁴} G_∞(x, y + n m), with |G_∞(x,y)| ≤ C e^{−μ|x−y|}. So the covariances on the two tori differ at matching points by ≤ C' e^{−μ n/2}.

Proof.
- Write the coarse momentum as p ∈ (2π/ℓ)Z⁴_ℓ. Its alias class {p + 2πa/L} defines a finite matrix A(p) whose entries are trigonometric polynomials in p. So det A(p) is entire, and for −Δ + κP it equals Π_aλ_a + κΣ_a|u_a|²Π_{b≠a}λ_b, with u_a a product of Fejér factors.
- A ≥ c > 0 gives det A(p) ≥ c^{L⁴} > 0 on the real torus. By continuity there is a strip |Im p_μ| < s free of zeros, so F = log det A(·) is analytic and 2π-periodic there.
- (1/n⁴) log det A_ℓ is a Riemann sum of F at the points (2π/ℓ)Z⁴. Poisson summation gives Riemann sum − mean = Σ_{m≠0} F̂(ℓm), with |F̂(ℓm)| ≤ C e^{−sℓ|m|} by a contour shift. This proves (a).
- (b): A_∞^{-1} is translation-invariant with an analytic symbol, so Paley–Wiener / Combes–Thomas gives the exponential decay. The torus inverse is the periodization, because the sum converges absolutely and A commutes with the deck translations. ∎

**Validation** (`fluct_det κ L ℓ…`, 4D, L = 3; empirical evidence, f64 + Kahan). Per-site Δ log det between sides ℓ → 2ℓ:

| ℓ: 1→2 | 2→4 | 4→8 | 8→16 |
|---|---|---|---|
| κ=1: 7.4e−3 | 9.7e−5 | 3.7e−8 | 5.4e−14 |
| κ=0.1: 3.0e−2 | 6.8e−4 | 7.9e−6 | 1.8e−8 |
| massless control (−Δ alone, zero mode removed): 2.8e−3 | −1.2e−3 | −1.4e−4 | −1.3e−5 |

- The block step is exponential: rate ≈ 1.1 per fine lattice site (REFUTE-corrected; earlier 0.56 was a factor-2 error, ~~0.56~~) at κ = 1.
- The control decays only as a power (~ℓ^{−3.5}).
- Consequence: the power-law (Casimir) volume dependence of the massless theory is **not** produced in the UV steps, whose fluctuation operators are gapped. It is carried down to the coarse level, i.e. into Q̃_0. This is exactly the UV/IR split of T145.

## 2. Induction over levels (scheme; the source lemmas are being extracted)

- Defect at level m: D_m := sup over sites x of the per-site differences between the 2ℓ-torus and the lift of the ℓ-torus in the couplings β_m, α_m, δ_m, the vacuum constants v_m, and the local values of the activities on configurations that agree on a ball of radius side_m/4 around their support.
- Closure properties needed. Each must hold uniformly in volume and with locality:
  - (i) the kernel is a local map with patch radius (J+3)L;
  - (ii) the background-field jets decay exponentially in distance;
  - (iii) Gaussian integration: Satz 37 at flat background, Combes–Thomas otherwise;
  - (iv) the cluster tails: wrapping clusters have cov_B ≥ side_m/(2B+1), so they contribute ≤ γe^{−δ side_m/(2B+1)}/(1−q) per site;
  - (v) readouts (v, δ, α) are per-site averages, and their roots are unique with derivative ≥ η > 0;
  - (vi) the step is Lipschitz in its input data, with constant K uniform in volume.
- Recursion: D_m ≤ C e^{−c side_m} + K·D_{m+1}.
- Since side_{m+1} = L_m side_m ≥ 3 side_m and side_m ≥ 100(B_m+1), we have K e^{−c side_{m+1}} ≤ e^{−c side_m} once side_m ≥ (ln K)/(2c). Hence D_m ≤ 2C e^{−c side_m} for all m, uniformly in N. **[REFUTE: wrong constant — at this threshold D_m ≤ 3C; correct condition K e^{−c(side_{m+1}−side_m)} ≤ 1/2, i.e. side_m ≥ ln(2K)/(c(L_m−1)), uniform in m via L_m→∞ (III-9:558); see Satz 40.]**
- Then |V_m(2ℓ) − 16V_m(ℓ)| ≤ 16(ℓD_m)⁴·2C e^{−cℓD_m}, so ε_UV(ℓ) = Σ_m 32C(ℓD_m)⁴e^{−cℓD_m}. This is a-uniform and dominated by m = 0.
- Status: BEDINGT on (i)–(vi) in local form. The source mapping follows in §3.

## 3. Source mapping of the closure properties (EXTERN, extracted from outline/notes III-1…III-10 with line numbers; agent report 2026-12-05)

| needed | source | uniform in volume | wrap comparison |
|---|---|---|---|
| (i) kernel locality | III-8:318/325, Prop III.8.4(i); patch Λ_{10ρ}; fits: fine side ≥ 100(R_m+1) (III-1:121) | yes | **exact**: identical wherever the 10ρ windows agree, no error term |
| (ii) background jets | III.6.7/6.8 (III-6:166–194): \|∂…A_ij\| ≤ C_k e^{−a_k(dist)}; Combes–Thomas rate r_CT (III-6:399) | yes for derivatives; values not stated (III-6:194) | via derivative decay: inputs that agree on a ball of radius χ give ≤ C e^{−a χ} |
| (iii) Gaussian | window law III.4.3/4.4 (III-4:119/128), ‖C−W⁻¹‖ ≤ Ee^{−b r}; log det = Σ_i(ℓ_i + Σ_n r_{i,n}), ∫\|r_{i,n}\| ≤ Cq^{n+1} (III-4:153); Loom.spinning (lifted matrices only); here also Satz 37 | yes | ℓ_i identical; wrapping paths need n ≳ side/R, so ≤ Cq^{side/R} per site. **Open:** the global term Sh = ½ log det(1+S) (III-4:192) |
| (iv) cluster tails | Ready/Hit_B (III-5:17/52), tail γq^m/(1−q) (III-5:58), deletion III.5.5 | yes | wrapping clusters: cov_B ≥ side/(2B+1) gives ≤ γ e^{−a·side/(2B+1)}/(1−q) (own inference) |
| (v) readouts | v_x = \|Λ\|⁻¹log H_x(1) (III-9:138); sensor V a period-2 stripe that lifts (III-9:343); unique root with slope ≥ ηt²/2 per site (III-9:286/360); δ a single-anchor sum with wrapping supports set to 0 (III-9:404); α without a p index (III-6:225, III-7:419) | yes | α exact; δ identical up to activity differences; v and d via the per-site residual / (ηt²/2) |
| (vi) step Lipschitz | **not present** (only continuity, III-9:122; heat-expansion differences III-8:45; Ramble.billFor III-6:479: germs equal on radius χ give D(1+B)e^{−σχ/2}) | — | **MISSING** |

**Satz 38 (BEDINGT on L1–L7, L9 as EXTERN, and on one missing lemma L8*).**
- **L8* (step locality-Lipschitz).** Take two admissible level-(m+1) inputs on Λ(2ℓ) and Λ(ℓ) whose per-site data (couplings, activities in the construction's norms, on balls of radius side/4 identified via π) differ by ≤ D. Then the level-m outputs, including v, δ and β, differ per site by ≤ K·D + C e^{−c·side_{m}/(2B_m+1)}, with K, C, c uniform in volume.
- Given L8*, the induction of §2 runs at **identical bare coupling**: Δβ_N = 0 exactly.
  - Admissibility of the ℓ-torus history follows from closeness to the 2ℓ-torus history, because the band and norm conditions are open with margin. This needs checking.
  - Result: |Δβ_m| + |Δv_m| + |Δδ_m| ≤ 2C e^{−c ℓD_m/(2B_m+1)}.
  - Hence ε_UV(ℓ) = Σ_m 32C(ℓD_m)⁴ e^{−cℓD_m/(2B_m+1)}. This is a-uniform and dominated by m = 0, so the infinite UV tail is closed. The remaining level-0 coupling offset is b = Δβ_0 ~ e^{−cℓ/(2B_0+1)}.
  - In Q̃_0 this offset costs only 16·|b|·|∂_b log Z_0(ℓ)| ≲ 16ℓ⁴|b|, an a-independent level-0 extensive quantity times an exponentially small factor.
- Why the common bare coupling is necessary (~~BEWIESEN~~ → heuristic remark only, REFUTE: per-volume Δβ ≫ a⁴ not shown; the source only gives sup_p o(log 1/a), III-9:104): the construction tunes per volume (III-1:122, III-9:105). A bare-coupling offset Δ costs Δ·∂_β log Z_a ~ Δ(ℓ/a)⁴, which diverges. With a common bare coupling, by contrast, the differences arise level by level and are e^{−c·side_m}-small at fine levels.
- Condition: the losses 2/(ηt²) ~ β̂/P² and (1+B) must be beaten by e^{−c side/(2B+1)}. This holds for ℓ ≥ ℓ_*(β̄), which is no restriction because the IR seed needs ℓ ≫ 1 anyway.

**State of the UV obligation.**
- Proved here: the Gaussian part (Satz 37) and the induction scheme including the bare-coupling issue.
- Covered by source lemmas in local form: kernel, jets, window law, cluster tails, α, δ.
- Remaining:
  1. **L8***: volume-uniform Lipschitz/locality of one full step. This requires assembling the component estimates through the large-field sectors and the reset.
  2. The global term Sh = ½ log det(1+S).
  3. Admissibility at common bare coupling.

  These three, not a new physical hypothesis, are what closing the UV now requires. OFFEN.

## 4. Satz 39: wrap-locality of global log-det terms (closes item 2 of §3, given the weighted norm)

**Setting.** Let S be an operator on ℓ²(Λ) of a torus Λ with torus distance d and a weight a > 0, satisfying
  ‖S‖_a := sup_x Σ_y |S_xy| e^{a d(x,y)} ≤ q < 1.
Take two tori Λ = Λ(ℓ) and Λ' = Λ(2ℓ) and the covering map π: Λ' → Λ. Fix x' ∈ Λ' with image x. Let r be such that every closed π-path through x of displacement < r lifts to a closed path through x'; for a hypercubic torus, r = side(Λ). Assume that on the ball B_r(x') the entries agree up to η: **[REFUTE: hypothesis on B_r with r = side is unsatisfiable (two lifts of one point in B_r); replace by B_{side/4}(x′), with η measured there.]**
  |S'_{u'v'} − S_{π u', π v'}| ≤ η e^{−a d(u',v')}  for u', v' ∈ B_r(x').

**Claim** (both S, S' with ‖·‖_a ≤ q):
  |[log(1+S')]_{x'x'} − [log(1+S)]_{xx}| ≤ η/(1−q) + 2 e^{−a r/2}·(−log(1−q)).

**Proof.**
1. Expand log(1+S) = Σ_n (−1)^{n+1} S^n/n, which converges since ‖S‖_a ≤ q < 1 dominates the operator norm. The diagonal element [S^n]_{xx} is a sum over closed paths x = z₀ → z₁ → … → z_n = x.
2. Split each path by its maximal distance R from the start.
3. **Paths with R < r/2.** These stay inside the ball. They lift bijectively, because by assumption closed paths of small displacement lift. Lifted paths differ only through the entries. A telescoping estimate gives **[REFUTE: split by R is wrong (short wrap jumps give R<r/2 yet winding ≠ 0); split by total length T = Σd(z_j,z_{j+1}) < side/2 instead, which forces winding 0 and jumps < side/2; telescoping needs two-sided (row+column) weighted norm or symmetric S.]**
   |Π S' − Π S| ≤ Σ_k (Π_{j<k} |S'|)·|S' − S|·(Π_{j>k} |S|),
   summed over paths with weight 1/n: ≤ Σ_n (1/n)·n·η q^{n−1} = η/(1−q) (weighted norm, e^{a d} ≥ 1).
4. **Paths with R ≥ r/2.** These occur in both tori. They reach some point at distance ≥ r/2, and the total weighted length is Σ d(z_j, z_{j+1}) ≥ r/2. Hence
   |Σ_{paths, R ≥ r/2} Π S| ≤ e^{−a r/2} Σ_paths Π |S_{z_j z_{j+1}}| e^{a d(z_j, z_{j+1})} ≤ e^{−a r/2} q^n.
   Summing over n with weight 1/n gives ≤ e^{−ar/2}(−log(1−q)) ≤ e^{−ar/2} q/(1−q), counted once per torus. ∎

**Status.** BEWIESEN as an elementary path estimate.
- Applicability to Sh = ½ log det(1+S) of III-4:192 requires ‖S‖_a < 1 in the weighted row-sum norm. The source states smallness of S and exponential decay of the window covariance (III-4:119); whether the two together give ‖S‖_a ≤ q < 1 for some a > 0 has not been checked against the source: EXTERN/OFFEN.
- If yes, the global Sh term is wrap-local per site with rate a/2, and §3 item 2 is closed.
- Equally, Satz 39 covers per-site log det of every non-translation-invariant fluctuation operator of the form 1 + S. This generalizes Satz 37, which required translation invariance, to background-dependent covariances.

**Validation of Satz 39** (empirical evidence; `compute/ym_barrier/src/bin/wrap_logdet.rs`; run as `cargo build --release --bin wrap_logdet && ./target/release/wrap_logdet`; 2026-12-05).
- Setting: 1D ring, S_xy = 0.08·g(x)g(y)e^{−d}, weight a = 0.5, q ≈ 0.44.
- Prediction (made before the run): with g of period 4, the comparison lifts (η = 0) and |Δ| ≤ 2e^{−aℓ/2}(−log(1−q)), with actual decay ~e^{−ℓ}. The control g of period 5 does not lift (η > 0), so Δ does not decay.
- Result, positive case: 2.8e−6, 4.0e−8, 1.2e−9, 5.5e−13 and 2e−16 for ℓ = 8, 12, 16, 24, 32. The bound holds throughout.
- Result, control: Δ stays at ~1e−4 to 6e−4, and it violates the η = 0 bound at ℓ = 48 (expected).
- Conclusion: the decay comes from local agreement (η), not from volume as such. This is the but-for control.

## 5. Satz 39′: variant with operator norm only (applies to the source exactly)

Source (III-4:146–153, Prop. III.4.5, EXTERN, statement read):
- The hypothesis is ‖S‖ ≤ q < 1 in the **operator norm**, with S = A·A_𝒲 − 1. Here A_𝒲 is the column-wise windowed inverse: column j is the inverse of A|_{𝒲_j}, extended by zero.
- Sh = ½ log det(1+S) = ½ Σ_i Σ_n (−1)^n (S^{n+1})_ii/(n+1).
- Hence S has **finite range** R_S ≤ range(A) + diam(𝒲). This is structural, by construction.

**Satz 39′.** Let S, S′ have finite range R_S and ‖S‖, ‖S′‖ ≤ q < 1 in the operator norm. Let r be as in Satz 39, and let ‖(S′ − S∘π)|_{B_r(x′)}‖ ≤ η. Then
  |[log(1+S′)]_{x′x′} − [log(1+S)]_{xx}| ≤ η/(1−q) + 2 q^{N}/(N(1−q)),  with N = ⌈r/(2R_S)⌉.

**Proof.**
1. For n < N, [S^n]_{xx} contains only paths within B_{nR_S}(x) ⊂ B_{r/2}. These lift. Then |[S′^n − S^n]_{xx}| ≤ ‖S′^n − S^n‖_{loc} ≤ n q^{n−1} η, by telescoping in the operator norm of the restricted operators.
2. For n ≥ N, |[S^n]_{xx}| ≤ ‖S‖^n ≤ q^n, per torus.
3. Summing with weight 1/n gives the claim. ∎

**Status and consequences.**
- Satz 39′ is BEWIESEN and needs only hypotheses that are present in the source.
- §3 item 2 (the global term Sh) is **closed**, with wrap rate q^{side/(2R_S)}. Taking η = 0 assumes identical local inputs; otherwise η enters the induction of §2 as a K·D term.
- The same argument applies verbatim to r_{i,n}: ∫|r_{i,n}| ≤ Cq^{n+1}, and the paths of r_{i,n} have length ≤ (n+1)·window.
- This replaces the "own inference" for (iii) in §3 with a proof.
- Remaining items: L8*, i.e. assembling the step, and admissibility at common bare coupling.

## 6. Satz 40: reduction of L8* to germ locality relative to the bare action plus Lipschitz bounds in finitely many scalars

**Idea.** At common bare coupling, both tori start from the **same, exactly local** Wilson action at β_N. Then step-to-step Lipschitz in the full input (L8*) is unnecessary.

**Setup.** View each level-m output as a function of two arguments:
- the bare action restricted to a fine-lattice ball, which is identical on both tori as long as the ball does not wrap;
- the finitely many global scalars s_k = (β_k, v_k, δ_k), k > m.

This leaves one function of local data plus a scalar argument.

**Hypotheses.**
- **(G) germ locality, iterated, uniform in volume.** The per-site output of level m equals, up to D_G(1+B)e^{−σχ/2}, a function of (bare action on B_χ(x); s_{>m}). EXTERN-partial: Ramble.billFor (III-6:479) states this for one step and germs. Whether it iterates through all levels with level-independent σ (in level-m units) is not established.
- **(S) scalar Lipschitz.** |∂ output_x / ∂s_k| ≤ K_S per site, uniform in volume and level. OFFEN.
- **(R) root slope.** The reset root has slope ≥ ηt²/2 per site (III-9:286/360, EXTERN). Hence |Δs_m| ≤ (2/ηt²)·(per-site residual).

**Claim.** Set E_k = D_G(1+B)e^{−σ·side_k/4}, with side_k = ℓ·L^{k}/a_0 in level-k lattice units (finer means larger). Let K = (2/ηt²)·K_S. Then, at Δs_N = 0,
  |Δs_m| ≤ c_1 Σ_{k≥m} (1+K)^{k−m} E_k ≤ 2c_1 E_m, as soon as (1+K)·e^{−σℓL^m(L−1)/4} ≤ 1/2.
This holds for ℓ ≥ ℓ_*(K, σ, L), **without** requiring K < 1.

**Proof.**
1. Linear recursion: |Δs_m| ≤ c_1E_m + K Σ_{k>m}|Δs_k|.
2. Unroll it into the geometric series with weight (1+K)^{k−m}.
3. The E_k fall super-exponentially in k (side_k ∝ L^k), so each successive term is at most half the previous one. ∎

**Consequences.**
- §2's demand that K·e^{−c(side_{m+1}−side_m)} < ½ is met for ℓ ≥ ℓ_*. A K ≥ 1 does no harm.
- ε_UV(ℓ) = Σ_m 32(ℓD_m)⁴·2c_1E_m, which is dominated by m = 0 and is a-uniform.
- Remaining obligations, sharper than L8*:
  - (G-iter): germ locality iterates through all levels;
  - (S): scalar Lipschitz, per site and uniform;
  - admissibility of the ℓ-torus history at β_N(2ℓ). It follows from (G) + (S) by perturbing the 2ℓ history by 2c_1E_m, provided the band conditions have positive margin. The margin is to be read off III-9.
- Status: the implication is BEWIESEN. (G-iter) is EXTERN-partial; (S) and the margin are OFFEN.

## 7. Admissibility and (S): what the source provides (EXTERN, III-9 read)

- **Band margin (closed modulo EXTERN).** The band is 𝔅_m = [β̂_m/2, 2β̂_m] (III-9:67). The source states β_m = β̄ + κs_m + o(s_m) **uniformly in cutoff and volume** (III-9:560), with β̂_m = β̄ + κs_m. Hence for β̄ ≥ β̄_0 the 2ℓ history lies in [β̂_m(1−θ), β̂_m(1+θ)] with θ < 1/2, a margin of ≥ (½ − θ)β̂_m. A perturbation of 2c_1E_m therefore does not leave the band.
- **Remaining part of admissibility: OFFEN.** Do the numerical/recipe conditions have margin?
  - H^E ≤ c_mε_m/4 has margin factor 4 (III-9:160).
  - Validity with (ε_m, ε̃_m) and the forced bound e^{−gM²}: margin not read off. Next probe: `grep -n "c_m\|ε_m/" III-9.md III-10.md`, to see whether each threshold is reached with a constant factor of slack.
- **Hard masks and (S).** The source stresses continuity, not Lipschitz, because of hard configuration masks (III-9:556).
  - The masks depend on the thresholds t_m = β̂_m^{−1/2}M_m, i.e. on the **reference** coupling. That is identical on both tori and does not depend on the actual β_k.
  - The actual β_k enters through Boltzmann factors e^{−β_k S}, which are smooth in β. Per site, ∂_β of a polymer activity is bounded by the local action within the mask, ≤ t_k²·|X|.
  - (S) is therefore a **Vermutung** with plausible K_S ~ t² Σ_X|X|b_X. It is not proved: the reorganization/recipe (clip, II-forced) could add non-smooth dependence on β.
  - Next probe: `grep -n -i "clip\|recipe" III-9.md | head`. Check whether the clip depends on β_k or only on β̂_k.
- **Clip probe (performed).**
  - Clipped density φ_s(r) = αr²/2 for r ≤ s, and λsr above. The threshold s is t (fine) or t_c(x) (coarse) (III-10:52–56). The constants (α, λ, ρ) are fixed per stage (III-10:31). t_m comes from β̂_m (III-9:67).
  - Clip and masks therefore depend **only on reference data**, which is identical on both tori, and not on the actual β_k. This supports (S).
  - Still open for (S): the source's one-step comparison (H04, III-10:162) assumes only continuous curves. A derivative bound in β_k of the forced/logarithmic letters must be shown separately; that is the remaining analytic task.

## 8. REFUTE (fresh-context refuter, 2026-12-05) and corrections

| Claim | Verdict | Correction |
|---|---|---|
| Satz 37 | confirmed (0.85) | none; flat background only |
| Satz 39 | prototype (0.75) | **Satz 39 (corrected):** hypothesis on B_{side/4}(x′); split paths by total length T; two-sided weighted norm ‖S‖_a = max(sup row, sup column) ≤ q. With these changes the claimed bound η/(1−q) + 2e^{−a·side/2}(−log(1−q)) holds (paths with T < side/2 lift bijectively, tail as before). BEWIESEN in the corrected form. |
| Satz 39′ | not refuted; refinement | needs strict B_{<side/2} for π to be injective. Satisfied with N = ⌈side/(4R_S)⌉ in place of ⌈r/(2R_S)⌉. |
| §2 induction | prototype | constant corrected inline (line 41); Satz 40 is the valid form |
| Satz 38 | research (0.5) | Δβ_N = 0 is trivial. Admissibility "open with margin" is **unsupported**: shooting does not keep histories away from band edges (III-9:288/104), and o(s_m) gives no quantitative margin at small m, where the m = 0 term dominates. "Necessary" is downgraded to a remark. |
| §7 band margin | **withdrawn**: ~~closed modulo EXTERN~~ | still OFFEN; needs a quantitative margin at small m, or a separate treatment of finitely many coarse levels |
| Numerics | reproduced exactly | wrap_logdet tests only the η = 0 case of the corrected statement; the η term is untested |

**Consequence for the UV obligation.**
- Proved: the Gaussian part (Satz 37), global log-det terms (39 corrected, 39′), and the implication Satz 40.
- OFFEN:
  - (G-iter);
  - (S), the β-derivative of the forced/log letters;
  - admissibility of the ℓ-history at common bare coupling with a quantitative margin.
- A possible way around admissibility: handle only the levels m ≥ m_0 at common bare coupling, where o(s_m)/s_m is small enough; treat the finitely many coarse levels m < m_0 as part of the IR problem. This is the split the owner asked for (UV tail vs. finitely many coarse levels). Next probe: an explicit form of the o(s_m) remainder in III-9 (`grep -n "o(s_m)\|remainder" III-9.md`).

## 9. Admissibility reduced to the coupling band (source read: III-9:124–144, 170, 226)

**Source (EXTERN, read).**
- The reset step (III-9:138–142) holds for **every** admissible input whose coupling lies in 𝔅_{m+1}, given the numerical conditions (P)/(I). The output is then automatically admissible, and |β_m − β_{m+1} − α_{N,m}| ≤ r_m ≤ 1 (III-9:226).
- The recipe and numerical conditions depend on stage and reference data (ε_m, t_m, η_{J_m}, c_m, r_m), not on the actual history.
- Consequence: **admissibility of the ℓ-history reduces exactly to "every coupling β_m(ℓ) lies in 𝔅_m".** No further margin in the recipe thresholds is needed. This settles the §7 question about the recipe-threshold margin.

**Reduction (BEWIESEN as an implication, given (G-iter), (S) and Satz 40).**
- Assumption (A′): shooting yields a bare coupling β_N for the 2ℓ torus with all β_m(2ℓ) in the **shrunk band** 𝔅′_m = [0.6β̂_m, 1.9β̂_m].
- Under (A′), |β_m(ℓ) − β_m(2ℓ)| ≤ 2c_1E_m ≤ 0.1β̂_m for ℓ ≥ ℓ_*. So β_m(ℓ) ∈ 𝔅_m, and the ℓ-history at the same bare coupling is a valid history of the construction.
- The coarsest coupling of the ℓ torus then deviates from the prescribed value by ≤ 2c_1E_0. That enters Q̃_0 as the level-0 offset b (§3, Satz 38).

**(A′): Vermutung.**
- Why plausible: the source's shooting argument rests on β_m = β̂_m + o(s_m) uniformly (III-9:560), and β̂_m ≥ β̄ is large. A band that is a constant factor narrower should be reachable by the same argument with a larger β̄_0.
- Not checked: the shooting proof (III-9, Lemma 4.20) for this change of band. Next probe: `grep -n "Lemma 4.20" -A30 III-9.md`. Check whether it uses only the band ratios (1/2, 2) and o(s_m).

**State of the UV obligation after REFUTE + §9.** Three OFFEN items remain, all analytic properties of the source construction, none a physical hypothesis:
1. (G-iter): germ locality through all levels;
2. (S): β-derivative bounds of the forced/log letters;
3. (A′): shooting in the shrunk band.

## 10. (A′) from Lemma 4.20/4.21 of the source (III-9:496–520, read)

**Source (EXTERN).**
- Lemma 4.20 (shooting) works with arbitrary target windows [φ_m, ψ_m]. The only condition is Lemma 4.19: at the interval ends the output couplings over- or undershoot. It ends with β_{N,p,0} = β̄.
- Lemma 4.21 is **quantitative**: |β_{N,p,i} − β̂_i| ≤ Σ_{k=1}^{i} ω_{J_k}, uniformly in N and p.

**Satz 41 (BEDINGT only on Lemma 4.19/4.20 as EXTERN; replaces an earlier draft that needed (Ω) and Lemma 4.21).**
- Lemma 4.19 (III-9:487) fixes the shooting windows φ_m = β̄ + (κ/2)s_m and ψ_m = β̄ + 2κs_m.
- Lemma 4.20 places every history in [φ_m, ψ_m].
- Distance to the band 𝔅_m = [(β̄+κs_m)/2, 2β̄+2κs_m]:
  - lower edge: φ_m − β̂_m/2 = β̄/2;
  - upper edge: 2β̂_m − ψ_m = β̄.
- **Margin ≥ β̄/2, uniformly in m, N and p.** It is quantitative, and it also holds at small m. At m = 0 the window is the single point β̄.
- Hence, for ℓ ≥ ℓ_* with 2c_1E_m ≤ β̄/2 for all m (enough at m = 0, since E_m falls in m), the ℓ-history at the bare coupling of the 2ℓ trail stays in 𝔅_m. By §9 it is then admissible.
- (A′) and (Ω) are **not needed**; the earlier draft is withdrawn.
- Status: BEWIESEN as an implication; the hypotheses are EXTERN (Lemma 4.19/4.20 statements read).

**Result for the UV obligation.**
- With §9 + Satz 41, the ℓ-history at common bare coupling is a valid history of the construction. The coarsest coupling deviates by ≤ 2c_1E_0.
- Remaining OFFEN:
  - (G-iter): germ locality through all levels;
  - (S): β-derivative bounds of the forced/log letters.
- (A′) is replaced by Satz 41 (margin β̄/2 from the shooting windows); admissibility is closed modulo EXTERN.

## 11. Satz 42: owner decomposition v = v^lokal + v^Rest plus Lipschitz from KP (closes the polymer part of (G-iter)/L8*)

**Setting.**
- Hard-core polymer gas on a torus Λ: polymers are connected sets Y, with complex activities w(Y). Write log Z = Σ_x f_x with f_x = Σ_{𝒳: x ∈ supp 𝒳} φ^T(𝒳) Π_{Y∈𝒳} w(Y) / |supp 𝒳|, where supp = ∪Y.
- Norm: ‖w‖ := sup_x Σ_{Y∋x} |w(Y)| e^{(κ₀+κ)|Y|}.
- **KP input (EXTERN: Kotecký–Preiss 1986 / Ueltschi 2004, standard; primary source not read here).** If ‖w‖ ≤ κ₀, then Σ_{𝒳: supp∋x} |φ^T Π w| e^{κ|supp 𝒳|} ≤ κ₀. This is Ueltschi's criterion with a(Y) = κ₀|Y|, d(Y) = κ|Y|, applied with X = {x}. In the source it corresponds to "Ready(w;a,γ,δ,q)" (III-5:17/58).

**Claim (a): wrap part, the owner's bound.**
- Assumptions: ‖w‖, ‖w′‖ ≤ κ₀ on Λ(ℓ) and Λ(2ℓ). Polymers with diameter < side/2 have identical activities under π (exact lifting of the local weights).
- Per site: |f′_{x′} − f_x| ≤ 2κ₀ e^{−κ·side/2}.
- Summed: |log Z(2ℓ) − 16 log Z(ℓ)| ≤ |Λ(2ℓ)|·2κ₀e^{−κ·side/2} = 32ℓ⁴·κ₀·e^{−κ·side/2}.
- This is exactly the owner's boxed bound with A = κ₀, r(L) = side/2.

**Claim (b): Lipschitz, uniform in volume.** If ‖w‖, ‖w′‖ ≤ κ₀/2 on the **same** torus and ‖w′ − w‖ ≤ η ≤ κ₀/4, then |f_x(w′) − f_x(w)| ≤ 4η for all x.

**Proof.**
- (a) A cluster 𝒳 whose union contains x and has < side/2 sites lies in a ball of radius < side/2. It does not wrap, it lifts bijectively, and its term is identical; φ^T depends only on the overlap graph, which is preserved by π on balls. Every other cluster has |supp| ≥ side/2 and contributes ≤ e^{−κ side/2}·κ₀, once per torus.
- (b) Set w_t = w + t(w′ − w), t ∈ ℂ, |t| ≤ R := κ₀/(2η) ≥ 2. Then ‖w_t‖ ≤ κ₀, so the cluster series for f_x(t) converges uniformly; f_x is analytic in t with |f_x| ≤ κ₀. By Cauchy, |f_x′(s)| ≤ κ₀/(R − |s|). Integrating over [0,1] gives ≤ κ₀ log(R/(R−1)) ≤ κ₀/(R−1) ≤ 2κ₀/R = 4η. ∎

**Status.** BEWIESEN modulo the KP theorem (EXTERN, standard).

**Consequence.** Every per-site quantity of the construction that is a polymer-gas free energy has two properties: it is wrap-local (a), and it is volume-uniformly Lipschitz in the activities (b). This covers:
- the cluster expansion of III.5;
- v_x = |Λ|⁻¹log H_x(1), as soon as H_x(1) is a polymer gas, so that log H_x(1) = Σ_y f_y. Then v_x = |Λ|⁻¹Σ_y f_y is an **average of local terms**, and (a) gives |v(2ℓ) − v(ℓ)| ≤ 2κ₀e^{−κ side/2}. This closes the global-reset objection L6, given the polymer representation of H_x(1).

**Remaining for L8*.** The map (level-(m+1) data) ↦ (level-m activities) **before** the cluster expansion:
- Structurally this is an integral of fixed products of activities with **fixed** masks (fixed addresses, III-9:128) and Gaussian measures. It is therefore multilinear or power-series in the input activities, hence Lipschitz with constants of the form product of norms. The covariances are wrap-local by Satz 37/39′. β enters smoothly via e^{−βS}, and the masks do not depend on β (§7).
- That this structure holds for the forced/log letters is to be checked in the source; EXTERN-OFFEN. This is the last analytic link of (S)/(G-iter).

**Validation of Satz 42** (empirical evidence). Source: `compute/ym_barrier/src/bin/kp_wrap.rs`; run with `cargo build --release --bin kp_wrap && ./target/release/kp_wrap`; date 2026-12-05.
- Model: 1D hard-core interval gas, w_k = 0.02e^{−2k}, computed exactly. κ₀ = 0.1 and κ = 1.278 by bisection, with ‖w‖ = κ₀/2.
- Prediction (stated before the run): (a) holds with exponential decay; (b) |Δf| ≤ 4η, and should hold with clear slack.
- (a): |d| = 5.4e−9 at N = 8 against the bound 1.9e−2. From N ≥ 16 the result sits on the f64 rounding floor (~1e−15).
  - The single "ok = false" at N = 64 is a **precision artifact**: the bound 4.5e−17 lies below the resolution for log Z ~ 0.3. It is not a counterexample.
  - The actual rate is far better than the KP rate; the bound is conservative.
- (b): |Δf| = 3.1e−4, 3.1e−5 and 3.1e−6 against 4η = 2e−2, 2e−3 and 2e−4. The relation is linear in η, with slack ~64.
- Restriction: there is no η ≠ 0 wrap test here and no non-translation-invariant activity. That is open. The 1D model is only a sanity check, not a YM check.

## 12. Readouts and (S) via complexification (source III-9:153/164/184, III-10:150–162 read)

**Readouts are local sums (EXTERN statement, conclusion my own).**
- v_x = τ_x − |Λ_m|⁻¹ Σ_i E_{x,i}(1) (III-9:164). The E_{x,i} are anchored regular activities, so the second term is an **average of local terms** and is wrap-local by Satz 42(a) (rate e^{−κ side/2}). The global objection L6 is settled for this part, without needing a polymer form of H_x(1).
- τ_x is the vacuum constant of the early presentation. Per site it is a sum of the κ(p) pieces of III-4: rent_o, far, I and Sh are ε-small sums of local terms (Lemma 4.19). By Satz 37/39′/42(a) these are wrap-local.
- δ_x is single-anchor (Lemma 4.12) and β is p-independent (α), so both are wrap-local.

**Structure of the step (EXTERN, III-10:150–152, III-9:184).**
- Forced activities are e^{−β·charge(D,U)}, one per large-field component D.
- The **fused gas** groups forced activities and the factors e^{ℓ_i} − 1 (ℓ_i the log-letters) into connected clusters, so it is a hard-core polymer gas. Satz 42 applies to it directly: (a) wrap-locality and (b) Lipschitz in the activities.

**Satz 43 ((S) from complexification). BEDINGT on (C).**
- (C): all per-site norm bounds of one step hold for complex couplings β_k ∈ D_k := {|β − β_k| ≤ θβ̂_k}, with constants worse by at most a factor 2.
- Then |∂_{β_k} output_x| ≤ 2M_x/(θβ̂_k) (Cauchy), where M_x is the per-site bound. That is (S) with K_S = O(1/(θβ̂)), uniform in volume. With this, Satz 40 closes L8*.
- Partial proof of (C), BEWIESEN for these factors:
  - Forced activities: |e^{−β charge}| = e^{−Re β·charge} ≤ e^{−(1−θ)β_k·charge}. The bound is kept with g → (1−θ)g.
  - Boltzmann factors e^{−β′𝒦(U)}: same, |·| = e^{−Re β′ 𝒦}.
  - Masks and clips depend only on reference data (§7), so they are unaffected.
- OFFEN within (C):
  - the Gaussian sector: whether covariances/precisions W, C, K_F depend on β, or are β-free after rescaling z = √β·field;
  - the log-letters ℓ_i under complex β: ‖S‖ ≤ q must remain < 1.
  - Next probe: `grep -n "W=\|K_F\|precision" III-4.md | head`.

**State of the UV wrap-locality obligation (all pieces).**

| Component | Status |
|---|---|
| Gaussian covariance / log det, flat | BEWIESEN (S37) |
| global log-det (Sh, r_{i,n}) | BEWIESEN (S39 corr., S39′) with the source hypotheses of Prop III.4.5 |
| cluster/fused gas, wrap + Lipschitz | BEWIESEN mod KP (S42) |
| readouts v, δ, α, τ | wrap-local (S42a + source structure) |
| kernel | exact (L1, EXTERN) |
| common bare coupling, admissibility | BEWIESEN mod EXTERN (S41) |
| level recursion with K ≥ 1 | BEWIESEN (S40) |
| (S) β-Lipschitz | BEDINGT on (C); (C) proved for forced/Boltzmann factors, OFFEN for the Gaussian sector and log-letters |
| background minimizer (L2) | derivative decay EXTERN; per-site value comparison via Combes–Thomas jets, not separately checked |

ε_UV(ℓ) = Σ_m 32(ℓD_m)⁴·2c₁E_m with E_m ~ e^{−κ_m side_m/2}, dominated by m = 0 and uniform in a, as soon as (C) holds.

## 13. (C) and (S) in the Gaussian sector: β enters only through explicit scalars (source III-4:41/167/179/181 read)

**Source (EXTERN).**
- The precision is W = MᵀM, the Gram matrix of the move (III-4:41). K_F is the flat kinetic precision (Gram matrix of the move at V = 1, III-4:167).
- Neither definition contains β, so the log-letters ℓ_i, sect_e, I and Sh are **β-independent**, and ‖S‖ ≤ q is unaffected by β.
- β enters the Gaussian sector **only** through spare(β) = (2πg²)^{dim g/2} J_sc, the normalization per link (III-4:179), and through pref(β).
- κ(p) = −|𝓕_A| log spare(β) + Σ sect_e + I + Sh (III-4:186).

**Consequence (BEWIESEN, given g² ∝ 1/β and β-free J_sc and pref, which are to be checked).**
- ∂_β κ(p) = −|𝓕_A|·∂_β log spare = +|𝓕_A|·dim g/(2β).
- Per site this is ≤ (dim g/(2β))·(density of forest links in the large-field region).
- That density is a polymer-weighted quantity under the forced activities e^{−β charge} (bound ẽ_m, III-9:90). Hence |∂_β κ_x| ≤ dim g·ẽ_m/β per site, uniform in volume.
- This is (S) for the Gaussian sector, without complexification. Together with Satz 43 (forced/Boltzmann factors), (S) is **closed modulo two points**:
  1. β-freeness of J_sc, pref and the noise/teller kernel. Probe: `grep -n "J_{\\rm sc}\|pref" III-4.md`.
  2. The β-dependence of the background minimizer (L2). The classical action is β·𝒦: the minimizer is β-independent at fixed V, because β is an overall factor. This is an inference, not checked.

**UV conclusion of this cycle.**
- Wrap-locality is reduced, in all components, to proved statements (S37, S39 corr., S39′, S40, S41, S42) plus statement-level EXTERN source lemmas.
- Open checks remaining:
  - (i) β-freeness of J_sc, pref and the teller;
  - (ii) β-independence of the background;
  - (iii) iteration of germ locality (G-iter). With S42(b) + S43, (G-iter) reduces to the S40 recursion: Lipschitz in activities (S42b) and in β (S43/§13) together give exactly L8* for the fused gas.
- No physical hypothesis remains in the UV part. Next: a fresh-context refuter on §§11–13, then the IR level-0 inequality.
- Probe (i) performed: J_sc is the scale constant of the Haar chart (III-4:339/343), geometric and **β-free**. pref(β) appears as a positive constant factor of the Gaussian integral (III-4:104/353). Whether log pref is extensive (per link) or a sector constant, and what its β-dependence is, remains open. Next probe: `grep -n "pref(\\\\beta)\\s*=" III-*.md`.

## 14. Owner proposal (analytic shooting family III.13.7 + recursion E_0 ≤ ΣR_jΠK_i): check and closure

**14.1 Source III.13.7 (EXTERN, III-13:151–169, 359–365, 385 read).**
- For |s| < r_* (r_* depends only on the schedule) there is **exactly one** Wilson coupling whose trajectory under the fixed recursion stays in the prescribed bands and reaches β̄ + s at level 0.
- β_m(N,p;s) and the normalized activity readings are holomorphic on |s| < r_*, bounded by 3β̂_m and by soft = rim/8, uniformly in N and p.
- Cauchy on the disc of radius r_*/2 around s gives the owner's bound ‖F^{(k)}(s)‖ ≤ k!M(2/r_*)^k for |s| ≤ r_*/2. BEWIESEN (standard).

**14.2 Identity of the families (not silently identified).**
- III.13 builds the main-theorem family C = C^{𝟎} via the arc. III.9 Lemma 4.20 selects histories by interval shooting with windows [φ_m, ψ_m] (III-9:107: "also gives a selected history").
- Lemma 4.6's uniqueness is relative to the III.13 bands and recursion. That these coincide with the III.9 bands/windows is **not shown**.
- Therefore Satz 41 (margin β̄/2) holds for **III.9 histories**. For the III.13 family the margin of its bands must be read off separately. Next probe: `grep -n "prescribed scalar\|scalar coupling band" III-13.md III-12.md`.
- Consequence: the T145/T146 chain must fix **one** family. Decision: **III.13 family C**, because T130 Theorem A and the continuum limit refer to it. Everything in T146 that relied on III.9-specific statements (Satz 41, §9) must be re-checked against III.13's bands; it is OFFEN until then.

**14.3 Do derivatives along s suffice? No, not on their own (BEWIESEN as a structural statement).**
- Let s_1 solve β_N(N,p_ℓ;s_1) = β_N(N,p_{2ℓ};0), the common bare coupling; this needs |s_1| < r_*. Then exactly:
  log Q(common bare) = log Q(both at s = 0) − 16[log Z_ℓ(s_1) − log Z_ℓ(0)].
- In the second term, ∂_s log Z_ℓ is **extensive in fine sites**: (dβ_N/ds)·⟨−S_W⟩ ~ (ℓ/a)⁴. The normalized readings of III.13.7 do not contain these vacuum constants.
- Hence one needs |s_1| ≪ a⁴. That is precisely the volume difference of the bare couplings at a fixed IR target, so the s-family alone does not remove it.
- What III.13.7 does provide: per-site readings vary along s with bounded derivative, uniformly in N and p. This is useful for the conversion term once |s_1| is small.
- The independent one-step coupling derivative is therefore still needed. 14.4 closes it under (C).

**14.4 Satz 44 (cumulative amplification in the coupling direction is bounded uniformly in N; BEDINGT on (C)).**
- (C) is refined as follows. On small-field supports 𝒦 ≤ t_m² per plaquette, so for complex β with |β − β_k| ≤ θ_m the modulus factor is e^{θ_m 𝒦_X} ≤ e^{θ_m t_m²|X|}. This is absorbed into the polymer weight if θ_m t_m² ≤ κ/2, i.e. **θ_m = κβ̂_m/(2M_m²)**.
- Forced factors with charge ≥ 0 (**to be checked**, refuter question): g → g(1 − θ_m/β_m).
- The reset root d = δ is holomorphic in β by the analytic implicit-function theorem / Rouché, using slope ≥ ηt²/2 > 0.
- Claim: under (C) with factor 2 on the disc,
  |∂_β δ_m| ≤ 2·sup|δ|/θ_m ≤ 2·(c_m/2)β̂_m^{−1/10}e^{−2(log log β̂_m)²}·2M_m²/(κβ̂_m) = (2c_m/κ)·β̂_m^{−11/10},
  because M_m² = e^{2(log log β̂_m)²} cancels exactly (III-9:67/560).
- Hence the coupling component of the amplification is K_{β,m} = 1 + |∂_βδ_m| ≤ 1 + (2c_m/κ)β̂_m^{−11/10}, and
  Π_m K_{β,m} ≤ exp((2 sup c/κ)·Σ_m (β̄ + κ m log 3)^{−11/10}) < ∞, **uniformly in N**,
  provided sup_m c_m < ∞. The source calls c_m "stage-dependent", so this is OFFEN.
- Uses α_{N,m}: p-independent (exact cancellation, L7).

**14.5 Satz 45 (owner recursion, explicit and closed).**
- If E_m ≤ K_m E_{m+1} + R_m with E_N = 0, then E_0 ≤ Σ_{j<N} R_j Π_{i<j} K_i. This is BEWIESEN by induction (owner formula correct).
- With R_j = C_R e^{−σ side_j/4}, side_{j+1} = L_j side_j (L_j ≥ 3) and sup_j K_j ≤ K_*:
  E_0 ≤ 2C_R e^{−σ side_0/4}, uniformly in N, as soon as side_0 ≥ ℓ_* := 4·log(2K_*)/(2σ).
- Proof: term j+1 / term j = K_j e^{−σ(side_{j+1} − side_j)/4} ≤ K_* e^{−σ side_0/2} ≤ ½. ∎
- This needs **no** contraction per level, only K_* < ∞. Components of K_*:
  - coupling: Satz 44 (bounded product);
  - fused gas: Satz 42(b) with Lipschitz constant 4 in the gas norm;
  - pre-expansion map: multilinear with fixed masks, OFFEN (§11).
- ε_UV(ℓ) = Σ_m 32·side_m⁴·E_m ≤ 64C_R Σ_m side_m⁴ e^{−σ side_m/4} ≤ 128C_R side_0⁴ e^{−σ side_0/4} for side_0 ≥ ℓ_*. This is explicit, summable, uniform in a and dominated by the coarsest level. The UV tail is closed once K_* < ∞ and the coarse levels are finite.

**14.6 Prior-art check (as requested).**
- Meurice, arXiv:2612.06189 (Dec 2026), **EXTERN, abstract only**: a conceptual TRG program (convergence of representation sums, analyticity in couplings and sources, transfer matrix, strong-coupling positivity, Fisher zeros). It makes no statement about wrap-locality or Z(2ℓ)/Z(ℓ)¹⁶ along the continuum trajectory. Overlap with our Satz 24 (transfer positivity) and III.13.7 (analyticity). No reuse for the two UV points.
- Bałaban (CMP, 1984–89, UV stability on a fixed torus): **EXTERN, not read** (memory only, no ZITAT). Expected to supply volume-uniform effective-action bounds of the type III.5/III.9. Torus comparisons of the form needed here are not known to me. Next probe: read Bałaban CMP 122 (1989) "Large field renormalization II" for torus-difference statements.

**State.** The UV obligation is closed modulo (C) on the disc θ_m, sup c_m < ∞, charge ≥ 0, the multilinear pre-expansion map, and the III.13 band margin (14.2). All are checkable properties of the source construction; none is a physical hypothesis.

## 15. REFUTE §§9–13 (fresh context, 2026-12-05) and corrections

| Claim | Verdict | Correction / status |
|---|---|---|
| §9 admissibility ⇔ band | prototype (0.7) | d exists by III-9:139 but is unique only without (R) (III-9:144). **Fix:** select d as the unique residual zero; the ℓ-history is then well defined. |
| Satz 41 | confirmed as implication (0.85) | Margins recomputed: β̄/2 and β̄. Needs a decreasing induction from level N that uses S40 at each level; to be written. Holds for **III.9 histories only** (§14.2). |
| Satz 42(a) | prototype (0.6) | (1) The source uses padded adjacency with a (2B+1)⁴ factor (III-9:184, III-10:156). KP and the threshold must carry the range: side/2 → side/(2(2B+1)). (2) In the iteration the activities are not identical. **Fix:** compose (a) on the lifted gas with (b) for the difference: |f′ − f| ≤ 2κ₀e^{−κ side/(2(2B+1))} + 4η. |
| Satz 42(b) | confirmed mod KP (0.85) | — |
| §12 readouts | research | E_{x,i} are level activities, not cluster free energies. They are wrap-local only via (G-iter), not via S42(a) alone. |
| Satz 43 / (C) | research (0.75) | e^{−β charge} occurs only at the Wilson start-up (III-9:184). Intermediate forced activities are RG outputs. The factor is (1−2θ), not (1−θ). H_x > 0 and IVT shooting do not carry over to complex β. |
| §13 "β only via spare/pref" | **kill** (0.9) | ~~β enters the Gaussian sector only through spare(β)~~. Wrong: Λ(p) contains −β𝓔(p) (III-4:180), and Ψ(Y, m + gz) depends on g = β^{−1/2} (III-4:15/86). Only κ(p), W and K_F are β-free; ∂_βκ is correct. The background is ~~β-independent~~; that is unproved, since (β′+α)𝒦 + ℒ + ℰ is not ∝ β (III-9:130). |
| "no physical hypothesis remains in UV" | **kill** (overclaim) | withdrawn. III.9 consists of conditional theorems, and III.10 supplies inputs (III-9:172). |

**Consequences for §14.**
- Satz 44 rests on (C) and is therefore **research**, not BEDINGT-closed.
- Satz 45 (recursion) stays BEWIESEN as an implication. Its K_* < ∞ is open for the activity component (G-iter) and for the coupling component (S).

**New route (source III-9:524/598 read, EXTERN):**
- Lemma 4.22: the **main-theorem history comes from a coupled finite-cutoff fixed-point problem** for all level couplings. It continues analytically to |b| < r_*, uniformly in N and p, and is unique in its class. This is the analytic family of the owner's proposal; it is **not** identical to the Lemma 4.20 histories.
- If the III.13 fixed-point map is a contraction (in a weighted sup norm on the coupling/activity array, uniformly in N and p), the implicit function theorem gives **Lipschitz dependence of the solution on the per-level data**. The data for p_ℓ and p_{2ℓ} differ level by level by wrap terms, which gives (S) and (G-iter) together, as the owner proposed: one shared stability argument.
- The source itself notes that "the analytic existence and comparison estimates underneath remain for III.13" (III-9:598). So this contraction is also only EXTERN-claimed.
- Next probe: III-13 Lemma 4.1–4.4 for the fixed-point map and its contraction constant (`grep -n "fixed-point\|contraction" III-13.md`).

**State of UV (honest).**
- BEWIESEN: S37, S39 (corrected), S39′, S42(b), S45 (implication), Cauchy bound (14.1).
- Prototype / research: S41 (III.9 only), S42(a) (range fix), S43/S44 ((C) open).
- Open:
  - (G-iter) + (S), possibly together via the III.13 fixed-point contraction;
  - the β-dependence of the Gaussian integrand Ψ(Y, m + β^{−1/2}z) per site;
  - the background minimizer.
- **UV not closed.**

## 16. Stability source III.13 §3 / Lemma 4.8 (read) and Satz 46: the owner's shared stability argument

**Source (EXTERN, III-13:210/235/374–381; per III-13:572, "contraction and far-level decay estimates … used as stated", i.e. not fully checked internally).**
1. Shooting is the fixed point of a contraction with rate ½ on coupling sequences, uniformly in N.
2. **Decay of far-UV influence:** the level-m activities depend on the levels above m+v only up to soft^v, with soft = rim/8 < 1, uniformly in N.

**Comparing the boundary conditions (BEWIESEN, structural).** The III.13 contraction fixes level 0 (IR target). A volume comparison under that boundary condition has two effects:
- the bare couplings differ by Δβ_N ~ Σ_m Δδ_m ~ e^{−c side_0};
- the fine levels then carry |V_m(2ℓ) − 16V_m(ℓ)| ~ side_m⁴·Δβ_N·|∂_β v_m|, and the sum over m diverges as a → 0, since side_m = ℓ/a_m.

Hence **only the common-bare comparison works**, which is the owner's demand: Δβ_N = 0 and errors arise from the top down. In that case the far-UV influence (2) is precisely the activity amplification in the owner's recursion.

**Satz 46 (BEDINGT on (D) and (C′)).** Write E_m = (E_m^β, E_m^act) for the per-site differences between the ℓ-history at common bare coupling and the 2ℓ-history at level m.
- **(D):** the soft^v influence bound of III-13 Lemma 4.8.3 holds for **arbitrary** admissible perturbations of the level-(m+1) data on a fixed torus (not only cutoff changes), and for the lift Λ(ℓ) → Λ(2ℓ) up to wrap terms R_m^act ≤ C e^{−σ side_m/(2(2B_m+1))} (S42(a) with the range correction).
- **(C′):** |∂_{β_{m+1}} δ_m| ≤ η_m with Σ_m η_m < ∞, uniformly in N and p. S44 gives η_m = (2c_m/κ)β̂_m^{−11/10} under (C).
- **Recursion:**
  E_m^act ≤ soft·E_{m+1}^act + K_{aβ}·E_{m+1}^β + R_m^act,
  E_m^β ≤ (1+η_m)E_{m+1}^β + K_{δa}·E_{m+1}^act + R_m^β,
  where K_{δa} comes from δ_x being a linear Hessian functional of the activities (Lemma 4.12, single anchor).
- **Claim:** the 2×2 transfer matrices have product norm ≤ K_* := exp(Σ η_m)·(1 + (K_{aβ} + K_{δa})/(1 − soft))², uniformly in N. By Satz 45: E_0 ≤ 2C_R e^{−σ side_0/(2(2B_0+1))} and ε_UV ≤ 128C_R side_0⁴ e^{−σ side_0/(2(2B_0+1))}, once side_0 ≥ ℓ_*(K_*).
- **Proof:** induction over the product of upper-triangular-dominant 2×2 matrices M_m = [[soft, K_{aβ}], [K_{δa}, 1+η_m]]. Conjugate with diag(1, λ), λ = (K_{aβ} + K_{δa})/(1 − soft). The bound then follows from Gershgorin with Π(1 + η_m) ≤ e^{Ση}. ∎ (Elementary; to be checked again by the refuter.)

**UV state after §16.** The two owner obligations (G-iter) and (S) are now **one** recursion (Satz 46). It closes on two clearly delimited source statements:
- (D): III.13 far-UV influence for general perturbations;
- (C′): the summable coupling sensitivity of the reset correction.

Both are EXTERN-claimed or research, not proved. **UV: BEDINGT, not closed.** Next probes:
- the internal proof of Lemma 4.8.3 (Lean `Camp.*`, III-13:383) and whether it is formulated for general data perturbations;
- whether c_m is bounded (III-9:560 says "fixed-stage estimate").

## 17. Summability of the coupling derivatives: owner criterion and a source-intrinsic bound (Satz 50)

**Owner criterion (checked, BEWIESEN).**
- If β̂_m ≥ b + km, then Σ_{m≥0}(b+km)^{−11/10} ≤ b^{−11/10} + ∫₀^∞(b+kt)^{−11/10}dt = b^{−11/10} + 10/(k b^{1/10}). The owner formula is correct.
- With c_m ≤ C(1+m)^α the series converges iff α < 1/10.

**Satz 50 (c_m eliminated via (P); BEDINGT on Satz 44, i.e. on (C)).**
- The pricing condition (P) of the reset theorem (III-9:126) is 2(c_m+1)ε_m ≤ η_{J_m} t_m² r_m. With ε_m = β̂_m^{−11/10} and t_m² = M_m²/β̂_m (III-9:67) this gives the **upper bound**
  c_m ≤ (η_{J_m} r_m/2)·β̂_m^{1/10}·M_m².
- Substituting into S44: |∂_β δ_m| ≤ (2c_m/κ)β̂_m^{−11/10} ≤ (η_{J_m} r_m/κ)·M_m²/β̂_m.
- Hence Σ_m|∂_βδ_m| ≤ (sup_m η_{J_m}/κ)·Σ_m M_m²/β̂_m, with M_m² = e^{2(log log β̂_m)²}.

**Assessment.**
- With merely linear growth β̂_m ~ km the series **diverges**: M² grows slower than any power, but Σ1/m diverges. With the upper bound from (P), the owner's α < 1/10 is therefore *borderline violated* (c_m can be as large as β̂^{1/10}M²).
- It converges, however, as soon as β̂_m ≥ c·m^{1+ε}, for example via log L_m ≥ m², which gives s_m ≥ m³/3.
- The construction allows exactly this choice. All thresholds are "stable under further raising" of the block sizes (III-13 §3, "order of choice"). The gentle-scale condition log L_m = o(s_m) still holds (m²/(m³/3) → 0).
- So summability is **reducible to a choice of schedule**, without any c_m assumption.
- OFFEN:
  - sup_m η_{J_m} < ∞ (sensor constants, Lemma 4.7);
  - (C) from Satz 44 (research);
  - whether the raised schedule leaves the III.13 analyticity data intact (expected, since "stable under raising").

## 18. Correction: family identity (owner objection confirmed) and joint summability (Satz 50′)

**18.1 The source contradicts itself (EXTERN, read).**
- summary.md:449: the **public theorem** (VIII.1, `YangMills.constructed`) uses **one** family assembled from III.9–III.12. **III.13 is an alternative coordinated family.** Its existence statements do not identify it with the public family, and properties of the two "should not be combined without such an identification".
  - III-13:573 agrees: there is no identification of III.13 with III.14.
- Contradicting this:
  - III-9:107/524 call Lemma 4.22 "the history of the main theorem in III.13";
  - VIII-1:260 (Lemma VIII.1.b) uses "the convergence theorem of III.13–III.15" for the UV endpoint.
- VIII.1.a selects the run via III.2 + III.14 (`constructionRun`). III.2.3 shoots by nested intervals on continuous families (III-2:108, 321, `YM/Shoot/`). That is the same type as III.9 Lemma 4.20.

**Decision (replaces §14.2).**
- The public family is the III.2/III.14 run with interval shooting.
- ~~III.13 is the main-theorem family~~ **withdrawn**.
- Consequences:
  - (a) Satz 41 (Lemma 4.19 windows) presumably applies to the public family. **Check:** does III.2.3 use the same windows [β̄ + κs/2, β̄ + 2κs]? Probe: `sed -n 108,150p III-2.md`.
  - (b) The analyticity of III.13.7 / Lemma 4.22 (Cauchy route §14.1, contraction §16) **must not be transferred** to the public family. Satz 46 hypothesis (D) therefore needs either its own proof for the III.2 run or a proved identification of the two families.
  - (c) The internal source conflict (summary versus III-9:107/524, VIII-1:260) is recorded as an anomaly. It is not resolved.

**18.2 Satz 50′ (joint summability of Σ M_m²/β̂_m). BEWIESEN.**
- Source: M_m = e^{(log log β̂_m)²} (III-9:66). M_m is a **function of β̂_m alone**.
- Lemma: for every δ > 0 there is C_δ with M_m² ≤ C_δ β̂_m^δ, since 2(log log x)² = o(log x).
- Claim: if β̂_m ≥ c·m^{1+ε} with ε > 0, then Σ_m M_m²/β̂_m ≤ C_δ c^{−(1−δ)} Σ_m m^{−(1+ε)(1−δ)} < ∞ for δ < ε/(1+ε).
- In the owner's language: M_m = O(m^α) holds for **every** α > 0, because (log log m^{1+ε})²/log m → 0. So the condition ε > 2α can always be met; M_m does not get in the way.
- The schedule log L_m ≥ m² gives s_m ≥ m³/3, i.e. ε = 2.
- Remaining premise: raising the block sizes leaves the other choices of the public III.2 run intact ("stable under raising", III-13 §3). That statement is from III.13; for III.2 it must be read off separately (III-2 "order of choice").
- Satz 50 thereby needs only (C) and sup η_{J_m} < ∞.

**UV status after §18.**
- BEWIESEN: S37, S39 (corrected), S39′, S42(b), S45, S50′.
- Open:
  - (C), the complexification of a step;
  - sup η_{J_m};
  - (D) for the **public** family: the topology-dependent perturbation argument, which should not rely on III.13 analyticity;
  - Bałaban 1989 (not read);
  - the III.2.3 windows.
- **UV not closed.**
- Probe (a) performed: III.2.3 (III-2:108–142) **does not name the windows explicitly**. It states only a band/retention test and the running law |β_{N,p,m} − β̂_m| ≤ εs_m for m ≥ m₀. For the public family, Satz 41 therefore stays **BEDINGT** on the windows of Lemma 4.19/4.20 being used. For small m the margin is not quantitative (refuter objection from §8 applies again).
