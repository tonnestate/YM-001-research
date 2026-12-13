# YM-T117 — Sparse (OMP) Schwinger–Dyson certificates: exact locality lower bound; a uniform rate is equivalent to mixing

Date: 2026-12-04.

Task (owner): OMP over a dictionary of exact SD/loop identities; minimise ‖F − c − Σ_jα_jℒB_j‖ with few active terms; obtain the rate
‖R_k‖ ≤ Ce^{−ck^ν}; examine uniformity along the trajectory; implementation in Rust. T079–T116 are kept unchanged.

Lean: `formal/YM001/SparseCertificateLocality.lean`. Theorems: disjoint_dirichlet, residual_lower, rate_to_mixing, radius_exponent.
All 4 compile with standard axioms only.

Notation:
- ℒ = Σ_e(Δ_e − β∇_eA·∇_e) is reversible for μ.
- A general SD atom is Σ_e(D_eB_e − βB_eD_eA). The scalar case is B_e = ∇_eB, giving ℒB.
- The **complexity** of a certificate counts Peter–Weyl monomials, each with support ≤ s links. Counting "active terms" alone is
  meaningless: the single global atom ℒ(ℒ⁻¹(F − μF)) gives k = 1 exactly.

## 1. Exact locality lower bound (BEWIESEN)

**Thm 1.1.** Let Q be a set of links and let all atoms have B_e supported in Q, with B_e = 0 for e ∉ Q. Put
χ_F(Q) := ‖E_μ[F | U_{Qᶜ}] − μ(F)‖_{L²(μ)}. Then for every c and α:

    ‖F − c − Σ_j α_j(SD atom)_j‖_{L²(μ)} ≥ χ_F(Q).

Proof:
- Take h = E[F|U_{Qᶜ}] − μF.
- Each atom satisfies ⟨atom, h⟩_μ = −Σ_e E[B_e·∇_eh] = 0, because ∇_eh = 0 for e ∈ Q and B_e = 0 for e ∉ Q (Lean
  `disjoint_dirichlet`).
- Also ⟨F − c, h⟩ = ‖h‖².
- Then use `residual_lower`.

**Cor 1.2.** After k monomial atoms, Q_k has |Q_k| ≤ ks. So

    ‖R_k‖_μ ≥ inf_{|Q|≤ks} χ_F(Q).

A rate Ce^{−ck^ν} therefore forces χ_F(Q) ≤ Ce^{−c(|Q|/s)^ν} (Lean `rate_to_mixing`). For balls of radius r, this means
χ_F ≤ Ce^{−c r^{4ν}/s^ν} (Lean `radius_exponent`).

Since χ_F(Q) ≤ ‖F‖·ρ(U_{S_F}, U_{Qᶜ}), and χ_F is itself a conditional-correlation influence:
- ν ≥ 1/4 means exponential clustering in r;
- 0 < ν < 1/4 means stretched-exponential clustering.

**The boxed rate with ν > 0 independent of the volume is a mixing statement.** It cannot be obtained without clustering, whatever the
selection algorithm (OMP, Lasso, PNP contraction). Contraction leaves the feasible set and the functions involved unchanged (T114 §2).

**Haar norm.** Since dμ/dHaar ≤ 1/Z ≤ e^{z}, the bound becomes ‖R‖_{Haar} ≥ e^{−z/2}χ_F(Q). It is weaker but of the same type.

## 2. Certified rate at fixed volume (BEWIESEN, from T116)

- The T116 certificate with Taylor degree N uses k ≤ n(N + 2j_F + 4)^{3n} monomials.
- So N ≥ (k/n)^{1/(3n)} − 2j_F − 4, and

      ‖R_k‖ ≤ C_F·r_{N(k)}(z) ≤ C exp(−c·k^{1/(3n)}·log(k^{1/(3n)}/(ez)))   for N ≥ e³z.

- This is the boxed form with **ν = 1/(3n) = 1/(12(L/a)⁴)**. It is volume- and spacing-dependent, ν → 0 along the trajectory, and it is
  consistent with §1.
- A greedy OMP selection can lower k, but without RIP or incoherence it has no guarantee. The SD dictionary is highly coherent:
  overlapping supports, and ℒ is non-diagonal in the monomial basis.

## 3. Continuum trajectory (BEWIESEN / BEDINGT)

- A physical F has |S_F| ∝ (ℓ_F/a)⁴, so k ≥ |S_F|/s → ∞. Uniformity is only meaningful in physical units, k·a⁴.
- By Cor 1.2, a rate in physical volume requires that χ_F decays in physical distance r_phys = ra, i.e. physical clustering.
- Maxwell / massless control: for the scalar Gaussian, E[φ(0)|outside the ball] is a harmonic-measure average with variance ≍ r⁻². So
  χ ≍ r⁻¹ (ZITAT for the harmonic-measure asymptotics), and ‖R_k‖ ≳ k^{−1/4}. No stretched exponential is possible, so the control fails
  correctly.

## 4. Implementation

- Not run, on purpose. The obstruction in §1 holds for **every** discovered certificate and every selection algorithm.
- An exact Rust OMP in the Haar norm would be possible: the Gram entries ⟨ℒφ_i, ℒφ_j⟩_{Haar} are Clebsch–Gordan algebraic numbers.
  It could only find certificates with ν = O(1/volume) or local ones above the χ_F barrier.
- No numerical experiment was carried out.

## 5. Status

| part | status |
|---|---|
| ‖R‖_μ ≥ χ_F(Q) for every certificate supported in Q | BEWIESEN |
| uniform rate ν > 0 ⇒ (stretched-)exponential clustering | BEWIESEN (obstruction) |
| fixed-volume certified rate ν = 1/(3n) | BEWIESEN |
| OMP best-k guarantee for the SD dictionary | OFFEN (coherent dictionary) |
| Maxwell control ‖R_k‖ ≳ k^{−1/4} | BEDINGT (harmonic-measure ZITAT) |
| continuum uniform rate | ⇔ physical clustering, OFFEN |
