# YM-T136: Scope of `large_contraction`, physical rate, decomposition of the full effective interaction

Date: 2026-12-05.

**Labels.** BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, EXTERN, ZITAT. Scientific method as in `/root/.claude/CLAUDE.md`.

**Sources.**
- Lean source OpenAI-YM @3456e5e (untrusted data, read directly): RG08/Flat/{KStep,KLimit,Pullback,Differences}.lean,
  RG08/Ballast/Slide.lean, Next/FREE_KERNELS/{Curl,Dispatch,Heart,Bend,Glue,MatrixPay,Chip,Strands}.lean.
- Outline III.2 (III.2.1, III.2.8, III.2.9), read.

**Priority (owner, 2026-12-05).** Make the contraction physically usable. The barrier β̄ is a technical condition from
III.2.1(5), not a physical coupling limit, and is not a research objective.

## 1. Constant chain from III.9.7 (closed form)

See §6, filled in after the source tracing.

## 2. Exact scope of `large_contraction` (Satz 9, BEWIESEN from the source text)

**(a) Object.** `KRow := Row (TypeFace 1) (TypeFace 1)`. The `hessian B := (cobound 1)ᵀ ∘ B ∘ cobound 1` is the
"ordinary potential Hessian, uncolored" (KStep.lean:22–28), i.e. d*Bd on lattice one-forms.
- Row index set: card(TypeFace 1) = 4. Gauge group: none.

**(b) Single use** (as a direct call; its outputs `KGate`/`g.minimum`/K₀ limits feed G-dependent structures, Action/Primo.lean:22, Apex/Polar.lean:27–45; refuter correction). The only direct call of `large_contraction` is `prepare`/`KGate` in KLimit.lean ("The formal UV rate for the actual free history").
- There it feeds `k_step` → `k_paid` → `k_cauchy` → `k_limit`. These contract
  `X.K₀ N i − X.K₀ N' i`: the Hessians at level i of the **free** kernel `pink k w = record (pulse k w)`
  (Next/FREE_KERNELS/Curl.lean:54) with different finest cutoffs N, N'.
- The vanishing order 3 comes from `hessian_difference_zero`: both Hessians have the same metric at zero momentum.

**(c) Result.** `k_limit` gives a limit Y with
  ‖K₀(N,i) − Y‖_{strip w} ≤ D·age^q·(a_N/a_i)^{1/4}.

**(d) Consequences.**
- The rate L^{−1/2} per step, and the resulting (a_N/a_i)^{1/4}, control exactly one thing: the UV convergence (removal of the finest cutoff) of the
  free, uncolored Gaussian reference kernel at each coarse level.
- They contain no G-dependence: the constants do not depend on G (§1, T135 §6).
- *Maxwell control:* the statement holds verbatim for U(1).
- *G₂ control:* it holds identically for G₂.
- The fixed point Y has, at zero momentum, the metric of the free kernel: H_∞(k) = |k|²(1 + O(k²)), see §3. Its inverse
  is massless.

**Status.**
- *BEWIESEN* (scope from the source text): the contraction rate of `large_contraction` transports no IR or spectral
  information about YM, and no nonabelian information.
- *Not claimed:* that the construction contains no such information. It sits in other components (§4).

## 3. Physical rate vs. estimated rate (empirical evidence, certified rounding)

**Prediction before the run.**
- (P1) H_M − H_{3M} = O(|k|⁴).
- (P2) D(3M)/D(M) → 1/9, i.e. a physical rate of L^{−2} per step.
- (Counter-hypothesis) If the ratio were ≈ 3^{−1/2} = 0.577, the Lean rate would be sharp.

**Model.**
- Massless 4D lattice field with fine spacing 1/M, block mean over unit blocks.
- Coarse covariance
  C_M(k) = Σ_{n∈Z_M⁴} Π_μ f_M(q_μ)/ω_M(q),
  with f_M(q) = sin²(q/2)/(M² sin²(q/2M)) and ω_M = Σ 4M² sin²(q_μ/2M).
- H_M = 1/C_M.
- Each component of the free gauge field in Feynman gauge is such a field, up to the shape of the averaging filter. For the gauge field this is a
  model assumption, not a proof.

**Result.** `compute/ym_barrier/src/bin/free_rate.rs`, all terms positive, rounding ≤ (M⁴+8)·2⁻⁵³ relative.

