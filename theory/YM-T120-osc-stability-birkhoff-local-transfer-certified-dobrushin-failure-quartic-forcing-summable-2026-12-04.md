# YM-T120 — Oscillation stability: exact global form (Birkhoff), local transfer (BEDINGT), certified Dobrushin failure on the crossover, Σε_k < ∞ iff one-loop closure

Date: 2026-12-04.

Task (owner):
- exploit osc(R_{k+1}) ≤ osc(R_k) + ε_k;
- give a volume-independent local version;
- prove Σε_k < ∞;
- certified brute force in Rust.

Reused: PNP T74, T76, T66 and RustedDuck UAK-002 (see §0). T079–T119 are unchanged.

Lean: `formal/YM001/OscStability.lean`. Theorems: step_bounds, inv_sq_partial, inv_sq_uniform. All 3 compile with standard axioms
only.

Rust: `solver/ym_dobrushin_cert/main.rs`.
- Runs in 0.7 s with outward rounding.
- An independent Monte Carlo check is consistent: lower bounds 0.3708 / 0.0837 / 0.4951 vs MC 0.372 / 0.084 / 0.502.

## 0. What was reused, and how

| source | content | use here |
|---|---|---|
| T74 Prop 1 + T75 correction | compression compatible ⇔ T*(O_Y) ⊆ O_X (backward closure); relative to the reachable set | the retained class must be closed under the linearised step (§4) |
| T76 §2d | under exp/log (Hadamard) squaring, rank grows 2^k + 1; no finite closure | no finite retained class is exactly closed, so ε_k > 0 always (§4) |
| T66 Thm 8.1 | a quadratic functional of a linear system is linear on Sym² | the one-loop (Gaussian / log-det) induced action closes at second-moment level; the error is O(g⁴) (§4) |
| UAK-002 Thm 1.1, (I3) | certified lowering composes per stage; one interval certificate per output | the RG induction is a composition of per-step squares; Rust uses one outward-rounded enclosure per output (§3) |
| T41 | — | not substantively applicable; not used |

## 1. Exact global stability, and its limit (BEWIESEN)

Setup:
- S_k = S^ret + R_k.
- R_{k+1} := T(S^ret + R_k) − T(S^ret) + τ_k, where T(S)(V) = −log∫e^{−S}K(V,·) and τ_k = T(S^ret) − ΠT(S^ret) is the truncation.

**Lemma 1.1** (Lean `step_bounds`, finite fibres).
- T(S^ret + R)(V) − T(S^ret)(V) = −log ν_V(e^{−R}) ∈ [inf R, sup R] for every positive kernel.
- Hence osc R_{k+1} ≤ osc R_k + ε_k, with ε_k = osc τ_k.

**Prop 1.2** (Birkhoff, ZITAT: Birkhoff 1957 / Bushell; the cone-contraction theorem, not re-read).
- osc = Hilbert projective distance between e^{−R} and 1.
- The step is a positive linear map on Boltzmann weights. This is the exact PNP-type contraction, linear in W = e^{−S}.
- Hence osc R_{k+1} ≤ tanh(Δ(K)/4)·osc R_k + ε_k, where Δ(K) = sup log[K(V,U)K(V′,U′)/(K(V,U′)K(V′,U))].
- **The e^{−S^ret} factors cancel**, so Δ depends on the kernel alone.

**Prop 1.3** (BEWIESEN). For product kernels K = Π_b k_b, Δ(K) = Σ_b Δ(k_b): the cross-ratio of a product is the product of the
cross-ratios, and the coordinates are independent.
- So Δ(K) = N_k·Δ(k) with N_k = #coarse links, and tanh(Δ/4) → 1.
- The volume-uniform global factor is α = 1: the owner's bound is exactly the optimal volume-uniform global statement.

**Remark 1.4.** osc R_0 and ε_k^glob are extensive (∝ N_k). At fixed physical volume, Σ_k ε_k^glob ≥ ε_0^glob ∝ (L/a)⁴ → ∞. The
global bound is therefore useless as a → 0. A local version is necessary.

## 2. Local version (BEDINGT on boundary-uniform Dobrushin)

Definitions:
- ‖F‖_loc := sup_y δ_y(F), where δ_y is the oscillation in fine link y with all others fixed.
- Kernel K = Π_b k_b. h_b := k_b(V′_b, ·)/k_b(V_b, ·) depends on fine links in N(b), and ω_b := osc log h_b.

**Thm 2.1** (proof here; Dobrushin–Föllmer comparison theorem ZITAT, Georgii Thm 8.20, not re-read).
- Assume the fluctuation specification of ν_V satisfies ‖C_k‖_∞ < 1 uniformly in V. Then

      ‖R_{k+1}‖_loc ≤ |N_b|(e^{ω_b} − 1) / (4(1 − ‖C_k‖)) · ‖R_k‖_loc + ε_k^loc,

  **volume-independently**.
- Proof:
  - δ_b(R_{k+1}) = sup|log ν_V^R(h_b) − log ν_V(h_b)|, using ν_{V′} = h_bν_V / ν_V(h_b).
  - The comparison theorem gives |ν^R(h) − ν(h)| ≤ Σ_{x∈N(b)} δ_x(h) Σ_y D_xy b_y, with D = Σ_n Cⁿ and b_y ≤ tanh(δ_y(R)/4) (T118
    tv_two_point).
  - Divide by inf h and use tanh(s) ≤ s. ∎
- The factor is not necessarily ≤ 1.

## 3. Certified obstruction: the hypothesis of Thm 2.1 fails on the whole crossover (BEWIESEN, certified)

