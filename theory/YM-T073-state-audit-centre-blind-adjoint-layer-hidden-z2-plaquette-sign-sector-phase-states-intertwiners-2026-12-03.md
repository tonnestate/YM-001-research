# YM-T073 — State audit: the adjoint layer is centre-blind; hidden Z₂ plaquette-sign sector; phase states and intertwiners lose nothing in L²(ν)

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, OFFEN, ZITAT, EXTERN BEHAUPTET, heuristic. No numerics.
Source: owner audit (2026-12-03: Yang–Mills 1954 p. 195, Jaffe–Witten p. 6, five audit findings), checked by Claude.
Adversarial referee: §8.
Direction control: audit of representations, not a result under the acceptance rule. It does not refute any YM-001
result (checked: no T-file restricts energies or total families to adjoint-measurable functions, and all energetic
statements are on L²(SU(2)^E, ν)). It fixes what a state compiler must keep.

## 1. Centre blindness of the geometric layer (BEWIESEN; owner, sharpened)

- Ad(U) = Ad(−U), so D_U, S_U, P_U, χ_U, the O'Neill tensor and the orbit volume (T069, T070, T072) are invariant under
  every link flip U_e ↦ z_eU_e, z ∈ {±1}^E.
- Sharpening (Claude): each flip is an isometry of SU(2)^E commuting with the gauge action (z central). So the kinematic
  layer has the symmetry group {±1}^E, while the potential does not: for a plaquette containing e once, v(−U_p) =
  1 + ½tr U_p ≠ 1 − ½tr U_p (e.g. U_p = I: 0 vs 2). Energies enter only through F (T071 §3), and F is not flip-invariant.
- Consequence: the geometric layer alone is not an energetic description of SU(2) (owner). It is consistent with T071:
  kinematics is model- and centre-blind, all energetics sit in F.

## 2. Hidden state (BEWIESEN; owner, identified by Claude)

𝒜 = σ(Ad(U_e) : e ∈ E). f = W_p − E_ν[W_p | 𝒜], W_p = ½tr U_p.
- 𝒜 is gauge-invariant as a σ-algebra (gauge acts on Ad(U_e) by Ad(g_x)·Ad(g_y)⁻¹), and ν, W_p are gauge-invariant, so
  f is gauge-invariant; E[f|𝒜] = 0 makes f ⊥ every 𝒜-measurable function, in particular ⊥ Ω.
- Given 𝒜, the lifts differ by z ∈ {±1}^E and W_p ↦ (Π_{e∈p}z_e)W_p. Ω > 0, so every lift has positive weight and
  Var(W_p | 𝒜) > 0 unless W_p = 0 a.s.; hence ‖f‖ > 0 and ψ_hidden = fΩ/‖f‖ is a physical, vacuum-orthogonal state of
  finite energy.
- **Identification (Claude).** |W_p| is 𝒜-measurable (χ₁(U) = tr Ad U = 4W² − 1), so the hidden information is exactly the
  plaquette signs σ_p = sign W_p: the Z₂ (thin centre-vortex) content of the configuration. This is the classical
  SU(2) = SO(3) ⊕ Z₂-vortex decomposition (ZITAT Mack–Petkova 1979; 't Hooft vortex free energy; Tomboulis's
  centre-vortex confinement argument, arXiv:0707.2179, contested; citations to be checked by the referee).
- So the "hidden sector" is not overlooked physics; it is the centre-vortex sector central to confinement. Energetic
  question (OFFEN): is the Z₂-odd part of the spectrum gapped uniformly? This links to B2 (T042, Cartan/centre
  disorder, dynamic version OFFEN) and F1/OBL-FLUX (T040).

## 3. Intertwiners (BEWIESEN; owner) — no YM-001 statement affected

dim Inv(V_{1/2}^{⊗4}) = 2: edge labels j_e do not determine a gauge-invariant state; vertex intertwiners do (spin-network
basis, ZITAT Ashtekar–Lewandowski; Baez). The electric Casimir sees only j_e. T060 uses j-labels only for Casimir and
tail bounds (projectors P_s), which is correct with intertwiner multiplicity included.

## 4. Phase states (BEWIESEN; owner) — nothing lost for the gap

ψ₂ = e^{ih}Ω has |ψ₂|² = |Ω|² and ⟨ψ₂,(H − E₀)ψ₂⟩ = κ∫|∇h|²dν (κ = g²/2a). With h = 2πC_O(O) (C_O continuous CDF),
⟨Ω,ψ₂⟩ = ∫₀¹e^{2πiu}du = 0; finite energy needs a bounded density of O (owner; plausible on a finite lattice, BEDINGT).
Correction of scope (Claude): this loses nothing in YM-001. H is real, so its spectrum on complex L²(ν) equals that on
real L²(ν); the Rayleigh quotient of u = cos h + i sin h is a convex combination of real ones. The T066 min formula over
real f is exact. A loss would occur only if one stored probabilities instead of L²(ν)-functions, which no file does.

