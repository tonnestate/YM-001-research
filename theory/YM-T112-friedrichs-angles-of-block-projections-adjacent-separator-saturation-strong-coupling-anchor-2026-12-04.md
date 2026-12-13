# YM-T112 — Friedrichs angles of block projections: adjacent-separator saturation, Gaussian criterion obstruction, strong-coupling anchor

Date: 2026-12-04.

Task (owner): bound c_BC via ρ(X,Y) ≤ ρ(X,Z)ρ(Z,Y), and prove sup_B Σ_{C∼B} c_BC < 1 uniformly along the continuum trajectory, for all
physical sectors and including centerless groups. T079–T111 are kept unchanged.

Lean: `formal/YM001/FriedrichsAngle.lean`. Theorems: unit_mul_sub_one, plaquette_ball, trial_energy, slope_bound, exp_small, anchor.
All 6 compile with standard axioms only.

Setting:
- μ is the Euclidean Wilson measure.
- c_BC = ‖E_B E_C − E_{B∪C}‖ = ess sup_W ρ(X, Y | W), where X = C∖B, Y = B∖C, Z = B∩C and W = U_{(B∪C)ᶜ}.
- Z separates X from Y (no common plaquette), so X ⊥ Y | (Z, W).

## 1. Criterion ⇒ uniform gap (BEWIESEN, recalled from T111 §6)

S² ⪰ (1 − sup_B Σ_C c_BC) S.

Proof:
- For each pair, {h_B, h_C} ⪰ −c_BC (h_B + h_C).
- Commuting pairs have c = 0.
- Combine with the Schur test.

## 2. Plaquette lower bound for adjacent regions (genuine estimate, BEWIESEN)

**Lemma 2.1 (volume-uniform plaquette bound).** For SU(2) on the periodic 4D lattice:

    1 − E_μ Re U_p ≤ (2 log β + 18.5)/β   for β ≥ 1.

Proof:
- Trial ball:
  - Restrict every link to ‖U_e − 1‖ ≤ r = β^{−1/2}. The Haar mass of this ball is ≥ r³/(2π).
  - In the ball, ‖U_p − 1‖ ≤ 4r (Lean `plaquette_ball`), so β(1 − Re U_p) = β‖U_p − 1‖²/2 ≤ 8 (Lean `trial_energy`).
  - Hence log Z(β) ≥ −|E|(3/2 log β + log 2π) − 8|P|, with |P| = 3|E|/2.
- Convexity of log Z, together with log Z(β/2) ≤ 0, gives ⟨A⟩ ≤ 2K/β (Lean `slope_bound`).
- Divide by |P|. Lattice symmetry makes all plaquettes equal.

Twist sectors: the bound changes by +O(N_tw/|P|) = O(L⁻²). Each twisted plaquette costs at most 2β in the trial bound, and the twisted
plaquette variable z_pU_p is translation invariant.

General compact G: the same proof with χ_ρ/d_ρ for a faithful irreducible representation; the constants depend on dim G.

**Thm 2.2 (adjacent saturation).** Suppose X and Z share a plaquette p whose X-part and Z-part meet at vertices u, v that carry no W
link. Let f be the X-part transporter and h the inverse Z-part transporter, both as quaternions in ℝ⁴. Then:
- Gauge transformations at u and v are symmetries of μ(·|W). They act on f and h by the same SO(4) action, which is irreducible on ℝ⁴.
- By Schur's lemma, Cov(f, h | W) = (E[Re U_p | W]/4)·I, and each coordinate has variance 1/4. Therefore

      ρ(X, Z | W) ≥ E[Re U_p | W].

Centerless or general G:
- Replace f and h by ρ(f), ρ(h) in a faithful irreducible representation; ℝ^{d}⊗ℝ^{d} is irreducible under G×G.
- For SO(3), this gives ρ ≥ E[χ_adj(U_p) | W]/3.
- The center is not used anywhere.