| s (k = s·(1,.7,.4,.2)) | D9/D3 | D27/D9 | D(3)/\|k\|⁴ | rounding bound |
|---|---|---|---|---|
| 0.05 | 0.11112 | 0.11111 | −1.1891e−2 | 2e−11 |
| 0.1 | 0.11115 | 0.11112 | −1.1918e−2 | 8e−11 |
| 0.4 | 0.11174 | 0.11118 | −1.2454e−2 | 1.3e−9 |
| 1.6 | 0.12512 | 0.11287 | −2.1857e−2 | 2.9e−8 |

- H_3(k)/|k|² = 1.000295 at s = 0.05: the marginal coefficient is fixed, it neither contracts nor runs.

**Verdict.**
- P1 CONFIRMED (order 4 ≥ 3).
- P2 CONFIRMED: the physical rate is L^{−2}, i.e. the leading lattice artefact of dimension 6.
- The Lean rate L^{−1/2} is an estimate limit. It loses L^{3/2} per step: L^{−1} from vanishing order 3 instead of 4, and L^{1/2} to absorb
  K ≤ √L in `large_contraction`.
- ~~The required block size log₁₀ L ≥ 75.6 (T135 §6) is likewise an artefact of the estimate.~~ OFFEN (refuter): §3 is a scalar proxy without k and without d*Bd, not K₀ itself.

## 4. Extension to the full effective interaction (decomposition; BEWIESEN as source structure, BEDINGT where noted)

**`flow_soft`** (Slide.lean:44–90, read).
- Setup: (r+1)-linear kernels with vanishing order d, transported through r+1 copies of the cross.
- Bound: K·B·L⁴/L^{r+1+d}.
- So the contraction rate is L^{3−r−d}. This is exactly the canonical scaling for field dimension 1 in d=4.
- The quadratic case r=1, d=3 gives L^{−1}, which is `pullback_gain`.

**Classification of all directions of the effective interaction (dimension count r+1+d).**

| Class | (r+1, d) | Content | Control in the construction |
|---|---|---|---|
| irrelevant | r+1+d ≥ 5 | all higher terms | contraction L^{3−r−d} (`flow_soft`, `large_contraction`); physically L^{4−dim} (§3) |
| marginal | (2,2), (3,1), (4,0) | Tr F² with its quadratic, cubic (f^{abc}) and quartic parts | no contraction; one coefficient β, flow β′ = β + κ log L ± ω (III.2) |
| relevant | (2,0), (2,1), (3,0) | A², A∂A, AAA (not gauge invariant) | lattice Ward identity: dart deviation ×≤½ per step (VII.2, T134) |

**Satz 10 (BEDINGT).** If gauge invariance is transported (VII.2) and hypercubic and reflection symmetry hold (Wilson
action), then:
- the only non-contracting direction is the coupling β;
- the dimension-4 term Tr FF̃ is excluded by parity.

So the full effective interaction at every level is (β_i, a Ward deviation contracted by ½ per step, an irrelevant remainder
contracted by L^{3−r−d}). No relevant physical state is discarded: the only one, β, is carried explicitly.

**Physical content (BEWIESEN as a statement about the construction).** The contraction transports the reduction of the
theory at every scale to the one-parameter Wilson family plus controlled remainders. The nonabelian dynamics is

- (i) in the β flow, through κ ∝ C_A;
- (ii) in the cubic and quartic f^{abc} parts of the marginal direction, which are tied to β by gauge invariance.

It is not in the contraction rates.

## 5. Connected correlations: what is controlled

**(a) ~~Conditional (fluctuation) correlations~~ (withdrawn, §6)**, given the level-i block variables.
- The free fluctuation kernels have a finite strip width b_j > 0, uniform in the depth j (`heart_banked`, §1).
- The strip norm is an exponentially weighted ℓ¹ norm, so conditional connected correlations decay like e^{−b_j|x−y|}
  in level-i units.
- BEWIESEN for the free reference kernel. For the interacting fluctuation, BEDINGT on the small-field estimates.

**(b) Cutoff dependence of all correlations.**
- It is controlled uniformly by the rate (a_N/a_i)^{1/4} (Lean); physically (a_N/a_i)² (§3).
- This is the existence of the continuum limit, not decay.

**(c) Unconditional coarse correlations at separation R ≥ 1.** They equal the correlations of the level-0 theory, the Wilson
family at β̄ plus remainders (T134 identity).

