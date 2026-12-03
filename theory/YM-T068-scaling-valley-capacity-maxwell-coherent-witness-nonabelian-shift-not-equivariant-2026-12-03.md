# YM-T068 — Superinstanton scaling, van Baal valleys, capacity witness: Maxwell coherent witness, non-abelian shift not gauge-equivariant

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, EXTERN BEHAUPTET, heuristic. No numerics.
Source: owner message (2026-12-03, "Gegenzeugensuche": Patrascioiu–Seiler, van Baal, Grady, Mondal, Dybalski–Tanimoto–
Stottmeister; capacity bound), checked by Claude. Literature as cited by the owner: EXTERN BEHAUPTET, not re-checked here
(the 2026-11-27 preprint is after Claude's knowledge horizon).
Direction control: search for counter-witnesses (acceptance type (2)) in both directions (G9). §2 and §3 are type-(2)
statements about concrete routes; §4 is a sharp test-function tool, not a result about SU(2).

## 1. Scaling (BEWIESEN; owner)

For a smooth spatial connection A on ℝ³ and A_R(x) = R⁻¹A(x/R): F_R(x) = R⁻²F(x/R), E_mag(A_R) = E_mag(A)/R, and
W_{Rγ}(A_R) = W_γ(A). This is classical scale invariance. It holds verbatim for Maxwell, so by itself it does not
distinguish SU(2) from U(1) (G4): it is the classical masslessness a quantum gap must overcome, not a witness.

## 2. Maxwell: the scaled coherent states are an explicit low-energy sequence (BEWIESEN; G4 calibration)

Free Maxwell, transverse A with 0 < N(A) < ∞, where N(A) = ½‖ω^{1/2}Â‖² is the mean photon number of the coherent state
W(A)Ω (W = exp(i∫E·A), gauge-invariant since abelian).
- Fourier: Â_R(k) = R²Â(Rk), so N(A_R) = N(A): **the photon number is scale-invariant.**
- ⟨W(A_R)Ω,(H−E_0)W(A_R)Ω⟩ = E_mag(A_R) = E_mag(A)/R.
- ψ_R = W(A_R)Ω − ⟨Ω,W(A_R)Ω⟩Ω ⊥ Ω has ‖ψ_R‖² = 1 − e^{−N}, and (H−E_0)Ω = 0 gives
  ⟨ψ_R,(H−E_0)ψ_R⟩/‖ψ_R‖² = E_mag(A)/(R(1 − e^{−N})) → 0.
So the owner's scaling yields, for Maxwell, exactly the G8 low-energy sequence ψ_ε. Correct negative control.

## 3. Non-abelian obstruction to the transfer (BEWIESEN; Claude)

The Maxwell witness uses that a shift A ↦ A + B commutes with gauge transformations. For gauge group 𝒢:
  g·(A + B) = g·A + gBg⁻¹.
The shift is 𝒢-equivariant iff gBg⁻¹ = B for all g, i.e. B takes values in the centre of the Lie algebra. For SU(2)
this forces B = 0. Hence:
- for U(1), shifts descend to the orbit space and W(B) acts on the physical sector;
- for SU(2) **no non-zero shift descends to the orbit space**; there is no displacement operator on L²(ν)^G and no
  non-abelian analogue of §2 by translation. A gauge-averaged shift is a mixture over the orbit {gBg⁻¹}, whose energy
  is not E_mag(B)/R.
This excludes exactly the naive route "superinstanton scaling + coherent displacement ⇒ low-energy sequence" (type
(2)). G9: it does not exclude superinstantons, large-scale non-abelian configurations, or other constructions of ψ_ε;
it says the witness must be built from gauge-invariant data (Wilson loops, flowed fields), not by translation. It is the
same structure as the O'Neill A-tensor (T066 §7): zero for U(1), non-zero for SU(2).

## 4. Capacity witness (BEWIESEN; owner, sharpened)

O gauge-invariant, law μ = p(y)dy, A(y) = E[κ|∇O|² | O = y] (T061 projected form).
- Euler–Lagrange for min ∫Ap|f′|² with f(α) = 0, f(β) = 1: (Apf′)′ = 0, E_min = (∫_α^β dy/(Ap))⁻¹.
- Extend f by 0 below α and 1 above β. With m = E f: Var f ≥ p₋m² + p₊(1−m)² ≥ p₋p₊/(p₋+p₊) ≥ p₋p₊.
- Hence **Δ_phys ≤ (p₋+p₊)/(p₋p₊ ∫_α^β dy/(Ap))**, owner's bound with the sharper numerator.
- Sharpness (ZITAT Muckenhoupt 1972 / Bobkov–Götze 1999): in 1D the sup over α < β of the capacity quantity determines
  the gap of the projected form up to a factor 4. Since the projected gap is ≥ the true gap (T061), the capacity
  witness is the complete 1D test-function method; it cannot certify a lower bound for Δ_phys.
- Counter-witness requirement: a family O (continuum, physical units, L → ∞ first) with
  sup_{α<β} p₋p₊∫_α^β dy/(Ap) → ∞. Large denominators arise from a bottleneck (p small between two massive regions) or
  from A → 0 (flat direction).
- Bottleneck in infinite volume = two coexisting phases. That conflicts with a unique extremal vacuum (T044 Prop 2.2,
  mixed-phase Z). So for SU(2) the capacity route reduces to: flat directions (A small) with O(1) mass on both sides.

## 5. Van Baal valleys (heuristic scale; ZITAT van Baal / Lüscher for the one-loop lifting)

Constant Cartan connections A_i = θ_iT₃/L on T³ are flat with non-trivial holonomy. KS lattice, metric with Ric = ½:
moving θ_i changes (L/a)³ links by a/L each, so the collective kinetic term is (g²/2a)(a/L)(−∂²_θ) = (g²/2L)(−∂²_θ).
The valley is compact (torus mod Weyl) and the one-loop potential is O(1/L). So valley excitations sit at O(g²(L)/L),
a finite-volume effect that vanishes as L → ∞ for every theory, gapped or not. In the order L → ∞ first, the valley
channel is not a witness; its large-L continuation is the electric-flux sector problem F1/OBL-FLUX (T040) and the
Cartan/centre family B2 (T042: kinematic version WIDERLEGT, dynamic OFFEN). Born–Oppenheimer validity fails when g²(L)
is large (van Baal's own caveat).

## 6. Grady, Patrascioiu–Seiler, Mondal, Dybalski et al. (EXTERN BEHAUPTET)

- Modified actions (monopole/vortex suppression, unbounded actions): a Coulomb phase there is not a witness for Wilson
  YM without a proof of the same continuum limit (owner). Usable as comparison layers only.
- Mondal's open points (existence assumed, regularised BE curvature, length scale) match T066/T067: T67-W1 rules out the
  ambient pointwise form; the quotient form R^B stays OFFEN.

## 7. Status

| item | label |
|---|---|
| scaling E_mag(A_R) = E_mag(A)/R, holonomy invariant; holds for Maxwell too | BEWIESEN (classical, no discriminator) |
| Maxwell scaled coherent states: N invariant, Rayleigh quotient → 0 | BEWIESEN (G4 calibration) |
| shift A ↦ A + B gauge-equivariant iff B central; none for SU(2) | BEWIESEN — naive coherent transfer excluded |
| capacity bound Δ ≤ (p₋+p₊)/(p₋p₊∫dy/(Ap)); sharp for projected 1D gap up to 4 | BEWIESEN / ZITAT |
| bottleneck witness in infinite volume needs phase coexistence | BEWIESEN (via T044 Prop 2.2) |
| valley excitations O(g²/L) | heuristic; finite-volume, not a witness |
| SU(2) family O with diverging capacity quantity, flat-direction type | OFFEN — the counter-witness search target |

Verification: Claude re-derived §1–§5. Referee: §8.

## 8. Referee corrections (adversarial referee, 2026-12-03)

§1, §2 OK (d = 3; in 4D the action is scale-invariant; N = ½∫d³k/(2π)³ ω|Â|² < ∞ for compactly supported
divergence-free A; one-photon states at k → 0 would serve as well). Corrections:
- **§3 (wrongful-exclusion flag, G9).** Only *field-independent* shifts fail to descend. A field-dependent covariant shift
  X(A) with X(g·A) = gX(A)g⁻¹ is an equivariant vector field and descends: B₀ dressed by parallel transport along a
  maximal tree, D_A*F, gradient-flowed fields. Its generator exp(i∫tr E·X(A)) is gauge-invariant. T68-W1 is therefore
  restricted to field-independent shifts; **covariant displacement is UNRESOLVED**, its obstacle being the commutator
  terms [E², X(A)], not equivariance. "Gauge-averaged energy ≠ E_mag(B)/R" and the O'Neill link are heuristic.
- **§4.** The sharp witness quantity is cap(α,β) = p₋p₊/(p₋+p₊)·∫_α^β dy/(Ap) (p₋p₊ alone wrongly excludes small-mass
  bottlenecks). Sharpness: with α at the median, 1/Δ_proj ≤ 4B ≤ 8 sup cap, so up to a universal constant ≤ 8, not 4.
  "Bottleneck in infinite volume ⇒ phase coexistence" is **not proven**: T044 Prop 2.2 needs a tail-measurable Z; a
  bottleneck in one quasi-local O only gives a slow mode (Maxwell: unique vacuum, gapless). Downgraded to heuristic;
  bottleneck-type SU(2) witnesses stay UNRESOLVED. "Bottleneck or flat" is a heuristic split, not a dichotomy.
- **§5.** Collective metric G_θθ = (L/a)³(a/L)² = L/a gives the kinetic term g²/(2L)(−∂²_θ) (OK). But the one-loop
  potential V₁(θ)/L dominates by 1/g², so valley levels are O(g/L) (harmonic), transverse quartic O(g^{2/3}/L)
  (Lüscher), and tunnelling between centre images e^{−c/g}/L, the electric-flux splittings of T040. Born–Oppenheimer
  holds only for L ≪ 1/Λ; in a confining theory zero-momentum levels tend to glueball masses and flux energies grow
  ~ σL. The valley is a small-volume tool; with L → ∞ first it is not a witness (stands).