**Cor 2.3 (rigorous obstruction for the separator-contraction route).** Put ε_β := (2 log β + 18.5)/β. Then:
- Markov's inequality on 1 − E[Re U_p|W] ≥ 0 shows that the set of W with both ρ(X,Z|W) ≥ 1 − √ε_β and ρ(Z,Y|W) ≥ 1 − √ε_β has
  μ-probability ≥ 1 − 2√ε_β.
- So the ess-sup of the exact contraction bound ρ(X,Z|W)ρ(Z,Y|W) is ≥ (1 − √ε_β)² → 1 as β(a) → ∞.
- The same holds for every chain of **adjacent** separators X–Z₁–Z₂–…–Y.

Consequence:
- Along the continuum trajectory, ρ(X,Y) ≤ ρ(X,Z)ρ(Z,Y) with adjacent factors gives no uniform c_BC < 1/D.
- The statement holds for all G, all sectors, and every block geometry with an interior straddling plaquette.

## 3. Criterion obstruction for massless Gaussian controls (BEWIESEN)

**Thm 3.1.** Consider the massless lattice Gaussian (the scalar analogue of the Maxwell control) and any periodic block cover with finite
overlap. Then sup_B Σ_C c_BC ≥ 1, whatever the block geometry or scale.

Proof:
- Suppose not. Then §1 gives gap(S) ≥ 1 − Σ > 0 uniformly in L.
- But the global lowest mode gives gap(S) ≤ Kλ₀(L)/λ_B → 0. This is T111 Thm 4.3 with the patch replaced by the torus mode;
  Lean `gauss_ratio`.

This holds even though, with Dirichlet W, every individual c_BC is < 1. The pair angles are individually fine; their sum fails.

Hence any proof of the boxed criterion must, at the block scale, separate YM from the massless field. For blocks of physical size
b ≪ ξ, where YM is perturbatively near-Gaussian, this fails; that part is heuristic and not proved for YM. The criterion can only hold
at b ≳ ξ, and that input is nonperturbative and OFFEN.

## 4. Strong-coupling anchor (BEWIESEN, all G, all sectors)

- Given W, the joint density of (X, Z) relative to the product of their own (Y-integrated) laws is ∝ e^{−βA_XZ}. A_XZ collects the
  straddling plaquettes, with osc ≤ 2βN_XZ.
- The normalised kernel k therefore lies in [Γ⁻³, Γ³], with Γ = e^{2βN_XZ}.
- The Hilbert–Schmidt bound gives ρ(X, Z | W) ≤ e^{6βN_XZ} − 1 ≤ 12βN_XZ for 6βN_XZ ≤ 1 (Lean `exp_small`).
- By the exact contraction:

      Σ_C c_BC ≤ 144 β² D N_XZ N_ZY < 1   if β < (12√(D N_XZ N_ZY))⁻¹   (Lean `anchor`).

Scope:
- Valid uniformly in L and in every sector; the twist changes only signs, not the oscillation.
- Valid for centerless G; the center is not used.
- It is an anchor at lattice-scale blocks only: in physical units N ∝ (b/a)³, and the condition collapses as a → 0.

## 5. Certificate discovery (owner's permission)

Not used.
- The obstructions in §2 and §3 are analytic and exact.
- A regression in Rust would only refit the pair angles, whose behaviour is fixed by Cor 2.3 and Thm 3.1.
- No numerical experiment was run.

## 6. Status

| part | status |
|---|---|
| S² ⪰ (1 − sup Σc)S | BEWIESEN |
| 1 − E Re U_p ≤ (2 log β + 18.5)/β, volume-uniform (SU(2); general G analogous) | BEWIESEN |
| ρ(X,Z\|W) ≥ E[Re U_p\|W] (Schur, nonabelian, centerless included) | BEWIESEN |
| adjacent-separator contraction saturates: ess-sup ≥ (1−√ε_β)² → 1 | BEWIESEN (obstruction) |
| massless Gaussian: sup Σc ≥ 1 for every geometry | BEWIESEN (obstruction) |
| strong-coupling anchor Σc ≤ 144β²DN_XZN_ZY | BEWIESEN |
| sup_B Σ c_BC < 1 uniformly along the trajectory (needs b ≳ ξ, separated separators) | OFFEN |
