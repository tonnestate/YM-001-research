/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# `TransferFamily` for the concrete Wilson partition function (RECON D20, formal)

`WilsonZ η rt β R = log ∫ exp(β S(U)) dη^{links}` on the periodic 4D box with sides `⌊R⌋`
(Wilson action `S = ½ Σ_x Σ_{μ≠ν} rt(U_p)`, `η` a left-invariant probability measure on the gauge
group, `rt` a class function of inner-product form, e.g. `Re tr` of a unitary representation).
**Theorem:** `TransferFamily (WilsonZ η rt β)` for every `β ≥ 0`.
Proof: Wilson factorisation, gauge averaging, exponential feature expansion, transport to a fixed
slice space, positivity, and the kernel form of D20 (`YM_TONN_isTransferFamily_of_kernel`).

`YM_TONN_TheoremA_Wilson` is `YM_TONN_TheoremA` (unchanged) instantiated at `Z := WilsonZ`; its
premises `TransferFamily` and `hfam` are discharged (μ, c are the transfer data supplied here).
No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonTransport
import YM001.YM_TONN_D20Kernel
import YM001.YM_TONN_OpenAIComposed

open MeasureTheory Real Finset Filter Topology Set

namespace YM001.YM_TONN_WilsonZ

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice YM001.YM_TONN_WilsonGauge
  YM001.YM_TONN_CyclicKernel YM001.YM_TONN_GaugeAverage YM001.YM_TONN_ExpFeature
  YM001.YM_TONN_WilsonKernel YM001.YM_TONN_WilsonTransport YM001.YM_TONN_WeightedGrover
  YM001.YM_TONN_Continuum YM001.YM_TONN_D20Kernel

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

/-- Structural hypotheses on the plaquette function `rt`. -/
structure IsRep {m : ℕ} (rt : G → ℝ) (ι : G → Fin m → ℝ) : Prop where
  cl : ∀ g h, rt (h * g * h⁻¹) = rt g
  rep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j
  meas_rt : Measurable rt
  meas_ι : ∀ j, Measurable fun a => ι a j
  bdd : ∀ a j, |ι a j| ≤ 1

lemma IsRep.abs_le {m : ℕ} {rt : G → ℝ} {ι : G → Fin m → ℝ} (H : IsRep rt ι) (g : G) :
    |rt g| ≤ m := by
  have := H.rep g 1
  rw [inv_one, mul_one] at this
  rw [this]
  calc |∑ j, ι g j * ι 1 j| ≤ ∑ j, |ι g j * ι 1 j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j : Fin m, (1 : ℝ) := Finset.sum_le_sum fun j _ => by
        rw [abs_mul]
        exact mul_le_one₀ (H.bdd _ _) (abs_nonneg _) (H.bdd _ _)
    _ = m := by simp

/-! ### Positivity -/

section Pos
variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)] {i : Fin 4} {m : ℕ}
  {rt : G → ℝ} {ι : G → Fin m → ℝ} {β : ℝ} (η : Measure G) [IsProbabilityMeasure η]
  [η.IsMulLeftInvariant]

/-- Degree-zero feature index. -/
def idx0 : Idx (Mc n i m) := ⟨0, Fin.elim0⟩

