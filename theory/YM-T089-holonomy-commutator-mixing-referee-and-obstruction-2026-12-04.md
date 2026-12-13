# YM-T089 — Holonomy-commutator mixing: referee and rigorous obstruction

Date: 2026-12-04. Input: owner candidate "spectral mixing by nonabelian group commutators". T079–T088 frozen and unchanged.
Outcome: **rigorous obstruction for this specific mechanism** (owner criterion for writing a file). No comparison inequality.

## 1. Referee of the group theory (BEWIESEN, all correct)

**Fourier coefficient of the commutator law.**
- ∫ρ(U)Aρ(U)⁻¹dU = (tr A/d_ρ) I, applied to A = ρ(V), gives ∫ρ(UVU⁻¹)dU = (χ_ρ(V)/d_ρ) I.
- Then ∫(χ_ρ(V)/d_ρ)ρ(V)⁻¹dV = I/d_ρ², by Schur orthogonality.
- K_C is right convolution with μ_C. By Peter–Weyl, K_C = 1/d_ρ² on the ρ-block, so Δ_C = 1 − 1/d_min². The table is correct;
  U(1) gives Δ_C = 0.

**Frobenius density (SU(2)).**
- k_C = Σ_n χ_n/n, with χ_n(θ) = sin(nθ)/sin θ.
- Σ_n sin(nθ)/n = (π−θ)/2 on (0, 2π), so k_C = (π−θ)/(2 sin θ).
- With t = π − θ, k_C = t/(2 sin t) ≥ ½.

**Small-field bound.**
- UV − VU = (U−I)(V−I) − (V−I)(U−I), hence ‖C − I‖_op ≤ 2ε².
- For SU(2), 1 − ½tr C = 1 − cos θ = ½‖C−I‖_op² ≤ 2ε⁴. (In the HS norm, 1 − ½tr C = ¼‖C−I‖²_HS.)
- Hence Δ_C ≤ 2ε⁴ for the fundamental representation, whether or not μ_C is conjugation invariant, since ‖μ̂_C‖ ≥ |tr μ̂_C|/2.

## 2. Obstruction

**Proposition 2.1 (the hypothesis is static Wilson-loop data).** Let γ₁, γ₂ be loops based at p, U = hol(γ₁), V = hol(γ₂). Then
C(U,V) = hol(γ₁γ₂γ₁⁻¹γ₂⁻¹), so E[χ_ρ(C)] = ⟨W_ρ(γ₁γ₂γ₁⁻¹γ₂⁻¹)⟩.
- Goto: every element of a compact connected semisimple G is a commutator. So "the transition is a commutator" carries no
  information. All content of the mechanism sits in the joint vacuum law of (U,V), which is a single-time quantity.
- *Proof.* Holonomy is multiplicative under path composition, and the order convention only reverses products. ∎

**Proposition 2.2 (the exact Δ_C never applies to physical holonomies).**
- Let μ be a probability measure on G and μ_C conjugation invariant with μ̂_C(ρ) = c_ρ I, |c_ρ| < 1 for every nontrivial ρ.
  Then μ * μ_C = μ ⟺ μ = Haar.
- *Proof.* Fourier: μ̂(ρ)(1 − c_ρ) = 0, so μ̂(ρ) = 0 for ρ ≠ 1. ∎
- The vacuum law of a plaquette holonomy is not Haar.
  - On a hypercubic torus, f(β) = log Z has f′(0) = Σ_p ∫x_p dHaar = 0 and f″ = Var(Σx_p) > 0. So f′(β) = Σ_p⟨x_p⟩ > 0 for β > 0, and
    by lattice symmetry each ⟨x_p⟩ > 0.
  - Hamiltonian version: E₀(β) is strictly concave, with dE₀/dβ = −Σ_p⟨x_p⟩_Ω and value 0 at β = 0.
- Hence K_C does **not** preserve the vacuum measure. Δ_C is a spectral statement in L²(Haar) and does not transfer to L²(ν).
  (This is the T083 Prop 4.1 requirement in Markov form.)

**Proposition 2.3 (every vacuum-preserving commutator kernel is bounded by static data).**
- Let K be any ν-reversible Markov kernel on configurations that moves x = hol(γ) to xC, where C = hol([γ₁, γ₂]) has its physical
  joint law. Put f = ½tr x.
- |f(xC) − f(x)|² ≤ ¼‖x‖²_HS‖C − I‖²_HS = 2(1 − ½tr C). Hence

      gap(K) ≤ ½E(f(x′) − f(x))² / Var_ν(f) ≤ (1 − ⟨½tr W_{[γ₁,γ₂]}⟩) / Var_ν(½tr W_γ).

- The gap of any such mechanism is controlled from above by single-time Wilson-loop expectations. In the UV the numerator is ≤ 2ε⁴,
  consistent with the owner's obstruction.

**Proposition 2.4 (the physical one-step increment is not a commutator move; BEWIESEN).**
- Temporal gauge, loop γ at times t and t+τ. Non-abelian Stokes on the cylinder γ × [t, t+τ] gives

      hol_{t+τ}(γ) = hol_t(γ) · Π_i g_i E_i g_i⁻¹    (lasso order),

  where the E_i are the temporal-plaquette holonomies and the g_i are spatial transporters.
- The physical transition is right multiplication by a product of conjugated **electric** plaquettes, with the law given by the
  transfer matrix. U(1) has the same structure with trivial conjugation, and it still mixes locally; the local electric Laplacian has
  a gap in both theories.
- Consequences:
  - The abelian/nonabelian distinction of Δ_C (0 vs 1 − 1/d²) is **not** a distinction of local mixing in the physical dynamics.
  - The missing ingredient remains the collective (multi-loop, infinite-volume) decorrelation (T082 Obstruction A).
  - Δ_C acts on functions of one holonomy, so it controls no multi-loop sector without tensorisation (owner: not to be assumed).

**Conclusion (WIDERLEGT as a stand-alone gap mechanism).**
- The exact Haar gap Δ_C is not available for any physical holonomy (Prop 2.2).
- Every vacuum-preserving version is bounded by static Wilson-loop data (Prop 2.3), and static data does not control the two-time
  variance (T084 §3 counter-witness).
- The real dynamics is not of commutator form (Prop 2.4).
- Any surviving version must supply (i) a dynamic comparison E_Ω(f) ≥ c⟨f, (I−K)f⟩_ν, with E_Ω the exact ground-state Dirichlet
  form (g²/2a)Σ_e∫|∇_e f|² dν, and (ii) collective decorrelation. (ii) is the open IR problem itself.

## 3. Status

| part | status |
|---|---|
| Schur/Frobenius formulas, Δ_C table, k_C ≥ ½, small-field 2ε⁴ | BEWIESEN (owner computations correct) |
| commutator law = commutator-loop Wilson data; Goto ⇒ no content in "is a commutator" | BEWIESEN |
| K_C vacuum-invariant ⟺ Haar; vacuum plaquette law not Haar | BEWIESEN |
| gap of any ν-reversible commutator kernel ≤ (1 − ⟨½tr W_comm⟩)/Var(½tr W) | BEWIESEN |
| physical increment = lasso product of conjugated electric plaquettes, not commutator | BEWIESEN |
| commutator mixing as IR gap mechanism | WIDERLEGT (stand-alone) |
| nonabelian IR gap | OFFEN (principal) |
