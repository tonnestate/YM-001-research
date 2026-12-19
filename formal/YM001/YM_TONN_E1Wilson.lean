/-
YM-001 — E1 for the Wilson transfer operator: from the twisted trace to the trajectory hypothesis.
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

(1) `exists_top`: a summable nonnegative spectrum with a positive entry has a top index.
(2) `excited_unique`: the excited weight is determined by the partition function alone: if two
    nonnegative spectra give the same `exp Z(ℓ)` for all `ℓ ≥ 1`, their normalised excited weights agree.
    Hence the eigenbasis spectrum of the Wilson transfer operator and the `IsTransferFamily` spectrum
    chosen in `specMu` carry the same excited weight.
No sorry, no axioms.
-/
import YM001.YM_TONN_CenterTwist
import YM001.YM_TONN_IVTTrajectory

open MeasureTheory Real Finset Filter Topology

namespace YM001.YM_TONN_E1Wilson

open YM001.YM_TONN_EntryScale

/-- A summable nonnegative family with a positive entry attains its supremum. -/
lemma exists_top {κ : Type*} (ν : κ → ℝ) (hs : Summable ν) (j0 : κ) (hj0 : 0 < ν j0) :
    ∃ n0, ∀ j, ν j ≤ ν n0 := by
  have hev : ∀ᶠ j in cofinite, ν j < ν j0 := hs.tendsto_cofinite_zero.eventually (gt_mem_nhds hj0)
  have hfin : {j | ¬ ν j < ν j0}.Finite := Filter.eventually_cofinite.1 hev
  have hne : j0 ∈ hfin.toFinset := by simp
  obtain ⟨n0, -, hmax⟩ := hfin.toFinset.exists_max_image ν ⟨j0, hne⟩
  refine ⟨n0, fun j => ?_⟩
  by_cases hj : ν j < ν j0
  · exact hj.le.trans (hmax j0 hne)
  · exact hmax j (by simpa using hj)