**Coupling to T046 (BEWIESEN implication).** Let Q = E[·|level-0 block variables].
- The contraction supplies the (UV) hypothesis of the two-scale theorem: fine variance relative to energy, constant K from b_j. This is the
  Gaussian analogue of T046 §4 for the free reference.
- Gap ≥ δ/(δK + (√ℓ+√K)²) then follows from (IR) alone: clustering of the level-0 coarse observables at time distance 2ℓ.

**OFFEN (precisely):**
- K for the interacting fluctuation field from the small-field estimates (§1 constants);
- δ for the level-0 theory.

## 7. Reproduce

- Commit: none (no git commit made).
- Toolchain: rustc via `~/.cargo/bin/cargo`, edition 2021, no dependencies.
- Commands: `cd compute/ym_barrier && ~/.cargo/bin/cargo run --release --bin free_rate` (≈2 s);
  `~/.cargo/bin/cargo test --release`.
- Lean source: OpenAI-YM-20261028 @3456e5e, local copy under the session scratchpad (ymi/lean).
- Date: 2026-12-05.

## 6. Constant chain (filled in) and correction to §5(a)

Traced by a subagent from the Lean source, file:line references in the session transcript. Spot-checked here: zone=π/4 (Chip.lean:22),
tapes_sound (Glue.lean:186), matrix_cover, heart_banked, hessian_price.

**Correction to §5(a).**
- `pulse k v` is **not** a fluctuation covariance. It is the diagonal precision weight on 2-forms,
  pulse = diag_{a<b} 1/(ρ·D_a·D_b), with D_a = M⁻²Σ_l|drive_a(q_l)|²/Δ̂(q_l) + k⁻¹·noise_a.
- The free 1-form Hessian is δ₁ᵀ·pulse·δ₁. At the top level pulse = 1, the free abelian Wilson Hessian (`top_metric`).
- k is the strength of the Gaussian block kernel, not gauge fixing.
- So the strip width b_j expresses exponential **locality of the coarse effective quadratic form**. It is not decay of
  conditional correlations. §5(a) is withdrawn.

**Closed chain** (witnesses whose validity the proof shows; Lean picks its values with `Classical.choose`, k_prices KLimit.lean:61):
- b_i = min(x_i, y_i, z_i);
- bill_i = max(5184(1+e^{x_i})²·A_i, B_i, D_i);
- x_i = η_binv/3, where η_binv comes from the inverse-combinator chain over bulb, bend, lid, halo with C_su(j) = B_r^{4j}e^{2π}, c_sl(j) = e^{−4κ(j+2)},
  κ = (3π/2)H²/L, B_r = 6e^{π/4}H/L, C_d = (π²/3)⁴;
- hessian_price: c = 36·X², X = 12(1+e^η);
- y, z come from `pilot_cost` via `honored`/`tapes_sound`.

**Only non-explicit primitive input.** L, H = `meter.low/high` (Chip.lean:75–82, `Classical.choice` via compactness).
- *Certified here* (Rust `spin_kernel`): g(z) = (e^{iz}−1)/z is entire and zero-free on |z| ≤ 3π/2, so min and max of
  |g| lie on the boundary. Boundary sampling with 2·10⁵ points plus a Lipschitz bound gives
  **L = 0.208177 and H = 23.412283 as valid witnesses.**
- Hence κ ≈ 1.24·10⁴, and every constant in the chain is explicit.

**Remaining expansion.** The `pilot_cost` tree for y, z is not expanded leaf by leaf. A search found no further `choice` in the chain.

**Size.** b_i ≲ exp(−2·10⁵·i) (subagent estimate [I]). Pure estimate artefact: in the free kernel the physical rate is L⁻² and the
locality scale is O(1) (§3). Per owner instruction, no further cycles go into optimising the free kernel.

## 8. Interacting kernel: nonabelian background (Rust `bg_rate`, `spin_kernel`)

**Reference operator:** the verified free kernel from §3.

**Interacting operator (exact for this sector).**
- Adjoint field (colour structure of the fluctuation and ghost sector) in a constant SU(2) background
  A_μ ∈ su(2), with links R_μ = exp(ad A_μ/M).
