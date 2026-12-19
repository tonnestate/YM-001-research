/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Reindexing a transfer spectrum and its matrix elements by `ℕ`

Given eigenvalues `μ : ι → ℝ` (nonnegative, summable, not all zero) of an operator on a Hilbert
basis indexed by an arbitrary type `ι`, and matrix data `w n m ≥ 0` with row sums `s n`
(`HasSum (w n) (s n)`) and diagonal data `d`, this file builds `ℕ`-indexed data

* `MU : ℕ → ℝ` — the nonzero eigenvalues, the largest one at index `0` (depends on `μ` only);
* `AM : ℕ → ℕ → ℝ`, `DG : ℕ → ℝ` — the matrix elements, with one extra column (`l = 1`)
  carrying the weight of the kernel of the operator (needed at time separation `τ = 0`);

such that the spectral sums agree exactly (`tsum_MU_AM`, `tsum_MU_DG`, `hasSum_MU_pow`) and the
bounds required by `YM_TONN_theoremA_bounded` hold. No `sorry`, no axioms.
-/
import YM001.YM_TONN_TransferTrace

open Function

namespace YM001.YM_TONN_SpecIndex

open Classical

variable {ι : Type*} (μ : ι → ℝ)

lemma exists_max (hs : Summable μ) (hpos : ∃ n, 0 < μ n) : ∃ p, ∀ n, μ n ≤ μ p := by
  obtain ⟨n0, h0⟩ := hpos
  have hfin : {n | μ n0 ≤ μ n}.Finite := by
    have := (tendsto_order.1 hs.tendsto_cofinite_zero).2 _ h0
    simpa [Filter.eventually_cofinite, not_lt] using this
  obtain ⟨a, -, ha⟩ := hfin.toFinset.exists_max_image μ ⟨n0, by simp⟩
  refine ⟨a, fun n => ?_⟩
  by_cases hn : μ n0 ≤ μ n
  · exact ha n (by simpa using hn)
  · exact (lt_of_not_ge hn).le.trans (ha n0 (by simp))

/-- Lemma: `HasSum` along an injective reindexing whose complement carries zeros. -/
lemma hasSum_off {P : Type*} (c : P → ℕ) (hc : Injective c) {F : ℕ → ℝ} {G : P → ℝ}
    (h1 : ∀ p, F (c p) = G p) (h2 : ∀ l, l ∉ Set.range c → F l = 0) {a : ℝ}
    (h : HasSum G a) : HasSum F a := by
  have : F ∘ c = G := funext h1
  rw [← hc.hasSum_iff h2, this]; exact h

variable (hs : Summable μ) (hpos : ∃ n, 0 < μ n)

/-- Index of the largest eigenvalue. -/
noncomputable def top : ι := Classical.choose (exists_max μ hs hpos)

lemma top_max (n : ι) : μ n ≤ μ (top μ hs hpos) := Classical.choose_spec (exists_max μ hs hpos) n

lemma top_pos : 0 < μ (top μ hs hpos) := by
  obtain ⟨n0, h0⟩ := id hpos
  exact h0.trans_le (top_max μ hs hpos n0)

/-- Injective coding of the support (countable, as `μ` is summable). -/
noncomputable def enc : Function.support μ → ℕ :=
  Classical.choose (Set.countable_iff_exists_injective.1 hs.countable_support)

lemma enc_inj : Injective (enc μ hs) :=
  Classical.choose_spec (Set.countable_iff_exists_injective.1 hs.countable_support)

/-- Code of a support index: `0` for the top eigenvalue, even numbers `≥ 2` otherwise. -/
noncomputable def code (p : Function.support μ) : ℕ :=
  if (p : ι) = top μ hs hpos then 0 else 2 * enc μ hs p + 2

lemma code_inj : Injective (code μ hs hpos) := by
  intro p q h
  unfold code at h
  split_ifs at h with hp hq hq
  · exact Subtype.ext (hp.trans hq.symm)
  all_goals first | omega | exact enc_inj μ hs (by omega)

lemma code_ne_one (p : Function.support μ) : code μ hs hpos p ≠ 1 := by
  unfold code; split_ifs <;> omega

/-- The top index as an element of the support. -/
noncomputable def topP : Function.support μ := ⟨top μ hs hpos, (top_pos μ hs hpos).ne'⟩

lemma code_topP : code μ hs hpos (topP μ hs hpos) = 0 := by unfold code topP; simp

/-- **Reindexed eigenvalues.** -/
noncomputable def MU : ℕ → ℝ := extend (code μ hs hpos) (fun p => μ p) 0

lemma MU_code (p : Function.support μ) : MU μ hs hpos (code μ hs hpos p) = μ p :=
  (code_inj μ hs hpos).extend_apply _ _ p

