# YM-T045 — Sharp column factorisation excluded as a consequence of the gap; collared repair

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT. No numerics.
Source: MISSION-YM-CONTINUUM-001 wave 7 (routes acyl, bcyl, necess; prover, adversarial referee and relevance checker
for each), re-derived by Claude. §1 corrects the wave's headline obstruction: Claude found it did not apply to slice
observables and replaced it with a slice version.
Direction control: under the acceptance rule this file is type (2), a rigorous counter-witness against a concrete route
implication. §1 retires the sharp-cut nodes OBL-ACYL and OBL-WCYL. §2 is a reformulation of the branch, not progress
on q_G.

## 1. Counter-witness: sharp columns fail uniformly in a for the massive free field (BEWIESEN)

**Setting.**
- Field: the massive lattice free field on (aℤ)⁴ with mass m > 0.
- Columns: cyl_j = A_j × ℤ, a sharp partition of space into r colour classes of cubes of physical side b.
- Observable: f = ⟨g, φ⟩ with g supported in the time-0 slice. This is the class T041 Prop 3.2 needs.
- Gaussian identities: Var f = ⟨g, G g⟩ and E Var(f | F_{cyl_j^c}) = ⟨g_j, G_{cyl_j} g_j⟩. G is the massive lattice Green
  function, G_S the Dirichlet one on S, and g_j = g|_{cyl_j}.

**Prop 1.1.** Take g = 1 on the "face sheet": the slice sites adjacent to a cube face, on both sides. Then the optimal
constant in (A_cyl) satisfies
  C ≥ c · log(min(b, 1/m)/a) → ∞ as a → 0.

**Proof (lattice units).**
1. *Unconditional variance.* For 1 ≤ |n| ≤ 1/(am), G(n) ≥ c/|n|² (4D lattice Green function, ZITAT). Inside one face,
   the sheet contains a 2D square of side b/a. Summing over it gives Var f ≥ c N_sheet log(min(b/a, 1/(am))).
2. *Conditional variance.* The random-walk representation (with killing) makes G_S monotone in S, entrywise. For a sheet
   site x in cyl_j, the column lies inside the half-space H_x behind x's face. The method of images then gives
   G_{H_x}(x, y) ≤ C x₁y₁/|x − y|⁴ with x₁ = 1. So Σ_y G_{cyl_j}(x, y) over the sheet sites of cyl_j is ≤ C. Hence
   Σ_j E Var(f | F_{cyl_j^c}) ≤ C N_sheet.
3. Divide step 1 by step 2. ∎

**Consequences.**
- "Gap ⇒ sharp (A_cyl) uniformly in a" is **WIDERLEGT**: the free field has a uniform gap m, yet C diverges.
- The sharp-cut node is therefore strictly stronger than the gap. It also fails abort criterion 3: its constants
  degenerate in the decisive limit in every gapped Gaussian control.
- For SU(2) Wilson the failure is expected by asymptotic freedom (near-Gaussian at scale a) but not proved (OFFEN,
  not pursued: worth zero under the acceptance rule).
- Consequence for the tree: OBL-ACYL and OBL-WCYL in their sharp form are retired.

**Correction to wave 7.** The prover's test g = 1 on all of spacetime gives C ≥ 1 + 6/(abm²) (scalar) and
1 + 4/(abM²) (Proca). The arithmetic is right: the cut-bond fraction is 3a/b.
- But that test is not a slice observable, so it concerns a stronger all-f form than T041 uses.
- For g = 1 on the slice alone, the ratio is O(√(m² + 3π²/b²)/m), which is bounded in a.
- The slice obstruction is the logarithmic one in Prop 1.1.

## 2. Collared repair (BEWIESEN)

Take collared columns cyl_j⁺ = A_j⁺ × ℤ. Here A_j⁺ is A_j enlarged by a physical collar w < b/2, so the columns overlap,
with multiplicity at most r′.

**Lemma 2.1 (link to the tree).** Suppose
- (A⁺) Var f ≤ C Σ_j E Var(f | F_{(cyl_j⁺)^c}), and
- (B⁺) E Var(f | F_{(cyl_j⁺)^c} ∨ X_{ℓ,A_j⁺}) ≥ c E Var(f | F_{(cyl_j⁺)^c}).

