# YM-T067 — Differentiated Riccati equation, f-sum-rule sparsity, ambient Bakry–Émery excluded at weak coupling

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, conjecture, G9 labels.
Source: owner derivation (2026-12-03), checked by Claude. Referee: see §7.
Direction control: §4 is type (2): a rigorous counter-witness (no gap assumed, G8-clean) against pointwise Bakry–Émery on
the full link configuration space at weak coupling. It upgrades T66-W1 from heuristic to BEWIESEN for the ambient form.
§1–§3 are exact identities; §5 is a sufficient criterion (OFFEN inputs).

## 1. Differentiated Riccati (BEWIESEN; owner, Claude re-derived)
κ = g²/2a, L_0 = κ(−Δ + ∇F·∇), Riccati V − E_0 = κ(¼|∇F|² − ½ΔF) (T065 §5). X, Y left/right-invariant fields on single
links: Killing for the bi-invariant metric, so [X, Δ] = 0 and X⟨∇F,∇F⟩ = 2⟨∇XF, ∇F⟩.
- L_0(XF) = 2XV.
- L_0(YXF) = 2YXV − κ⟨∇XF, ∇YF⟩ (order matters only on the same link).

## 2. Exact sparsity = f-sum rule (BEWIESEN; identification by Claude)
- ∫L_0 g dν = 0 ⇒ κ∫⟨∇XF, ∇YF⟩dν = 2∫XYV dν. Links not sharing a plaquette: XYV = 0 ⇒ ∫⟨∇X_iF, ∇X_jF⟩dν = 0.
- Interpretation: s_i := X_iF satisfies s_iΩ = −2X_iΩ ∝ E_iΩ (electric field on the vacuum), and
  ⟨s_iΩ, (H − E_0)s_jΩ⟩ = κ∫⟨∇s_i,∇s_j⟩dν = 2∫X_iX_jV dν is the double-commutator ⟨Ω,[E_i,[H,E_j]]Ω⟩ — the
  Thomas–Reiche–Kuhn/f-sum rule. Its locality holds for any local H (it is [E,[V,E]]); the vacuum enters only through
  the expectation. Correct and useful, but generic.
- **Sector (G9 caution).** E^a_eΩ transforms in the adjoint at both endpoints of e: these states lie in the
  **adjoint-charged** sectors of L²(ν), not in L²(ν)^G (owner noted non-invariance). By Schur there is no non-zero
  gauge-invariant linear combination of the s_i. Physical (singlet) use needs quadratic or loop-dressed families.

## 3. Information/energy matrices of the change family (BEWIESEN; owner)
Integration by parts w.r.t. Haar (Killing fields are divergence-free): G_ij = E_ν[s_is_j] = E_ν[X_iX_jF] (symmetric in
expectation: E[[X_i,X_j]F] = E[X_kF] = 0); K_ij = 2E_ν[X_iX_jV]. Pencil M_change(z) = 2E_ν[D²V] − zE_ν[D²F].
- K is local and computable from plaquette expectations; the global structure sits in G = E[D²F] (= ⟨E_iΩ, E_jΩ⟩ up to
  normalisation: the electric-field vacuum correlator).
- By T061 §6 (one-sided transfer) the pencil's bottom is an upper bound for the bottom of the adjoint-charged spectrum
  on this family, not a lower bound for the physical gap. Maxwell: s_k ∝ E_kΩ one-photon, pencil gives ω_k → 0 (G4).

## 4. Ambient pointwise Bakry–Émery fails at weak coupling (BEWIESEN; owner, Claude re-checked)
Fix all links except e (given ξ). Suppose ∇²_eF ⪰ −h_e on the single-link manifold SU(2), for all ξ.
1. At a maximum x₁ of F(·|ξ) the gradient vanishes; along a minimizing geodesic of length ≤ D_G,
   F(x) ≥ F(x₁) − h_eD_G²/2. So osc_eF ≤ h_eD_G²/2 and dν_e(·|ξ)/dHaar ≥ e^{−h_eD_G²/2}.
2. E_Haar over U_e of (1 − ½tr U_p) = 1 for every plaquette p ∋ e (each link once). Hence
   E_ν(1 − ½tr U_p) ≥ e^{−h_eD_G²/2}.
3. Variational, independent of any gap: H ≥ magnetic part, so (2/(g²a))Σ_p E_ν(1 − ½tr U_p) ≤ E_0, and a product trial
   state with link angles concentrated on scale ~g gives E_0 ≤ C|E|/a. Unique ground state + lattice symmetries ⇒ all
   plaquettes equal ⇒ E_ν(1 − ½tr U_p) ≤ C′g².
4. Hence **h_e ≥ (2/D_G²) log(1/(C′g²))** → ∞ as g → 0.
Consequence: Ric(SU(2)) is a fixed constant, so Ric + ∇²F ⪰ ρ > 0 on the **full** link configuration space (in particular
on single-link directions) is impossible for g small. T66-W1 upgraded: ambient form WIDERLEGT at weak coupling.
G9 scope: single-link directions are not horizontal; T066 §2 needs R_F only on horizontal directions (gauge-invariant f).
Horizontal pointwise BE, conditional LSI/PI routes (Otto–Reznikoff uses conditional constants, not curvature) and
integrated forms are **not** excluded.

## 5. Relative form bound (BEWIESEN as implication; inputs OFFEN; owner)
R_F = R_+ − R_− (spectral split). For v = df, f gauge-invariant: if ∫⟨v,R_−v⟩dν ≤ θ∫(|∇v|² + ⟨v,R_+v⟩)dν with θ < 1, and
∫(|∇v|² + ⟨v,R_+v⟩)dν ≥ b∫|v|²dν, then by T066 §2 (∇v = ∇²f) **Δ_phys ≥ κ(1 − θ)b**. G8: θ, b must be derived
independently. G4: Maxwell R_− = 0 but b ≤ 2ω_min → 0 (linear modes, ∇v = 0): fails as required. G5: §4 shows R_− is
large (~log(1/g²)) somewhere on single-link directions; the question is whether gauge-invariant collective v can
reach those regions cheaply (owner's direction).

## 6. Status
| item | label |
|---|---|
| L_0(XF) = 2XV; L_0(YXF) = 2YXV − κ⟨∇XF,∇YF⟩ | BEWIESEN |
| ∫⟨∇X_iF,∇X_jF⟩dν = 0 off plaquette-neighbours (f-sum rule) | BEWIESEN |
| change family lies in adjoint-charged sectors | BEWIESEN |
| G = E[D²F], K = 2E[D²V] | BEWIESEN |
| ambient pointwise BE impossible at weak coupling; h_e ≥ (2/D_G²)log(1/(C′g²)) | BEWIESEN (counter-witness) |
| horizontal BE / conditional LSI / integrated routes | not excluded (OFFEN) |
| relative form bound ⇒ Δ ≥ κ(1−θ)b | BEWIESEN (implication); θ, b OFFEN |

Verification: Claude re-derived §1–§5, added the f-sum-rule identification and the charged-sector caution. Referee: pending.
