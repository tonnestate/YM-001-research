# YM-T075 — State audit III/IV: hidden-state energy, centre-flip energies, XOR pencil, barrier counter-witness, orientation

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, EXTERN BEHAUPTET.
Source: owner derivations "Zustandsaudit Teil III", "Formelaudit Teil IV" and "Tiefenrecherche" (2026-12-03). Claude
re-derived each item. Numerical checks: quaternion witness, E det² = 2/9, character factorisation (scratch t75.py).
Referee: §7.
Direction control: §2 and §5 are type (2) items (rigorous exclusions of concrete candidates or claims). §1, §3 are exact
formulas, not progress. No mass-gap statement follows.

Notation: KS units, κ = g²/2a, γ = 2/(g²a), ν = Ω²dU, Γ = Σ_eΓ_e the carré du champ, so
⟨fΩ,(H−E₀)fΩ⟩ = κE_νΓ(f,f). For W = ½tr of any one link-product, Γ_e(W,W) = (1−W²)/4 per link; a plaquette with four
distinct links has Γ(W_p,W_p) = 1 − W_p².

## 1. Energy of ψ_hidden (BEWIESEN; owner)

f = W_p − E_ν[W_p|A], A = adjoint (flip-invariant) σ-algebra. Locally W_p = σw with w a reference lift, σ = ±1 constant on
each sheet of the 2^{|E|}-fold cover, r = E[σ|A]. Then f = w(σ−r), E[f²|A] = w²(1−r²),
E[Γ(f,f)|A] = (1−r²)(1−w²) + w²Γ(r,r) (the cross term carries E[σ−r|A] = 0), and

  E_hidden = (g²/2a)·E_ν[(1−r²)(1−w²) + w²Γ(r,r)] / E_ν[w²(1−r²)].

Invariant under w → −w (σ, r change sign). ψ_hidden is invariant under all flips in Z¹ (they fix W_p and ν), so it lies
in the neutral flux sector. ‖f‖² ≤ E(W_p − |W_p|)² ≤ 4ν(W_p<0) ≤ 4C′g² (Markov with T067 §3 step 3). Small norm does
not bound the normalised energy (owner §7; correct).

## 2. Centre flips (BEWIESEN; owner, one simplification by Claude)

T_b ψ(U) = ψ((−1)^bU), b ∈ C¹(Λ;Z₂). T_b commutes with gauge transformations and with ΣC_e, and
T_bHT_b = H + 2γΣ_{p∈B_b}W_p, B_b = supp db. Hence

  ⟨T_bΩ,(H−E₀)T_bΩ⟩ = (4/(g²a)) Σ_{p∈B_b} E_νW_p ∈ [(4|B_b|/(g²a))(1−C′g²), 4|B_b|/(g²a)].

The vacuum-orthogonal normalised state has energy E_b/(1−⟨Ω,T_bΩ⟩²) ≥ E_b; no overlap bound is needed (Claude).
|B_b| ≥ 4 for db ≠ 0 (a link lies in 4 plaquettes; the minimal nonzero dual cycle has 4 edges). So every sharp flip
costs ≥ 16(1−C′g²)/(g²a): **not a low-energy counter-witness along β(a)**. Coherent and smoothed flips are not covered.

## 3. XOR pencil (BEWIESEN; owner, two additions by Claude)

T_b depends on b only through z = db ∈ B² on Ω (B¹ acts trivially on gauge-invariant states; Z¹ fixes the unique Ω).
For ψ = Σ_z c_zT_zΩ:
- G_{zz′} = ⟨Ω,T_{z+z′}Ω⟩, G^⊥ = G − G_{·0}G_{0·};
- K_{zz′} = 2γ Σ_{p∈supp z∩supp z′}⟨T_{z+z′}Ω, W_pΩ⟩. Terms with p ∈ supp(z+z′) vanish by the substitution U → sU.
- **Claude:** c*Kc = 2γ Σ_p ⟨ψ_p, (−W_p)ψ_p⟩ with ψ_p = Σ_{z: p∈supp z} c_zT_zΩ. Each T_zΩ with p ∈ supp z is
  concentrated at W_p ≈ −1.
- **Claude, G8:** span{T_zΩ} is a Rayleigh–Ritz subspace. The pencil floor is an *upper* bound on the gap. It can
  produce a counter-witness, never a gap proof.
- All T_zΩ lie in the neutral flux sector.

OBL-XOR (OFFEN): is inf over span{T_zΩ} ∩ Ω^⊥ of the energy, in physical units, bounded below uniformly in a, L?
Heuristic: overlaps are O(g) (Cauchy–Schwarz on one flipped plaquette), the diagonal is ≥ 8γ(1−C′g²), so the floor is
of order 1/(g²a). But Gershgorin over |B²| terms is not volume-uniform. Not a proof.

## 4. Audit items 6–10