Then δ ≥ c/(rC).
- Proof: Y ⊂ F_{(cyl_j⁺)^c} ∨ X_{ℓ,A_j⁺}, and conditioning on more lowers the expected variance. Average over j.
- Disjointness is not used.

**Theorem 2.2 (massive Gaussian control, uniform in a and L).** (A⁺) holds for linear slice observables with
  K ≤ 2 + 2c r′/(wm)².

Proof:
1. Variational formulas. ⟨g, Gg⟩ = sup_h [2⟨g, h⟩ − ⟨h, Qh⟩], and ⟨g_S, G_S g_S⟩ is the same sup over h supported in S.
2. Partition of unity. Take ψ_j supported in cyl_j⁺ with Σψ_j = 1 and lattice gradient ≤ c/w. Set h_j = ψ_j h.
3. Bond inequality. (ψh)(x) − (ψh)(y) is split into two terms, and Σψ_j² ≤ 1. This gives
   Σ_j ⟨h_j, Qh_j⟩ ≤ (2 + 2cr′/(w²m²))⟨h, Qh⟩, using ‖h‖² ≤ ⟨h, Qh⟩/m².
4. Insert into step 1. 2⟨g, h⟩ − ⟨h, Qh⟩ ≤ Σ_j [2⟨g, h_j⟩ − K⁻¹⟨h_j, Qh_j⟩] ≤ K Σ_j ⟨g_j, G_{cyl_j⁺} g_j⟩. ∎

Extension: the Gaussian chaos lemma (wave 7, B4R-4, refereed OK) extends the bound to all L² slice observables with the
same K.

**Controls.**
- G4: for m = 0 the bound is infinite, and T041 Prop 4.1 shows (A) does fail. This is consistent.
- The face sheet of §1 lies in the interior of some cyl_j⁺, so the log obstruction disappears.

## 3. Open (exactly the restated branch core)

**OBL-ACYL-w (OFFEN).** (A⁺) for 4D SU(2) Wilson with collared columns, with C uniform in a ≤ a₀ and in L, at physical b
and w. Together with OBL-BCYL-w (the collared form of OBL-BCYL; BEWIESEN at fixed a by the T044 argument, OFFEN
uniformly in a) this yields OBL-BRIDGE.

**Next gate (planned; no progress claimed).** Before any YM attack, run the Stueckelberg/Proca Gaussian gauge theory with
collared columns: K ≤ c₀ + c r′/(wM)², uniform in a. This is a calibration, not a result.

**Not added to the tree.** The wave-7 "reduction F" (C = C₁ + 2C₂(1 + rC₁), with H2a carrying the mass) is a general
reduction. §2 of the direction control excludes these. It is recorded in the research log only.

**Rejected claim.** The wave-7 claim "(A_cyl) with (B_cyl) forces E(e) − E(0) ≥ m" has a gap (referee) and is not
claimed.

## 4. Status

| item | label |
|---|---|
| gap ⇒ sharp (A_cyl) uniformly in a (slice observables) | WIDERLEGT (face sheet, C ≥ c log(min(b,1/m)/a)) |
| sharp OBL-ACYL / OBL-WCYL | retired (strictly stronger than the gap; abort criterion 3) |
| spacetime test 1 + 6/(abm²) | BEWIESEN, but for the all-f form only, not slice observables |
| Lemma 2.1 collared (A⁺) + (B⁺) ⇒ δ ≥ c/(rC) | BEWIESEN |
| collared massive Gaussian K ≤ 2 + 2cr′/(wm)², uniform in a, L | BEWIESEN |
| OBL-ACYL-w for SU(2) Wilson, uniform in a, L | OFFEN — the restated core of B4 |

Verification:
- Wave 7 referees checked Theorem A, the obstruction, Lemma D and Theorem E.
- The B4 relevance checker proposed the face-sheet test as an unverified heuristic.
- Claude independently proved Prop 1.1 (domain monotonicity and image bound), found that the spacetime test does not
  apply to slice observables, and re-proved Theorem 2.2 with explicit K.