lemma psi_idx0 (H : IsRep rt ι) (u : Cfg n i G) :
    psi η rt ι β (idx0 (n := n) (i := i)) u = ehalf rt β u := by
  unfold psi avg chi
  have : ∀ g : Tim (n := n) i → G, ehalf rt β (g • u) * feat β idx0 (coord ι (g • u)) =
      ehalf rt β u := fun g => by
    rw [YM_TONN_WilsonGauge.smul_def]
    unfold ehalf
    rw [A'_gact rt H.cl]
    simp [feat, idx0, cf]
    exact Fin.prod_univ_zero _
  simp_rw [this]
  simp

theorem gram_pos (hβ : 0 ≤ β) (H : IsRep rt ι) :
    0 < ∑' α, gram (Measure.pi fun _ : Spa (n := n) i => η) (psi η rt ι β) α α := by
  set ν := Measure.pi fun _ : Spa (n := n) i => η
  have hC := H.abs_le
  have hb : ∀ (α : Idx (Mc n i m)) (u : Cfg n i G), |psi η rt ι β α u| ≤ Mb β (m : ℝ) α := fun α u =>
    abs_avg_le (abs_chi_le hC H.bdd) α u
  have hnn : ∀ α, 0 ≤ gram ν (psi η rt ι β) α α := fun α =>
    integral_nonneg fun u => mul_self_nonneg _
  have hle : ∀ α, gram ν (psi η rt ι β) α α ≤ Mb β (m : ℝ) α ^ 2 := fun α => by
    have h1 : ∀ u, ‖psi η rt ι β α u * psi η rt ι β α u‖ ≤ Mb β (m : ℝ) α ^ 2 := fun u => by
      rw [Real.norm_eq_abs, abs_mul, sq]
      exact mul_le_mul (hb α u) (hb α u) (abs_nonneg _) ((abs_nonneg _).trans (hb α u))
    have := norm_integral_le_of_norm_le_const (μ := ν) (Filter.Eventually.of_forall h1)
    simp only [probReal_univ, mul_one] at this
    exact (le_abs_self _).trans ((Real.norm_eq_abs _).symm ▸ this)
  have hs : Summable fun α => gram ν (psi η rt ι β) α α :=
    Summable.of_nonneg_of_le hnn hle (summable_Mb_sq hβ _)
  refine lt_of_lt_of_le ?_ (hs.le_tsum (idx0 (n := n) (i := i)) fun j _ => hnn j)
  unfold gram
  simp_rw [psi_idx0 η H]
  have : ∀ u : Cfg n i G, ehalf rt β u * ehalf rt β u = exp (β * A' rt u) := fun u => by
    unfold ehalf; rw [← exp_add]; ring_nf
  simp_rw [this]
  apply integral_exp_pos
  refine Integrable.of_bound
    ((measurable_A' rt H.meas_rt).const_mul β).exp.aestronglyMeasurable
    (exp (|β| * CA n i (m : ℝ))) (Filter.Eventually.of_forall fun u => ?_)
  rw [Real.norm_eq_abs, abs_of_pos (exp_pos _)]
  apply exp_le_exp.2
  calc β * A' rt u ≤ |β * A' rt u| := le_abs_self _
    _ = |β| * |A' rt u| := abs_mul _ _
    _ ≤ |β| * CA n i (m : ℝ) := mul_le_mul_of_nonneg_left (abs_A'_le rt hC u) (abs_nonneg _)

end Pos

/-! ### The Wilson partition function on `Rect` -/

/-- Lattice sides of a box. -/
noncomputable def nR (R : Rect) : Fin 4 → ℕ := fun μ => ⌊(![R.a, R.b, R.c, R.d] : Fin 4 → ℝ) μ⌋₊

/-- `log` of the Wilson partition function on the lattice `n`. -/
noncomputable def logZ (η : Measure G) (rt : G → ℝ) (β : ℝ) (n : Fin 4 → ℕ)
    [∀ μ, NeZero (n μ)] : ℝ :=
  log (∫ U, exp (β * action rt U) ∂(Measure.pi fun _ : Site n × Fin 4 => η))

/-- **Wilson log-partition function** on boxes (`0` on degenerate boxes). -/
noncomputable def WilsonZ (η : Measure G) (rt : G → ℝ) (β : ℝ) (R : Rect) : ℝ :=
  if h : ∀ μ, 0 < nR R μ then
    haveI : ∀ μ, NeZero (nR R μ) := fun μ => ⟨(h μ).ne'⟩
    logZ η rt β (nR R)
  else 0

lemma nR_setSide (i : Fin 4) (a b c d : ℕ) (ℓ : ℕ) (μ : Fin 4) :
    nR (setSide i ⟨a, b, c, d⟩ ℓ) μ = if μ = i then ℓ else nR ⟨a, b, c, d⟩ μ := by
  fin_cases i <;> fin_cases μ <;> simp [nR, setSide]

lemma nR_nat (a b c d : ℕ) (μ : Fin 4) : nR ⟨a, b, c, d⟩ μ = (![a, b, c, d] : Fin 4 → ℕ) μ := by
  fin_cases μ <;> simp [nR]

lemma cyc_cast {X : Type*} [MeasurableSpace X] (ν : Measure X) (f : X → X → ℝ) {a b : ℕ}
    [NeZero a] [NeZero b] (h : a = b) :
    ∫ x, ∏ t : Fin a, f (x t) (x (t + 1)) ∂(Measure.pi fun _ : Fin a => ν) =
      ∫ x, ∏ t : Fin b, f (x t) (x (t + 1)) ∂(Measure.pi fun _ : Fin b => ν) := by
  subst h; rfl

/-- **RECON D20 for the Wilson partition function.** -/
theorem YM_TONN_transferFamily_wilson {m : ℕ} {rt : G → ℝ} {ι : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] {β : ℝ} (hβ : 0 ≤ β)
    (H : IsRep rt ι) : TransferFamily (WilsonZ η rt β) := by
  intro i R hR
  obtain ⟨a, b, c, d, ha, hb, hc, hd, rfl⟩ := hR
  have hpos : ∀ ℓ : ℕ, 0 < ℓ → ∀ μ, 0 < nR (setSide i ⟨a, b, c, d⟩ ℓ) μ := fun ℓ hℓ μ => by
    rw [nR_setSide, nR_nat]
    split_ifs
    · exact hℓ
    · fin_cases μ <;> simpa
  set n₀ := nR (setSide i ⟨a, b, c, d⟩ ((1 : ℕ) : ℝ)) with hn₀
  have : ∀ μ, NeZero (n₀ μ) := fun μ => ⟨(hpos 1 one_pos μ).ne'⟩
  have hC := H.abs_le
  obtain ⟨μ, hμ⟩ := YM_TONN_isTransferFamily_of_kernel (ν := Measure.pi fun _ : Spa (n := n₀) i => η)
    (ψ := psi (n := n₀) (i := i) η rt ι β) (M := Mb β (m : ℝ)) (WilsonZ η rt β) i ⟨a, b, c, d⟩ 0
    (fun α => measurable_avg (measurable_chi H.meas_rt H.meas_ι) α)
    (fun α u => abs_avg_le (abs_chi_le hC H.bdd) α u) (summable_Mb_sq hβ _) (gram_pos η hβ H)
    (fun ℓ hℓ => by
      have hp := hpos ℓ (Nat.pos_of_ne_zero (NeZero.ne ℓ))
      rw [WilsonZ, dif_pos hp]
      haveI : ∀ μ, NeZero (nR (setSide i ⟨a, b, c, d⟩ ℓ) μ) := fun μ => ⟨(hp μ).ne'⟩
      have hoff : ∀ μ, μ ≠ i → nR (setSide i ⟨a, b, c, d⟩ ℓ) μ = n₀ μ := fun μ hμ => by
        simp only [n₀, nR_setSide, if_neg hμ]
      have hi : nR (setSide i ⟨a, b, c, d⟩ ℓ) i = ℓ := by simp [nR_setSide]
      unfold logZ
      rw [YM_TONN_wilson_cyclic_transport hoff η hβ H.cl H.rep H.meas_rt H.meas_ι H.bdd hC,
        cyc_cast _ _ hi]
      simp)
  exact ⟨μ, 0, hμ⟩

/-! ### Instance of `YM_TONN_TheoremA` -/

open Classical in
/-- Transfer spectrum of the cubic Wilson box of side `L` (direction 0). -/
noncomputable def specMu (η : Measure G) (rt : G → ℝ) (β : ℝ) (L : ℕ) : ℕ → ℝ :=
  if h : ∃ μ c, IsTransferFamily (WilsonZ η rt β) 0 (A1 (L : ℝ)) μ c then Classical.choose h
  else 0

open Classical in
/-- Its free-energy constant. -/
noncomputable def specC (η : Measure G) (rt : G → ℝ) (β : ℝ) (L : ℕ) : ℝ :=
  if h : ∃ μ c, IsTransferFamily (WilsonZ η rt β) 0 (A1 (L : ℝ)) μ c then
    Classical.choose (Classical.choose_spec h)
  else 0

lemma spec_isTransferFamily {m : ℕ} {rt : G → ℝ} {ι : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] {β : ℝ} (hβ : 0 ≤ β)
    (H : IsRep rt ι) {L : ℕ} (hL : 0 < L) :
    IsTransferFamily (WilsonZ η rt β) 0 (A1 (L : ℝ)) (specMu η rt β L) (specC η rt β L) := by
  have h : ∃ μ c, IsTransferFamily (WilsonZ η rt β) 0 (A1 (L : ℝ)) μ c :=
    YM_TONN_transferFamily_wilson η hβ H 0 (A1 (L : ℝ)) ⟨L, L, L, L, hL, hL, hL, hL, rfl⟩
  unfold specMu specC
  rw [dif_pos h, dif_pos h]
  exact Classical.choose_spec (Classical.choose_spec h)

open YM001.YM_TONN_OpenAIBridge in
/-- **`YM_TONN_TheoremA` for the Wilson partition function**: `TransferFamily` and `hfam` are
discharged; the transfer spectrum `μ` is the one of the Wilson transfer operator. -/
theorem YM_TONN_TheoremA_Wilson {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (H : IsRep rt ιr)
    (β : ℕ → ℕ → ℝ) (hβ : ∀ N k, 0 ≤ β N k)
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N k, 0 < L0 N k) (ℓ0 : ℝ)
    (hphys : ∀ N k, a N * L0 N k ≤ ℓ0)
    (R3entry : ∀ k, ∀ᶠ N in atTop,
      rectDefect (WilsonZ η rt (β N k)) (A1 (L0 N k : ℝ)) < 1 / 160)
    (n : ℕ → ℕ → ℕ) (hnpos : ∀ N k, 0 < n N k) (hn : ∀ k, ∀ᶠ N in atTop, L0 N k ≤ n N k)
    (Λ : ℕ → ℝ) (hΛ : ∀ k, ∀ᶠ N in atTop, Λ k ≤ (n N k : ℝ) / (2 * L0 N k))
    (hΛinf : Tendsto Λ atTop atTop)
    {ι : Type*} (c : ι → ℕ → ℕ → ℕ → ℝ) (hc : ∀ F N k i, 0 ≤ c F N k i)
    (hcs : ∀ F N k, Summable (fun i => c F N k (i + 1)))
    (V : ι → ℕ → ℕ → ℕ → ℝ)
    (hV : ∀ F N k τ, V F N k τ = ∑' i, c F N k (i + 1) *
      (specMu η rt (β N k) (n N k) (i + 1) / specMu η rt (β N k) (n N k) 0) ^ τ)
    (vo : ℕ → ℕ) (suit : ι → ℝ → ℕ → Prop)
    (mw : ι → ℝ → ℕ → ℕ → ℂ) (s : ι → ℝ → ℂ)
    (hm0 : ∀ F t, ExtConverges vo (suit F t) (mw F t) (s F t))
    (Tex : ι → ℝ → ℕ → ℕ → ℂ)
    (herr : ∀ F t p, suit F t p → Tendsto (fun N => Tex F t N p - mw F t N p) atTop (𝓝 0))
    (msuit : ι → ℝ → ℕ → Prop) (mom : ι → ℝ → ℕ → ℕ → ℂ) (smom : ι → ℝ → ℂ)
    (hmom : ∀ F t, ExtConverges vo (msuit F t) (mom F t) (smom F t))
    (hL53fin : ∀ F t, 0 ≤ t → ∀ᶠ k in atTop, ∀ᶠ N in atTop,
      |(Tex F t N (vo k)).re - V F N k ⌊t / a N⌋₊| ≤
        (∑' i, (specMu η rt (β N k) (n N k) (i + 1) / specMu η rt (β N k) (n N k) 0) ^ n N k) *
          |(mom F t N (vo k)).re| +
        √((∑' i, (specMu η rt (β N k) (n N k) (i + 1) / specMu η rt (β N k) (n N k) 0) ^ n N k) *
          |(mom F t N (vo k)).re|))
    (ν : ι → Measure ℝ) [∀ F, IsFiniteMeasure (ν F)]
    (hint : ∀ F t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) (ν F))
    (hOS : ∀ F t, 0 ≤ t → (s F t).re = ∫ x, exp (-(t * x)) ∂(ν F))
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (ψ : ι → E)
    (hD : Dense (Submodule.span ℂ (range ψ) : Set E)) (P : E →L[ℂ] E)
    (hP : ∀ F, ‖P (ψ F)‖ ^ 2 = (ν F (Iio (log (32 / 15) / (2 * ℓ0)))).toReal) :
    P = 0 ∧ ∀ F, ν F (Iio (log (32 / 15) / (2 * ℓ0))) = 0 ∧
      ∀ t, 0 ≤ t → 0 ≤ (s F t).re ∧
        (s F t).re ≤ exp (-(log (32 / 15) / (2 * ℓ0) * t)) * (s F 0).re :=
  YM001.YM_TONN_OpenAIComposed.YM_TONN_TheoremA a ha ha0 L0 hL0 ℓ0 hphys
    (fun N k => WilsonZ η rt (β N k))
    (fun N k => YM_TONN_transferFamily_wilson η (hβ N k) H) R3entry n hn
    (fun N k => specMu η rt (β N k) (n N k)) (fun N k => specC η rt (β N k) (n N k))
    (fun N k => spec_isTransferFamily η (hβ N k) H (hnpos N k)) Λ hΛ hΛinf c hc hcs V hV
    vo suit mw s hm0 Tex herr msuit mom smom hmom hL53fin ν hint hOS ψ hD P hP

end YM001.YM_TONN_WilsonZ
