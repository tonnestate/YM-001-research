# YM-T193 — Covariant averaging, the Lyapunov–Poincaré combination, and the measure obstruction for small-field control regions

Date: 2026-12-10. Owner mission "YM-T193 Covariant Averaging and Uniform Fine-Field Coercivity".
Reuses: T084 (Gaussian d_*, (f)), T160, T171 (soft blocking), T184 §2 (single-link concentration κ ≤ 6β, mixture), T189, T191, T192. PNP T198 is discussed in §6.

Status overview:
- Def./Lemma 189 BEWIESEN.
- Satz 190 BEWIESEN (known type, see provenance).
- Lemma 191 BEWIESEN.
- Satz 192 BEWIESEN: fixed a, volume → ∞, soft averaging.
- Kor. 193: a → 0 at a fixed block is BEDINGT on the asymptotic-freedom schedule.
- Prop 194: the escape route, OFFEN.
- Refuter: see the end.

## 1. Covariant averaging (task 1)
**Def./Lemma 189 — BEWIESEN.** Identify SU(2) with the unit quaternions S³ ⊂ ℍ. For a coarse link b = (x̄,ȳ) between block centres, let Γ_b be a finite family of fine lattice paths from x̄ to ȳ inside the tube of b. Define:
- q_b(U) := |Γ_b|⁻¹ Σ_{γ∈Γ_b} U(γ) ∈ ℍ;
- A_b(U) := q_b/|q_b| ∈ SU(2), for q_b ≠ 0.

Then:
- (a) **Well defined.** Real linear combinations of SU(2) elements are quaternions, and q/|q| ∈ S³.
- (b) **Gauge covariance.** Under fine gauge transformations g:
  - U(γ) ↦ g_{x̄}U(γ)g_{ȳ}⁻¹ for every γ ∈ Γ_b, since inner vertices cancel. So q_b ↦ g_{x̄}q_bg_{ȳ}⁻¹ and |q_b| is invariant.
  - Hence A_b ↦ g_{x̄}A_bg_{ȳ}⁻¹: covariant under the coarse gauge group at the block centres, and invariant under all fine gauge transformations away from the centres.
  - The singular set {q_b = 0} has Haar measure zero.
- (c) **Maxwell limit.** For U(1), replace ℍ by ℂ: A_b = arg(|Γ_b|⁻¹Σ_γ e^{iΦ_γ}). For U_l = e^{iθ_l} with |θ| small, A_b = |Γ_b|⁻¹Σ_γ∫_γθ + O(|θ|³). This is the linear averaging of line integrals, i.e. the Bałaban/T084 block variable. Non-compact Maxwell: A_b := |Γ_b|⁻¹Σ_γ∫_γA exactly linear.
  - For this, T084 (Gaussian) proves d_* ≥ 2/(ℓ+2a), resting on T084 §2.
  - For SU(2) the same linearisation holds in the Lie algebra: U_l = exp(X_l), A_b = exp(avg_γ Σ_{l∈γ}X_l + O(|X|²)).
- **Soft version (as in T171, but averaging, not holonomy):** V_b := W_b·A_b(U), with W_b ~ heat kernel k_t independent of U, for fixed t > 0. The fibre measure is
  μ_c(dU) ∝ ν(dU)·Π_b k_t(c_b·A_b(U)⁻¹).

**No holonomy blocking.** A_b averages over |Γ_b| ~ (ℓ/a)^{2} paths (for example, parallel lines in the tube), not a single path.

## 2. Satz 190 (Lyapunov–Poincaré combination, the owner's formula) — BEWIESEN
Let P be a Markov operator that is **reversible** with respect to μ, and E(f) = ⟨f,(I−P)f⟩_μ. Suppose W > 0 with W ∈ L¹(μ) and a set U satisfy:
- PW ≤ (1−δ)W on U^c;
- PW ≤ (1+b)W on U;
- ∫_U(f − m_U f)²dμ ≤ C·E(f) for all f, where m_U f is the μ-mean of f on U.

Then λ := gap(I−P) ≥ δ/(1+(δ+b)C).

*Proof.* Key lemma (reversibility): for every f,
  ∫f²(W−PW)/W dμ ≤ E(f),
because E(f) − ∫f²(W−PW)/W = ½∫∫μ(dx)P(x,dy)W(x)W(y)(f(x)/W(x) − f(y)/W(y))² ≥ 0.
- Apply the lemma to f − c with c = m_U f: δ∫_{U^c}(f−c)² − b∫_U(f−c)² ≤ E(f).
- So Var f ≤ ∫(f−c)² ≤ δ⁻¹E + (1+b/δ)C·E = ((1+(δ+b)C)/δ)·E(f). ∎