lemma MU_off {l : ℕ} (h : l ∉ Set.range (code μ hs hpos)) : MU μ hs hpos l = 0 := by
  unfold MU; rw [extend_apply' _ _ _ h]; rfl

lemma MU_zero : MU μ hs hpos 0 = μ (top μ hs hpos) := by
  rw [← code_topP μ hs hpos, MU_code]; rfl

variable (hμ : ∀ n, 0 ≤ μ n)
include hμ

lemma MU_nonneg (l : ℕ) : 0 ≤ MU μ hs hpos l := by
  by_cases hl : l ∈ Set.range (code μ hs hpos)
  · obtain ⟨p, rfl⟩ := hl; rw [MU_code]; exact hμ _
  · rw [MU_off μ hs hpos hl]

lemma MU_le (l : ℕ) : MU μ hs hpos l ≤ MU μ hs hpos 0 := by
  rw [MU_zero]
  by_cases hl : l ∈ Set.range (code μ hs hpos)
  · obtain ⟨p, rfl⟩ := hl; rw [MU_code]; exact top_max μ hs hpos _
  · rw [MU_off μ hs hpos hl]; exact (top_pos μ hs hpos).le

lemma MU_zero_pos : 0 < MU μ hs hpos 0 := by rw [MU_zero]; exact top_pos μ hs hpos

include hs hpos in
lemma summable_pow (c : ℕ) (hc : 0 < c) : Summable fun n => μ n ^ c :=
  YM001.YM_TONN_TransferTrace.YM_TONN_summable_pow μ hμ _ (top_max μ hs hpos) hs c hc

/-- **Power sums agree**: `Σ_k MU_k^c = Σ_n μ_n^c` for `c ≥ 1`. -/
lemma hasSum_MU_pow (c : ℕ) (hc : 0 < c) :
    HasSum (fun l => MU μ hs hpos l ^ c) (∑' n, μ n ^ c) := by
  have hsupp : Function.support (fun n => μ n ^ c) ⊆ Function.support μ :=
    fun n hn h0 => hn (by simp [show μ n = 0 from h0, zero_pow hc.ne'])
  refine hasSum_off (code μ hs hpos) (code_inj μ hs hpos) (G := fun p => μ p ^ c)
    (fun p => by rw [MU_code]) (fun l hl => by rw [MU_off μ hs hpos hl, zero_pow hc.ne']) ?_
  exact (hasSum_subtype_iff_of_support_subset hsupp).2 (summable_pow μ hs hpos hμ c hc).hasSum

omit hμ

/-! ### Matrix elements -/

variable (w : ι → ι → ℝ) (sr : ι → ℝ) (d : ι → ℝ)

/-- Weight of the row outside the support of `μ` (the kernel part). -/
noncomputable def lump (p : Function.support μ) : ℝ := sr p - ∑' q : Function.support μ, w p q

/-- One reindexed row. -/
noncomputable def row (p : Function.support μ) : ℕ → ℝ :=
  extend (code μ hs hpos) (fun q => w p q) (fun l => if l = 1 then lump μ w sr p else 0)

/-- **Reindexed matrix elements.** -/
noncomputable def AM : ℕ → ℕ → ℝ := extend (code μ hs hpos) (row μ hs hpos w sr) 0

/-- **Reindexed diagonal elements.** -/
noncomputable def DG : ℕ → ℝ := extend (code μ hs hpos) (fun p => d p) 0

lemma AM_code (p : Function.support μ) :
    AM μ hs hpos w sr (code μ hs hpos p) = row μ hs hpos w sr p :=
  (code_inj μ hs hpos).extend_apply _ _ p

lemma AM_off {k : ℕ} (h : k ∉ Set.range (code μ hs hpos)) : AM μ hs hpos w sr k = 0 := by
  unfold AM; rw [extend_apply' _ _ _ h]; rfl

lemma row_code (p q : Function.support μ) : row μ hs hpos w sr p (code μ hs hpos q) = w p q :=
  (code_inj μ hs hpos).extend_apply _ _ q

lemma row_off (p : Function.support μ) {l : ℕ} (h : l ∉ Set.range (code μ hs hpos)) :
    row μ hs hpos w sr p l = if l = 1 then lump μ w sr p else 0 := by
  unfold row; rw [extend_apply' _ _ _ h]

lemma DG_code (p : Function.support μ) : DG μ hs hpos d (code μ hs hpos p) = d p :=
  (code_inj μ hs hpos).extend_apply _ _ p

lemma DG_off {k : ℕ} (h : k ∉ Set.range (code μ hs hpos)) : DG μ hs hpos d k = 0 := by
  unfold DG; rw [extend_apply' _ _ _ h]; rfl

variable (hw0 : ∀ n m, 0 ≤ w n m) (hws : ∀ n, HasSum (w n) (sr n))
include hμ hw0 hws

/-- **Row identity**: `Σ_l MU_l^τ AM_{p,l} = Σ_m μ_m^τ w_{p,m}` for every `τ` (including `0`). -/
lemma hasSum_row (p : Function.support μ) (τ : ℕ) :
    HasSum (fun l => MU μ hs hpos l ^ τ * AM μ hs hpos w sr (code μ hs hpos p) l)
      (∑' m, μ m ^ τ * w p m) := by
  have hsm : Summable (fun m => μ m ^ τ * w p m) :=
    Summable.of_nonneg_of_le (fun m => mul_nonneg (pow_nonneg (hμ m) _) (hw0 _ _))
      (fun m => mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (hμ m) (top_max μ hs hpos m) τ)
        (hw0 _ _)) ((hws p).summable.mul_left (μ (top μ hs hpos) ^ τ))
  have h1 : HasSum (extend (code μ hs hpos) (fun q : Function.support μ => μ q ^ τ * w p q) 0)
      (∑' q : Function.support μ, μ q ^ τ * w p q) :=
    hasSum_off (code μ hs hpos) (code_inj μ hs hpos)
      (fun q => (code_inj μ hs hpos).extend_apply _ _ q)
      (fun l hl => by rw [extend_apply' _ _ _ hl]; rfl) (hsm.subtype _).hasSum
  have h2 : HasSum (fun l : ℕ => if l = 1 then 0 ^ τ * lump μ w sr p else 0)
      (0 ^ τ * lump μ w sr p) := hasSum_ite_eq 1 _
  have hsplit : (fun l => MU μ hs hpos l ^ τ * AM μ hs hpos w sr (code μ hs hpos p) l) =
      fun l => extend (code μ hs hpos) (fun q : Function.support μ => μ q ^ τ * w p q) 0 l +
        (if l = 1 then 0 ^ τ * lump μ w sr p else 0) := by
    funext l
    rw [AM_code]
    by_cases hl : l ∈ Set.range (code μ hs hpos)
    · obtain ⟨q, rfl⟩ := hl
      rw [MU_code, row_code, (code_inj μ hs hpos).extend_apply, if_neg (code_ne_one μ hs hpos q),
        add_zero]
    · rw [MU_off μ hs hpos hl, row_off μ hs hpos w sr p hl, extend_apply' _ _ _ hl]
      split_ifs <;> simp
  rw [hsplit]
  convert h1.add h2 using 1
  rcases Nat.eq_zero_or_pos τ with rfl | hτ
  · simp only [pow_zero, one_mul]
    unfold lump
    rw [(hws p).tsum_eq]; ring
  · rw [zero_pow hτ.ne', zero_mul, add_zero]
    exact (tsum_subtype_eq_of_support_subset (s := Function.support μ)
      (f := fun m => μ m ^ τ * w p m)
      (fun m hm h0 => hm (by simp [show μ m = 0 from h0, zero_pow hτ.ne']))).symm

lemma hasSum_AM_code (p : Function.support μ) :
    HasSum (AM μ hs hpos w sr (code μ hs hpos p)) (sr p) := by
  have := hasSum_row μ hs hpos hμ w sr hw0 hws p 0
  simp only [pow_zero, one_mul] at this
  rwa [(hws p).tsum_eq] at this

lemma AM_nonneg (k l : ℕ) : 0 ≤ AM μ hs hpos w sr k l := by
  by_cases hk : k ∈ Set.range (code μ hs hpos)
  · obtain ⟨p, rfl⟩ := hk
    rw [AM_code]
    by_cases hl : l ∈ Set.range (code μ hs hpos)
    · obtain ⟨q, rfl⟩ := hl; rw [row_code]; exact hw0 _ _
    · rw [row_off μ hs hpos w sr p hl]
      split_ifs
      · unfold lump
        have := (hws p).summable.tsum_subtype_le (w p) (Function.support μ) (hw0 p)
        rw [(hws p).tsum_eq] at this
        linarith
      · exact le_rfl
  · rw [AM_off μ hs hpos w sr hk]; exact le_rfl

lemma AM_summable (k : ℕ) : Summable (AM μ hs hpos w sr k) := by
  by_cases hk : k ∈ Set.range (code μ hs hpos)
  · obtain ⟨p, rfl⟩ := hk; exact (hasSum_AM_code μ hs hpos hμ w sr hw0 hws p).summable
  · rw [AM_off μ hs hpos w sr hk]; exact summable_zero

lemma AM_tsum_le {Mo : ℝ} (hsM : ∀ n, sr n ≤ Mo ^ 2) (k : ℕ) :
    ∑' l, AM μ hs hpos w sr k l ≤ Mo ^ 2 := by
  by_cases hk : k ∈ Set.range (code μ hs hpos)
  · obtain ⟨p, rfl⟩ := hk; rw [(hasSum_AM_code μ hs hpos hμ w sr hw0 hws p).tsum_eq]; exact hsM _
  · rw [AM_off μ hs hpos w sr hk]; simp [sq_nonneg]

/-- **Two-point identity**: for `c ≥ 1`,
`Σ_k MU_k^c Σ_l MU_l^τ AM_{kl} = Σ_n μ_n^c Σ_m μ_m^τ w_{nm}`. -/
lemma tsum_MU_AM (c : ℕ) (hc : 0 < c) (τ : ℕ) :
    ∑' k, MU μ hs hpos k ^ c * ∑' l, MU μ hs hpos l ^ τ * AM μ hs hpos w sr k l =
      ∑' n, μ n ^ c * ∑' m, μ m ^ τ * w n m := by
  have hF : ∀ k, k ∉ Set.range (code μ hs hpos) →
      MU μ hs hpos k ^ c * ∑' l, MU μ hs hpos l ^ τ * AM μ hs hpos w sr k l = 0 := fun k hk => by
    rw [MU_off μ hs hpos hk, zero_pow hc.ne', zero_mul]
  rw [← (code_inj μ hs hpos).tsum_eq (f := fun k => MU μ hs hpos k ^ c *
      ∑' l, MU μ hs hpos l ^ τ * AM μ hs hpos w sr k l)
      (fun k hk => by by_contra h; exact hk (hF k h))]
  rw [show (fun p : Function.support μ => MU μ hs hpos (code μ hs hpos p) ^ c *
      ∑' l, MU μ hs hpos l ^ τ * AM μ hs hpos w sr (code μ hs hpos p) l) =
      fun (p : Function.support μ) => μ p ^ c * ∑' m, μ m ^ τ * w p m from funext fun p => by
        rw [MU_code, (hasSum_row μ hs hpos hμ w sr hw0 hws p τ).tsum_eq]]
  exact tsum_subtype_eq_of_support_subset (f := fun n => μ n ^ c * ∑' m, μ m ^ τ * w n m)
    (fun n hn h0 => hn (by simp [show μ n = 0 from h0, zero_pow hc.ne']))

omit hw0 hws in
/-- **One-point identity**: for `c ≥ 1`, `Σ_k MU_k^c DG_k = Σ_n μ_n^c d_n`. -/
lemma tsum_MU_DG (c : ℕ) (hc : 0 < c) :
    ∑' k, MU μ hs hpos k ^ c * DG μ hs hpos d k = ∑' n, μ n ^ c * d n := by
  have hF : ∀ k, k ∉ Set.range (code μ hs hpos) → MU μ hs hpos k ^ c * DG μ hs hpos d k = 0 :=
    fun k hk => by rw [MU_off μ hs hpos hk, zero_pow hc.ne', zero_mul]
  rw [← (code_inj μ hs hpos).tsum_eq (f := fun k => MU μ hs hpos k ^ c * DG μ hs hpos d k)
      (fun k hk => by by_contra h; exact hk (hF k h))]
  rw [show (fun p : Function.support μ => MU μ hs hpos (code μ hs hpos p) ^ c *
      DG μ hs hpos d (code μ hs hpos p)) = fun (p : Function.support μ) => μ p ^ c * d p from funext fun p => by
        rw [MU_code, DG_code]]
  exact tsum_subtype_eq_of_support_subset (f := fun n => μ n ^ c * d n)
    (fun n hn h0 => hn (by simp [show μ n = 0 from h0, zero_pow hc.ne']))

omit hμ hw0 hws in
lemma DG_abs_le {Mo : ℝ} (hd : ∀ n, |d n| ≤ Mo) (k : ℕ) : |DG μ hs hpos d k| ≤ Mo := by
  by_cases hk : k ∈ Set.range (code μ hs hpos)
  · obtain ⟨p, rfl⟩ := hk; rw [DG_code]; exact hd _
  · rw [DG_off μ hs hpos d hk, abs_zero]; exact (abs_nonneg _).trans (hd (top μ hs hpos))

omit hμ hw0 hws in
lemma AM_diag (hwd : ∀ n, w n n = d n ^ 2) :
    AM μ hs hpos w sr 0 0 = DG μ hs hpos d 0 ^ 2 := by
  rw [← code_topP μ hs hpos, AM_code, row_code, DG_code]; exact hwd _

end YM001.YM_TONN_SpecIndex
