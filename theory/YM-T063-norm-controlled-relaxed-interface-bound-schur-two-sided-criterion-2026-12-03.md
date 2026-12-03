# YM-T063 — Norm-controlled relaxed interface: Δ ≥ μd/(μ+d) from S ⪰ μN; two-sided criterion

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, G9 labels.
Source: owner derivation (2026-12-03), checked by Claude. Referee: see §6.
Direction control: §2–§3 turn T058 §11 (relaxed boundary, one-sided) into a two-sided criterion. By §3 it is equivalent
to the gap up to a factor ≤ 2 when d ≳ μ: an equivalent reformulation (G8: useful only if S ⪰ μN and D ⪰ d are proved
independently). Not a result of type (1).

## 0. Setting
Vacuum-orthogonal subspace, G-orthonormal coordinates adapted to a G-orthogonal splitting (kept part R ⊕ eliminated part
S; for a non-block-diagonal G first G-orthogonalise). K = [[A, B*],[B, D]], D ⪰ d > 0.
Relaxed interface S_K := A − B*D⁻¹B (T058 §11); extension v* = −D⁻¹Bu; reconstructed norm N := I + B*D⁻²B
(‖(u, v*)‖² = ⟨u, Nu⟩).

## 1. Lower bound (BEWIESEN; owner, Claude re-derived)
- For z < d: M_eff(z) = A − z − B*(D − z)⁻¹B. Resolvent identity (D − z)⁻¹ = D⁻¹ + zD⁻¹(D − z)⁻¹ gives
  M_eff(z) = S_K − z − zB*D⁻¹(D − z)⁻¹B.
- λ/(λ − z) is decreasing on λ ≥ d, so D⁻¹(D − z)⁻¹ ⪯ (d/(d − z))D⁻². Since d/(d − z) ≥ 1:
  M_eff(z) ⪰ S_K − (zd/(d − z))N.
- If S_K ⪰ μN (μ > 0): M_eff(z) ⪰ (μ − zd/(d − z))N ⪰ 0 for z ≤ μd/(μ + d) (< d). With D − z ≻ 0, Haynsworth gives
  K − z ⪰ 0, i.e. **Δ ≥ μd/(μ + d)**.
- Widget: μ = 1, d = 4 ⇒ 0.8. Correct.

## 2. Necessity (BEWIESEN; Claude)
If K ⪰ m on the vacuum-orthogonal space, then for every u: ⟨u, S_K u⟩ = ⟨w, Kw⟩ ≥ m‖w‖² = m⟨u, Nu⟩ with w = (u, v*).
So **S_K ⪰ m N always**, i.e. μ_opt ≥ Δ. Together with §1: μ_opt d/(μ_opt + d) ≤ Δ ≤ μ_opt (and Δ ≤ d is not implied,
but Δ ≤ λ_min(D) by restriction to S). Hence Δ ≍ min(μ_opt, d) up to a factor 2: the norm-controlled interface quotient
is **equivalent** to the gap. The T058 §11 overestimate is exactly the missing N.

## 3. Example (BEWIESEN; owner)
K_t = [[t² + 1, t],[t, 1]]: S_K = 1, d = 1, N = 1 + t², μ = 1/(1 + t²), bound 1/(t² + 2);
true Δ = ((t² + 2) − √(t⁴ + 4t²))/2 = 1/(t² + 2) + O(t⁻⁶). The bound is asymptotically sharp: an energetically stable
interface loses its spectral effect through growth of the reconstruction norm.

## 4. Correction to Claude's T058 §11 KOMBINATION (owner; accepted)
"For SU(2) the extension v* contains commutator terms; for U(1) it is linear" was WRONG: v* = −D⁻¹Bu is linear in the
state coefficients for every group. Non-abelian structure lives in the operators B, D (and A), not in a non-linearity
of the extension.

## 5. Inputs needed for YM (OFFEN) and combinations
- d: elimination-block floor. T060 supplies one for high-representation blocks, d = δ_s(z) ~ (g²/2a)s², fixed a, per
  link; for spatial blocks d = λ_min of the exterior block — itself a gap-type quantity (circularity risk, G8).
- μ: the norm-controlled interface quotient, uniform in L and along β(a). By §2 this is the gap; an independent source is
  required (G8). Candidate (OFFEN): whether non-abelian overlap structure bounds N relative to S_K (owner's question).
- G4: free Maxwell must have μ → 0 (by §2, since Δ → 0): either S_K soft (Steklov ~1/R) or N large. Which one fails is a
  concrete calibration question (OFFEN).

## 6. Status
| item | label |
|---|---|
| M_eff(z) ⪰ S_K − (zd/(d−z))N; S_K ⪰ μN ⇒ Δ ≥ μd/(μ+d) | BEWIESEN |
| S_K ⪰ ΔN always; Δ ≍ min(μ_opt, d) — equivalence | BEWIESEN |
| K_t example, bound asymptotically sharp | BEWIESEN |
| v* linear for all groups (T058 §11 remark WRONG) | BEWIESEN |
| uniform μ, d for YM; independent source | OFFEN |

Verification: Claude re-derived §1 and §3, added §2 (necessity / equivalence). Referee: §7.

## 7. Referee corrections (2026-12-03; numeric check: 300 random SPD matrices, 0 violations; one WRONG in §5)
- **§1.** Valid for **0 ≤ z < d** (for z < 0 the monotonicity reverses). Infinite dimensions: use the form identity
  ⟨(u,v),(K−z)(u,v)⟩ = ⟨u,M_eff(z)u⟩ + ‖(D−z)^{1/2}(v + (D−z)⁻¹Bu)‖², assuming K closed on Q(A)⊕Q(D), B form-bounded,
  D^{−1/2}B bounded on Q(A); "S_K ⪰ μN" in the form sense on Q(A). D may be unbounded.
- **§2.** μ_opt := inf⟨u,S_K u⟩/⟨u,Nu⟩. The factor 2 needs **d := λ_min(D)**: then μd/(μ+d) ≤ Δ ≤ min(μ_opt, d) ≤
  2μd/(μ+d), unconditionally. (Header: "by §2", not "§3"; "d ≳ μ" is only the condition for Δ ≍ μ_opt.)
- **§3.** Δ = 1/T + 1/T³ + O(T⁻⁵), T = t² + 2: error t⁻⁶ + O(t⁻⁸); μ_opt = 1/(1+t²), so the upper bound is sharp too.
- **§0 gap closed.** Keep the eliminated space S, set R′ = S^{⊥G} (the other way changes D and loses the T060 floor).
  Vacuum: S′ := S ∩ Ω^⊥, R′ := Ω^⊥ ⊖_G S′; D′ ⪰ λ_min(K|_S) by restriction, so T060 floors survive.
- **§5 WRONG, fixed.** "Maxwell must have μ → 0" does not follow (§2 gives μ_opt ≥ Δ). Δ → 0 forces min(μ_opt, d) → 0:
  μ → 0 only if d ≥ d₀ > 0 uniformly (e.g. T060 high-charge blocks at fixed a); otherwise d → 0.
- **G9 addition.** Δ ≤ λ_min(D) for every splitting: the criterion never certifies more than the eliminated block's own
  floor. For spatial/exterior blocks the circularity is intrinsic, not a risk. Useful splittings eliminate blocks with
  an independent floor (T060 representation blocks).
