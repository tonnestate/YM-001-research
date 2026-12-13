# YM-T088 — UV/crossover separation at ℓ_UV; Bałaban scope; precise UV obligations

Date: 2026-12-04. Input: owner order after T087. T079–T087 are unchanged. No Gaussian CNP, no new reconstruction framework.

## 1. Two-scale bound at ℓ_UV (BEWIESEN, from T084 §1)

**Setting.**
- P = E[· | 𝔅_{ℓ_UV}] and Q = I − P, orthogonal.
- (UV) q_a(f) ≥ ‖Qf‖²/(C_UV ℓ_UV).
- (IR) s(u) := inf_{v∈Ran Q} q_a(u+v) ≥ m_IR‖u‖² for u ∈ Ran P, u ⊥ 1.

**Bound.** T084 §1 gives m_phys ≥ [1/m_IR + C_UV ℓ_UV]⁻¹ = m_IR/(1 + C_UV ℓ_UV m_IR). There is no vacuum factor, because P1 = 1.

**G2/G8.** (IR) is the full gap problem, not a reduction of it.
- If m_phys > 0, then s(u) ≥ m_phys‖u+v‖² ≥ m_phys‖u‖², by orthogonality. So m_IR ≥ m_phys, hence m_IR > 0 ⟺ m_phys > 0.
- The split separates the methods: perturbative UV vs nonperturbative IR. It does not shrink the IR problem.
- The whole crossover window g ∈ (ε_B, g_SC) lies in (IR). By T082 Obstruction B, T080 is not an IR mechanism there.

## 2. Bałaban: admissible use (owner-verified primary pages; this host gets CloudFront 403)

- (H_traj) A small effective-coupling trajectory g_k ≤ ε_B on all scales k ≤ k_UV.
  - CMP 109, p. 259, Thm 1 controls the small-field effective actions **under** (H_traj).
  - Thm 2 (logarithmic coupling bounds, SU(2)) is announced there and proved elsewhere. CMP 122, p. 355 states that this proof is not
    published, and Thm 1 there keeps (H_traj) as a hypothesis.
- CMP 122 (1.9): positive gauge-fixed quadratic fluctuation bound for sufficiently small coupling. It is a **lower bound on a quadratic
  form**, not a Poincaré, log-Sobolev or correlation inequality for the fibre measure.
- Usage rule:
  - These enter only on scales ≤ ℓ_UV, and only as BEDINGT on (H_traj), EXTERN.
  - ℓ_UV is a fixed physical scale, with the bare coupling tuned so that g(ℓ_UV) = g_UV ≤ ε_B as a → 0. This tuning is exactly what
    (H_traj) asserts. It is not proved here.

## 3. (UV) via MS: what exactly has to be proved

**Theorem 3.1 (BEWIESEN; T087 §1 with an observation window).**
- Take τ_j = M·2^j a, M ≥ 1. The T087 proof works verbatim and gives ‖Qf‖² ≤ C(ρ) M ℓ_UV q_a(f) whenever

      ρ_j² := sup { ‖E[g | Y_j, B_{j+1}]‖² / ‖g‖² : g ∈ Ran(P_j − P_{j+1}) } ≤ ρ² < 1/2   for all j < J_UV.

- M is free. Gaussian: κ = 1/(2M), so ρ_j² ≤ 1/(1+2M).
- So (UV) ⟸ (ρ-UV): a uniform per-scale bound ρ_j² ≤ ½ − δ for the interacting measure on the scales below ℓ_UV.

**Lemma 3.2 (necessary condition: averaged posterior, BEWIESEN).**
- Let L be an event and p = ν(L | B_{j+1}), π = ν(L | Y_j, B_{j+1}). Put g = 1_L − p ∈ Ran(I − P_{j+1}). Then
  ‖g‖² = E[p(1−p)] and ‖K_j g‖² = E[(π − p)²].
- If p ≤ p₀ a.s., then E[π²] = ν(L)E[π | L], and

      ρ_j²  ≥  E[π | X ∈ L] − 2p₀.

