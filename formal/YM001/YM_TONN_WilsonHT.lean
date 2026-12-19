/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Discharge of `hT` for the Wilson lattice gauge theory

`Wcorr η rt β L O τ` is the **actual** connected two-point function of a bounded measurable
observable `O` of the spatial links of a time slice, in the Wilson measure on the periodic box
of side `L` (direction `0` = time):

  `Wcorr = ⟨O(U_0) O(U_τ)⟩ − ⟨O(U_0)⟩²`,  `⟨F⟩ = ∫ F e^{βS(U)} dU / ∫ e^{βS(U)} dU`.

`wilson_spec` constructs, from the eigenbasis of the actual Wilson transfer operator
(`YM_TONN_exists_eigenbasis`), the reindexed spectrum `MU` (an `IsTransferFamily` for the Wilson
partition function, `c = 0`) and, for each such `O`, matrix elements `AM`, `DG` with all bounds,
and proves for every `τ < L`

  `Wcorr = Σ_k r_k^{L-τ} Σ_l r_l^τ AM_{kl} / Σ r^L − (Σ_k r_k^L DG_k / Σ r^L)²`,  `r = MU/MU_0`,

i.e. `Tr(T^{L-τ} O T^τ O)/Tr T^L − (Tr(T^L O)/Tr T^L)²` in spectral form. This is the premise
`hT` of `YM_TONN_TheoremAChain.YM_TONN_theoremA_bounded` (in the half-period form of
`YM_TONN_BoundedHalf`), now a theorem. No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonCorr
import YM001.YM_TONN_InsertCorr
import YM001.YM_TONN_SpecIndex
import YM001.YM_TONN_BoundedHalf
import YM001.YM_TONN_WilsonZ
import YM001.YM_TONN_WilsonBounded

open MeasureTheory Real Finset Filter Topology Set

namespace YM001.YM_TONN_WilsonHT

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice YM001.YM_TONN_WilsonGauge
  YM001.YM_TONN_CyclicKernel YM001.YM_TONN_GaugeAverage YM001.YM_TONN_ExpFeature
  YM001.YM_TONN_WilsonKernel YM001.YM_TONN_WilsonTransport YM001.YM_TONN_WeightedGrover
  YM001.YM_TONN_Continuum YM001.YM_TONN_D20Kernel YM001.YM_TONN_WilsonZ
  YM001.YM_TONN_WilsonCorr YM001.YM_TONN_GramTransfer YM001.YM_TONN_InsertKernel
  YM001.YM_TONN_InsertSpec YM001.YM_TONN_InsertCorr YM001.YM_TONN_SpecIndex

local notation "⟪" x ", " y "⟫" => @inner ℝ _ _ x y

/-! ### Lattices -/

/-- The periodic box of side `L` (the lattice of `WilsonZ` on `setSide 0 (A1 L) L`). -/
noncomputable def nB (L : ℕ) : Fin 4 → ℕ := nR (setSide 0 (A1 (L : ℝ)) ((L : ℕ) : ℝ))

/-- Reference slice lattice (time extent `1`, spatial sides `L`). -/
def nS (L : ℕ) : Fin 4 → ℕ := fun μ => if μ = 0 then 1 else L

lemma nR_box (L ℓ : ℕ) (μ : Fin 4) :
    nR (setSide 0 (A1 (L : ℝ)) (ℓ : ℝ)) μ = if μ = 0 then ℓ else L := by
  rw [show A1 (L : ℝ) = ⟨((L : ℕ) : ℝ), ((L : ℕ) : ℝ), ((L : ℕ) : ℝ), ((L : ℕ) : ℝ)⟩ from rfl,
    nR_setSide, nR_nat]
  fin_cases μ <;> simp

lemma nB_eq (L : ℕ) (μ : Fin 4) : nB L μ = L := by
  unfold nB; rw [nR_box]; split_ifs <;> rfl

instance instNB (L : ℕ) [NeZero L] (μ : Fin 4) : NeZero (nB L μ) :=
  ⟨by rw [nB_eq]; exact NeZero.ne L⟩

instance instNS (L : ℕ) [NeZero L] (μ : Fin 4) : NeZero (nS L μ) :=
  ⟨by unfold nS; split_ifs; exacts [one_ne_zero, NeZero.ne L]⟩

lemma hoffB (L : ℕ) : ∀ μ, μ ≠ 0 → nB L μ = nS L μ := fun μ hμ => by
  rw [nB_eq]; simp [nS, hμ]