Provenance: this is the discrete version of Bakry–Barthe–Cattiaux–Guillin (2008), EXTERN, not re-read here. The proof above is complete.

## 3. Lemma 191 (the drift forces mass in the control region) — BEWIESEN
Under the drift hypothesis on U^c alone (no hypothesis on U is needed):
  δ·μ(U^c) ≤ ∫_{U^c}P(x,U)μ(dx) ≤ μ(U).

*Proof.* Use the key lemma with f = 1_{U^c}. The left side is ≥ δμ(U^c). The right side is E(1_{U^c}) = ∫_{U^c}P(x,U)dμ, and by reversibility this equals ∫_U P(x,U^c)dμ ≤ μ(U). ∎

So **a uniform δ forces μ(U) ≥ δ/(1+δ)**. The control region must carry a uniformly positive fraction of the fibre measure, **for every W**. No choice of Lyapunov function and no residual compensation can avoid this. The inequality is exact.

## 4. Satz 192 (small-field control regions have vanishing fibre measure) — BEWIESEN
Setup:
- Let 𝒮_p := {U : |1−U_π|_HS ≤ p for every plaquette π in the fibre region}, the small-field region, with threshold p ∈ (0, 2√2).
- Let S be a set of links in the fibre region, no two in a common plaquette, with |S| ≥ ρ·#links (ρ > 0 is a lattice constant).
- Let m := max_l #{b : l used in Γ_b} (bounded for tube families) and R_t := sup k_t / inf k_t < ∞.

Then for the soft fibre measure μ_c:
  μ_c(𝒮_p) ≤ (1 − q)^{|S|},   q := R_t^{−2m}·q₀(6β, p²/4),
where q₀(κ,r) is an explicit vMF tail lower bound on S³:
  q₀(κ,r) ≥ [Γ(3/2,κr) − Γ(3/2,κ)] / (√2·Γ(3/2)),  for r ≤ 1.

*Proof.*
1. Condition on all links outside S. Each plaquette contains at most one link of S, and the ν-specification together with the coarse factors factorises over l ∈ S. So the S links are conditionally independent.
2. The conditional law of U_l under ν is a mixture of 4D single-link conditionals ∝ e^{κ⟨u,m⟩} with κ ≤ 6β (T184 §2).
   - The coarse factor Π_{b∋l}k_t(…) changes the density by at most R_t^{±m}. This gives the ratio R_t^{−2m} on probabilities.
3. Pick a plaquette π ∋ l. Then U_π = U_l s with s fixed, and |1−U_π|²_HS = 4(1−⟨u s,1⟩). So "π small" means ⟨u, s⁻¹⟩ ≥ 1 − p²/4.
   - The vMF density is symmetric-decreasing in geodesic distance to m. By rearrangement on S³, the probability of the cap around s⁻¹ is at most that of the cap around m.
   - Hence P(π large | rest) ≥ P_κ(1−⟨u,m⟩ > r), with r = p²/4.
4. In the variable t = 1−cos θ the vMF density is ∝ e^{−κt}√(t(2−t)). For the numerator use ∫_r^1 e^{−κt}√t dt. For the denominator use ≤ √2∫_0^∞e^{−κt}√t dt. This gives q₀.
   - For r > 1 the bound holds with r replaced by 1, since the event only grows.
5. P(all S-links small) ≤ Π_{l∈S}(1−q). ∎

**Consequence (fixed a, volume → ∞), BEWIESEN.** If the fibre is global, |S| ∝ volume and so μ_c(𝒮_p) → 0 exponentially. With Lemma 191:
  δ ≤ 2(1−q)^{|S|} → 0 for every U ⊂ 𝒮_p.

**Kor. 193 (a → 0 at a fixed physical block) — BEDINGT on the AF schedule.**
- Even for a per-block fibre, |S| ≥ ρ(ℓ/a)³ on the spatial slice.
- With β(a) = 8b₀ log(1/(aΛ)), where b₀ = 11/(24π²) for SU(2), so β ≈ 0.371·log(ℓ/a) (perturbative, not proved), and κr = 1.5βp²:
  q|S| ≳ (ℓ/a)^{3 − 0.557p²}·poly → ∞ for p < 2.32.
- So **every** meaningful small-field threshold, including Bałaban's p(g) = g^{1−ε} → 0, has μ_c(𝒮_p) → 0, and therefore δ → 0.
- At weak coupling the plaquettes fluctuate at O(g) with Gaussian tails, but there are (ℓ/a)^{3–4} of them. Configurations in which some plaquette exceeds the threshold are therefore **typical, not rare**.

