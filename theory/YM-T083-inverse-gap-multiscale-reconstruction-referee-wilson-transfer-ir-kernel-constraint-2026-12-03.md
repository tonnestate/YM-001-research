# YM-T083 — Inverse-gap multiscale reconstruction: referee, Wilson transfer form, IR kernel constraint

Date: 2026-12-03. Input: owner/ChatGPT inverse-gap theorem. Builds on T082 (Thm 1–3, Obstructions A/B). Convention β = 4/(g²a).
T079–T082 are unchanged.

## 1. The inverse-gap lemma (BEWIESEN, with vacuum correction)

Let q(ψ) ≥ 0 be the vacuum-subtracted energy form, q(Ω) = 0.

**Hypotheses.**
- Energy-orthogonal decomposition: ψ = ψ_IR + Σ_j ψ_j with q(ψ) = q(ψ_IR) + Σ_j q(ψ_j).
- Floors: q(ψ_j) ≥ d_j ‖ψ_j‖², and q(ψ_IR) ≥ m_IR ‖ψ_IR‖² for ψ_IR in the complement of the IR vacuum direction.

**Bound.** Triangle inequality and weighted Cauchy–Schwarz give

    ‖ψ‖² ≤ (Σ‖·‖)² ≤ (1/m_IR + Σ_j 1/d_j) q(ψ).

**Vacuum correction.**
- The lemma as stated needs the IR component to carry no vacuum direction.
- In an exact energy-orthogonal decomposition (LDL, §2), Ω lies purely in the IR part and in ker of the IR Schur complement S. For ψ ⊥ Ω
  write ψ = cΩ + ψ'_IR + Σψ_j. Then ⟨Ω,ψ⟩ = 0 gives |c| ≤ ‖ψ'_IR‖ + Σ‖ψ_j‖.
- Hence

      m_phys ≥ ¼ [1/m_IR + Σ_j 1/d_j]⁻¹.

- The factor ¼ is lost if the decomposition is not chosen ℓ²-orthogonal to Ω; there is no other loss.

## 2. Exact realisation and reconstructed floors (BEWIESEN)

**Decomposition.**
- Block LDL of H' = H − E₀ along the scale order (T082 Thm 1 at z = E₀; the Feshbach pencil of T046/T058): H' = L Λ L*.
- Put u = L*ψ and ψ_j := L^{-*} E_j u_j. Then q(ψ) = Σ_j ⟨u_j, Λ_j u_j⟩ exactly, and this energy orthogonality is exact.
- ψ_j is the minimal-energy lift of the scale-j component through all finer scales: ψ_j = u_j + c_j, with c_j in the fine space.
  By Pythagoras in the energy form, q(u_j) = q(ψ_j) + q(c_j).

**Reconstructed floor.** Assume
- (R1) q(u_j) ≤ K_j ‖u_j‖² (upper energy of the bare scale-j mode, vacuum-subtracted);
- (R2) q ≥ F_j ‖·‖² on the fine space below scale j.

Then ‖c_j‖² ≤ K_j/F_j · ‖u_j‖², and

    d_j^phys := q(ψ_j)/‖ψ_j‖² ≥ d_j / (1 + K_j/F_j),   d_j = inf σ(Λ_j).

**Why there is no accumulating loss (consistent with T082 Thm 2).**
- The dressing enters additively and is controlled by the energy, not through a product of per-step norm factors.
- Gaussian check, one-particle form −Δ_a with Haar shells:
  - K_j ≤ 4d/a_j² (block-lattice edges);
  - F_j ≥ 4/a_j² (zero means on blocks of side 2^j; λ₂(path) = 4sin²(π/2n)/a² ≥ 4/(na)²);
  - so K_j/F_j ≤ d, uniformly in j;
  - d_j ≥ 2/a_j² (T082 Thm 3), hence d_j^phys ≥ 2/((1+d) a_j²).

## 3. Application to the Wilson transfer operator (form; UV part BEWIESEN at Gaussian level)

**Form.**
- T = e^{−V/2} K e^{−V/2}, the Wilson transfer operator on the physical space, with top eigenvalue λ₀ and eigenvector Ω.
- Use the form q_a(ψ) = a^{-1} ⟨ψ, (I − T/λ₀) ψ⟩ ≥ 0. A spectral bound m_a for it gives the physical gap
  m_T = −a^{-1} log(1 − a m_a) ≥ m_a, because 1 − e^{−x} ≤ x.