Fluctuation specification for a fine link x: a vMF law on S³ with field β Σ_{6 staples} + a·Y. Here a·Y is a single vMF kernel
factor, present only if x lies on a coarse path.
- C_xy ≥ TV under a flip q → −q of one staple. Each staple can be changed arbitrarily by changing a neighbour link y; there are 18
  plaquette neighbours.
- A half-space lower bound applies, and the Archimedes reduction on S² gives
  - c1(κ) = 2P_κ(t > 0) − 1;
  - g(β, r) = E_κ[clamp(tβ/(r√(1−t²)), −1, 1)], with κ = √(r² + β²).
- c1 is increasing in κ: d/dκ P = Cov(1_{t>0}, t) ≥ 0 (Chebyshev).

**Thm 3.1** (certified, Rust: 4096 dyadic cells, outward rounding, exp ±2 ulp).
- **(A) Free fine links.** These carry no kernel factor; they are 7/8 of all links under b = 2 decimation. For every β ≥ β_D = 541/4096
  ≈ 0.13208, the row sum is ≥ 18c1(β) ≥ 1.0018.
- **(B) Links with one vMF kernel factor**, β ∈ [β_D, 4] and every a ≥ 0:
  - a ≤ 5β: as in (A), by cancelling the kernel field with 5 staples;
  - a > 5β: row ≥ c1(a) + 18g(β, a − 5β) ≥ 1, certified on 296 adaptive cells with r ≤ 40;
  - r ≥ 40: analytic tail. This uses 2(1−p(κ)) ≤ 3e√κ e^{−κ} and g ≥ (β/2r)P(t ≥ ½) − P(t < 0). The check is
    9β_D(1 − 1.5e√R e^{−R/2}) = 1.19 ≥ 30eR^{3/2}e^{−R} = 8.8·10⁻¹⁴, and both sides are monotone.
- Reference values of the lower bound 18c1: 0.42 at β = 0.0556; 1.90 at 0.25; 7.21 at 1; 13.58 at 2.3.

Consequences:
- Together with T118 (Dobrushin holds for β < 0.0556), the boundary-uniform route covers only β < 0.0556. It fails certifiably for
  β ≥ 0.1321, and so on the entire crossover and in the UV.
- The failure comes from large-field boundary conditions, through the sup over ω.
- This is **method-specific**: it does not refute a local stability bound itself. Any local version must use non-uniform
  (small/large-field) control, as in Bałaban (ZITAT).

## 4. Σε_k < ∞: exactly when the one-loop action is retained

**Prop 4.1** (BEWIESEN given the hypothesis; Lean `inv_sq_uniform`).
- Hypothesis: along one-loop β_k = β₁ + jΔβ (Δβ = 0.25751, j counted from the IR end),
  ε_k^loc ≤ C g_k⁴ + C′e^{−cβ_k/4} (small-field remainder + large-field suppression).
- Then, uniformly in a and L:

      Σ_k ε_k^loc ≤ 16C(1/β₁² + 1/(β₁Δβ)) + C′e^{−cβ₁/4}/(1 − e^{−cΔβ/4}).

- With β₁ = 2.3 the first factor is 16·1.877 = **30.04·C**.
- Lean: Σ_{j≤K} 1/(b + jd)² ≤ 1/b² + 1/(bd) for all K.

**Prop 4.2** (necessity, BEDINGT on a non-vanishing one-loop coefficient; T119).
- If the retained class omits any operator generated at O(g²), then ε_k ≥ c g_k² and Σε_k = ∞.
- So **Σε < ∞ ⟺ the retained class contains the complete one-loop induced action (mod O(g⁴)).**

**Structure** (T74/T66/T76).
- Closure of the retained class under the linearised step is T74 compatibility to order g².
- The one-loop part is log det of the fluctuation operator, i.e. second-moment (Sym²) level, as in T66 Thm 8.1. It is closed only in
  the **infinite-dimensional** class of exponentially decaying polymer functionals.
- T76 §2d: under exact exp/log no finite class closes. A certificate for the retained class is therefore necessarily analytic (a
  polymer norm), not finite brute force.

## 5. Maxwell / U(1) negative control (preserved)

- For noncompact U(1) the exact RG is Gaussian: retained = quadratic, ε_k = 0, and Lemma 1.1 and Prop 4.1 hold trivially. There is no
  gap.
- So oscillation stability together with Σε < ∞ is **gap-neutral**. Mass-gap information must come from additional nonabelian input.
  It cannot come from the invariant itself.

## 6. Status

| part | status |
|---|---|
| osc R_{k+1} ≤ osc R_k + ε_k (exact, any positive kernel) | BEWIESEN (Lean) |
| Birkhoff factor tanh(Δ(K)/4), independent of S^ret; Δ additive ⇒ volume-uniformly α = 1 | ZITAT (Birkhoff) / BEWIESEN (additivity) |
| local volume-independent recursion (Thm 2.1) | BEDINGT (boundary-uniform Dobrushin; comparison theorem ZITAT) |
| Dobrushin fails: free links β ≥ 0.13208; single-vMF-kernel links β ∈ [0.13208, 4], all a | BEWIESEN (certified Rust + analytic tail) |
| Σε < ∞ under the quartic remainder hypothesis, bound 30.04C + geometric term | BEWIESEN given the hypothesis (Lean) |
| Σε < ∞ ⟺ one-loop closure of the retained class | BEDINGT (one-loop coefficient ≠ 0) |
| uniform remainder ε_k ≤ Cg⁴ + C′e^{−c/g²} with small/large-field local norm | OFFEN (Bałaban ZITAT) |
| gap from the osc invariant | WIDERLEGT as a sole route (Maxwell control) |
