/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Gauge structure of the Wilson transfer kernel (D20)

The temporal links `w` of one slice act on its spatial links by the slice gauge transformation
`(w • u)(x,ν) = w(x) u(x,ν) w(x+ν̂)⁻¹`. For a class function `rt` with a real inner-product
form `rt (a b⁻¹) = Σ_j ι(a)_j ι(b)_j` (e.g. `Re tr` of a unitary representation):
* the spatial action `A'` is gauge invariant;
* the temporal action is an inner product, `B'(u, w, u') = ⟨Ι(w • u'), Ι u⟩`;
* `⟨Ι(g • u), Ι(g • v)⟩ = ⟨Ι u, Ι v⟩`.
No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonSlice

open MeasureTheory Real Finset

namespace YM001.YM_TONN_WilsonGauge

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice

variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)] {i : Fin 4}
variable {G : Type*} [Group G]

/-- Shifts commute. -/
lemma sh_comm (x : Sp (n := n) i) {μ ν : Fin 4} (hμ : μ ≠ i) (hν : ν ≠ i) :
    sh (sh x μ hμ) ν hν = sh (sh x ν hν) μ hμ := by
  apply Subtype.ext
  funext k
  simp only [sh, shift, Function.update_apply]
  by_cases h1 : k = ν <;> by_cases h2 : k = μ <;> by_cases h3 : ν = μ <;> subst_vars <;> simp_all

/-- Spatial-link configurations of a slice (type synonym carrying the gauge action). -/
abbrev Cfg (n : Fin 4 → ℕ) [∀ μ, NeZero (n μ)] (i : Fin 4) (G : Type*) := Spa (n := n) i → G

/-- Slice gauge transformation. -/
def gact (w : Tim (n := n) i → G) (u : Spa (n := n) i → G) : Spa (n := n) i → G :=
  fun a => wt w a.1.1 * u a * (wt w (sh a.1.1 a.1.2 a.2))⁻¹

instance : MulAction (Tim (n := n) i → G) (Cfg n i G) where
  smul w u := gact w u
  one_smul u := by
    funext a
    show gact 1 u a = u a
    simp [gact, wt]
  mul_smul w₁ w₂ u := by
    funext a
    show gact (w₁ * w₂) u a = gact w₁ (gact w₂ u) a
    simp only [gact, wt, Pi.mul_apply, mul_inv_rev]
    group

lemma smul_def (w : Tim (n := n) i → G) (u : Cfg n i G) : w • u = gact w u := rfl

lemma us_gact (w : Tim (n := n) i → G) (u : Spa (n := n) i → G) (x : Sp (n := n) i)
    (μ : {μ // μ ≠ i}) : us (gact w u) x μ = wt w x * us u x μ * (wt w (sh x μ μ.2))⁻¹ := rfl

variable (rt : G → ℝ)

/-- **Gauge invariance of the spatial action.** -/
lemma A'_gact (hcl : ∀ g h, rt (h * g * h⁻¹) = rt g) (w : Tim (n := n) i → G)
    (u : Spa (n := n) i → G) : A' rt (gact w u) = A' rt u := by
  unfold A'
  refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun μ _ =>
    Finset.sum_congr rfl fun ν _ => ?_
  split_ifs with h
  · rfl
  · congr 1
    rw [us_gact, us_gact, us_gact, us_gact, sh_comm x μ.2 ν.2]
    have := hcl (us u x μ * us u (sh x μ μ.2) ν * (us u (sh x ν ν.2) μ)⁻¹ * (us u x ν)⁻¹) (wt w x)
    rw [← this]
    congr 1
    group

variable {m : ℕ} (ι : G → Fin m → ℝ)

/-- Sum over spatial links as a double sum. -/
lemma sum_spa (f : Spa (n := n) i → ℝ) :
    ∑ a, f a = ∑ x : Sp (n := n) i, ∑ ν : {ν // ν ≠ i}, f ⟨(x, ν.1), ν.2⟩ := by
  rw [← Finset.sum_product']
  let e : Spa (n := n) i ≃ Sp (n := n) i × {ν // ν ≠ i} :=
    { toFun := fun a => (a.1.1, ⟨a.1.2, a.2⟩), invFun := fun p => ⟨(p.1, p.2.1), p.2.2⟩,
      left_inv := fun a => rfl, right_inv := fun p => rfl }
  exact (Fintype.sum_equiv e _ _ fun a => rfl)

/-- Real coordinates of a configuration, indexed by `Fin M`. -/
noncomputable def coord (u : Spa (n := n) i → G) : Fin (Fintype.card (Spa (n := n) i × Fin m)) → ℝ :=
  fun k => ι (u ((Fintype.equivFin _).symm k).1) ((Fintype.equivFin _).symm k).2

lemma inner_coord (hrep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j) (u v : Spa (n := n) i → G) :
    ∑ k, coord ι u k * coord ι v k = ∑ a, rt (u a * (v a)⁻¹) := by
  unfold coord
  rw [Equiv.sum_comp (Fintype.equivFin (Spa (n := n) i × Fin m)).symm
    (fun p => ι (u p.1) p.2 * ι (v p.1) p.2), Fintype.sum_prod_type]
  exact Finset.sum_congr rfl fun a _ => (hrep (u a) (v a)).symm

/-- **The temporal action is an inner product.** -/
lemma B'_eq (hrep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j) (u : Spa (n := n) i → G)
    (w : Tim (n := n) i → G) (u' : Spa (n := n) i → G) :
    B' rt u w u' = ∑ k, coord ι (gact w u') k * coord ι u k := by
  rw [inner_coord rt ι hrep, sum_spa]
  rfl

/-- **Gauge invariance of the inner product.** -/
lemma inner_coord_gact (hcl : ∀ g h, rt (h * g * h⁻¹) = rt g)
    (hrep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j) (w : Tim (n := n) i → G)
    (u v : Spa (n := n) i → G) :
    ∑ k, coord ι (gact w u) k * coord ι (gact w v) k = ∑ k, coord ι u k * coord ι v k := by
  rw [inner_coord rt ι hrep, inner_coord rt ι hrep]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← hcl (u a * (v a)⁻¹) (wt w a.1.1)]
  simp only [gact]
  congr 1
  group

end YM001.YM_TONN_WilsonGauge