| owner item | status |
|---|---|
| 6: plaquette signs miss H¹(Λ;Z₂) | already corrected in T073 §8 / T074 (dz ∈ B² ⊕ H¹); owner read 10307e0, before §8 |
| 7: hidden space is not a conserved sector | **accepted.** Only H₁/H¹ flux classes are conserved (T074); dz is not. OBL-Z2GAP restated below |
| 8: sign W_p is not in the form domain | BEWIESEN: E(f_ε) = (κ/ε²)∫_{−ε}^{ε}(1−w²)p(w)dw ~ 2κp(0)/ε → ∞ (p = density of W_p under ν, p(0) > 0 on a finite lattice). T073's thin-vortex reading of σ_p is kinematic only |
| 9: ‖f‖² ≤ 4C′g², normalised states survive | BEWIESEN (§1) |
| 10: SO(3) is not a negative control | accepted; T073 §6 already says Jaffe–Witten cover every G. T067 proves existence and growth of negative ambient curvature, not its location near particular plaquettes. Kept separate |

**OBL-Z2GAP restated.** dz is not a sector, so the vortex part is not a separate gap question. ψ_hidden and span{T_zΩ}
lie in the neutral sector, where the question is the ordinary gap (exclusion candidates: §2, OBL-XOR). The H¹ part is
F1/OBL-FLUX. By Aharony–Seiberg–Tachikawa (arXiv:1305.0318, ZITAT), SU(2) and SO(3)± have the same local correlators on
ℝ⁴. With OS/GNS reconstruction (owner §2 of the research note; BEWIESEN under the stated density hypothesis) the
vacuum-sector Hamiltonians are unitarily equivalent. **The global form cannot change the ℝ⁴ gap.** OBL-Z2GAP is
therefore subsumed into GOAL (neutral part) and OBL-FLUX (flux part). It is no separate node.

## 5. Formula audit IV

**5a. Action non-uniqueness (ZITAT/elementary).**
- S_Φ = ∫Φ(I) gives D_μ(Φ′(I)F_μν) = 0.
- Uniqueness of the cubic YM vertex holds only under locality, Poincaré invariance and deformation hypotheses: Barnich,
  Henneaux, Tatar, hep-th/9307155 (EXTERN BEHAUPTET, not fetched).
- Φ(I) = I + λI²/M⁴ introduces a new scale M and is a different theory, outside the Clay problem.

**5b. Wu–Yang (ZITAT).** A₁ = sT₁, A₂ = (B/gs)T₂ gives F₁₂ = BT₃ for all s, with |D₁F₁₂|² = g²s²B² and
|D₂F₁₂|² = B⁴/s². On the torus the s are gauge-inequivalent (Wilson loops of exp(LsT₁)). The lattice works with links, so
nothing is lost; only an F-only reduction would lose it.

**5c. Barrier counter-witness (BEWIESEN; owner, scope sharpened by Claude).**
- Setting: v₀ even, equal to 1−w on w ≥ 3/4; barrier λh with h ≥ 1 on |w| ≤ 1/2 and h = 0 on |w| ≥ 3/4.
- E₀ ≤ E_* (independent of λ), so ν_λ(|w_{p₀}| ≤ ½) ≤ E_*/λ.
- f = clamp(2w_{p₀}, −1, 1) has E f = 0, because v₀ even makes every link flip a symmetry.
- Δ_λ ≤ 4κE_*/(λ − E_*) → 0, at fixed finite lattice and fixed g, with the Taylor data at +I unchanged.

Claude's points:
- Since v₀ is even, f lies in a flip-odd sector. The closing gap is a sector degeneracy (plaquette sign becomes conserved
  as λ → ∞), not a neutral-sector collapse.
- Excluded claim: "the potential's germ at +I determines the finite-lattice gap". This is consistent with T071, and
  with h(g) = e^{−c/g²} (all Taylor coefficients zero).
- Not affected: Wilson YM, whose finite-lattice gap is positive; and universality at fixed λ as a → 0.

**5d. Simon mechanism (BEWIESEN; ZITAT Simon, Ann. Phys. 146 (1983) 209).**
H = −½(Δ_x+Δ_y) + (g²/2)|x×y|² ⪰ −¼(Δ_x+Δ_y) + (g/2)(|x|+|y|): two transverse oscillators, each with
√(¼·¼g²|x|²) = g|x|/4. So the spectrum is discrete with a unique ground state, and the gap is > 0. This is T068's van Baal
valley mechanism (g^{2/3}/L); it fails G5 as L → ∞.

**5e. Mixed fundamental–adjoint family (BEWIESEN; Claude links it to T071).**
- tr_adj U = 4w² − 1 and 1 − ⅓tr_adj = (8/3)v − (4/3)v².
- v_α = v − ((1−α)/2)v² is T071's v_λ with λ = −(1−α)/2 ∈ [−½, 0].
- **Claude:** e^{−βv_α} ∝ e^{βαw}·e^{β(1−α)χ₁/8}. Both factors have nonnegative character coefficients, so the plaquette
  weight is of positive type and RP holds for α ∈ [0,1]. (T071: λ > 0 fails.)