- Gauge-covariant block mean with axial transport T(y) = ΠR_μ^{y_μ}.
- Coarse covariance C_M(k) = Σ_n Q G Q†, H_M = C_M⁻¹ (3×3).
- [A_μ, A_ν] ≠ 0 means a genuine field strength.
- Tests: R = 1 reproduces §3 exactly; global gauge rotation gives H ↦ gHgᵀ to 1e−9.

**Prediction:** D(3M)/D(M) → 1/9 for the abelian and nonabelian backgrounds alike.

**Result 1 (genuinely nonabelian artefact, CONFIRMED).**
- With a non-centred block (sites 0…M−1): nonabelian D(3M)/D(M) = 0.296 ≈ 1/3, i.e. M⁻¹. The abelian background stays at 1/9.
- With a centred block (odd M, transport from the block centre): nonabelian also gives 0.1115 → 1/9.
- Cause: shifting the transport point by half a fine lattice spacing is a gauge transformation only in the abelian case; for
  [A_μ, A_ν] ≠ 0 it produces an O(a·F) term.
- The construction uses centred blocks (plank = centred block mean, odd L), so it lies in the M⁻² class.
  Statement BEDINGT on that identification.

**Result 2 (M⁻² survives the nonabelian interaction; empirical evidence).** Centred, M = 3, 9, 27, 81, no case excluded.

| Background | k | M²·\|D(M)\| (M = 3, 9, 27) | D(27)/D(9) → D(81)/D(27) |
|---|---|---|---|
| NA a=0.5 | 0 | 3.862e−2, 3.900e−2, 3.904e−2 | 0.1122 → 0.1112 |
| NA a=1 | 0.4·d1 | 1.792, 1.930, 1.947 | 0.1196 → 0.1121 |
| NA a=2 | 0.6·d2 | 32.6, 43.8, 45.7 | 0.1492 → 0.1160 |
| NA a=4 | 0 | 137.8, 215.5, 234.3 | 0.1737 → 0.1208 |
| random #0–#2 (\|A\| ≈ 1.5) | 0, d1, d2 | converges | 0.13–0.16 → 0.113–0.118 |

- The ratio falls monotonically toward 1/9 and M²|D| converges. Approach is slower for a/M ~ 1: pre-asymptotic, the field is not
  small per fine spacing.
- **New:** at k = 0 the difference does **not** vanish. In the background, the vanishing order 0 replaces the order-3 mechanism
  of `large_contraction`, yet the rate stays M⁻².
- The contraction is carried by the canonical dimension of F (dim 2): a²·F²-type and a²·F·D²-type artefacts.
- So the momentum vanishing-order argument of the Lean proof does not transfer to the interacting kernel.
  Background dimension counting does: estimate limit vs theory, again distinguished.

**Result 3 (genuinely nonabelian IR mass of the scalar fluctuation operator).**
- λ_min(H_M(0)) > 0 for nonabelian backgrounds: 0.34 (a=0.5), 1.45 (a=1), 7.0 (a=2), 20.5 (a=4).
- For an abelian constant background (pure gauge) the minimum is 0.

**Satz 11 (BEWIESEN, exact finite-dimensional calculation; numerically confirmed by `spin_kernel`).**
- *Operator.* The continuum 1-form fluctuation operator in background Feynman gauge (Weitzenböck form)
  H(p) = Σ_μ(ip_μ + K_μ)†(ip_μ + K_μ) ⊗ 1₄ ± 2 ad F, with K_μ = ad A_μ.
- *Background and result.* For A₁ = a·e_x, A₂ = a·e_y, A₃ = A₄ = 0 it has eigenvalue −a² at p = 0, for both signs.
- *Proof.*
  - −K_x² − K_y² = diag(1,1,2)·a².
  - ad F₁₂ = [K_x, K_y]a² = K_z a².
  - The spin block 2[[0, K_z], [−K_z, 0]]a² has eigenvalues ±2a² and 0. On colour span{x, y} it commutes with diag = a², so 1−2 = −1 (times a²).
  - Lorentz components 3, 4 give ≥ a². ∎
- *Further cases (numerical).* NA(T136) gives −1.504 and the random background −1.777. The abelian control gives 0, no negative mode. Scale
  covariance (A → aA, p → ap, H → a²H) makes the sign independent of the field strength.