instance instLf (k L : ℕ) [NeZero L] : NeZero (2 ^ k * L) :=
  ⟨Nat.mul_ne_zero (pow_ne_zero _ two_ne_zero) (NeZero.ne L)⟩

/-! ### The Wilson correlator -/

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

/-- Wilson partition integral on the box of side `L`. -/
noncomputable def Zbox (η : Measure G) (rt : G → ℝ) (β : ℝ) (L : ℕ) [NeZero L] : ℝ :=
  ∫ U, exp (β * action rt U) ∂(Measure.pi fun _ : Site (nB L) × Fin 4 => η)

/-- **Wilson connected two-point function** of the slice observable `O` at time separation `τ`
(periodic, `τ mod L`): `⟨O(U_0) O(U_τ)⟩ − ⟨O(U_0)⟩²` (see `prod_G2`, `prod_G1`). -/
noncomputable def Wcorr (η : Measure G) (rt : G → ℝ) (β : ℝ) (L : ℕ) [NeZero L]
    (O : (Spa (n := nS L) 0 → G) → ℝ) (τ : ℕ) : ℝ :=
  (∫ U, (∏ t, G2 (nB L 0) τ O t (Φ (hoffB L) (spat U t))) * exp (β * action rt U)
      ∂(Measure.pi fun _ : Site (nB L) × Fin 4 => η)) / Zbox η rt β L -
    ((∫ U, (∏ t, G1 (nB L 0) O t (Φ (hoffB L) (spat U t))) * exp (β * action rt U)
      ∂(Measure.pi fun _ : Site (nB L) × Fin 4 => η)) / Zbox η rt β L) ^ 2

/-! ### Auxiliary lemmas -/

lemma cast_ins {X : Type*} [MeasurableSpace X] (ν : Measure X) (f : X → X → ℝ)
    (F : (a : ℕ) → Fin a → X → ℝ) {a b : ℕ} [NeZero a] [NeZero b] (h : a = b) :
    ∫ x, (∏ t, F a t (x t)) * ∏ t : Fin a, f (x t) (x (t + 1)) ∂(Measure.pi fun _ : Fin a => ν) =
      ∫ x, (∏ t, F b t (x t)) * ∏ t : Fin b, f (x t) (x (t + 1))
        ∂(Measure.pi fun _ : Fin b => ν) := by
  subst h; rfl

lemma G2_meas {X : Type*} [MeasurableSpace X] (a τ : ℕ) {O : X → ℝ} (hO : Measurable O)
    (t : Fin a) : Measurable (G2 a τ O t) := by
  unfold G2; split_ifs <;> first | exact hO.mul hO | exact hO.mul measurable_const |
    exact measurable_const.mul hO | exact measurable_const

lemma G2_bdd {X : Type*} (a τ : ℕ) {O : X → ℝ} {Mo : ℝ} (hO : ∀ x, |O x| ≤ Mo) (t : Fin a)
    (x : X) : |G2 a τ O t x| ≤ max Mo 1 * max Mo 1 := by
  unfold G2
  rw [abs_mul]
  have hMo : |O x| ≤ max Mo 1 := (hO x).trans (le_max_left _ _)
  have h1 : |(if (t : ℕ) = 0 then O x else 1)| ≤ max Mo 1 := by
    split_ifs; exacts [hMo, by simp]
  have h2 : |(if (t : ℕ) = τ % a then O x else 1)| ≤ max Mo 1 := by
    split_ifs; exacts [hMo, by simp]
  exact mul_le_mul h1 h2 (abs_nonneg _) (le_trans zero_le_one (le_max_right _ _))

lemma G1_meas {X : Type*} [MeasurableSpace X] (a : ℕ) {O : X → ℝ} (hO : Measurable O)
    (t : Fin a) : Measurable (G1 a O t) := by
  unfold G1; split_ifs; exacts [hO, measurable_const]

lemma G1_bdd {X : Type*} (a : ℕ) {O : X → ℝ} {Mo : ℝ} (hO : ∀ x, |O x| ≤ Mo) (t : Fin a)
    (x : X) : |G1 a O t x| ≤ max Mo 1 := by
  unfold G1; split_ifs; exacts [(hO x).trans (le_max_left _ _), by simp]

/-! ### Spectral data of the Wilson transfer operator and the correlator identity -/

section Spec