- So (ρ-UV) requires **non-persistence**: a fluctuation that is rare given the coarse data must not be identified by the configuration
  one window later, on average over L. This is the averaged posterior, not the ess sup. It is the form of B2 that MS actually needs.
  (L must be a function of B_j X to enter Ran(P_j − P_{j+1}). Otherwise apply the lemma to E[1_L | B_j].)

**Lemma 3.3 (coarse Stokes: background-relative definition is forced, BEWIESEN).**
- Every scale-(j+1) block plaquette is bounded by 2×2 scale-j plaquettes. As in T087 Thm 2.1:
  |1 − U_p^{(j+1)}| ≤ 4 max |1 − U^{(j)}|, up to the deviation of the covariant average from the product, which is O(δ²) in small field.
- Hence the event "scale-j field small in the trivial sense" is **determined by B_{j+1}** wherever B_{j+1} is curved beyond 4δ_j.
- Such events have p ∈ {0,1}, give g = 0, and **do not** hurt ρ_j. This is consistent with T087: the Stokes forcing is not an
  obstruction to MS.
- The scale-j large-field event that matters for Lemma 3.2 is therefore the **background-relative** one: the deviation from the
  background fixed by B_{j+1}. Regions where B_{j+1} itself is irregular are scale-(j+1) large fields and belong to scale j+1, not
  to scale j. These regions are part of the conditioning B_{j+1}. As the owner requires, background and coarse configuration are
  thereby included.

**Remaining UV inputs (all OFFEN; small-field parts BEDINGT on (H_traj) + EXTERN):**
- (U1) Small-field fibre correlation. On the background-regular part, ρ_j² ≤ ½ − δ.
  - Route: T085 PF with C_P^{(j)} from coercivity (1.9) and a Fisher bound J over the window τ_j.
  - The gap: (1.9) is a quadratic-form bound. A **restricted** Poincaré on the non-convex small-field set, uniform in the background,
    does not follow from it. This is a missing functional inequality, not a missing reconstruction step.
- (U2) Background-relative non-persistence (Lemma 3.2): E[π | L] ≤ ½ − δ − 2p₀ for background-relative scale-j large fields.
  - The window M is free, and persistence over M block-times costs polymer area. Plausible under Bałaban suppression, but that
    suppression is stated for integrated partition functions, not for posteriors (T086/T087). OFFEN.
- (U3) Volume uniformity of ρ_j. Frozen corridors are excluded (T087 §2). A global argument or a joint corridor/large-field cluster
  expansion is required. OFFEN.

## 4. The IR obligation (principal, OFFEN; nothing proved toward it here)

- Needed: m_IR > 0 for the exact reconstructed form on functions of 𝔅_{ℓ_UV}, uniformly in a and L. The effective coupling at ℓ_UV is
  g_UV ≤ ε_B, but the form contains every coarser scale, including the crossover.
- Standing constraints:
  - T082 Obstruction A: the estimate must depend nonperturbatively on f^{abc} ≠ 0, since U(1) is a Coulomb-phase negative control.
  - T083 Prop 4.1: any comparison operator must annihilate the exact IR vacuum.
  - T082 Obstruction B: T080 does not cover the crossover.
- No ledger result supplies such an energy lower bound. This is the open core of the problem and is not reduced by T086–T088.

## 5. Status

| part | status |
|---|---|
| two-scale bound at ℓ_UV, m ≥ m_IR/(1 + C_UV ℓ_UV m_IR) | BEWIESEN (given UV, IR) |
| (IR) ⟺ gap (m_IR ≥ m_phys) | BEWIESEN, i.e. separation, not reduction |
| (UV) ⟸ ρ_j² ≤ ½ − δ below ℓ_UV (window M free) | BEWIESEN |
| averaged-posterior necessary condition for ρ_j | BEWIESEN |
| coarse-Stokes forced events harmless; background-relative L forced | BEWIESEN |
| (H_traj), coercivity (1.9) | EXTERN, BEDINGT (Bałaban: proof of trajectory bounds unpublished per CMP 122 p. 355) |
| U1 restricted fibre Poincaré, U2 non-persistence, U3 volume uniformity | OFFEN |
| nonabelian IR gap m_IR | OFFEN (principal) |