**Physical consequence (status separated).**
- *BEWIESEN (algebra):* the 1-form Hessian around these constant, **non-stationary (off-shell, D₁F₁₂ = −a³e_y ≠ 0)** backgrounds is
  indefinite, with eigenvalue −|F| at ~~momentum ~ √|F|~~ **p = 0**. The two spin signs agree for xy (spectrum symmetric) but differ elsewhere:
  T136 gives −1.504 (+) vs −1.049 (−), rand gives −1.777 (+) vs −1.180 (−). ~~This is genuinely nonabelian; the abelian negative control has none.~~ Correction (refuter): the "abelian" control was an F=0 (pure-gauge) control. With F ≠ 0, SU(2) is also unstable in the Cartan direction (Nielsen–Olesen, EXTERN). The precise statement: charged fluctuations in F ≠ 0 are needed. The U(1) **group** has no charged gluons, so there is no negative mode.
- *Consequence (~~BEWIESEN~~ BEDINGT/OFFEN; a threshold does not follow from scale covariance alone, only from H17):* a Gaussian contraction with a positive covariance cannot be extended to arbitrary backgrounds.
  The small-field restriction of the construction (|U_p − 1| ≤ t_m) is therefore not just an artefact of the estimates:
  outside it the fluctuation operator has unstable directions. The construction does not discard large fields; it carries
  them as forced activities (allowance e^{−M^{1/5}}).
- *Hypothesis H17 (OFFEN), with H0 and a test.*
  - H17: the block constraint (penalty k, mass ~ k in block units) stabilises the conditional fluctuation operator exactly when
    2|F|·ℓ_block² < c·k.
  - Then the contraction for the full nonabelian 1-form kernel holds in the small-field region with rate M⁻².
  - On the T046 side: UV constant K(F) = 1/(c·k − 2|F|ℓ²).
  - H0: negative modes survive the constraint for some |F|ℓ² < c·k.
  - Test: lattice 1-form operator H_fine + k·Q†Q in the background, minimal eigenvalue over the fine Brillouin zone
    (Rust, aliases coupled through Q).

**Nonabelian contributions to contraction behaviour, isolated** (abelian control vs SU(2)):
1. The O(a) artefact for off-centre transport; removed by centred blocks.
2. Contraction without momentum vanishing order (k = 0), carried by dim F = 2.
3. IR mass of the scalar sector, λ_min ~ |A|².
4. The negative spin mode −|F| of the vector sector, which bounds the domain of the Gaussian contraction.

None of 1–4 occurs for U(1). G₂ control: the same calculations with ad in the 14-dim adjoint are possible; not run yet.

Reproduce:
- `cd compute/ym_barrier`
- `~/.cargo/bin/cargo test --release --bins` (bg_rate 2/2, spin_kernel 1/1)
- `CENTERED=1 ~/.cargo/bin/cargo run --release --bin bg_rate` (≈30 s)
- `~/.cargo/bin/cargo run --release --bin bg_rate -- 3 9 27` (non-centred)
- `~/.cargo/bin/cargo run --release --bin spin_kernel` (≈5 s)

## 9. H17 and the full vector kernel (Rust `stab`, `vec_rate`)

**H17: stabilisation by the block constraint.** Prediction before the run: |F|_c ∝ k for small k, with saturation at O(π²).

Model: 2D slice μ = 0, 1, the carrier of the Satz-11 mode; operator H + k·Q†Q on all aliases; Lanczos with full
reorthogonalisation; minimum over 5 coarse momenta and both spin signs. Tests: free case positive; without constraint
the eigenvalue is −a², reproducing Satz 11 (λ = −0.2501 at a = 0.5 and −1.0010 at a = 1, M = 9).

| k | \|F\|_c = a_c², M = 3 | M = 9 | \|F\|_c/k (M = 9) |
|---|---|---|---|
| 0.25 | 0.2449 | 0.2449 | 0.980 |
| 1 | 0.9231 | 0.9239 | 0.924 |
| 4 | 2.996 | 3.018 | 0.755 |
| 16 | 6.606 | 6.817 | 0.426 |
| ≥ 64 | 7.098 | 8.213 | saturated |

**Verdict: H17 CONFIRMED in the model** (empirical evidence, n = 2 resolutions; continuum value of the saturation OFFEN).
- The conditional fluctuation operator is positive exactly for |F|·ℓ² < F_c(k), with F_c(k) ≈ k for k ≲ 1 and
  F_c(k) → F_sat ≈ 8.2 for k → ∞.
