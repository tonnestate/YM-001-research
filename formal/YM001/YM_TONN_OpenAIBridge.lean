/-
YM_TONN_ formalization, YM-001 — bridge from the external OpenAI construction to hypothesis (H5) and to the
uniform moment bound B(F,t) of `YM_TONN_theoremA_allperiods`.
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Provenance of the external statement used here (not authored by YM-001):
  `YangMills.WilsonFamily.Converges`, file `submission/PublicWilson.lean`, OpenAI submission of 27 October 2026,
  as packaged and independently checked by the Yang–Mills group, repository yang-mills-group/YM @319ecd5,
  `submissions/openai-20261028/` (Apache-2.0; see that package's NOTICE/LICENSE). The external Lean project pins
  Lean v4.32.0 and its own Mathlib; it is not imported here. Its convergence clause is restated below in the
  abstract form needed for one fixed word `v` and one fixed separated test function `t`:
    (∀ᶠ k, suitable (volumeOrder k) t) ∧ ∃ row, (∀ p, suitable p t → Tendsto (fun N => smear N p v t) atTop (𝓝 (row p)))
      ∧ Tendsto (fun k => row (volumeOrder k)) atTop (𝓝 (∫ x, t x * unselected v x)).
  `ExtConverges` is exactly this clause with `smear N p v t` abstracted to `m N p` and the limit to `s`.
The lemmas below are original YM-001 glue; they use only Mathlib.
-/
import Mathlib

open Filter Topology

namespace YM001.YM_TONN_OpenAIBridge

/-- Abstract form of the external convergence clause for one word and one test function. -/
def ExtConverges (vo : ℕ → ℕ) (suitable : ℕ → Prop) (m : ℕ → ℕ → ℂ) (s : ℂ) : Prop :=
  (∀ᶠ k in atTop, suitable (vo k)) ∧ ∃ row : ℕ → ℂ,
    (∀ p, suitable p → Tendsto (fun N => m N p) atTop (𝓝 (row p))) ∧
    Tendsto (fun k => row (vo k)) atTop (𝓝 s)

/-- **(H5) along the extraction order.** The external clause gives, after re-indexing volumes by
`k ↦ vo k`, exactly the two hypotheses `hconvN` (eventually in k, i.e. for suitable volumes) and `hconvp`
of the Theorem-A chain. -/
theorem YM_TONN_H5_of_ext {vo : ℕ → ℕ} {suitable : ℕ → Prop} {m : ℕ → ℕ → ℂ} {s : ℂ}
    (h : ExtConverges vo suitable m s) :
    ∃ row : ℕ → ℂ, (∀ᶠ k in atTop, Tendsto (fun N => m N (vo k)) atTop (𝓝 (row k))) ∧
      Tendsto row atTop (𝓝 s) := by
  obtain ⟨hs, row, hN, hp⟩ := h
  exact ⟨fun k => row (vo k), hs.mono fun k hk => hN _ hk, hp⟩

/-- **Uniform moment bound from iterated convergence** (discharges the N,p-uniform `B(F,t)` of Lemma 5.3
in `YM_TONN_theoremA_allperiods`, in its nested-eventual form). -/
theorem YM_TONN_iterated_bound {vo : ℕ → ℕ} {suitable : ℕ → Prop} {m : ℕ → ℕ → ℂ} {s : ℂ}
    (h : ExtConverges vo suitable m s) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ᶠ k in atTop, ∀ᶠ N in atTop, ‖m N (vo k)‖ ≤ B := by
  obtain ⟨hs, row, hN, hp⟩ := h
  refine ⟨‖s‖ + 2, by positivity, ?_⟩
  have hrow : ∀ᶠ k in atTop, ‖row (vo k)‖ < ‖s‖ + 1 := by
    have := hp.norm.eventually (gt_mem_nhds (show ‖s‖ < ‖s‖ + 1 by linarith))
    exact this
  filter_upwards [hs, hrow] with k hk hrk
  have hl := (hN _ hk).norm.eventually (gt_mem_nhds (show ‖row (vo k)‖ < ‖s‖ + 2 by linarith))
  exact hl.mono fun N hN' => hN'.le

/-- The real part (the correlators of the chain are real) inherits both statements. -/
theorem YM_TONN_iterated_bound_re {vo : ℕ → ℕ} {suitable : ℕ → Prop} {m : ℕ → ℕ → ℂ} {s : ℂ}
    (h : ExtConverges vo suitable m s) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ᶠ k in atTop, ∀ᶠ N in atTop, |(m N (vo k)).re| ≤ B := by
  obtain ⟨B, hB, hev⟩ := YM_TONN_iterated_bound h
  exact ⟨B, hB, hev.mono fun k hk => hk.mono fun N hN => (Complex.abs_re_le_norm _).trans hN⟩

/-- **Shifted-time family.** If the lattice-exact correlator `T` differs from the fixed-test-function
smear `m` by an error that vanishes in N for every volume (time discretisation `a⌊t/a⌋ → t`), then `T` has
the same iterated limit. This is the form in which (H5) is used for the correlators of the chain. -/
theorem YM_TONN_H5_of_ext_shift {vo : ℕ → ℕ} {suitable : ℕ → Prop} {m T : ℕ → ℕ → ℂ} {s : ℂ}
    (h : ExtConverges vo suitable m s)
    (herr : ∀ p, suitable p → Tendsto (fun N => T N p - m N p) atTop (𝓝 0)) :
    ExtConverges vo suitable T s := by
  obtain ⟨hs, row, hN, hp⟩ := h
  refine ⟨hs, row, fun p hp' => ?_, hp⟩
  simpa using (herr p hp').add (hN p hp')

end YM001.YM_TONN_OpenAIBridge