variable {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ} (η : Measure G) [IsProbabilityMeasure η]
  [η.IsMulLeftInvariant] {β : ℝ} (hβ : 0 ≤ β) (H : IsRep rt ιr)
include hβ H

/-- **`hT` for the Wilson theory, one box.** -/
theorem wilson_spec (L : ℕ) [NeZero L] :
    ∃ MU : ℕ → ℝ, IsTransferFamily (WilsonZ η rt β) 0 (A1 (L : ℝ)) MU 0 ∧
      ∀ (O : (Spa (n := nS L) 0 → G) → ℝ), Measurable O → ∀ Mo : ℝ, (∀ x, |O x| ≤ Mo) →
        ∃ (AM : ℕ → ℕ → ℝ) (DG : ℕ → ℝ), (∀ k l, 0 ≤ AM k l) ∧ (∀ k, Summable (AM k)) ∧
          (∀ k, ∑' l, AM k l ≤ Mo ^ 2) ∧ (∀ k, |DG k| ≤ Mo) ∧ AM 0 0 = DG 0 ^ 2 ∧
          ∀ τ, τ < L → Wcorr η rt β L O τ =
            (∑' k, (MU k / MU 0) ^ (L - τ) * ∑' l, (MU l / MU 0) ^ τ * AM k l) /
              (∑' k, (MU k / MU 0) ^ L) -
            ((∑' k, (MU k / MU 0) ^ L * DG k) / (∑' k, (MU k / MU 0) ^ L)) ^ 2 := by
  set ν := Measure.pi fun _ : Spa (n := nS L) 0 => η
  have hψ : ∀ α, Measurable (psi (n := nS L) (i := 0) η rt ιr β α) :=
    fun α => measurable_avg (measurable_chi H.meas_rt H.meas_ι) α
  have hM : ∀ α u, |psi (n := nS L) (i := 0) η rt ιr β α u| ≤ Mb β (m : ℝ) α :=
    fun α u => abs_avg_le (abs_chi_le H.abs_le H.bdd) α u
  have hMs := summable_Mb_sq (n := nS L) (i := 0) (m := m) hβ (m : ℝ)
  set v := vec ν hψ hM
  have hX : Nonempty (Spa (n := nS L) 0 → G) := nonempty_of_isProbabilityMeasure ν
  have hv : Summable fun α => ‖v α‖ ^ 2 := by
    refine Summable.of_nonneg_of_le (fun _ => sq_nonneg _) (fun α => ?_) hMs
    rw [← real_inner_self_eq_norm_sq, inner_vec]
    have := abs_gram_le (ν := ν) hM α α
    nlinarith [le_abs_self (gram ν (psi (n := nS L) (i := 0) η rt ιr β) α α)]
  obtain ⟨ι, b, μ, hK⟩ := YM001.YM_TONN_TransferTrace.YM_TONN_exists_eigenbasis (𝕜 := ℝ)
    (Top v) (isCompactOperator_Top hv) (Top_isSymmetric hv)
  have hK' : ∀ n, Top v (b n) = μ n • b n := fun n => by simpa using hK n
  have hμ : ∀ n, 0 ≤ μ n := fun n => by
    have h := Top_nonneg hv (b n)
    rw [hK' n, inner_smul_right, real_inner_self_eq_norm_sq, b.orthonormal.1 n] at h
    simpa using h
  obtain ⟨w0, e, -⟩ := exists_hilbertBasis ℝ (Lp ℝ 2 ν)
  have hs : Summable μ := YM001.YM_TONN_TransferTrace.YM_TONN_summable_of_trace (𝕜 := ℝ)
    (Top v) b e μ hμ hK (by simpa using (hasSum_trace_pow e hv 0).summable)
  have hpos : ∃ n, 0 < μ n := by
    by_contra hneg
    push_neg at hneg
    have h0 : ∀ n, μ n = 0 := fun n => le_antisymm (hneg n) (hμ n)
    have htr : 0 < ∑' j, ⟪e j, Top v (e j)⟫ := by
      rw [(hasSum_trace e hv).tsum_eq]
      have h3 : ∑' α, ‖v α‖ ^ 2 = ∑' α, gram ν (psi (n := nS L) (i := 0) η rt ιr β) α α :=
        tsum_congr fun α => by rw [← real_inner_self_eq_norm_sq, inner_vec]
      rw [h3]; exact gram_pos (n := nS L) (i := 0) η hβ H
    have := (YM001.YM_TONN_TransferTrace.YM_TONN_trace_pow_eq (𝕜 := ℝ) (Top v) b e μ hμ hK 1
      (by simpa using hs)).tsum_eq
    simp [h0] at this
    simp [this] at htr
  have hpart : ∀ k : ℕ, ∫ x, ∏ t : Fin (k + 1),
      kern (psi (n := nS L) (i := 0) η rt ιr β) (x t) (x (t + 1)) ∂(Measure.pi fun _ => ν) =
      ∑' n, μ n ^ (k + 1) := fun k => by
    have h1 := one_point (fun _ => (1 : ℝ)) hψ hM hMs measurable_const (Mo := 1)
      (fun _ => by simp) b μ hK' k
    have hG : ∀ (x : Fin (k + 1) → Spa (n := nS L) 0 → G),
        ∏ t, G1 (k + 1) (fun _ => (1 : ℝ)) t (x t) = 1 := fun x =>
      Finset.prod_eq_one fun t _ => by unfold G1; split_ifs <;> rfl
    simp only [hG, one_mul, mulOp_one, ContinuousLinearMap.one_apply,
      real_inner_self_eq_norm_sq, b.orthonormal.1, one_pow, mul_one] at h1
    exact h1
  have hB := top_max μ hs hpos
  have hM0 : MU μ hs hpos 0 ≠ 0 := (MU_zero_pos μ hs hpos hμ).ne'
  refine ⟨MU μ hs hpos, ⟨MU_nonneg μ hs hpos hμ, MU_le μ hs hpos hμ, MU_zero_pos μ hs hpos hμ,
    fun ℓ hℓ => ⟨(hasSum_MU_pow μ hs hpos hμ ℓ hℓ).summable, ?_⟩⟩, ?_⟩
  · -- the partition function identity `Z(setSide 0 (A1 L) ℓ) = log Σ MU^ℓ`
    rw [(hasSum_MU_pow μ hs hpos hμ ℓ hℓ).tsum_eq]
    obtain ⟨k, rfl⟩ : ∃ k, ℓ = k + 1 := ⟨ℓ - 1, by omega⟩
    rw [← hpart k]
    have hp : ∀ μ', 0 < nR (setSide 0 (A1 (L : ℝ)) ((k + 1 : ℕ) : ℝ)) μ' := fun μ' => by
      rw [nR_box]; split_ifs
      · omega
      · exact Nat.pos_of_ne_zero (NeZero.ne L)
    rw [WilsonZ, dif_pos hp]
    haveI : ∀ μ', NeZero (nR (setSide 0 (A1 (L : ℝ)) ((k + 1 : ℕ) : ℝ)) μ') :=
      fun μ' => ⟨(hp μ').ne'⟩
    have hoff : ∀ μ', μ' ≠ 0 → nR (setSide 0 (A1 (L : ℝ)) ((k + 1 : ℕ) : ℝ)) μ' = nS L μ' :=
      fun μ' hμ' => by rw [nR_box]; simp [nS, hμ']
    have hi : nR (setSide 0 (A1 (L : ℝ)) ((k + 1 : ℕ) : ℝ)) 0 = k + 1 := by rw [nR_box]; rfl
    unfold logZ
    rw [YM_TONN_wilson_cyclic_transport hoff η hβ H.cl H.rep H.meas_rt H.meas_ι H.bdd H.abs_le,
      cyc_cast _ _ hi]
    simp
    rfl
  · intro O hOm Mo hOb
    set Oop := mulOp ν O
    set w : ι → ι → ℝ := fun n m => ⟪b m, Oop (b n)⟫ ^ 2
    set sr : ι → ℝ := fun n => ‖Oop (b n)‖ ^ 2
    set d : ι → ℝ := fun n => ⟪b n, Oop (b n)⟫
    have hw0 : ∀ n m, 0 ≤ w n m := fun _ _ => sq_nonneg _
    have hws : ∀ n, HasSum (w n) (sr n) := fun n => hasSum_sq b (Oop (b n))
    have hOn : ∀ n, ‖Oop (b n)‖ ≤ Mo := fun n => by
      simpa [b.orthonormal.1 n] using norm_mulOp_le hOm hOb (b n)
    have hsM : ∀ n, sr n ≤ Mo ^ 2 := fun n => pow_le_pow_left₀ (norm_nonneg _) (hOn n) 2
    have hd : ∀ n, |d n| ≤ Mo := fun n =>
      (abs_real_inner_le_norm _ _).trans (by rw [b.orthonormal.1 n, one_mul]; exact hOn n)
    refine ⟨AM μ hs hpos w sr, DG μ hs hpos d, AM_nonneg μ hs hpos hμ w sr hw0 hws,
      AM_summable μ hs hpos hμ w sr hw0 hws, AM_tsum_le μ hs hpos hμ w sr hw0 hws hsM,
      DG_abs_le μ hs hpos d hd, AM_diag μ hs hpos w sr d (fun n => rfl), fun τ hτ => ?_⟩
    obtain ⟨k, hk⟩ : ∃ k, L = k + 1 := ⟨L - 1, by have := NeZero.ne L; omega⟩
    have hBL : nB L 0 = k + 1 := by rw [nB_eq, hk]
    have hZ : Zbox η rt β L = ∑' n, μ n ^ (k + 1) := by
      unfold Zbox
      rw [YM_TONN_wilson_cyclic_transport (hoffB L) η hβ H.cl H.rep H.meas_rt H.meas_ι H.bdd
        H.abs_le, cyc_cast _ _ hBL, hpart k]
    have hI2 : ∫ U, (∏ t, G2 (nB L 0) τ O t (Φ (hoffB L) (spat U t))) * exp (β * action rt U)
        ∂(Measure.pi fun _ : Site (nB L) × Fin 4 => η) =
        ∑' n, μ n ^ (k + 1 - τ) * ins b μ Oop τ n := by
      rw [YM_TONN_wilson_cyclic_transport_ins (hoffB L) η hβ H.cl H.rep H.meas_rt H.meas_ι H.bdd
        H.abs_le (G2 (nB L 0) τ O) (fun t => G2_meas _ τ hOm t) _ (fun t x => G2_bdd _ τ hOb t x)]
      refine (cast_ins ν _ (fun a => G2 a τ O) hBL).trans ?_
      exact two_point O hψ hM hMs hOm hOb b μ hK' hμ hs hB k τ (by omega)
    have hI1 : ∫ U, (∏ t, G1 (nB L 0) O t (Φ (hoffB L) (spat U t))) * exp (β * action rt U)
        ∂(Measure.pi fun _ : Site (nB L) × Fin 4 => η) =
        ∑' n, μ n ^ (k + 1) * ⟪b n, Oop (b n)⟫ := by
      rw [YM_TONN_wilson_cyclic_transport_ins (hoffB L) η hβ H.cl H.rep H.meas_rt H.meas_ι H.bdd
        H.abs_le (G1 (nB L 0) O) (fun t => G1_meas _ hOm t) _ (fun t x => G1_bdd _ hOb t x)]
      refine (cast_ins ν _ (fun a => G1 a O) hBL).trans ?_
      exact one_point O hψ hM hMs hOm hOb b μ hK' k
    unfold Wcorr
    rw [hI2, hI1, hZ]
    subst hk
    have r1 : ∑' k', (MU μ hs hpos k' / MU μ hs hpos 0) ^ (k + 1 - τ) *
        ∑' l, (MU μ hs hpos l / MU μ hs hpos 0) ^ τ * AM μ hs hpos w sr k' l =
        (∑' k', MU μ hs hpos k' ^ (k + 1 - τ) *
          ∑' l, MU μ hs hpos l ^ τ * AM μ hs hpos w sr k' l) / MU μ hs hpos 0 ^ (k + 1) := by
      rw [← tsum_div_const]
      refine tsum_congr fun k' => ?_
      have hin : ∑' l, (MU μ hs hpos l / MU μ hs hpos 0) ^ τ * AM μ hs hpos w sr k' l =
          (∑' l, MU μ hs hpos l ^ τ * AM μ hs hpos w sr k' l) / MU μ hs hpos 0 ^ τ := by
        rw [← tsum_div_const]; exact tsum_congr fun l => by rw [div_pow]; ring
      rw [hin, div_pow, div_mul_div_comm, ← pow_add, Nat.sub_add_cancel (by omega : τ ≤ k + 1)]
    have r2 : ∑' k', (MU μ hs hpos k' / MU μ hs hpos 0) ^ (k + 1) =
        (∑' k', MU μ hs hpos k' ^ (k + 1)) / MU μ hs hpos 0 ^ (k + 1) := by
      rw [← tsum_div_const]; exact tsum_congr fun _ => div_pow _ _ _
    have r3 : ∑' k', (MU μ hs hpos k' / MU μ hs hpos 0) ^ (k + 1) * DG μ hs hpos d k' =
        (∑' k', MU μ hs hpos k' ^ (k + 1) * DG μ hs hpos d k') / MU μ hs hpos 0 ^ (k + 1) := by
      rw [← tsum_div_const]; exact tsum_congr fun _ => by rw [div_pow]; ring
    rw [r1, r2, r3, tsum_MU_AM μ hs hpos hμ w sr hw0 hws (k + 1 - τ) (by omega) τ,
      (hasSum_MU_pow μ hs hpos hμ (k + 1) (by omega)).tsum_eq,
      tsum_MU_DG μ hs hpos hμ d (k + 1) (by omega),
      div_div_div_cancel_right₀ (pow_ne_zero _ hM0), div_div_div_cancel_right₀ (pow_ne_zero _ hM0)]
    rfl

omit hβ H in
/-- Two transfer families of the same partition function have the same power sums up to `e^{ℓc}`
(the spectrum is determined up to scale and order). -/
lemma tf_pos {Z : Rect → ℝ} {i : Fin 4} {R : Rect} {μ : ℕ → ℝ} {c : ℝ}
    (h : IsTransferFamily Z i R μ c) (ℓ : ℕ) (hℓ : 0 < ℓ) : 0 < ∑' n, μ n ^ ℓ :=
  lt_of_lt_of_le (pow_pos h.2.2.1 ℓ)
    ((h.2.2.2 ℓ hℓ).1.le_tsum 0 (fun j _ => pow_nonneg (h.1 j) ℓ))

omit hβ H in
lemma tf_powerSum {Z : Rect → ℝ} {i : Fin 4} {R : Rect} {μ μ' : ℕ → ℝ} {c c' : ℝ}
    (h : IsTransferFamily Z i R μ c) (h' : IsTransferFamily Z i R μ' c') (ℓ : ℕ) (hℓ : 0 < ℓ) :
    exp (ℓ * c) * ∑' n, μ n ^ ℓ = exp (ℓ * c') * ∑' n, μ' n ^ ℓ := by
  have e1 := (h.2.2.2 ℓ hℓ).2
  have e2 := (h'.2.2.2 ℓ hℓ).2
  rw [← exp_log (tf_pos h ℓ hℓ), ← exp_log (tf_pos h' ℓ hℓ), ← exp_add, ← exp_add]
  congr 1; linarith

/-- **Identification with `specMu`**: the concrete Wilson transfer spectrum `MU` of `wilson_spec`
and `specMu` have equal power sums up to the free-energy factor `e^{ℓ specC}`. -/
theorem MU_eq_specMu (L : ℕ) [NeZero L] {MU : ℕ → ℝ}
    (hMU : IsTransferFamily (WilsonZ η rt β) 0 (A1 (L : ℝ)) MU 0) (ℓ : ℕ) (hℓ : 0 < ℓ) :
    ∑' n, MU n ^ ℓ = exp (ℓ * specC η rt β L) * ∑' n, specMu η rt β L n ^ ℓ := by
  have := tf_powerSum hMU (spec_isTransferFamily η hβ H (Nat.pos_of_ne_zero (NeZero.ne L))) ℓ hℓ
  simpa using this

end Spec

open YM001.YM_TONN_WilsonBounded in
/-- **`YM_TONN_TheoremA` for the Wilson theory with `hT` discharged.**

`T` is the actual Wilson connected correlator `Wcorr` of bounded measurable slice observables
`O F N p` on the box of side `2^{j+1} L0` (`j = jSc`), at lattice time `⌊t/a⌋`. The spectral data
`μ, am, dg` are those of the actual Wilson transfer operator (`wilson_spec`); `hT`, `hfam`, `BUV`,
`j`, `Λ`, `hhalf` are proved. Remaining premises: `R3entry` (finite-scale gap), the convergence
`hconvN/hconvp` of the concrete correlator, the reconstruction data `ν, hint, hOS, ψ, hD, P, hP`. -/
theorem YM_TONN_TheoremA_WilsonHT {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (H : IsRep rt ιr)
    (β : ℕ → ℕ → ℝ) (hβ : ∀ N p, 0 ≤ β N p)
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) [hL0 : ∀ N p, NeZero (L0 N p)] (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      rectDefect (WilsonZ η rt (β N p)) (A1 (L0 N p : ℝ)) < 1 / 160)
    {Ob : Type*}
    (O : (F : Ob) → (N p : ℕ) → (Spa (n := nS (2 ^ (jSc a L0 N p + 1) * L0 N p)) 0 → G) → ℝ)
    (hOm : ∀ F N p, Measurable (O F N p)) (Mo : Ob → ℝ) (hOb : ∀ F N p x, |O F N p x| ≤ Mo F)
    (row : Ob → ℝ → ℕ → ℝ) (S : Ob → ℝ → ℝ)
    (hconvN : ∀ F t p, Tendsto (fun N => Wcorr η rt (β N p) (2 ^ (jSc a L0 N p + 1) * L0 N p)
      (O F N p) ⌊t / a N⌋₊) atTop (𝓝 (row F t p)))
    (hconvp : ∀ F t, Tendsto (row F t) atTop (𝓝 (S F t)))
    (ν : Ob → Measure ℝ) [∀ F, IsFiniteMeasure (ν F)]
    (hint : ∀ F t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) (ν F))
    (hOS : ∀ F t, 0 ≤ t → S F t = ∫ x, exp (-(t * x)) ∂(ν F))
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (ψ : Ob → E)
    (hD : Dense (Submodule.span ℂ (range ψ) : Set E)) (P : E →L[ℂ] E)
    (hP : ∀ F, ‖P (ψ F)‖ ^ 2 = (ν F (Iio (log (32 / 15) / ℓ0))).toReal) :
    P = 0 ∧ ∀ F, ν F (Iio (log (32 / 15) / ℓ0)) = 0 ∧
      ∀ t, 0 ≤ t → 0 ≤ S F t ∧ S F t ≤ exp (-(log (32 / 15) / ℓ0 * t)) * S F 0 := by
  have hL0p : ∀ N p, 0 < L0 N p := fun N p => Nat.pos_of_ne_zero (NeZero.ne _)
  have hℓ0 : 0 < ℓ0 := lt_of_lt_of_le (mul_pos (ha 0) (by exact_mod_cast hL0p 0 0)) (hphys 0 0)
  have hspec := fun N p => wilson_spec η (hβ N p) H (2 ^ (jSc a L0 N p + 1) * L0 N p)
  choose MUf hTF hrest using hspec
  have h2 := fun F N p => hrest N p (O F N p) (hOm F N p) (Mo F) (hOb F N p)
  choose AMf DGf hAMf using h2
  refine YM001.YM_TONN_BoundedHalf.YM_TONN_theoremA_bounded_half a ha ha0 L0 hL0p ℓ0 hphys
    (fun N p => WilsonZ η rt (β N p)) (fun N p => YM_TONN_transferFamily_wilson η (hβ N p) H)
    (fun _ _ => 0) (fun _ _ => le_refl 0) (fun p => (R3entry p).mono fun N h => by simpa using h)
    (jSc a L0) MUf (fun _ _ => 0) hTF
    (fun p => (p : ℝ) / ℓ0) (hΛ_jSc a ha L0 hL0p ℓ0 hphys)
    (tendsto_natCast_atTop_atTop.atTop_div_const hℓ0)
    AMf DGf Mo (fun F N p => (hAMf F N p).1) (fun F N p => (hAMf F N p).2.1)
    (fun F N p => (hAMf F N p).2.2.1) (fun F N p => (hAMf F N p).2.2.2.1)
    (fun F N p => (hAMf F N p).2.2.2.2.1)
    (fun F t N p => Wcorr η rt (β N p) (2 ^ (jSc a L0 N p + 1) * L0 N p) (O F N p) ⌊t / a N⌋₊)
    (fun F t N p hτ => ?_) (fun t ht => hhalf_jSc a ha L0 hL0p t ht) row S hconvN hconvp ν hint
    hOS ψ hD P hP
  have e : 2 * (2 ^ jSc a L0 N p * L0 N p) = 2 ^ (jSc a L0 N p + 1) * L0 N p := by ring
  have hh : 0 < 2 ^ jSc a L0 N p * L0 N p := by have := hL0p N p; positivity
  rw [e]
  refine (hAMf F N p).2.2.2.2.2 _ ?_
  rw [← e]
  generalize 2 ^ jSc a L0 N p * L0 N p = h at hτ hh ⊢
  omega

end YM001.YM_TONN_WilsonHT