- T71-W1 applies with c_{v_α} = 1 − 5(1−α)/8 ≥ 3/8.
- Not checked here (EXTERN BEHAUPTET): Bhanot–Creutz first-order line and endpoint; Rinaldi et al. 2012/2013 (scalar
  continuum limit at the endpoint).

**5f. Orientation witness (BEWIESEN, numerically checked; ZITAT Procesi 1976 / Giles 1981).**
- A and B (U₃ = (1±k)/√2) agree on all w(U_i), w(U_iU_j) and w(U_iU_j⁻¹), but differ on w(U₁U₂U₃): 0 vs 1/√2.
  (U₁U₃U₂ swaps the values.)
- The sign of τ = u₁·(u₂×u₃) is SO(3)-invariant.
- Singles, pairs and triples separate SU(2) orbits of tuples; this is a known invariant-theory fact.
- Energy on a rose of three edge-disjoint loops: Ω factorises, directions are uniform, E det² = (2/9)s₁s₂s₃ and
  E Γ₁ = (1/18)s₂s₃(3−s₁). This gives E_f = (g²/8a)Σℓ_i(3/s_i − 1) ≥ (g²/4a)Σℓ_i (Claude re-derived it).
- This is a Casimir-scale state, not a counter-witness (G5). Specific to the rose graph.

**5g. Witness hypothesis (∃H vs ∃!H).**
- Jaffe–Witten fix the theory as quantum YM, with its short-distance (asymptotically free) structure. Any lattice action
  in that universality class is admissible.
- Gapless theories outside the class (5c at λ = ∞, Φ(I) with a new scale) do not refute the YM gap, and gapped ones do
  not prove it (G2).
- The owner's OBL-STATE / OBL-ACTION / OBL-QUANT map onto existing items:
  - QUANT at fixed a is BEWIESEN for KS = Wilson transfer matrix (Lüscher; gauge-invariant, no Gribov/Neuberger issue),
    and E1 in the continuum;
  - ACTION is universality, inside E1 (EXTERN);
  - STATE is the proposed G10 artificial-gap rule.
- No new nodes without owner instruction.

## 6. Status

| item | label |
|---|---|
| E_hidden formula; ‖f‖² ≤ 4C′g² | BEWIESEN |
| centre-flip energy identity and bound ≥ 16(1−C′g²)/(g²a) | BEWIESEN (excludes sharp flips) |
| XOR pencil, c*Kc identity, Rayleigh–Ritz only | BEWIESEN |
| OBL-XOR pencil floor uniform in a, L | OFFEN |
| sign states have infinite energy | BEWIESEN |
| OBL-Z2GAP | subsumed into GOAL + OBL-FLUX (AST + reconstruction) |
| barrier: germ at +I does not fix the finite-lattice gap | BEWIESEN (counter-witness to that claim only) |
| v_α family = T071 λ ∈ [−½,0], RP, T71-W1 applies | BEWIESEN |
| orientation witness and rose-graph energy | BEWIESEN (known invariant theory) |
| YM physically wrong / Clay gap false | not shown |

## 7. Referee corrections (adversarial referee, 2026-12-03)

Nothing WRONG. Corrections:
- **§2:** |B_b| ≥ 4 holds on the periodic 3D lattice. In open boxes, boundary links lie in 2 or 3 plaquettes, so
  |B_b| ≥ 2 there; the bound becomes ≥ 8(1−C′g²)/(g²a). C′ is plaquette-independent only on the periodic torus.
- **§3:** G^⊥ is singular in the z = 0 direction; the pencil is taken over z ≠ 0. The sign of the c*Kc identity is
  confirmed (T_zW_p = −W_pT_z for p ∈ supp z).
- **§4, OBL-Z2GAP:** the subsumption follows from the exact sector partition alone. Every state lies in a Z¹/B¹ flux
  sector; the neutral sector (vortex/dz states included) belongs to GOAL, the others to OBL-FLUX. The AST + OS sentence
  is downgraded to **BEDINGT**: valid on ℝ⁴, at θ = 0, for the local-operator vacuum sector, and given existence. AST
  itself is EXTERN BEHAUPTET. It says nothing about line-operator sectors, finite L or θ ≠ 0.
- **§5c:** hypothesis added: **h even**. With v₀ even this is an extra symmetry, not just the same germ at +I. The
  closing gap is a tunnelling splitting into the flip-odd sector, confirmed by Perron–Frobenius. The remark on
  h(g) = e^{−c/g²} is dropped as unclear.
- **§5f:** E_f holds with s_i = E_Ω(1−w_i²), given that Ω factorises across loops. A sharp s_i has infinite energy. Pure
  rose (Ω = 1): s = ¾ and E_f = (3g²/8a)Σℓ_i. The rose formula fails once plaquettes couple the loops.
- **§5g:** "KS = Wilson transfer matrix" is corrected. KS is the time-continuum (a₀ → 0) limit of the Wilson transfer
  matrix, and Lüscher's positivity concerns the transfer matrix. OBL-QUANT at fixed a: BEWIESEN for the transfer matrix;
  KS as its a₀ → 0 limit is ZITAT (Creutz 1977).
