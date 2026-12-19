/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.D119Cert).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-! D119 arithmetic certificate (endpoint part): Taylor coefficients of u_b with
u'' = (r-b)u, u(0)=0, u'(0)=1, evaluated exactly in ℚ at R = 12, with the
geometric YM_TONN_tail bound. -/

namespace D119

/-- coefficients c_0..c_N (as a list, index order) via c_{n+2} = (c_{n-1} - b c_n)/((n+1)(n+2)). -/
def coeffs (b : ℚ) (N : ℕ) : List ℚ :=
  let rec go : ℕ → ℕ → ℚ → ℚ → ℚ → List ℚ → List ℚ
    | 0, _, _, _, _, acc => acc
    | fuel+1, n, a, c1, c2, acc =>
        let d := (a - b * c1) / (((n:ℚ) + 1) * ((n:ℚ) + 2))
        go fuel (n+1) c1 c2 d (d :: acc)
  (go (N - 2) 1 0 1 0 [0, 1, 0]).reverse

def evalPoly (l : List ℚ) (x : ℚ) : ℚ := l.foldr (fun c acc => c + x * acc) 0

def deriv (l : List ℚ) : List ℚ :=
  (l.zipIdx.map (fun (c, i) => (i:ℚ) * c)).drop 1

def absQ (q : ℚ) : ℚ := if q < 0 then -q else q

/-- YM_TONN_tail bounds (u, u') for |x| ≤ X after truncation at N = length-1. -/
def tails (l : List ℚ) (b X : ℚ) : ℚ × ℚ :=
  let N := l.length - 1
  let t := fun n => absQ (l.getD n 0) * X ^ n
  let m := max (max (t (N-2)) (t (N-1))) (t N)
  let ρ := (X^3 + b * X^2) / ((N:ℚ) * ((N:ℚ) + 1))
  (3 * m * ρ / (1 - ρ), 3 * m / X * ((N:ℚ) * ρ / (1 - ρ) + 3 * ρ / (1 - ρ)^2))

/-- signed endpoint check: s*u(R) > tail_u and s*u'(R) > tail_p, with ρ < 1/2. -/
def endpointOK (b : ℚ) (N : ℕ) (R s : ℚ) : Bool :=
  let l := coeffs b N
  let (tu, tp) := tails l b R
  let N' := l.length - 1
  decide ((R^3 + b * R^2) / ((N':ℚ) * ((N':ℚ) + 1)) < 1/2) &&
  decide (tu < s * evalPoly l R) && decide (tp < s * evalPoly (deriv l) R)

def b1 : ℚ := 23381074104 / 10^10
def b2 : ℚ := 40879494440 / 10^10



/-- sign check of u_b at r = b itself: s·u(b) > tail_u(b). -/
def atB (b : ℚ) (N : ℕ) (s : ℚ) : Bool :=
  let l := coeffs b N
  decide (b^3 + b * b^2 < (1/2) * ((N:ℚ) * ((N:ℚ) + 1))) &&
  decide ((tails l b b).1 < s * evalPoly l b)

/-- The six signs: u(b), u(R), u'(R) for b1 (all +) and b2 (all −), R = 16. -/
theorem YM_TONN_six_signs :
    atB b1 260 1 = true ∧ endpointOK b1 260 16 1 = true ∧
    atB b2 260 (-1) = true ∧ endpointOK b2 260 16 (-1) = true := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- Sturm spacing: zeros of u_b on [0,b] are ≥ π/√b apart, so at most one inner zero
for b1 (2π/√b1 > b1 ⇔ 4π² > b1³) and at most two for b2 (9π² > b2³). -/
theorem YM_TONN_sturm_spacing : b1 ^ 3 < 4 * Real.pi ^ 2 ∧ b2 ^ 3 < 9 * Real.pi ^ 2 := by
  have h := Real.pi_gt_three
  have h9 : (9:ℝ) < Real.pi ^ 2 := by nlinarith
  constructor <;> (simp only [b1, b2]; push_cast; nlinarith)

theorem YM_TONN_gap_arith : (2374048:ℚ)/10^7 < b1 + b2/2 - 1477163/356400 := by
  unfold b1 b2; norm_num

theorem YM_TONN_rot_arith : ((21633:ℚ)/10000) ^ 3 < 81/8 ∧ b1 + b2/2 < b1/2 + 3/2 * (21633/10000) := by
  unfold b1 b2; norm_num

end D119

#print axioms D119.YM_TONN_six_signs
#print axioms D119.YM_TONN_sturm_spacing
#print axioms D119.YM_TONN_gap_arith
#print axioms D119.YM_TONN_rot_arith