## 5. Singular strata (owner) — already the T070/T072 programme

Kernel dimensions 0 / 1 / 3 and horizontal dimension 3(|E|−|V|) + k: correct. lim P_U ≠ P_{U₀} occurs (T072: P₀ − nn*).
The extra directions are not automatically particle states; the residual stabiliser acts on them (owner): correct.

## 6. θ-term and global form (EXTERN BEHAUPTET / ZITAT)

The θ-term leaves the local equations unchanged and reweights topological sectors. The global form of G (SU(2) vs SO(3))
changes the allowed line operators and discrete sectors (ZITAT Aharony–Seiberg–Tachikawa 2013). This is the continuum
counterpart of §1–§2: the SO(3) lattice theory (adjoint action only) is a different lattice theory with Z₂-monopole
bulk transitions (ZITAT Halliday–Schwimmer, Greensite–Lautrup). Jaffe–Witten ask for every compact simple G; SO(3) is
included, at θ unspecified (Claude: θ = 0 is the standard reading; to be checked).

## 7. Status

| item | label |
|---|---|
| geometric layer invariant under {±1}^E link flips; potential not | BEWIESEN |
| ψ_hidden = (W_p − E[W_p\|𝒜])Ω, gauge-invariant, ⊥ Ω, ‖·‖ > 0 | BEWIESEN |
| hidden information = dz ∈ B² (Bianchi-constrained vortex content) ⊕ H¹(Λ;Z₂) flux bits on tori | BEWIESEN (corrected, §8) |
| uniform gap in the Z₂-odd / vortex sector | OFFEN (B2, F1) |
| intertwiner multiplicity; T060 unaffected | BEWIESEN |
| phase states: no loss in L²(ν); real min formula exact | BEWIESEN |
| any YM-001 result invalidated by the audit | none found |

Verification: Claude checked §1–§5 and grepped the T-files for adjoint-only reductions (none). Referee: §8.

## 8. Referee corrections (adversarial referee, 2026-12-03)

Core constructions hold. One claim was WRONG as stated:
- **§2 identification (WRONG → corrected).** The gauge-invariant hidden data is z ∈ C¹/B¹ (Z₂ 1-cochains modulo Z₂
  gauge). Plaquette signs fix only dz ∈ B², which obeys the cube Bianchi constraint (product over the faces of each
  3-cube = 1). The kernel is H¹(Λ;Z₂): on periodic tori there are extra hidden bits, the Z₂ holonomy signs of
  non-contractible loops = centre/electric 't Hooft flux sectors (T040). On a simply connected box plaquette signs (where
  W_p ≠ 0) determine everything. Corrected: **hidden = dz ∈ B² ⊕ H¹(Λ;Z₂)**. OBL-Z2GAP covers both the vortex
  content and the flux sectors (F1/OBL-FLUX).
- **§1 refined.** Flips z = δε ∈ B¹ are gauge transformations by ±I. Flips with dz = 0 (Z¹) leave every tr U_p unchanged:
  exact symmetries of H, so H splits into flux sectors Z¹/B¹. Only C¹/Z¹ ≅ B² is broken by V.
- **Notation.** SU(2) is a non-split central extension of SO(3) by Z₂, not SO(3) ⊕ Z₂; the lattice SO(3)×Z₂ rewriting
  needs a section and adds Z₂ redundancy (ZITAT Tomboulis PRD 23 (1981) 2371; Mack–Petkova Ann. Phys. 123 (1979) 442,
  125 (1980) 117). Tomboulis arXiv:0707.2179 is a contested all-coupling claim (Ito–Seiler critique), not the source of
  the decomposition. Halliday–Schwimmer, Greensite–Lautrup (PRL 47 (1981)): the SO(3)/mixed-action bulk transitions are
  lattice artefacts; the local continuum dynamics is the same su(2). Aharony–Seiberg–Tachikawa arXiv:1305.0318: SO(3)₊ and
  SO(3)₋, exchanged by θ → θ + 2π. Bibliographic details from the referee's memory, not fetched.
- **§2.** "⊥ Ω" means E_ν f = 0 (f ⊥ 1 in L²(ν)); Ω itself is not 𝒜-measurable. E[W_p|𝒜] is a finite weighted sum over
  the fibre {zU}, smooth, so f has finite energy.
- **§3.** Example is 4-valent; in 3D vertices are 6-valent with larger multiplicity. T060 unaffected.
- **§4.** Normalisation: H = −κΔ + V with −Δ = ΣC_e (S³ of radius 2, T066 §4). The CDF step also needs O ∈ H¹, gauge-
  invariant, with bounded density. Real reduction: Ω real, so u ⊥ Ω gives Re u, Im u ⊥ Ω; "H real" holds at θ = 0 only.
- **§6.** Jaffe–Witten are silent on θ and on the global form (SO(3)±). On the lattice there is no exact topological
  charge. **Recorded assumption: T066's real min formula and T073 §4 assume θ = 0.**