/-- **The excited weight is a function of the partition function.** -/
lemma excited_unique {κ : Type*} [DecidableEq κ] (μ : ℕ → ℝ) (c : ℝ) (h0 : ∀ n, 0 ≤ μ n)
    (hmax : ∀ n, μ n ≤ μ 0) (hpos : 0 < μ 0) (hsum : ∀ ℓ : ℕ, 0 < ℓ → Summable fun n => μ n ^ ℓ)
    (ν : κ → ℝ) (hν0 : ∀ j, 0 ≤ ν j) (n0 : κ) (hνmax : ∀ j, ν j ≤ ν n0) (hνpos : 0 < ν n0)
    (hνsum : ∀ ℓ : ℕ, 0 < ℓ → Summable fun j => ν j ^ ℓ)
    (heq : ∀ ℓ : ℕ, 0 < ℓ → exp (ℓ * c) * ∑' n, μ n ^ ℓ = ∑' j, ν j ^ ℓ) (ℓ : ℕ) (hℓ : 0 < ℓ) :
    YM_TONN_excited μ ℓ = ∑' j, if j = n0 then 0 else (ν j / ν n0) ^ ℓ := by
  set a := μ 0 * exp c with ha_def
  set b := ν n0 with hb_def
  have ha : 0 < a := mul_pos hpos (exp_pos c)
  have hSm : ∀ ℓ : ℕ, 0 < ℓ → Summable fun n => (μ n / μ 0) ^ ℓ := fun ℓ hℓ => by
    simpa [div_pow] using (hsum ℓ hℓ).div_const (μ 0 ^ ℓ)
  have hSn : ∀ ℓ : ℕ, 0 < ℓ → Summable fun j => (ν j / b) ^ ℓ := fun ℓ hℓ => by
    simpa [div_pow] using (hνsum ℓ hℓ).div_const (b ^ ℓ)
  -- normalised sums: Sm = 1 + excited, Sn = 1 + (rest)
  have hm1 : ∀ ℓ : ℕ, 0 < ℓ → ∑' n, (μ n / μ 0) ^ ℓ = 1 + YM_TONN_excited μ ℓ := fun ℓ hℓ => by
    rw [(hSm ℓ hℓ).tsum_eq_zero_add, div_self hpos.ne', one_pow]; rfl
  have hn1 : ∀ ℓ : ℕ, 0 < ℓ → ∑' j, (ν j / b) ^ ℓ =
      1 + ∑' j, if j = n0 then 0 else (ν j / b) ^ ℓ := fun ℓ hℓ => by
    rw [(hSn ℓ hℓ).tsum_eq_add_tsum_ite n0, div_self hνpos.ne', one_pow]
  have hrel : ∀ ℓ : ℕ, 0 < ℓ →
      a ^ ℓ * ∑' n, (μ n / μ 0) ^ ℓ = b ^ ℓ * ∑' j, (ν j / b) ^ ℓ := fun ℓ hℓ => by
    have e1 : ∑' n, μ n ^ ℓ = μ 0 ^ ℓ * ∑' n, (μ n / μ 0) ^ ℓ := by
      rw [← tsum_mul_left]; congr 1; funext n
      rw [div_pow]; field_simp
    have e2 : ∑' j, ν j ^ ℓ = b ^ ℓ * ∑' j, (ν j / b) ^ ℓ := by
      rw [← tsum_mul_left]; congr 1; funext j
      rw [div_pow]; field_simp
    have := heq ℓ hℓ
    rw [e1, e2, Real.exp_nat_mul] at this
    rw [← this, ha_def, mul_pow]; ring
  have hle1 : ∀ ℓ : ℕ, 0 < ℓ → ∑' n, (μ n / μ 0) ^ ℓ ≤ ∑' n, (μ n / μ 0) ^ 1 := fun ℓ hℓ =>
    (hSm ℓ hℓ).tsum_le_tsum (fun n => pow_le_pow_of_le_one (div_nonneg (h0 n) hpos.le)
      ((div_le_one hpos).2 (hmax n)) hℓ) (hSm 1 one_pos)
  have hle2 : ∀ ℓ : ℕ, 0 < ℓ → ∑' j, (ν j / b) ^ ℓ ≤ ∑' j, (ν j / b) ^ 1 := fun ℓ hℓ =>
    (hSn ℓ hℓ).tsum_le_tsum (fun j => pow_le_pow_of_le_one (div_nonneg (hν0 j) hνpos.le)
      ((div_le_one hνpos).2 (hνmax j)) hℓ) (hSn 1 one_pos)
  have hge1 : ∀ ℓ : ℕ, 0 < ℓ → 1 ≤ ∑' n, (μ n / μ 0) ^ ℓ := fun ℓ hℓ => by
    rw [hm1 ℓ hℓ]
    have : 0 ≤ YM_TONN_excited μ ℓ :=
      tsum_nonneg fun j => pow_nonneg (div_nonneg (h0 _) hpos.le) _
    linarith
  have hge2 : ∀ ℓ : ℕ, 0 < ℓ → 1 ≤ ∑' j, (ν j / b) ^ ℓ := fun ℓ hℓ => by
    rw [hn1 ℓ hℓ]
    have : 0 ≤ ∑' j, if j = n0 then (0 : ℝ) else (ν j / b) ^ ℓ :=
      tsum_nonneg fun j => by split_ifs; exacts [le_rfl, pow_nonneg (div_nonneg (hν0 _) hνpos.le) _]
    linarith
  -- growth comparison: `x^ℓ ≤ y^ℓ C` for all `ℓ ≥ 1` forces `x ≤ y`
  have growth : ∀ x y C : ℝ, 0 < x → 0 < y → (∀ ℓ : ℕ, 0 < ℓ → x ^ ℓ ≤ y ^ ℓ * C) → x ≤ y := by
    intro x y C hx hy h
    by_contra hxy
    push_neg at hxy
    have h1 : 1 < x / y := (one_lt_div hy).2 hxy
    obtain ⟨ℓ, hℓ1, hℓ2⟩ := ((tendsto_pow_atTop_atTop_of_one_lt h1).eventually_gt_atTop C).and
      (eventually_gt_atTop 0) |>.exists
    have := h ℓ hℓ2
    rw [div_pow, lt_div_iff₀ (pow_pos hy ℓ)] at hℓ1
    linarith [mul_comm C (y ^ ℓ)]
  have hab : a = b := by
    refine le_antisymm (growth a b (∑' j, (ν j / b) ^ 1) ha hνpos fun ℓ hℓ => ?_)
      (growth b a (∑' n, (μ n / μ 0) ^ 1) hνpos ha fun ℓ hℓ => ?_)
    · calc a ^ ℓ ≤ a ^ ℓ * ∑' n, (μ n / μ 0) ^ ℓ := le_mul_of_one_le_right (pow_nonneg ha.le _) (hge1 ℓ hℓ)
        _ = b ^ ℓ * ∑' j, (ν j / b) ^ ℓ := hrel ℓ hℓ
        _ ≤ b ^ ℓ * ∑' j, (ν j / b) ^ 1 := mul_le_mul_of_nonneg_left (hle2 ℓ hℓ) (pow_nonneg hνpos.le _)
    · calc b ^ ℓ ≤ b ^ ℓ * ∑' j, (ν j / b) ^ ℓ := le_mul_of_one_le_right (pow_nonneg hνpos.le _) (hge2 ℓ hℓ)
        _ = a ^ ℓ * ∑' n, (μ n / μ 0) ^ ℓ := (hrel ℓ hℓ).symm
        _ ≤ a ^ ℓ * ∑' n, (μ n / μ 0) ^ 1 := mul_le_mul_of_nonneg_left (hle1 ℓ hℓ) (pow_nonneg ha.le _)
  have h := hrel ℓ hℓ
  rw [hab] at h
  have h' := mul_left_cancel₀ (pow_pos hνpos ℓ).ne' h
  rw [hm1 ℓ hℓ, hn1 ℓ hℓ] at h'
  linarith

section Kernel

open YM001.YM_TONN_TwistTrace YM001.YM_TONN_CyclicKernel YM001.YM_TONN_GramTransfer
  YM001.YM_TONN_D20Kernel

variable {A : Type*} [Countable A] {X : Type*} [MeasurableSpace X] {ν : Measure X}
  [IsProbabilityMeasure ν] {ψ : A → X → ℝ} {M : A → ℝ}

/-- Untwisted trace in an eigenbasis: `Σ μ_n^{k+1} = ∫ Π K(x_s, x_{s+1})`. -/
lemma hasSum_untw (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α)
    (hMs : Summable fun α => M α ^ 2) {κ : Type*} (b : HilbertBasis κ ℝ (Lp ℝ 2 ν)) (μ : κ → ℝ)
    (hb : ∀ n, Top (vec ν hψ hM) (b n) = μ n • b n) (k : ℕ) :
    HasSum (fun n => μ n ^ (k + 1))
      (∫ x, ∏ s, kern ψ (x s) (x (s + 1)) ∂(Measure.pi fun _ : Fin (k + 1) => ν)) := by
  have hid : MeasurePreserving (id : X → X) ν ν := MeasurePreserving.id ν
  have hZ := YM_TONN_twisted_trace hψ hM hMs id hid k b μ hb
  have hVid : ∀ n, @inner ℝ _ _ (Vop id hid (b n)) (b n) = 1 := fun n => by
    have h1 : (Vop id hid (b n)) = b n := by
      apply Lp.ext
      exact (Lp.coeFn_compMeasurePreserving (b n) hid).trans (Filter.EventuallyEq.refl _ _)
    rw [h1, real_inner_self_eq_norm_sq, b.orthonormal.1 n]; norm_num
  simp only [hVid, mul_one] at hZ
  simp_rw [nxt_id] at hZ
  exact hZ

/-- **E1 at kernel level, no vacuum neutrality, no spectral input.** For a feature kernel with a
measure-preserving kernel symmetry `Ω`, positive partition functions, and any transfer representation
`Z(ℓ) = ℓc + log Σ μ_n^ℓ` of `Z(ℓ) = log ∫ Π K`, the volume comparison `Z_c ≤ Z/2` at `ℓ = k+1` gives
`excited μ (k+1) ≥ 1/3`. The eigenbasis, its top eigenvalue and the identification with `μ` are proved. -/
theorem YM_TONN_E1_kernel (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α)
    (hMs : Summable fun α => M α ^ 2) (Ω : X → X) (hΩ : MeasurePreserving Ω ν ν)
    (hinv : ∀ x y, kern ψ (Ω x) (Ω y) = kern ψ x y) (k : ℕ)
    (hposU : ∀ k' : ℕ, 0 < ∫ x, ∏ s, kern ψ (x s) (x (s + 1)) ∂(Measure.pi fun _ : Fin (k' + 1) => ν))
    (hposT : 0 < ∫ x, ∏ s, kern ψ (x s) (nxt Ω x s) ∂(Measure.pi fun _ : Fin (k + 1) => ν))
    (hhalf : (∫ x, ∏ s, kern ψ (x s) (nxt Ω x s) ∂(Measure.pi fun _ : Fin (k + 1) => ν)) ≤
      (∫ x, ∏ s, kern ψ (x s) (x (s + 1)) ∂(Measure.pi fun _ : Fin (k + 1) => ν)) / 2)
    (Z : ℕ → ℝ)
    (hZ : ∀ k' : ℕ, Z (k' + 1) =
      log (∫ x, ∏ s, kern ψ (x s) (x (s + 1)) ∂(Measure.pi fun _ : Fin (k' + 1) => ν)))
    (μ : ℕ → ℝ) (c : ℝ) (h0 : ∀ n, 0 ≤ μ n) (hmax : ∀ n, μ n ≤ μ 0) (hpos : 0 < μ 0)
    (hsum : ∀ ℓ : ℕ, 0 < ℓ → Summable fun n => μ n ^ ℓ)
    (hZμ : ∀ ℓ : ℕ, 0 < ℓ → Z ℓ = ℓ * c + log (∑' n, μ n ^ ℓ)) :
    1 / 3 ≤ YM_TONN_excited μ (k + 1) := by
  classical
  set v := vec ν hψ hM
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have hG : ∀ α β, |@inner ℝ _ _ (v α) (v β)| ≤ M α * M β := fun α β => by
    rw [inner_vec]; exact abs_gram_le hM α β
  have hv : Summable fun α => ‖v α‖ ^ 2 := by
    refine Summable.of_nonneg_of_le (fun _ => sq_nonneg _) (fun α => ?_) hMs
    rw [← real_inner_self_eq_norm_sq]
    have := hG α α
    nlinarith [le_abs_self (@inner ℝ _ _ (v α) (v α))]
  obtain ⟨κ, b, ev, hb⟩ := YM001.YM_TONN_TransferTrace.YM_TONN_exists_eigenbasis (Top v)
    (isCompactOperator_Top hv) (Top_isSymmetric hv)
  have hb' : ∀ n, Top v (b n) = ev n • b n := fun n => by simpa using hb n
  have hev0 : ∀ n, 0 ≤ ev n := fun n => by
    have h := Top_nonneg hv (b n)
    rw [hb', inner_smul_right, real_inner_self_eq_norm_sq, b.orthonormal.1 n] at h
    simpa using h
  have hU : ∀ k' : ℕ, HasSum (fun n => ev n ^ (k' + 1))
      (∫ x, ∏ s, kern ψ (x s) (x (s + 1)) ∂(Measure.pi fun _ : Fin (k' + 1) => ν)) :=
    fun k' => hasSum_untw hψ hM hMs b ev hb' k'
  have hevs : ∀ ℓ : ℕ, 0 < ℓ → Summable fun j => ev j ^ ℓ := fun ℓ hℓ => by
    obtain ⟨k', rfl⟩ : ∃ k', ℓ = k' + 1 := ⟨ℓ - 1, by omega⟩
    exact (hU k').summable
  obtain ⟨j0, hj0⟩ : ∃ j0, 0 < ev j0 := by
    by_contra hne
    push_neg at hne
    have hz : (fun n => ev n ^ (0 + 1)) = fun _ => (0 : ℝ) := funext fun j => by
      rw [zero_add, pow_one]; exact le_antisymm (hne j) (hev0 j)
    have h1 := (hU 0).tsum_eq
    rw [hz, tsum_zero] at h1
    linarith [hposU 0]
  obtain ⟨n0, hn0⟩ := exists_top ev (by simpa using hevs 1 one_pos) j0 hj0
  have hn0pos : 0 < ev n0 := hj0.trans_le (hn0 j0)
  have hsec := YM_TONN_sector_kernel hψ hM hMs Ω hΩ hinv k b ev hb' hev0 n0 hn0 hposT hhalf
  have heq : ∀ ℓ : ℕ, 0 < ℓ → exp (ℓ * c) * ∑' n, μ n ^ ℓ = ∑' j, ev j ^ ℓ := fun ℓ hℓ => by
    obtain ⟨k', rfl⟩ : ∃ k', ℓ = k' + 1 := ⟨ℓ - 1, by omega⟩
    have h1 := hZμ (k' + 1) hℓ
    rw [hZ k', ← (hU k').tsum_eq] at h1
    have hSμ : 0 < ∑' n, μ n ^ (k' + 1) := lt_of_lt_of_le (pow_pos hpos _)
      ((hsum _ hℓ).le_tsum 0 fun j _ => pow_nonneg (h0 j) _)
    have hSν : 0 < ∑' j, ev j ^ (k' + 1) := by rw [(hU k').tsum_eq]; exact hposU k'
    have h2 := congrArg exp h1
    rw [exp_log hSν, exp_add, exp_log hSμ] at h2
    linarith
  have hex := excited_unique μ c h0 hmax hpos hsum ev hev0 n0 hn0 hn0pos hevs heq (k + 1)
    (Nat.succ_pos k)
  rw [hex]
  have hdiv : (∑' j, if j = n0 then (0 : ℝ) else (ev j / ev n0) ^ (k + 1)) =
      (∑' j, if j = n0 then (0 : ℝ) else ev j ^ (k + 1)) / ev n0 ^ (k + 1) := by
    rw [← tsum_div_const]; congr 1; funext j; split_ifs <;> simp [div_pow]
  rw [hdiv, le_div_iff₀ (pow_pos hn0pos _)]
  linarith

end Kernel

section Wilson

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice YM001.YM_TONN_WilsonGauge
  YM001.YM_TONN_CyclicKernel YM001.YM_TONN_WilsonKernel YM001.YM_TONN_WilsonZ
  YM001.YM_TONN_GaugeAverage YM001.YM_TONN_TwistTrace YM001.YM_TONN_CenterTwist
  YM001.YM_TONN_Continuum YM001.YM_TONN_WeightedGrover YM001.YM_TONN_WilsonTransport

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]
  {m : ℕ} {rt : G → ℝ} {ι : G → Fin m → ℝ} {β : ℝ} (η : Measure G) [IsProbabilityMeasure η]
  [η.IsMulLeftInvariant]

/-- The cubic Wilson box as a cyclic kernel integral over the spatial cube `L³`. -/
lemma wilsonZ_cube (hβ : 0 ≤ β) (H : IsRep rt ι) (i : Fin 4) (L : ℕ) [NeZero L] (ℓ : ℕ) [NeZero ℓ] :
    WilsonZ η rt β (setSide i (A1 (L : ℝ)) ℓ) =
      log (∫ x, ∏ t : Fin ℓ, kern (psi (n := fun _ => L) (i := i) η rt ι β) (x t) (x (t + 1))
        ∂(Measure.pi fun _ : Fin ℓ => Measure.pi fun _ : Spa (n := fun _ => L) i => η)) := by
  have hA : A1 (L : ℝ) = ⟨((L : ℕ) : ℝ), ((L : ℕ) : ℝ), ((L : ℕ) : ℝ), ((L : ℕ) : ℝ)⟩ := rfl
  have hL : 0 < L := Nat.pos_of_ne_zero (NeZero.ne L)
  have hp : ∀ μ, 0 < nR (setSide i (A1 (L : ℝ)) ℓ) μ := fun μ => by
    rw [hA, nR_setSide, nR_nat]
    split_ifs
    · exact Nat.pos_of_ne_zero (NeZero.ne ℓ)
    · fin_cases μ <;> simpa
  rw [WilsonZ, dif_pos hp]
  haveI : ∀ μ, NeZero (nR (setSide i (A1 (L : ℝ)) ℓ) μ) := fun μ => ⟨(hp μ).ne'⟩
  have hoff : ∀ μ, μ ≠ i → nR (setSide i (A1 (L : ℝ)) ℓ) μ = (fun _ => L) μ := fun μ hμ => by
    rw [hA, nR_setSide, if_neg hμ, nR_nat]
    fin_cases μ <;> rfl
  have hi : nR (setSide i (A1 (L : ℝ)) ℓ) i = ℓ := by rw [hA, nR_setSide, if_pos rfl]
  unfold logZ
  rw [YM_TONN_wilson_cyclic_transport hoff η hβ H.cl H.rep H.meas_rt H.meas_ι H.bdd H.abs_le,
    cyc_cast _ _ hi]

/-- **E1 for the Wilson cube, conditional only on the volume comparison (G).** Every transfer
representation `μ, c` of the Wilson partition function on the cube `L⁴` (direction 0) has excited
weight `≥ 1/3` at `ℓ = k+1`, provided the centre-twisted partition function is at most half the
untwisted one. -/
theorem YM_TONN_E1_wilson (hβ : 0 ≤ β) (H : IsRep rt ι) {z : G} (hz : ∀ g, z * g = g * z)
    (μ₀ : Fin 4) (L : ℕ) [NeZero L] (k : ℕ)
    (hhalf : (∫ x, ∏ s, kern (psi (n := fun _ => L) (i := 0) η rt ι β) (x s) (nxt (twc z μ₀) x s)
        ∂(Measure.pi fun _ : Fin (k + 1) => Measure.pi fun _ : Spa (n := fun _ => L) 0 => η)) ≤
      (∫ x, ∏ s, kern (psi (n := fun _ => L) (i := 0) η rt ι β) (x s) (x (s + 1))
        ∂(Measure.pi fun _ : Fin (k + 1) => Measure.pi fun _ : Spa (n := fun _ => L) 0 => η)) / 2)
    (μ : ℕ → ℝ) (c : ℝ) (hT : IsTransferFamily (WilsonZ η rt β) 0 (A1 (L : ℝ)) μ c) :
    1 / 3 ≤ YM_TONN_excited μ (k + 1) := by
  obtain ⟨h0, hmax, hpos, hT⟩ := hT
  have hposU : ∀ k' : ℕ, 0 < ∫ x, ∏ s, kern (psi (n := fun _ => L) (i := 0) η rt ι β) (x s) (x (s + 1))
      ∂(Measure.pi fun _ : Fin (k' + 1) => Measure.pi fun _ : Spa (n := fun _ => L) 0 => η) := fun k' => by
    have := YM_TONN_twisted_pos (n := fun _ => L) (i := 0) η hβ H id measurable_id k'
    simp_rw [nxt_id] at this
    exact this
  exact YM_TONN_E1_kernel (ψ := psi (n := fun _ => L) (i := 0) η rt ι β) (M := Mb β (m : ℝ))
    (fun α => measurable_avg (measurable_chi H.meas_rt H.meas_ι) α)
    (fun α u => abs_avg_le (abs_chi_le H.abs_le H.bdd) α u) (summable_Mb_sq hβ _) (twc z μ₀)
    (measurePreserving_twc η z μ₀) (YM_TONN_kern_twc η hβ H hz μ₀) k hposU
    (YM_TONN_twisted_pos η hβ H _ (measurePreserving_twc η z μ₀).measurable k) hhalf
    (fun ℓ => WilsonZ η rt β (setSide 0 (A1 (L : ℝ)) ℓ))
    (fun k' => wilsonZ_cube η hβ H 0 L (k' + 1)) μ c h0 hmax hpos (fun ℓ hℓ => (hT ℓ hℓ).1)
    (fun ℓ hℓ => (hT ℓ hℓ).2)

/-- **Trajectory theorem with E1 discharged down to (G).** If for every cube side `L+1` some
`β_t ≥ 0` satisfies the centre-sector volume comparison at `ℓ = L+1`, then for every `δ ∈ [0, 1/2]`
there is a coupling trajectory with `rectDefect = δ` on all cubes. -/
theorem YM_TONN_ivt_trajectory_of_G (H : IsRep rt ι) {z : G} (hz : ∀ g, z * g = g * z) (μ₀ : Fin 4)
    (δ : ℝ) (hδ : 0 ≤ δ) (hδ2 : δ ≤ 1 / 2)
    (hG : ∀ L : ℕ, ∃ βt : ℝ, 0 ≤ βt ∧
      (∫ x, ∏ s, kern (psi (n := fun _ => L + 1) (i := 0) η rt ι βt) (x s) (nxt (twc z μ₀) x s)
        ∂(Measure.pi fun _ : Fin (L + 1) => Measure.pi fun _ : Spa (n := fun _ => L + 1) 0 => η)) ≤
      (∫ x, ∏ s, kern (psi (n := fun _ => L + 1) (i := 0) η rt ι βt) (x s) (x (s + 1))
        ∂(Measure.pi fun _ : Fin (L + 1) => Measure.pi fun _ : Spa (n := fun _ => L + 1) 0 => η)) / 2) :
    ∃ β : ℕ → ℝ, ∀ L, 0 ≤ β L ∧
      rectDefect (WilsonZ η rt (β L)) (A1 ((L + 1 : ℕ) : ℝ)) = δ := by
  refine YM001.YM_TONN_IVTTrajectory.YM_TONN_ivt_trajectory_of_excited η H δ hδ hδ2 fun L => ?_
  obtain ⟨βt, hβt, hh⟩ := hG L
  obtain ⟨μ, c, hT⟩ := YM_TONN_transferFamily_wilson η hβt H 0 (A1 ((L + 1 : ℕ) : ℝ))
    ⟨L + 1, L + 1, L + 1, L + 1, Nat.succ_pos L, Nat.succ_pos L, Nat.succ_pos L, Nat.succ_pos L, rfl⟩
  refine ⟨βt, hβt, μ, c, hT, ?_⟩
  have := YM_TONN_E1_wilson η hβt H hz μ₀ (L + 1) L hh μ c hT
  linarith

/-! ### E2: necessary form (from the certified lower bound) -/

/-- **E2 forces finite-volume spectral dominance.** For the Wilson partition function: if the cube
defect is at most `δ`, every transfer representation on the cube has excited weight
`≤ exp(δ/8) − 1` at time extent `L`. Hence any proof of CP must produce, for `L ≥ L_B` and some
`β ≥ B`, a finite-volume dominance of the top transfer eigenvalue at time `L`. -/
theorem YM_TONN_E2_necessary (H : IsRep rt ι) {β : ℝ} (hβ : 0 ≤ β) (L : ℕ) (hL : 0 < L) (δ : ℝ)
    (hD : rectDefect (WilsonZ η rt β) (A1 (L : ℝ)) ≤ δ)
    (μ : ℕ → ℝ) (c : ℝ) (f : IsTransferFamily (WilsonZ η rt β) 0 (A1 (L : ℝ)) μ c) :
    YM_TONN_excited μ L ≤ exp (δ / 8) - 1 := by
  have hA0 : 0 ≤ YM_TONN_excited μ L :=
    tsum_nonneg fun j => pow_nonneg (div_nonneg (f.1 _) f.2.2.1.le) _
  have h := YM001.YM_TONN_IVTTrajectory.YM_TONN_rectDefect_ge_of_excited _
    (YM_TONN_transferFamily_wilson η hβ H) L hL _ hA0 μ c f le_rfl
  have hlog : log (1 + YM_TONN_excited μ L) ≤ δ / 8 := by linarith
  have := (log_le_iff_le_exp (by linarith)).1 hlog
  linarith

end Wilson

end YM001.YM_TONN_E1Wilson