## 5. Result for tasks 3–5
- The construction in the form specified (control region = small-field region with perturbative coercivity C, large fields outside with uniform drift δ) **cannot give uniform constants**.
- Lemma 191 holds for every W, and Satz 192 / Kor. 193 make the small-field region measure-thin.
- Then δ ≤ 2(1−q)^{|S|} and λ ≥ δ/(1+(δ+b)C) → 0.
- This is the converse of the owner's warning: in extensive fibres large-field configurations are not rare, so they cannot be pushed outside U.

**Prop 194 (escape route) — OFFEN.**
- A uniform δ requires μ_c(U) ≥ δ/(1+δ). U must therefore contain configurations with a sparse but **extensive** large-field set (density ~ q per link).
- The local coercivity (task 3) would then have to hold **on configurations with large-field islands**. That is no longer a small-field estimate. It is the large-field problem itself, which Bałaban treats through polymer expansions in large-field regions rather than through a global Lyapunov split. This last point is EXTERN and heuristic.
- A W of product or sum type over large-field islands with island-wise drift is not excluded. It needs coercivity relative to islands, uniformly in the island configuration, and that is OFFEN.

## 6. Task 2 and the reuse of PNP T198
- **Reversible fibre operator.** Satz 190 / Lemma 191 hold for every P reversible with respect to μ_c.
  - The restricted pair kernel of the time-τ Wilson pair law on F_c×F_c is symmetric. Its stationary measure, however, is m_c ∝ ρ_τ·μ_c, where ρ_τ(U) is the return density of the coarse variables.
  - Satz 192 transfers to m_c if ρ_τ has bounded single-link oscillation. BEDINGT/OFFEN.
- **T198 residual compensation (read only)** improves estimates of individual residual terms. It cannot weaken Lemma 191, because that inequality holds exactly for every W. Not applicable.

## Status table
| statement | status |
|---|---|
| covariant quaternion averaging + Maxwell/linear limit (189) | BEWIESEN |
| owner formula λ ≥ δ/(1+(δ+b)C) (190) | BEWIESEN (known type, EXTERN source) |
| drift ⇒ μ(U) ≥ δ/(1+δ) (191) | BEWIESEN |
| small-field region exponentially thin, global fibre (192) | BEWIESEN |
| same at fixed block, a → 0 (193) | BEDINGT (AF) |
| uniform K2 via small-field Lyapunov split | **obstruction** (fixed a, volume → ∞: BEWIESEN; a → 0: BEDINGT) |
| island-relative coercivity (194) | OFFEN |

## Refuter 2026-12-10 (fresh context): confirmed 0.82, scoped to global and one-shot small-field control regions. Corrections, binding:
1. **Satz 192, proof step 1 rewritten.** The coarse factors couple S links, so there is no conditional independence. Correct argument: condition U_{l_i} on **all** other links, including the other S links.
   - The ν-conditional is a vMF mixture with κ ≤ 6β, and P_κ(t>r) decreases in κ, so q₀(6β) bounds every component.
   - The coarse factor varies over U_{l_i} by at most R_t^{m}, so R_t^{−m} suffices (−2m is conservative).
   - The events {π_j small}, j ≠ i, do not depend on U_{l_i}, since no plaquette contains two S links.
   - Tower rule: P(∩_{j≤n}A_j) = E[1_{∩_{j<n}A_j}·P(A_n | all other links)] ≤ (1−q)·P(∩_{j<n}A_j). Induction gives (1−q)^{|S|}.
   - With this, Satz 192 is BEWIESEN. If ν is the infinite-time vacuum limit, the weak-limit step needs an open slack p′ > p (Portmanteau).
2. **Lemma 189.**
   - (c): the remainder is O(|Φ_γ|³) with Φ_γ ~ (ℓ/a)|θ|, and a branch of arg must be fixed.
   - SU(2): the O(|X|²) term is the BCH term, which averaging does not remove.
   - d_* from T084 was not re-checked.
3. **Scope.** Kor. 193 and §5 hold **only for one-shot blocking ℓ/a → ∞** and for global fibres (volume → ∞ at fixed a).
   - Iterated RG with a fixed blocking ratio L per step (Bałaban's setting) escapes **with block-local fibres**: L⁴ links per fibre and μ(𝒮_p) → 1.
   - A global fibre per step is again caught by Satz 192 (volume).
4. **Prop 194, extended.** Further escape routes, OFFEN: local/block Lyapunov splits plus tensorisation (Zegarlinski/Dobrushin type), and iterated fixed-L blocking with block-local small-field regions. Both avoid a single global U, and both need volume-uniform tensorisation of the local constants, which is OFFEN.
5. Lemma 191: δ ≤ 2μ(U) uses μ(U) ≤ ½. Satz 190 needs no W ∈ L¹, since PW/W ≤ 1+b.
