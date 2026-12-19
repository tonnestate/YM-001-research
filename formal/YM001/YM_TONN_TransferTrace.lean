/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Trace step of `TransferFamily` (RECON-001 D20, step G2/G3)

D20 (hand proof, RECON-001): the Wilson transfer operator `T = P T₀ P` in direction `i` on a fixed
cross-section is `≥ 0` and trace class, and `Z(ℓ) = Tr T^ℓ` for every `ℓ ∈ ℕ` (odd included).
This file proves, in our Lean 4.35 environment, the operator-theoretic step from the trace
identity to the spectral form required by `IsTransferFamily`:

* `YM_TONN_trace_pow_eq`: for a positive operator diagonal in a Hilbert basis `b` (eigenvalues
  `μ ≥ 0`), the trace of `K^ℓ` computed in **any** Hilbert basis `e` is `∑ μ_n^ℓ`
  (basis independence; no trace-class library needed: Parseval twice + Tonelli).
* `YM_TONN_summable_pow`: `∑ μ_n < ∞` (trace class) gives `∑ μ_n^ℓ < ∞` for every `ℓ ≥ 1`.
* `YM_TONN_exists_max`: a summable nonnegative sequence with a positive term attains its maximum.
* `YM_TONN_isTransferFamily_of_trace`: the trace identity `Z(setSide i R ℓ) = ℓc + log Tr K^ℓ`
  for all `ℓ ≥ 1` with `K` as above and `Tr K > 0` yields `IsTransferFamily Z i R μ' c`, where `μ'`
  is `μ` reindexed so that the largest eigenvalue comes first.

Not in this file (inputs, D20): the transfer identity `Z = ℓc + log Tr K^ℓ` itself (Fubini over the
slices, temporal gauge, gauge projection) and the existence of the eigenbasis (spectral theorem for
the compact positive operator `T`). No `sorry`, no axioms.
-/
import Mathlib
import YM001.YM_TONN_Continuum

open scoped InnerProductSpace
open Real

namespace YM001.YM_TONN_TransferTrace

universe u v

variable {𝕜 : Type u} [RCLike 𝕜] {E : Type v} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]

lemma YM_TONN_pow_apply_eigen {ι : Type*} (K : E →L[𝕜] E) (b : ι → E) (μ : ι → ℝ)
    (hK : ∀ n, K (b n) = (μ n : 𝕜) • b n) (ℓ : ℕ) (n : ι) :
    (K ^ ℓ) (b n) = ((μ n ^ ℓ : ℝ) : 𝕜) • b n := by
  induction ℓ with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, mul_apply_eq_comp, hK, map_smul, ih, smul_smul]
    congr 1
    push_cast
    ring

/-- Diagonal expansion of `⟪x, K^ℓ x⟫` in the eigenbasis. -/
lemma YM_TONN_hasSum_diag {ι : Type*} (K : E →L[𝕜] E) (b : HilbertBasis ι 𝕜 E) (μ : ι → ℝ)
    (hK : ∀ n, K (b n) = (μ n : 𝕜) • b n) (ℓ : ℕ) (x : E) :
    HasSum (fun n => μ n ^ ℓ * ‖⟪b n, x⟫_𝕜‖ ^ 2) (RCLike.re ⟪x, (K ^ ℓ) x⟫_𝕜) := by
  have h1 : HasSum (fun n => (K ^ ℓ) (b.repr x n • b n)) ((K ^ ℓ) x) :=
    (b.hasSum_repr x).mapL (K ^ ℓ)
  have h2 := (h1.mapL (innerSL 𝕜 x)).mapL (RCLike.reCLM (K := 𝕜))
  convert h2 using 1
  · funext n
    simp only [innerSL_apply_apply,
      RCLike.reCLM_apply, map_smul, YM_TONN_pow_apply_eigen K b μ hK, smul_smul,
      b.repr_apply_apply]
    rw [← inner_conj_symm x (b n), smul_eq_mul, mul_right_comm, RCLike.mul_conj]
    simp only [← RCLike.ofReal_pow, ← RCLike.ofReal_mul, RCLike.ofReal_re]
    ring
  · rfl

