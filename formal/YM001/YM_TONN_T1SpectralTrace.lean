/-
YM_TONN_ formalization, YM-001 — T1 Spectral Trace (2026-12-18).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. External inputs
(trace class and positivity of the Wilson transfer matrix: RECON-D20 / Osterwalder–Seiler; simple top eigenvalue:
Perron–Frobenius/Jentzsch, D86) enter only through the hypothesis `IsTransferSpectrum` and are not formalized here.

Content (namespace `YM001.T1.SpectralTrace`):
* `YM_TONN_T1ST_trace_eq_one_add` : Tr((T/λ₀)^ℓ) = 1 + A, A = Σ_{n≥1}(λ_n/λ₀)^ℓ (eigenvalues with multiplicity).
* `YM_TONN_T1ST_trace_bound_iff` : Tr((T/λ₀)^ℓ) ≤ 4801/4800 ↔ A ≤ 1/4800.
* `YM_TONN_T1ST_degenerate_vacuum_violates` : a second eigenvalue equal to λ₀ forces Tr ≥ 2.
* `YM_TONN_T1ST_dirDefect_le_trace` : each direction defect d ≤ 2 log Tr((T/λ₀)^ℓ).
* `YM_TONN_T1ST_entry_of_traces` (R′ ⇒ T1) : the four box traces ≤ 4801/4800 ⇒ rectDefect Z (A1 n) < 1/160.
* `YM_TONN_T1ST_rg_trace_transport` : if μ_b = c·μ_f² (time decimation), the normalized traces agree:
  Tr((T_b/λ₀ᵇ)^k) = Tr((T_f/λ₀ᶠ)^{2k}). RG transports the trace *as the same number*; it does not supply a bound.
* `YM_TONN_T1ST_uniform_gap_of_traces` : R′ composed with `YM_TONN_uniform_physical_gap` (TheoremAChain Part IV, B_UV = 0).
-/
import Mathlib
import YM001.YM_TONN_EntrySpectral
import YM001.YM_TONN_TheoremAChain

open Real

namespace YM001.T1.SpectralTrace

open YM001.YM_TONN_WeightedGrover YM001.YM_TONN_TransferGap

/-- Normalized transfer trace `Tr((T/λ₀)^ℓ)` in eigenvalue form (eigenvalues listed with multiplicity, `μ 0 = λ₀`). -/
noncomputable def YM_TONN_normTrace (μ : ℕ → ℝ) (ℓ : ℕ) : ℝ := ∑' n, (μ n / μ 0) ^ ℓ