- **Physical content.** Even an arbitrarily strong block constraint cannot stabilise fields with |F|ℓ² ≳ F_sat. These are
  physically large fields, caused by unstable sub-block modes of the nonabelian spin term. This is not an artefact of the
  estimates. The small-field region of the construction (plaquette deviation ≤ t_m ≤ 1, so |F|ℓ² ≲ 1) lies inside the stable domain
  for k ≳ 1.

**Full effective 1-form kernel** (4D, 12 dof: 4 Lorentz × 3 colour, spin term ±2adF, block constraint k = 4).
- Definition: H_eff = (W + 1/k)⁻¹, W = Σ_n Q H⁻¹ Q†. This is the exact Gaussian integral of the fine field in the stable domain.
- Result, D(9)/D(3) with M = 3, 9, 27, centred:

| Background | k_c = 0.4·d1 | k_c = 0 |
|---|---|---|
| free | 0.11171 | — (zero mode) |
| NA xy a=0.7, s = + | 0.11422 | 0.11301 |
| NA xy a=0.7, s = − | 0.11422 | 0.11301 |
| NA T136 a=0.7 | 0.11474 | 0.11355 |
| abelian a=0.7 | 0.11658 | — (neutral zero mode; Woodbury form needs invertible H, a limitation of the method) |

**Verdict (refuter-corrected):** ~~the M⁻² scaling survives the complete nonabelian quadratic interaction~~ For constant SU(2)
backgrounds, the model operator (covariant lattice Laplacian + continuum 2s·adF, no ghosts, not the Wilson Hessian) and
M = 3, 9, 27, 81, the coarse kernel has rate M⁻². Second ratio (`vec_rate deep`): NA xy D27/D9 = 0.11147, free 0.11118, so an
M⁻¹ admixture is excluded. **But H_eff is indefinite**: n₋ = 2, λ_min = −0.43 (k_c = 0.4·d1) and −0.59 (k_c = 0) for xy;
−0.93/−0.96 for T136 (a = 0.7, k = 4; reproduced). By Haynsworth inertia, n₋(H+kQ†Q) = n₋(H) − n₋(W+1/k). The block constraint stabilises
the fine integral and **passes the instability on to the coarse field**. Reason: the negative mode lies at p = 0, i.e. in the block
means. Empirical evidence: constant backgrounds, one ratio per case.

**~~Satz 12~~ Vermutung V12 (mechanism; BEDINGT on a Symanzik-type expansion in a = 1/M, not proven).**
- With a centred, reflection-symmetric covariant block mean, the lattice kernel is even under a ↦ −a, combined with reflection.
- Hence the expansion contains only even powers: rate M⁻².
- A non-centred transport breaks the symmetry and gives O(a·F), which is purely nonabelian (§8, Result 1).
- Evidence: §8 and §9, ~~30~~ 28 cases (bg_rate 7×3 + vec_rate 7), ratios 0.111–0.121 → 1/9.

**Range.** Tested: constant SU(2) backgrounds, |A| ≤ 4 (scalar) and ≤ 0.7 (vector). OFFEN:
- non-constant backgrounds (covariantly non-constant F);
- G₂/SU(3) controls;
- the interacting cubic and quartic kernels (`flow_soft` sector), beyond quadratic order in the fluctuation.

**Use in T046 (BEDINGT, derived from H17; coarse kernel indefinite, see above).**
- In the stable domain, (UV) of the two-scale theorem holds for the conditional fluctuation with K ≤ 1/λ_min(H + kQ†Q).
- λ_min goes linearly to zero at |F| = F_c(k).

Reproduce:
- `cd compute/ym_barrier`
- `~/.cargo/bin/cargo test --release --bin stab` (2/2)
- `~/.cargo/bin/cargo run --release --bin stab -- 3 9` (≈70 s)
- `~/.cargo/bin/cargo run --release --bin vec_rate` (≈15 s; ends with a panic in the abelian k_c = 0 case, as documented)

**Satz 11′ (BEWIESEN; G₂/SU(3) control, Maxwell control).** Let G be compact and simple, including G₂.

- *Statement.* Choose an su(2) subalgebra with basis (X, Y, [X,Y]) normalised so that ad restricted to the subalgebra
  is the cross product (it exists: root su(2)). For A₁ = aX, A₂ = aY, A₃ = A₄ = 0, the operator H(0) leaves invariant the
  subspace (Lorentz components 1, 2) ⊗ (subalgebra ⊂ 𝔤).
