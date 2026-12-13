# YM-T092 — Exact 2D surface convolution: screening bound; mixed-plaquette obstruction

Date: 2026-12-04. Input: the owner's reading of H. Shen, *Anisotropic lattice Yang–Mills: mass gap at semi-strong couplings*
(Thm 1.2, (2.4), §3, §5–6), plus the owner's own derivations. Shen's paper was read in T093 (§1–3, §5, §6). T079–T091 and the Lean files are
unchanged.

## 1. SU(2) heat-kernel data (checked, BEWIESEN)

**Partition function.** x = cos θ, with Haar density (2/π)sin²θ, and (1/π)∫₀^π e^{β cos θ}sin²θ dθ = I₁(β)/β. Hence
Z_β = 2I₁(β)/β.

**Eigenvalues.**
- sin(nθ)sin θ = ½[cos((n−1)θ) − cos((n+1)θ)] and ∫₀^π e^{β cos θ}cos(mθ)dθ = πI_m(β).
- With the recurrence I_{n−1} − I_{n+1} = (2n/β)I_n this gives **r_j = I_{2j+1}/I₁**.
- I_{n+1} < I_n, so r_{1/2} = I₂/I₁ is the largest nontrivial eigenvalue.

**Gap bound.**
- 1 − r_{1/2} = E_{k_β}[v] with v = 1 − cos θ, and the v-density is ∝ e^{−βv}√(v(2−v)).
- For β ≥ 1: the numerator is ≥ (1/2β)·(2β)^{−3/2}e^{−1}, and the denominator is ≤ √2Γ(3/2)β^{−3/2}.
- Hence 1 − r_{1/2} ≥ 1/(4e√π β) > 1/(32β). Correct.

## 2. Surface recombination and screening (BEWIESEN)

**Recombination.**
- ∫f(Ag)h(g⁻¹B)dg = (f*h)(AB) by Haar invariance.
- Integrating a planar disc of A plaquettes whose interior links occur in no other factor (dual spanning tree) gives k_β^{*A}(W).
  This is the exact Migdal 2D integration.

**Sup bound.**
- k^{*A} − 1 = (k−1)*(k^{*(A−1)} − 1). Cauchy–Schwarz for convolution and ‖K|_{L²₀}‖ = r_{1/2} give
  ‖k^{*A} − 1‖_∞ ≤ r_{1/2}^{A−2}‖k−1‖₂². Correct.

**Constant (owner's C_H is correct; earlier "correction" retracted 2026-12-04, see T093 §0).**
- ‖k−1‖₂² = ‖k‖₂² − 1 ≤ ‖k‖₂² = ∫k² ≤ sup k · ∫k = sup k = e^β/Z_β. No upper bound on Z_{2β} is needed.
- Lower bound Z_β ≥ c_H e^{β−1/2}β^{−3/2}, c_H = 8/(3π³), correct for β ≥ 1.
- Hence ‖k−1‖₂² ≤ e^{1/2}β^{3/2}/c_H = C_H β^{3/2}, **C_H = 3π³e^{1/2}/8 ≈ 19.2**. (Asymptotically ‖k−1‖₂² ~ (√π/4)β^{3/2}.)
- The value C ≈ 4.0·10² written here earlier is superseded; the claim that C_H "does not suffice" was wrong.

**Surface screening theorem (isolated integrable surface).**

    sup_W |k_β^{*A}(W) − 1| ≤ C_H β^{3/2} e^{−(A−2)/(32β)},   C_H = 3π³e^{1/2}/8.

- A = O(β log β) suffices; the constant enters only through the log.
- This holds uniformly in W, including W = −I.
- It applies to **isolated** surfaces only, i.e. surfaces whose interior links occur in no other factor.
- U(1) obeys the same bound with its own heat-kernel gap. So the mechanism is 2D screening and **not nonabelian**, as the owner
  notes.

**Shen §6 replacement.**
- The positive split K_A(W₁)K_A(W₂) = (1−ε_A)² + R_A, R_A ≥ 0, gives p_A ≤ 1 − (1−ε)²/(1+ε)² = 4ε_A/(1+ε_A)² ≤ 4ε_A. Correct,
  with ε_A = C_H β^{3/2}e^{−(A−2)/(32β)}.
- Versus Shen's (1−e^{−4β})^A, the characteristic area drops from O(e^{4β}) to O(β log β).
- Inserting this into Shen's Thm 6.1 is OFFEN: the geometry and the unprotected-link conditions are not checked.

## 3. Obstruction: perturbation around decoupled 12/34 layers (BEWIESEN)

**Haar holonomy.**
- A 13-plaquette has its four links in four distinct layers: the 12-planes at (x₃,x₄) and (x₃+1,x₄), and the 34-planes at (x₁,x₂)
  and (x₁+1,x₂).
- Under μ₀ = ⊗μ_L, each link is Haar distributed (gauge invariance at an endpoint) and the layers are independent. So the mixed
  holonomy is Haar, for any intra-layer β.

**Growth of the mixed factor.**
- E_{μ₀}(L_β − 1)² = Z_{2β}/Z_β² − 1 ~ (√π/4)β^{3/2}.
- TV(Haar, k_β) → 1.
- The isotropic mixed factor is not a small perturbation of μ₀, and a direct perturbative treatment is excluded.
- Not excluded: coupled reconstructions in which the mixed plaquettes are not perturbations.

## 4. Marking obstruction in the isotropic random-graph expansion (BEDINGT)

- The owner's estimate gives P(p unmarked) ≤ A(β) + e^{−2β}, where E v_p ≤ A(β) = (8 + log β − ⅔ log c_H)/β. The step itself is
  Markov's inequality on {v¹ + v² > 2}. By the union bound, all four boundary links of a layer plaquette are protected with
  probability → 1.
- **Caveat (closed by T098 Lemma 2.1, which proves the bound):** the volume-uniform bound E v_p ≤ A(β) was **not in the YM-001 ledger** (grep of theory/, protocol/, proofbook). It is
  plausible via the Gibbs variational principle, but here it is BEDINGT on that unrecorded estimate.
- This agrees with the earlier ledger entry "Shen pointwise-marking obstruction: q ≥ 1 − exp(−2 osc V)".

## 5. Status

| part | status |
|---|---|
| Z_β = 2I₁/β, r_j = I_{2j+1}/I₁, 1 − r_{1/2} > 1/(32β) | BEWIESEN |
| isolated-surface screening sup\|k^{*A} − 1\| ≤ Cβ^{3/2}e^{−(A−2)/(32β)} | BEWIESEN (C_H = 3π³e^{1/2}/8) |
| Shen-type remainder probability p_A ≤ 4ε_A | BEWIESEN locally; insertion into Shen Thm 6.1 OFFEN |
| mixed plaquette Haar under μ₀; Var ~ (√π/4)β^{3/2}; TV → 1 | BEWIESEN (obstruction to perturbation around layers) |
| isotropic marking ⇒ protected links | BEDINGT (E v_p ≤ A(β) not in ledger) |
| coupled multi-dimensional surface reconstruction; nonabelian IR bound | OFFEN |