theorem YM_TONN_T1ST_trace_eq_one_add (μ : ℕ → ℝ) (ℓ : ℕ) (h0 : 0 < μ 0)
    (hs1 : Summable (fun n => μ n ^ ℓ)) :
    YM_TONN_normTrace μ ℓ = 1 + ∑' n, (μ (n + 1) / μ 0) ^ ℓ := by
  have hsp := YM001.YM_TONN_EntrySpectral.YM_TONN_split_sum μ ℓ h0 hs1
  have hp : μ 0 ^ ℓ ≠ 0 := (pow_pos h0 ℓ).ne'
  have ht : YM_TONN_normTrace μ ℓ = (∑' n, μ n ^ ℓ) / μ 0 ^ ℓ := by
    unfold YM_TONN_normTrace; simp_rw [div_pow]; exact tsum_div_const
  rw [ht, hsp, mul_div_cancel_left₀ _ hp]

theorem YM_TONN_T1ST_trace_bound_iff (μ : ℕ → ℝ) (ℓ : ℕ) (h0 : 0 < μ 0)
    (hs1 : Summable (fun n => μ n ^ ℓ)) :
    YM_TONN_normTrace μ ℓ ≤ 4801 / 4800 ↔ ∑' n, (μ (n + 1) / μ 0) ^ ℓ ≤ 1 / 4800 := by
  rw [YM_TONN_T1ST_trace_eq_one_add μ ℓ h0 hs1]
  constructor <;> intro h <;> linarith

/-- Ground-state multiplicity: a second eigenvalue equal to `λ₀` gives `Tr ≥ 2`, so R′ forces a simple vacuum. -/
theorem YM_TONN_T1ST_degenerate_vacuum_violates (μ : ℕ → ℝ) (ℓ : ℕ) (hnn : ∀ n, 0 ≤ μ n)
    (h0 : 0 < μ 0) (hs1 : Summable (fun n => μ n ^ ℓ)) (hdeg : μ 1 = μ 0) :
    2 ≤ YM_TONN_normTrace μ ℓ := by
  rw [YM_TONN_T1ST_trace_eq_one_add μ ℓ h0 hs1]
  have hsA : Summable (fun n => (μ (n + 1) / μ 0) ^ ℓ) := by
    have := ((summable_nat_add_iff 1).mpr hs1).div_const (μ 0 ^ ℓ)
    simpa [div_pow] using this
  have h1 : (μ (0 + 1) / μ 0) ^ ℓ ≤ ∑' n, (μ (n + 1) / μ 0) ^ ℓ :=
    hsA.le_tsum 0 (fun j _ => pow_nonneg (div_nonneg (hnn _) h0.le) ℓ)
  rw [zero_add, hdeg, div_self h0.ne', one_pow] at h1
  linarith

theorem YM_TONN_T1ST_dirDefect_le_trace (Z : Rect → ℝ) (i : Fin 4) (R : Rect) (μ : ℕ → ℝ) (ℓ : ℕ)
    (c : ℝ) (hspec : IsTransferSpectrum Z i R μ ℓ c) :
    dirDefect Z i R ≤ 2 * log (YM_TONN_normTrace μ ℓ) := by
  obtain ⟨-, hnn, -, h0, hs1, hs2, -, hZ1, hZ2, -⟩ := hspec
  have hd := YM001.YM_TONN_EntrySpectral.YM_TONN_purity_le_two_log μ ℓ hnn h0 hs1 hs2
  rw [YM_TONN_dirDefect_eq, hZ1, hZ2, YM_TONN_T1ST_trace_eq_one_add μ ℓ h0 hs1]
  linarith

theorem YM_TONN_T1ST_entry_of_traces (Z : Rect → ℝ) (n : ℝ)
    (μ1 μ2 μ3 μ4 : ℕ → ℝ) (ℓ1 ℓ2 ℓ3 ℓ4 : ℕ) (c1 c2 c3 c4 : ℝ)
    (s1 : IsTransferSpectrum Z 0 (A1 n) μ1 ℓ1 c1) (s2 : IsTransferSpectrum Z 1 (A2 n) μ2 ℓ2 c2)
    (s3 : IsTransferSpectrum Z 2 (A3 n) μ3 ℓ3 c3) (s4 : IsTransferSpectrum Z 3 (A4 n) μ4 ℓ4 c4)
    (t1 : YM_TONN_normTrace μ1 ℓ1 ≤ 4801 / 4800) (t2 : YM_TONN_normTrace μ2 ℓ2 ≤ 4801 / 4800)
    (t3 : YM_TONN_normTrace μ3 ℓ3 ≤ 4801 / 4800) (t4 : YM_TONN_normTrace μ4 ℓ4 ≤ 4801 / 4800) :
    rectDefect Z (A1 n) < 1 / 160 := by
  have d1 := YM_TONN_T1ST_dirDefect_le_trace Z 0 _ μ1 ℓ1 c1 s1
  have d2 := YM_TONN_T1ST_dirDefect_le_trace Z 1 _ μ2 ℓ2 c2 s2
  have d3 := YM_TONN_T1ST_dirDefect_le_trace Z 2 _ μ3 ℓ3 c3 s3
  have d4 := YM_TONN_T1ST_dirDefect_le_trace Z 3 _ μ4 ℓ4 c4 s4
  have hpath := YM_TONN_rectDefect_path1234 Z (A1 n)
  have e2 : doubleA (A1 n) = A2 n := by simp [doubleA, A1, A2]
  have e3 : doubleB (A2 n) = A3 n := by simp [doubleB, A2, A3]
  have e4 : doubleC (A3 n) = A4 n := by simp [doubleC, A3, A4]
  rw [e2, e3, e4] at hpath
  -- 2 log t ≤ 2 log(4801/4800) < 2/4800 for 1 ≤ t ≤ 4801/4800
  have key : ∀ t : ℝ, 0 < t → t ≤ 4801 / 4800 → 2 * log t ≤ 2 * log (4801 / 4800) := fun t ht h =>
    by have := log_le_log ht h; linarith
  have hlt : log (4801 / 4800 : ℝ) < 1 / 4800 := by
    have := log_lt_sub_one_of_pos (show (0:ℝ) < 4801 / 4800 by norm_num) (by norm_num)
    linarith
  have pos : ∀ (μ : ℕ → ℝ) ℓ (i : Fin 4) R c, IsTransferSpectrum Z i R μ ℓ c → 0 < YM_TONN_normTrace μ ℓ :=
    fun μ ℓ i R c h => by
      obtain ⟨-, hnn, -, h0, hs1, -⟩ := h
      rw [YM_TONN_T1ST_trace_eq_one_add μ ℓ h0 hs1]
      have : 0 ≤ ∑' n, (μ (n + 1) / μ 0) ^ ℓ :=
        tsum_nonneg fun n => pow_nonneg (div_nonneg (hnn _) h0.le) ℓ
      linarith
  have k1 := key _ (pos _ _ _ _ _ s1) t1; have k2 := key _ (pos _ _ _ _ _ s2) t2
  have k3 := key _ (pos _ _ _ _ _ s3) t3; have k4 := key _ (pos _ _ _ _ _ s4) t4
  rw [hpath]
  nlinarith

/-- RG time decimation transports the normalized trace exactly (same number at both scales). -/
theorem YM_TONN_T1ST_rg_trace_transport (μf μb : ℕ → ℝ) (c : ℝ) (hc : 0 < c) (hf0 : 0 < μf 0)
    (hb : ∀ n, μb n = c * μf n ^ 2) (k : ℕ) :
    YM_TONN_normTrace μb k = YM_TONN_normTrace μf (2 * k) := by
  unfold YM_TONN_normTrace
  congr 1; ext n
  rw [hb n, hb 0, mul_div_mul_left _ _ hc.ne', ← div_pow, ← pow_mul]

/-- R′ ⇒ T1 entry ⇒ uniform physical gap (TheoremAChain Part IV with B_UV = 0). -/
theorem YM_TONN_T1ST_uniform_gap_of_traces {Θ : Type*}
    (a : Θ → ℝ) (L0 : Θ → ℕ) (ℓ0 : ℝ) (ha : ∀ θ, 0 < a θ) (hL0 : ∀ θ, 0 < L0 θ)
    (hphys : ∀ θ, a θ * L0 θ ≤ ℓ0) (Z : Θ → Rect → ℝ)
    (hTR : ∀ θ i R, PosNatRect R → TransferRep (Z θ) i R)
    (μ1 μ2 μ3 μ4 : Θ → ℕ → ℝ) (ℓ1 ℓ2 ℓ3 ℓ4 : Θ → ℕ) (c1 c2 c3 c4 : Θ → ℝ)
    (s1 : ∀ θ, IsTransferSpectrum (Z θ) 0 (A1 (L0 θ : ℝ)) (μ1 θ) (ℓ1 θ) (c1 θ))
    (s2 : ∀ θ, IsTransferSpectrum (Z θ) 1 (A2 (L0 θ : ℝ)) (μ2 θ) (ℓ2 θ) (c2 θ))
    (s3 : ∀ θ, IsTransferSpectrum (Z θ) 2 (A3 (L0 θ : ℝ)) (μ3 θ) (ℓ3 θ) (c3 θ))
    (s4 : ∀ θ, IsTransferSpectrum (Z θ) 3 (A4 (L0 θ : ℝ)) (μ4 θ) (ℓ4 θ) (c4 θ))
    (Rprime : ∀ θ, YM_TONN_normTrace (μ1 θ) (ℓ1 θ) ≤ 4801 / 4800 ∧ YM_TONN_normTrace (μ2 θ) (ℓ2 θ) ≤ 4801 / 4800 ∧
      YM_TONN_normTrace (μ3 θ) (ℓ3 θ) ≤ 4801 / 4800 ∧ YM_TONN_normTrace (μ4 θ) (ℓ4 θ) ≤ 4801 / 4800) :
    ∀ θ j (μ : ℕ → ℝ) ℓ c,
      IsTransferSpectrum (Z θ) 0 (A1 ((2 ^ j * L0 θ : ℕ) : ℝ)) μ ℓ c →
      ∀ k, k ≠ 0 → μ k ≤ μ 0 * exp (-(a θ * (log (32 / 15) / ℓ0))) :=
  YM001.YM_TONN_TheoremAChain.YM_TONN_uniform_physical_gap a L0 ℓ0 ha hL0 hphys Z hTR (fun _ => 0)
    (fun _ => le_rfl) (fun θ => by
      have := YM_TONN_T1ST_entry_of_traces (Z θ) _ _ _ _ _ _ _ _ _ _ _ _ _
        (s1 θ) (s2 θ) (s3 θ) (s4 θ) (Rprime θ).1 (Rprime θ).2.1 (Rprime θ).2.2.1 (Rprime θ).2.2.2
      linarith)


/-! ### Momentenungleichungen (Owner-Vorschlag 2026-12-18): Unterdrückung des Anregungsanteils in der Zeit -/

/-- Excitation sum `A(s) = Σ_{j≥1} r_j^s` with `r_j = μ_{j+1}/μ₀`. -/
noncomputable def YM_TONN_excit (μ : ℕ → ℝ) (s : ℕ) : ℝ := ∑' n, (μ (n + 1) / μ 0) ^ s

/-- `A(m·s) ≤ A(s)^m` for `m ≥ 1` (ℓ^p-Monotonie; Spezialfall m = 2: `A(2s) ≤ A(s)²`). -/
theorem YM_TONN_T1ST_excit_mul_le (μ : ℕ → ℝ) (s : ℕ) (hnn : ∀ n, 0 ≤ μ n) (h0 : 0 < μ 0)
    (hsum : ∀ t : ℕ, 0 < t → Summable (fun n => (μ (n + 1) / μ 0) ^ t)) (hs : 0 < s) :
    ∀ m : ℕ, YM_TONN_excit μ (s * (m + 1)) ≤ YM_TONN_excit μ s ^ (m + 1) := by
  set x : ℕ → ℝ := fun n => (μ (n + 1) / μ 0) ^ s with hx
  have hxnn : ∀ n, 0 ≤ x n := fun n => pow_nonneg (div_nonneg (hnn _) h0.le) s
  have hxs : Summable x := hsum s hs
  have hrw : ∀ m : ℕ, YM_TONN_excit μ (s * m) = ∑' n, x n ^ m := fun m => by
    unfold YM_TONN_excit; congr 1; ext n; rw [hx, ← pow_mul]
  have hxle : ∀ n, x n ≤ ∑' k, x k := fun n => hxs.le_tsum n (fun j _ => hxnn j)
  intro m
  rw [hrw, show YM_TONN_excit μ s = ∑' n, x n by simp [YM_TONN_excit, hx]]
  induction m with
  | zero => simp
  | succ m ih =>
    have hsm : Summable (fun n => x n ^ (m + 1)) := by
      have := hsum (s * (m + 1)) (by positivity)
      simpa [hx, ← pow_mul] using this
    have hsm2 : Summable (fun n => x n ^ (m + 1 + 1)) := by
      have := hsum (s * (m + 1 + 1)) (by positivity)
      simpa [hx, ← pow_mul] using this
    calc ∑' n, x n ^ (m + 1 + 1) ≤ ∑' n, (∑' k, x k) * x n ^ (m + 1) := by
          refine hsm2.tsum_le_tsum (fun n => ?_) (hsm.mul_left _)
          rw [pow_succ, mul_comm]
          exact mul_le_mul_of_nonneg_right (hxle n) (pow_nonneg (hxnn n) _)
      _ = (∑' k, x k) * ∑' n, x n ^ (m + 1) := tsum_mul_left
      _ ≤ (∑' k, x k) * (∑' k, x k) ^ (m + 1) :=
          mul_le_mul_of_nonneg_left ih (tsum_nonneg hxnn)
      _ = (∑' k, x k) ^ (m + 1 + 1) := by ring

/-- Lückenform: alle `r_j ≤ q` ⇒ `A(s + t) ≤ q^t · A(s)`. -/
theorem YM_TONN_T1ST_excit_gap_le (μ : ℕ → ℝ) (s t : ℕ) (q : ℝ) (hnn : ∀ n, 0 ≤ μ n) (h0 : 0 < μ 0)
    (hq : ∀ n, μ (n + 1) / μ 0 ≤ q)
    (hs : Summable (fun n => (μ (n + 1) / μ 0) ^ s)) :
    YM_TONN_excit μ (s + t) ≤ q ^ t * YM_TONN_excit μ s := by
  unfold YM_TONN_excit
  have hr : ∀ n, 0 ≤ μ (n + 1) / μ 0 := fun n => div_nonneg (hnn _) h0.le
  have hbound : ∀ n, (μ (n + 1) / μ 0) ^ (s + t) ≤ q ^ t * (μ (n + 1) / μ 0) ^ s := fun n => by
    rw [pow_add, mul_comm]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (hr n) (hq n) t) (pow_nonneg (hr n) _)
  have hL : Summable (fun n => (μ (n + 1) / μ 0) ^ (s + t)) :=
    Summable.of_nonneg_of_le (fun n => pow_nonneg (hr n) _) hbound (hs.mul_left _)
  rw [← tsum_mul_left]
  exact hL.tsum_le_tsum hbound (hs.mul_left _)

/-- Doppelungsform von (R′): `A(s)^(m+1) ≤ 1/4800` bei Zeitausdehnung `ℓ = s(m+1)` ⇒ `Tr((T/λ₀)^ℓ) ≤ 4801/4800`. -/
theorem YM_TONN_T1ST_trace_of_entry_moment (μ : ℕ → ℝ) (s m : ℕ) (hnn : ∀ n, 0 ≤ μ n) (h0 : 0 < μ 0)
    (hsum : ∀ t : ℕ, 0 < t → Summable (fun n => (μ (n + 1) / μ 0) ^ t)) (hs : 0 < s)
    (hs1 : Summable (fun n => μ n ^ (s * (m + 1))))
    (hentry : YM_TONN_excit μ s ^ (m + 1) ≤ 1 / 4800) :
    YM_TONN_normTrace μ (s * (m + 1)) ≤ 4801 / 4800 := by
  rw [YM_TONN_T1ST_trace_bound_iff μ _ h0 hs1]
  have := YM_TONN_T1ST_excit_mul_le μ s hnn h0 hsum hs m
  exact le_trans this hentry

/-- Gegenrichtung: (R′) bei `ℓ = s(m+1)` ist durch jede Einstiegsschranke bei `s` impliziert, aber nie schwächer:
`A(s(m+1)) ≤ A(s)^(m+1)`; also ist `A(s)^(m+1) ≤ 1/4800` mindestens so stark wie (R′). -/
theorem YM_TONN_T1ST_entry_not_weaker (μ : ℕ → ℝ) (s m : ℕ) (hnn : ∀ n, 0 ≤ μ n) (h0 : 0 < μ 0)
    (hsum : ∀ t : ℕ, 0 < t → Summable (fun n => (μ (n + 1) / μ 0) ^ t)) (hs : 0 < s)
    (hentry : YM_TONN_excit μ s ^ (m + 1) ≤ 1 / 4800) :
    YM_TONN_excit μ (s * (m + 1)) ≤ 1 / 4800 :=
  le_trans (YM_TONN_T1ST_excit_mul_le μ s hnn h0 hsum hs m) hentry

end YM001.T1.SpectralTrace

#print axioms YM001.T1.SpectralTrace.YM_TONN_T1ST_trace_eq_one_add
#print axioms YM001.T1.SpectralTrace.YM_TONN_T1ST_trace_bound_iff
#print axioms YM001.T1.SpectralTrace.YM_TONN_T1ST_degenerate_vacuum_violates
#print axioms YM001.T1.SpectralTrace.YM_TONN_T1ST_dirDefect_le_trace
#print axioms YM001.T1.SpectralTrace.YM_TONN_T1ST_entry_of_traces
#print axioms YM001.T1.SpectralTrace.YM_TONN_T1ST_rg_trace_transport
#print axioms YM001.T1.SpectralTrace.YM_TONN_T1ST_uniform_gap_of_traces
#print axioms YM001.T1.SpectralTrace.YM_TONN_T1ST_excit_mul_le
#print axioms YM001.T1.SpectralTrace.YM_TONN_T1ST_excit_gap_le
#print axioms YM001.T1.SpectralTrace.YM_TONN_T1ST_trace_of_entry_moment
#print axioms YM001.T1.SpectralTrace.YM_TONN_T1ST_entry_not_weaker