/-- Parseval for a unit vector: `∑_i ‖⟪v, e i⟫‖² = 1`. -/
lemma YM_TONN_hasSum_norm_sq {κ : Type*} (e : HilbertBasis κ 𝕜 E) (v : E) (hv : ‖v‖ = 1) :
    HasSum (fun i => ‖⟪v, e i⟫_𝕜‖ ^ 2) 1 := by
  have h := (e.hasSum_inner_mul_inner v v).mapL (RCLike.reCLM (K := 𝕜))
  convert h using 1
  · funext i
    rw [RCLike.reCLM_apply, ← inner_conj_symm (e i) v, RCLike.mul_conj]
    simp only [← RCLike.ofReal_pow, RCLike.ofReal_re]
  · rw [RCLike.reCLM_apply, inner_self_eq_norm_sq, hv]
    norm_num

/-- **Trace of `K^ℓ` in any Hilbert basis** (basis independence for a positive diagonal operator). -/
theorem YM_TONN_trace_pow_eq {ι κ : Type*} (K : E →L[𝕜] E) (b : HilbertBasis ι 𝕜 E)
    (e : HilbertBasis κ 𝕜 E) (μ : ι → ℝ) (hμ : ∀ n, 0 ≤ μ n)
    (hK : ∀ n, K (b n) = (μ n : 𝕜) • b n) (ℓ : ℕ) (hs : Summable fun n => μ n ^ ℓ) :
    HasSum (fun i => RCLike.re ⟪e i, (K ^ ℓ) (e i)⟫_𝕜) (∑' n, μ n ^ ℓ) := by
  let f : ι × κ → ℝ := fun p => μ p.1 ^ ℓ * ‖⟪b p.1, e p.2⟫_𝕜‖ ^ 2
  have hf0 : 0 ≤ f := fun p => mul_nonneg (pow_nonneg (hμ _) _) (sq_nonneg _)
  have hrow : ∀ n, HasSum (fun i => f (n, i)) (μ n ^ ℓ) := by
    intro n
    simpa [f] using (YM_TONN_hasSum_norm_sq e (b n) (b.orthonormal.1 n)).mul_left (μ n ^ ℓ)
  have hsum : Summable f :=
    (summable_prod_of_nonneg hf0).2
      ⟨fun n => (hrow n).summable, hs.congr fun n => ((hrow n).tsum_eq).symm⟩
  have htot : HasSum f (∑' n, μ n ^ ℓ) := by
    have h2 := hsum.hasSum.prod_fiberwise hrow
    rw [h2.tsum_eq]
    exact hsum.hasSum
  have hg : HasSum (f ∘ Equiv.prodComm κ ι) (∑' n, μ n ^ ℓ) :=
    (Equiv.prodComm κ ι).hasSum_iff.mpr htot
  exact hg.prod_fiberwise fun i => by
    simpa [f] using YM_TONN_hasSum_diag K b μ hK ℓ (e i)

/-- Trace class gives summability of every positive power. -/
lemma YM_TONN_summable_pow {ι : Type*} (μ : ι → ℝ) (hμ : ∀ n, 0 ≤ μ n) (M : ℝ)
    (hM : ∀ n, μ n ≤ M) (hs : Summable μ) (ℓ : ℕ) (hℓ : 0 < ℓ) :
    Summable fun n => μ n ^ ℓ := by
  obtain ⟨k, rfl⟩ : ∃ k, ℓ = k + 1 := ⟨ℓ - 1, by omega⟩
  refine Summable.of_nonneg_of_le (fun n => pow_nonneg (hμ n) _) (fun n => ?_) (hs.mul_left (M ^ k))
  rw [pow_succ]
  exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (hμ n) (hM n) k) (hμ n)

/-- A summable nonnegative sequence with a positive term attains its maximum. -/
lemma YM_TONN_exists_max (μ : ℕ → ℝ) (hs : Summable μ) (hpos : ∃ n, 0 < μ n) :
    ∃ k, ∀ n, μ n ≤ μ k := by
  obtain ⟨n0, hn0⟩ := hpos
  have hev : ∀ᶠ n in Filter.atTop, μ n < μ n0 :=
    (tendsto_order.1 hs.tendsto_atTop_zero).2 _ hn0
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 hev
  obtain ⟨k, -, hk⟩ := (Finset.range (N + 1)).exists_max_image μ ⟨0, by simp⟩
  have hn0N : n0 < N + 1 := by
    by_contra h
    exact lt_irrefl _ (hN n0 (by omega))
  refine ⟨k, fun n => ?_⟩
  by_cases hn : n < N + 1
  · exact hk n (Finset.mem_range.2 hn)
  · exact (hN n (by omega)).le.trans (hk n0 (Finset.mem_range.2 hn0N))

open YM_TONN_WeightedGrover in
/-- **Trace identity ⇒ `IsTransferFamily`** (D20 step G2/G3). -/
theorem YM_TONN_isTransferFamily_of_trace (Z : Rect → ℝ) (i : Fin 4) (R : Rect) (c : ℝ)
    {κ : Type*} (K : E →L[𝕜] E) (b : HilbertBasis ℕ 𝕜 E) (e : HilbertBasis κ 𝕜 E) (μ : ℕ → ℝ)
    (hμ : ∀ n, 0 ≤ μ n) (hK : ∀ n, K (b n) = (μ n : 𝕜) • b n) (htc : Summable μ)
    (hpos : ∃ n, 0 < μ n)
    (hZ : ∀ ℓ : ℕ, 0 < ℓ → Z (YM_TONN_Continuum.setSide i R ℓ) =
      ℓ * c + log (∑' j, RCLike.re ⟪e j, (K ^ ℓ) (e j)⟫_𝕜)) :
    ∃ μ' : ℕ → ℝ, YM_TONN_Continuum.IsTransferFamily Z i R μ' c := by
  obtain ⟨k, hk⟩ := YM_TONN_exists_max μ htc hpos
  obtain ⟨n0, hn0⟩ := hpos
  have hpow : ∀ ℓ : ℕ, 0 < ℓ → Summable fun n => μ n ^ ℓ :=
    YM_TONN_summable_pow μ hμ (μ k) hk htc
  refine ⟨μ ∘ Equiv.swap 0 k, fun n => hμ _, fun n => by simpa using hk _,
    by simpa using hn0.trans_le (hk n0), fun ℓ hℓ => ⟨?_, ?_⟩⟩
  · exact (Equiv.summable_iff (Equiv.swap 0 k) (f := fun n => μ n ^ ℓ)).mpr (hpow ℓ hℓ)
  · rw [hZ ℓ hℓ, (YM_TONN_trace_pow_eq K b e μ hμ hK ℓ (hpow ℓ hℓ)).tsum_eq]
    congr 2
    exact ((Equiv.swap 0 k).tsum_eq (fun n => μ n ^ ℓ)).symm


/-- Spectral form ⇒ `IsTransferFamily` (largest eigenvalue moved to index 0). -/
theorem YM_TONN_isTransferFamily_of_spectrum (Z : YM001.YM_TONN_WeightedGrover.Rect → ℝ) (i : Fin 4)
    (R : YM001.YM_TONN_WeightedGrover.Rect) (c : ℝ) (ν : ℕ → ℝ) (hν : ∀ n, 0 ≤ ν n)
    (hs : Summable ν) (hpos : ∃ n, 0 < ν n)
    (hZ : ∀ ℓ : ℕ, 0 < ℓ → Z (YM001.YM_TONN_Continuum.setSide i R ℓ) = ℓ * c + log (∑' n, ν n ^ ℓ)) :
    ∃ μ' : ℕ → ℝ, YM001.YM_TONN_Continuum.IsTransferFamily Z i R μ' c := by
  obtain ⟨k, hk⟩ := YM_TONN_exists_max ν hs hpos
  obtain ⟨n0, hn0⟩ := hpos
  have hpow : ∀ ℓ : ℕ, 0 < ℓ → Summable fun n => ν n ^ ℓ := YM_TONN_summable_pow ν hν (ν k) hk hs
  refine ⟨ν ∘ Equiv.swap 0 k, fun n => hν _, fun n => by simpa using hk _,
    by simpa using hn0.trans_le (hk n0), fun ℓ hℓ => ⟨?_, ?_⟩⟩
  · exact (Equiv.summable_iff (Equiv.swap 0 k) (f := fun n => ν n ^ ℓ)).mpr (hpow ℓ hℓ)
  · rw [hZ ℓ hℓ]
    congr 2
    exact ((Equiv.swap 0 k).tsum_eq (fun n => ν n ^ ℓ)).symm

/-- Reindexing a summable nonnegative family by `ℕ` (its support is countable). -/
lemma YM_TONN_reindex_nat {ι : Type*} (μ : ι → ℝ) (hμ : ∀ i, 0 ≤ μ i) (hs : Summable μ) :
    ∃ ν : ℕ → ℝ, (∀ n, 0 ≤ ν n) ∧ ((∃ i, 0 < μ i) → ∃ n, 0 < ν n) ∧
      ∀ ℓ : ℕ, 0 < ℓ → (Summable (fun n => ν n ^ ℓ) ↔ Summable (fun i => μ i ^ ℓ)) ∧
        ∑' n, ν n ^ ℓ = ∑' i, μ i ^ ℓ := by
  classical
  obtain ⟨g, hg⟩ := Set.countable_iff_exists_injective.1 hs.countable_support
  refine ⟨Function.extend g (fun x : Function.support μ => μ x) 0, fun n => ?_, ?_, fun ℓ hℓ => ?_⟩
  · by_cases h : ∃ a, g a = n
    · obtain ⟨a, rfl⟩ := h
      rw [hg.extend_apply]; exact hμ _
    · rw [Function.extend_apply' _ _ _ h]; simp
  · rintro ⟨i, hi⟩
    exact ⟨g ⟨i, hi.ne'⟩, by rw [hg.extend_apply]; exact hi⟩
  have hext : (fun n => Function.extend g (fun x : Function.support μ => μ x) 0 n ^ ℓ) =
      Function.extend g (fun x : Function.support μ => μ x ^ ℓ) 0 := by
    funext n
    by_cases h : ∃ a, g a = n
    · obtain ⟨a, rfl⟩ := h
      rw [hg.extend_apply, hg.extend_apply]
    · rw [Function.extend_apply' _ _ _ h, Function.extend_apply' _ _ _ h]
      simp [zero_pow hℓ.ne']
  have hsupp : Function.support (fun i => μ i ^ ℓ) ⊆ Function.support μ := by
    intro i hi h0
    exact hi (by simp [show μ i = 0 from h0, zero_pow hℓ.ne'])
  rw [hext, tsum_extend_zero hg, tsum_subtype_eq_of_support_subset hsupp]
  refine ⟨?_, rfl⟩
  have hcomp : (Function.extend g (fun x : Function.support μ => μ x ^ ℓ) 0 ∘ g) =
      fun x : Function.support μ => μ x ^ ℓ := funext fun x => hg.extend_apply _ _ x
  have h1 := hg.summable_iff (f := Function.extend g (fun x : Function.support μ => μ x ^ ℓ) 0)
    (fun x hx => Function.extend_apply' _ _ _ (by simpa using hx))
  rw [hcomp] at h1
  rw [← h1]
  have h2 := summable_subtype_iff_indicator (f := fun i => μ i ^ ℓ) (s := Function.support μ)
  rw [Set.indicator_eq_self.2 hsupp] at h2
  exact h2

/-- Trace class (finite diagonal sum in one Hilbert basis) ⇒ summable eigenvalues. -/
lemma YM_TONN_summable_of_trace {ι κ : Type*} (K : E →L[𝕜] E) (b : HilbertBasis ι 𝕜 E)
    (e : HilbertBasis κ 𝕜 E) (μ : ι → ℝ) (hμ : ∀ n, 0 ≤ μ n)
    (hK : ∀ n, K (b n) = (μ n : 𝕜) • b n)
    (ht : Summable fun i => RCLike.re ⟪e i, K (e i)⟫_𝕜) : Summable μ := by
  let g : κ × ι → ℝ := fun p => μ p.2 * ‖⟪b p.2, e p.1⟫_𝕜‖ ^ 2
  have hg0 : 0 ≤ g := fun p => mul_nonneg (hμ _) (sq_nonneg _)
  have hcol : ∀ i, HasSum (fun n => g (i, n)) (RCLike.re ⟪e i, K (e i)⟫_𝕜) := fun i => by
    simpa [g] using YM_TONN_hasSum_diag K b μ hK 1 (e i)
  have hgs : Summable g := (summable_prod_of_nonneg hg0).2
    ⟨fun i => (hcol i).summable, ht.congr fun i => ((hcol i).tsum_eq).symm⟩
  let f : ι × κ → ℝ := g ∘ Equiv.prodComm ι κ
  have hfs : Summable f := (Equiv.prodComm ι κ).summable_iff.mpr hgs
  have hf0 : 0 ≤ f := fun p => hg0 _
  have hrow : ∀ n, HasSum (fun i => f (n, i)) (μ n) := fun n => by
    simpa [f, g] using (YM_TONN_hasSum_norm_sq e (b n) (b.orthonormal.1 n)).mul_left (μ n)
  exact ((summable_prod_of_nonneg hf0).1 hfs).2.congr fun n => (hrow n).tsum_eq

/-- **Eigenbasis** of a compact symmetric operator (from Mathlib's spectral theorem):
a Hilbert basis of eigenvectors with real eigenvalues. -/
theorem YM_TONN_exists_eigenbasis [CompleteSpace E] (T : E →L[𝕜] E) (hT : IsCompactOperator T)
    (hT' : (T : E →ₗ[𝕜] E).IsSymmetric) :
    ∃ (ι : Type (max u v)) (b : HilbertBasis ι 𝕜 E) (μ : ι → ℝ),
      ∀ n, T (b n) = (μ n : 𝕜) • b n := by
  classical
  have hcl : ∀ μ : 𝕜, IsClosed (Module.End.eigenspace (T : Module.End 𝕜 E) μ : Set E) := by
    intro μ
    have : (Module.End.eigenspace (T : Module.End 𝕜 E) μ : Set E) = {x | T x = μ • x} := by
      ext x; simp [Module.End.mem_eigenspace_iff]
    rw [this]
    exact isClosed_eq T.continuous (continuous_const_smul μ)
  have hw : ∀ μ : 𝕜, ∃ (w : Set (Module.End.eigenspace (T : Module.End 𝕜 E) μ))
      (b : HilbertBasis w 𝕜 (Module.End.eigenspace (T : Module.End 𝕜 E) μ)), ⇑b = ((↑) : w → _) := by
    intro μ
    haveI : CompleteSpace (Module.End.eigenspace (T : Module.End 𝕜 E) μ) := (hcl μ).completeSpace_coe
    exact exists_hilbertBasis 𝕜 _
  choose w bb _ using hw
  let v : (Σ μ : 𝕜, w μ) → E := fun p => (bb p.1 p.2 : E)
  have hv : Orthonormal 𝕜 v :=
    hT'.orthogonalFamily_eigenspaces.orthonormal_sigma_orthonormal fun μ => (bb μ).orthonormal
  have hsp : (Submodule.span 𝕜 (Set.range v))ᗮ = ⊥ := by
    rw [eq_bot_iff, ← ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot hT hT',
      ← Submodule.iInf_orthogonal]
    intro x hx
    simp only [Submodule.mem_iInf]
    intro μ
    rw [Submodule.mem_orthogonal]
    intro y hy
    have hxv : ∀ j, ⟪x, (bb μ j : E)⟫_𝕜 = 0 := fun j => by
      have := (Submodule.mem_orthogonal' _ _).1 hx (v ⟨μ, j⟩)
        (Submodule.subset_span ⟨⟨μ, j⟩, rfl⟩)
      simpa [v] using this
    have h1 := ((bb μ).hasSum_repr ⟨y, hy⟩).mapL
      ((innerSL 𝕜 x).comp (Module.End.eigenspace (T : Module.End 𝕜 E) μ).subtypeL)
    have h0 : (fun j => ((innerSL 𝕜 x).comp
        (Module.End.eigenspace (T : Module.End 𝕜 E) μ).subtypeL) ((bb μ).repr ⟨y, hy⟩ j • bb μ j)) =
        fun _ => 0 := by
      funext j
      simp [inner_smul_right, hxv j]
    rw [h0] at h1
    have : ⟪x, y⟫_𝕜 = 0 := by simpa using h1.unique hasSum_zero
    rw [inner_eq_zero_symm]; exact this
  refine ⟨Σ μ : 𝕜, w μ, HilbertBasis.mkOfOrthogonalEqBot hv hsp, fun p => RCLike.re p.1, fun p => ?_⟩
  rw [HilbertBasis.coe_mkOfOrthogonalEqBot]
  have hmem : T (v p) = p.1 • v p := Module.End.mem_eigenspace_iff.1 (bb p.1 p.2).2
  have hne : v p ≠ 0 := by
    intro h0; have := hv.1 p; rw [h0, norm_zero] at this; exact zero_ne_one this
  have hev : Module.End.HasEigenvalue (T : Module.End 𝕜 E) p.1 :=
    Module.End.hasEigenvalue_of_hasEigenvector ⟨(bb p.1 p.2).2, hne⟩
  have hreal : ((RCLike.re p.1 : ℝ) : 𝕜) = p.1 :=
    RCLike.conj_eq_iff_re.1 (hT'.conj_eigenvalue_eq_self hev)
  rw [hreal]; exact hmem

/-- **D20 operator data ⇒ `IsTransferFamily`.** `T` compact, symmetric, positive, with finite
diagonal sum (trace class) in some Hilbert basis `e`, positive trace, and the transfer identity
`Z(setSide i R ℓ) = ℓc + log Tr T^ℓ` (D20, step G1). -/
theorem YM_TONN_isTransferFamily_of_D20 [CompleteSpace E]
    (Z : YM001.YM_TONN_WeightedGrover.Rect → ℝ) (i : Fin 4) (R : YM001.YM_TONN_WeightedGrover.Rect)
    (c : ℝ) {κ : Type*} (T : E →L[𝕜] E) (e : HilbertBasis κ 𝕜 E) (hT : IsCompactOperator T)
    (hT' : (T : E →ₗ[𝕜] E).IsSymmetric) (hTpos : ∀ x, 0 ≤ RCLike.re ⟪x, T x⟫_𝕜)
    (htc : Summable fun j => RCLike.re ⟪e j, T (e j)⟫_𝕜)
    (htr : 0 < ∑' j, RCLike.re ⟪e j, T (e j)⟫_𝕜)
    (hZ : ∀ ℓ : ℕ, 0 < ℓ → Z (YM001.YM_TONN_Continuum.setSide i R ℓ) =
      ℓ * c + log (∑' j, RCLike.re ⟪e j, (T ^ ℓ) (e j)⟫_𝕜)) :
    ∃ μ' : ℕ → ℝ, YM001.YM_TONN_Continuum.IsTransferFamily Z i R μ' c := by
  obtain ⟨ι, b, μ, hK⟩ := YM_TONN_exists_eigenbasis T hT hT'
  have hμ : ∀ n, 0 ≤ μ n := fun n => by
    have h := hTpos (b n)
    rw [hK n, inner_smul_right, inner_self_eq_norm_sq_to_K, b.orthonormal.1 n] at h
    simpa using h
  have hs : Summable μ := YM_TONN_summable_of_trace T b e μ hμ hK htc
  obtain ⟨ν, hν, hνpos, hνl⟩ := YM_TONN_reindex_nat μ hμ hs
  have hsν : Summable ν := by
    have := (hνl 1 one_pos).1.2 (by simpa using hs)
    simpa using this
  have hpos : ∃ n, 0 < μ n := by
    by_contra h
    push_neg at h
    have h0 : ∀ n, μ n = 0 := fun n => le_antisymm (h n) (hμ n)
    have := (YM_TONN_trace_pow_eq T b e μ hμ hK 1 (by simpa using hs)).tsum_eq
    simp [h0] at this
    simp [this] at htr
  refine YM_TONN_isTransferFamily_of_spectrum Z i R c ν hν hsν (hνpos hpos) fun ℓ hℓ => ?_
  obtain ⟨k, hk⟩ := YM_TONN_exists_max ν hsν (hνpos hpos)
  have hpowν := YM_TONN_summable_pow ν hν (ν k) hk hsν ℓ hℓ
  have hpowμ := ((hνl ℓ hℓ).1).1 hpowν
  rw [hZ ℓ hℓ, (YM_TONN_trace_pow_eq T b e μ hμ hK ℓ hpowμ).tsum_eq, (hνl ℓ hℓ).2]

end YM001.YM_TONN_TransferTrace