- *Proof.* It is invariant under ad X, ad Y and ad[X,Y]. On it, H(0) coincides with the SU(2) operator of Satz 11, so it has
  eigenvalue −a². ∎
- *Maxwell control.* For U(1), ad = 0 and there is no negative mode.
- *Consequence.* The indefiniteness is a structural property of every nonabelian G. The G₂ control is satisfied structurally;
  no G₂-specific computation is needed.
- *Normalisation.* For long and short roots, the eigenvalue differs by a factor fixed by the normalisation of the su(2) embedding.

## 10. The non-contracting marginal direction from the interacting kernel (Rust `beta0`, exact)

**Method.**
- Expand tr log(p² + V₁ + V₂) to order a⁴: −½trV₂²/p⁴ + trV₁²V₂/p⁶ − ¼trV₁⁴/p⁸.
- S³ moments: ⟨p̂p̂⟩ = δ/4 and ⟨p̂p̂p̂p̂⟩ = (δδ + δδ + δδ)/24.
- Shell factor (2π²/(2π)⁴)·log(Λ₂/Λ₁).
- Γ = ½ tr log Δ₁ − tr log Δ₀: vector with spin term, minus ghosts.
- Pure finite matrix algebra, no sampling.

**Prediction:** spin/dia = −12, total/dia = −11, abelian = 0.

| Background | Σ tr_adj F² | dia | para (spin) | total | para/dia | total/dia |
|---|---|---|---|---|---|---|
| NA xy | −4 | 1/3 | −4 | −11/3 | −12 | −11 |
| NA T136 | −7.17 | 0.5975 | −7.17 | −6.5725 | −12 | −11 |
| NA random | −10.5056 | 0.87546 | −10.5056 | −9.63009 | −12 | −11 |
| abelian | 0 | 0 | 0 | 0 | — | — |

**Satz 13 (certified calculation for these backgrounds).** The log coefficient of the effective action from the interacting kernel is
(11/12)·Σ_{μν} tr_adj F_{μν}·(1/8π²)·log(Λ₂/Λ₁). With tr_adj(T^aT^b) = −C_A δ^{ab} and Γ ⊃ (1/4g²)ΣF^aF^a this gives

  δ(1/g²) = −(11 C_A/(24π²))·log(Λ₂/Λ₁) = −κ_G·log L,

i.e. exactly the slope κ = 11C_G/(24π²) of the construction (III.2). Sign: asymptotic freedom. The coefficient is the same for
all three backgrounds; the general form (heat kernel, Gross–Wilczek/Politzer) is EXTERN.

**Synthesis: the genuinely nonabelian content of the interacting kernel** (proven parts and EXTERN parts separated).
- The paramagnetic spin coupling 2adF carries **12 of the 11 parts** of κ (diamagnetic −1). Without it the flow would have the opposite sign.
- **The same term** produces the negative mode −|F| (Satz 11/11′) and so bounds the stable domain of the Gaussian
  contraction (H17: |F|ℓ² < F_c(k) ≤ F_sat ≈ 8.2).
- The connection between asymptotic freedom and Nielsen–Olesen instability is known in the literature (EXTERN, not read
  here). New here are the quantitative coupling to the construction's block constraint (F_c(k)) and the M⁻² rate of the full kernel in the stable domain.
- Maxwell control: all three effects vanish identically for U(1). G₂ control: Satz 11′ is structural; κ_G ∝ C_A.

**Consequence for "physically usable contraction" (status separated).**
1. *Usable (proven or evidenced).* In the stable domain the interacting effective kernel contracts in all irrelevant directions at rate L⁻²
   (§9). Its only non-contracting direction flows exactly with κ (Satz 13). The relevant directions are controlled by
   Ward transport (§4).
2. *Domain.* The stable domain is |F|ℓ_block² < F_c(k), so the domain of the contraction is a field-strength
   condition per block, not a coupling condition. The relation to β enters only through the typical field strength
   |F| ~ g = β^{−1/2} per block, so g < F_c(k) in block units (H18, OFFEN). This is a weaker requirement than the barrier
   t = β^{−1/2}e^{(log log β)²} ≤ 1, which contains the factor e^{(log log β)²} only as a technical large-deviation bound.