- The lemma of §1 applies verbatim to q_a.

**UV floors.**
- At the Gaussian (transverse, small-field) level, a scale-j mode of frequency ω ≥ c₀/ℓ_j has
  a^{-1}(1 − e^{−aω}) ≥ κ c₀/ℓ_j for ℓ_j ≥ a, with κ = (1 − e^{−c₀})/c₀ (concavity on [0, c₀]).
- Hence Σ_{ℓ_j ≤ ℓ*} 1/d_j^phys ≤ (1+d) ℓ*/(κc₀) Σ_j 2^{−j} ≤ C ℓ*, **uniformly in a and L**.

**Owner's floor d_j ≥ c g_j²/ℓ_j.**
- The factor g_j² is the signature of the bare electric Casimir (g²/2a per link) and is NOT a reconstructed floor; the owner's
  directive forbids substituting it.
- The reconstructed Gaussian floor is c/ℓ_j, larger in the UV, so g_j² is not needed.
- With either floor the sum converges. The owner's arithmetic is correct: Σ_{j≥1} 2^{−j}(A + Bj log 2) = A + 2B log 2.

**Interacting UV floors.** These need small-field control of the corrections to (R1), (R2) and Λ_j, plus large-field suppression
e^{−c/g_j²}. This is the Bałaban type of estimate: EXTERN, not proved here, OBL-8. Status: CONDITIONAL.

## 4. The IR step: kernel constraint (BEWIESEN) and obstruction

**Proposition 4.1.** Let H_IR' ≥ 0 with H_IR' Ω_IR = 0, and H_IR' = H_ref' + R with R ≥ −η H_ref', η < 1, H_ref' ≥ 0.
Then H_IR' ≥ (1−η) H_ref', hence ker H_IR' ⊆ ker H_ref'. **The reference must annihilate the exact IR vacuum.**
If H_ref' has gap m_ref above its kernel and ker H_ref' = ker H_IR', then m_IR ≥ (1−η) m_ref.

*Proof.* H_IR' = H_ref' + R ≥ (1−η)H_ref' ≥ 0. Evaluate at Ω_IR: 0 = ⟨Ω_IR, H_IR'Ω_IR⟩ ≥ (1−η)‖H_ref'^{1/2}Ω_IR‖². ∎

**Consequences.**
- Haar-constant references are excluded at weak and intermediate coupling: their kernel is Ω₀, which is not the IR vacuum (T081).
- Gaussian (flat-connection) references have m_ref = 0 in infinite volume (photon branch). This fails G4 as it must: for Maxwell every
  UV floor holds (§3) and the formula gives m ≥ ¼[1/m_IR + Cℓ*]⁻¹ → 0, because m_IR = 0.
- A reference with ker H_ref' = ker H_IR' and gap m_ref > 0 is, for example, a frustration-free parent operator Σ_x h_x
  (h_x ≥ 0, h_x Ω_IR = 0).
  - Its gap is a statement about the correlation decay of Ω_IR (Knabe/martingale type).
  - The domination R ≥ −ηH_ref' is then a second statement about the IR dynamics. Neither follows from anything proved.
  - Choosing H_ref = H_IR (η = 0) makes the theorem a tautology. G8: no independent energy source.
- T080 as the IR reference is excluded at scale ℓ*, where g(ℓ*) = O(1) (T082 Obstruction B). Every admissible IR mechanism needs a
  nonperturbative estimate depending on f^{abc} ≠ 0 (T082 Obstruction A).

## 5. Status of OBL-BRIDGE after T083

| part | status |
|---|---|
| inverse-gap lemma (with ¼ vacuum factor) | BEWIESEN |
| exact energy-orthogonal decomposition and reconstructed floors (R1)/(R2) | BEWIESEN |
| UV sum Σ1/d_j ≤ Cℓ*, Gaussian, Wilson transfer form, uniform in a, L | BEWIESEN |
| UV sum with interactions | CONDITIONAL (Bałaban-type small/large field, external, OBL-8) |
| IR: m_IR > 0, equivalently a reference with the exact IR vacuum in its kernel, a gap, and relative domination | OFFEN = the whole remaining content of OBL-BRIDGE |
| Maxwell negative control | PASSES (fails only at m_IR, as required) |
| Jaffe–Witten identification, all compact simple G | OFFEN |
