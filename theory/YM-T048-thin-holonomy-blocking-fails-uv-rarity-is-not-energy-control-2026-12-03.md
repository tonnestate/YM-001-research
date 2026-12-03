# YM-T048 — Thin-holonomy blocking fails OBL-UV (Maxwell aliasing); rarity is not energetic control; exact nesting

Date: 2026-12-03. Labels: BEWIESEN, WIDERLEGT, OFFEN, ZITAT. No numerics.
Source: owner derivations (2026-12-03, review of T045–T047). Claude checked every step independently; the
polarisation-independence step was re-derived (§3). The adversarial referee is **pending**.
Direction control: §2 and §3 are type (2) results under the acceptance rule. They are rigorous counter-witnesses that
exclude concrete sub-mechanisms: rarity as functional control, and thin holonomies as the UV contraction. Neither is a
counter-witness for the Yang–Mills gap.

## 1. Exact nesting by path products (BEWIESEN; owner)

Define U^{(j+1)}_{x,μ} = U^{(j)}_{x,μ} U^{(j)}_{x+s_jμ̂,μ}.
- This is associative and covariant under gauge transformations at level-(j+1) sites; the intermediate site cancels.
- Every closed level-(j+1) loop is a closed level-j loop, so G_{j+1} ⊆ G_j without any citation.
- Winding holonomies along the kept lines are preserved exactly.

## 2. Rarity does not give a functional inequality (BEWIESEN; general counter-witness)

**Model.** A two-state reversible chain with μ(B) = p = e^{−c/g²}, exit rate η from B, and return rate ηp/(1−p)
(detailed balance).

**Computation.** For f = 1_B: Var f = p(1−p) and 𝓔(f) = pη, so 𝓔(f)/Var f = η/(1−p). The weight p cancels.

**Consequence.** An exponentially rare configuration can carry an arbitrarily low-energy mode if its exit rate is small.
So bounds on the weight of large-field regions (Bałaban) cannot by themselves give (P_j) (T047). One needs exit control:
physical states must not stay energetically trapped in large-field regions. **OFFEN for Wilson.**

## 3. Thin-holonomy blocking fails OBL-UV for Maxwell (BEWIESEN, Gaussian, linearised)

**Setting.**
- Spatial lattice Maxwell field in the transverse Gaussian ground state, with σ²_{k'} = 1/(2ω_a(k')) and
  ω_a(k') = (2/a)(Σ sin²(ak'_μ/2))^{1/2}.
- Coarse data: the thin line holonomies Y_μ(X) = a Σ_{n<M} A_μ(X + naμ̂) on X ∈ bℤ³, with M = b/a.
- Target state: ψ_k = Â₁(k)Ω (wave packet) with k = (0, k₂, 0).

**Proof.**
1. *Aliasing.* The line sum in direction 1 kills shifts with l₁ ≠ 0. So Y₁ in the coarse channel of k collects
   k' = k + (2π/b)(0, l₂, l₃), about M² aliases with |l| ≤ M.
2. *Independence of polarisations.* For these k' we have k'₁ = 0, so e₁ is a transverse polarisation. Â₁(k') is then
   independent of Â₂ and Â₃ (P₁₂ = −k'₁k'₂/k'² = 0).
3. *The other coarse data carry no information on Â₁(k).* Y₂ and Y₃ contain Â₁ only through modes with l₁ ≠ 0 or
   through Â₂(k) and Â₃(k), which are independent of Â₁(k).
4. *Gauge-invariant form.* The coarse (1,2)-plaquette in this channel is (1 − e^{ik₂b})Y₁, which is invertible for
   k₂ ≠ 0. So gauge-invariant coarse data equal Y₁ here.
5. *Relative conditional variance.* It is 1 − σ_k²/Σ_{k'}σ²_{k'}, with Σ_{k'}σ²_{k'} ≳ Σ_{|l|≤M} b/|l| ~ b²/a.
6. Hence ‖(I − Q_b)ψ_k‖²/‖ψ_k‖² → 1 as a → 0, while the energy ω_a(k) → |k|. OBL-UV would require K ≳ 1/|k| → ∞ in
   infinite volume. ∎

**Contrast.** The cube or transverse average acts as a box filter. Its Fourier factor decays in every aliased direction,
and T046 §4 gives K ≤ cb for the scalar case. The linearised averaged transporter is a box-filtered A_μ, so the same
argument plausibly applies polarisation-wise (OFFEN, not claimed).

**Consequence.** Algebraic reconstructibility and gauge covariance do not imply spectral reconstructibility. The
contraction must be a gauge-covariant low-pass with genuine dimension reduction. A pure Fourier map, a pure holonomy
composition or an invertible flow is not enough.

## 4. Literature correction to T047 (owner)

The averaging paper is T. Bałaban, *Averaging operations for lattice gauge theories*, CMP **98**, 17–51 (1985), not
CMP 99. Per the owner, *Convergent renormalization expansions for lattice gauge theories* (CMP 1988) controls the full
effective densities inductively, including large-field regions. This is more than a probability bound. It still does
not give the functional inequality (P_j).

## 5. Status

| item | label |
|---|---|
| exact nesting by path products | BEWIESEN |
| rarity ⇒ functional inequality | WIDERLEGT (general two-state model) |
| thin holonomies as UV contraction (Maxwell) | WIDERLEGT (aliasing, K ≳ 1/\|k\|) |
| gauge-covariant averaged contraction preserving low-energy states (YM) | OFFEN |
| large-field exit control for Wilson | OFFEN |
| OBL-IR | OFFEN |

Order of work (owner): first prove that the blocking keeps low-energy information (Gaussian/Maxwell calibration of the
averaged transporter). Only after that attempt Poincaré constants.

## 6. Referee corrections (2026-12-03; nothing WRONG, one GAP fixed)

- **§3 step 6 (order of limits).** The relative loss is (b²/a)/(1/|k| + b²/a).
  - At fixed a it tends to 0 as |k| → 0, so "K ≳ 1/|k| → ∞ in infinite volume" is false at fixed a.
  - Correct statement: sup_k loss/ω ~ b²/a = bM. This diverges as a → 0 at fixed b.
  - The refutation of a uniform K ≤ cb stands. Its mechanism is the continuum limit, not infinite volume.
- **§3 step 3, wording.** Y₂ in channel k contains Â₂(k′) with l₂ = 0. That mode correlates with Â₁(k′) only when
  l₁ ≠ 0, and those modes are not in Y₁'s channel. Joint independence follows.
- **§1.** Windings are preserved if L/s_j is an integer.
- G7 is closed for T048.