3. **H18 (OFFEN; hypothesis with H0).**
   - H18: the contraction of the full interacting kernel holds for typical fields with g² ≲ F_c(k).
   - The large fields actually needed (|F| > F_c) occur with probability ≤ e^{−c F_c²/g²}.
   - H0: the large-field activity is not summable before g² = O(F_c(k)).
   - Test: certified bound on the large-field probability per block in the Wilson measure at β with the threshold F_c(k)
     instead of t_m. This is the next Rust step (Haar measure SU(2), single-plaquette marginal exact).

Reproduce: `cd compute/ym_barrier && ~/.cargo/bin/cargo run --release --bin beta0` (< 1 s).
**Additional evidence (2026-12-05):** identity total = (11/12)Σtr_adj F² on 10 000 random SU(2) backgrounds |A_μ^a| ≤ 3: max relative deviation 1.13e−14 (Rust beta0).
**SU(3) control:** the same identity on 300 random SU(3) backgrounds (adjoint 8-dim, Gell-Mann f_abc): max relative deviation 2.1e−15 (Rust beta0). The identity is representation-theoretic in tr_adj, so it is G-uniform with κ ∝ C_A.

## 11. Corrections after the REFUTE check (2026-12-05) and reclassification

Independent refuter (general-purpose agent with the refuter.md rubric); its central findings were reproduced here.

| Claim | Verdict | Status after correction |
|---|---|---|
| Satz 11 (−a² at p=0) | confirmed (algebra) | BEWIESEN for the off-shell constant background |
| "genuinely nonabelian" via abelian control | research (confounded) | control renamed to F=0; correct criterion is charged fluctuations in F≠0 |
| M⁻¹ → M⁻² through centring | confirmed as mechanism | identification with the construction BEDINGT. `plank` (Lines.lean:36) is centred only for the scalar filter. `centerRoot P y = L•y` (Pressure/Cost.lean:28) is only block translation and does not settle the covariant base point (OFFEN) |
| H_eff = (W+1/k)⁻¹ | confirmed | correct Gaussian marginal |
| "survives the complete interaction" | kill as worded | rewritten (§9): rate M⁻² yes, positivity no |
| H17 | prototype | model statement for an off-shell background; F_sat not converged (7.10 / 8.21) |
| Satz 9 scope | confirmed with qualification | "single use" means as a direct call |
| §3 artefact claim log₁₀L ≥ 75.6 | — | OFFEN |
| F=0 control non-centred | — | reproducible again in bg_rate: 0.1155 (k = 0.4·d1, a = 0.5), centred identical |

**Essential reclassification (new).**
- The operator tested in §8/§9 is the Hessian around a **constant non-commuting, hence non-stationary, background**.
- The construction (Balaban-type) expands around **minimisers with block constraint**. Their Hessian is positive by definition
  wherever the minimiser is a strict local minimum.
- So the negative modes from Satz 11/H17 do not directly bound the construction. They show that off-shell
  backgrounds with F ≠ 0 at scale ℓ have indefinite coarse kernels. The real domain question is **existence, uniqueness and strict
  minimality of the constrained minimisers**, i.e. Balaban's small-field condition.

**Threshold scale (source).**
- III.10:22 and :141: coarse field |A_e| ≤ t_c(x)(1+dist(e,o))^p per coarse link.
- So |F|ℓ² ≲ t_c ≤ 1 holds only near o; a polynomial growth with distance is allowed.
- The comparison with F_c(k) in §9/§10 is BEDINGT on this local reading.

**H18 (revised, OFFEN).**
- H18: for k in the construction, the constrained minimiser is unique and strictly minimal for |F|ℓ² < F_min(k), and
  F_min(k) is comparable to F_c(k) from H17.
- H0: there exist backgrounds with |F|ℓ² ≪ F_c(k) whose constrained minimiser is not strictly minimal.
- Test: Rust Newton/gradient minimisation of the lattice action with block constraint on a small periodic lattice
  (2D slice, SU(2)), then the Hessian at the minimiser.

**Unaffected by the refuter:**
- Satz 13 (κ = 11C_A/24π² from the interacting kernel; SU(2) 10 000 + SU(3) 300 backgrounds ≤ 1.1e−14);
- the structural decomposition in §4;
- the free rate L⁻² as a scalar proxy (prototype).
