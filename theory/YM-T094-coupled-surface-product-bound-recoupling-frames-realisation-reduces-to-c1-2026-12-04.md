# YM-T094 — Coupled-surface product bound, exact recoupling frames; the isotropic realisation reduces to (C1)

Claude, 2026-12-04. The derivations in §1–§3 are the owner's ("Exact Coupled-Surface Reconstruction"); here they are checked, and the
elementary parts are formalised in Lean (`formal/YM001/CoupledSurface.lean`: `gruss` and related; `formal/YM001/Recoupling.lean`: `frame_projector`, `frame_symm`, `frame4`, `frame6` — rebuilt there 2026-12-04 after a concurrent overwrite, see T095). §4 and §5 are new. **No IR gap is claimed.**

## 1. Coupled-surface product bound (owner) — checked

**Owner's claim.** Z(u,v) = ∫ h(g) K_A(ug) K_B(vg⁻¹) dg, with ‖K−1‖_∞ ≤ ε < 1. Then D_AB ≤ L_A L_B.

**Status: correct (BEWIESEN on paper; the covariance step is Lean `gruss`).**
- Reference measure μ ∝ h K_A(u′·) K_B(v′·⁻¹). Then D_AB = |F(1,1) − F(0,1) − F(1,0) + F(0,0)|.
- ∂²F/∂s∂t = Cov_{s,t}(p,q).
- |p| ≤ L_A and |q| ≤ L_B, so osc ≤ 2L. Grüss then gives |Cov| ≤ L_A L_B.
- Integrating over [0,1]² gives the claim.

**Precondition (must be stated).**
- h must not depend on (u,v).
- K_A may depend only on (u,g), and K_B only on (v,g).
- g may be an arbitrary collection of jointly integrated variables.

**Elementary consequences (Lean).**
- `L_le_three`: L ≤ 3ε for ε ≤ ½.
- `pair_bound`: L_A L_B/4 ≤ (9/4) ε_A ε_B. Together with tanh u ≤ u and T091 this gives c_AB ≤ (9/4) ε_A ε_B.
- `kappa_quarter`: at ε = 1/(3√(N(q−1))), (9/4) N(q−1) ε² = ¼.
- The area threshold A ≥ 2 + 32β[(3/2) log β + log(3C_H√(N(q−1)))] is the T093 `area_threshold` algebra applied to this ε.

**Not formalised:** the s,t interpolation, i.e. differentiating under the integral.

**Additivity over components (owner §7).** It is correct: log Z factorises over the components C, and in each mixed difference
every other block of a component is a fixed parameter in h.

## 2. Exact single-link integration (owner) — checked

The following are correct:
- ∫ e^{β⟨U,H⟩} dU = 2I₁(β‖H‖)/(β‖H‖), using the Haar density (2/π) sin²θ.
- ‖H‖² = 6 + 2Σ_{i<j} ½Tr(V_i V_j⁻¹).
- In the staple test, Z_eff(±1) = Z(6β), 1.
- D_eff ≥ 2 log Z(6β) = 12β − 3 log(6β) + log(2/π) + o(1).

**Maxwell control (new).** U(1) has the identical structure:
- ∫ e^{β Re(e^{−iθ}H)} dθ/2π = I₀(β|H|), with |H|² = 6 + 2Σ cos(θ_i − θ_j).
- The staple test gives D ≥ 2 log I₀(6β) = 12β − ½ log(12πβ) + o(1).

So exact link elimination is **group-blind**, as the owner states. It reduces variables, not couplings.

## 3. Exact SU(2) recoupling (owner) — checked and formalised

**Decompositions.** V_{½}^{⊗4} = 2V₀ ⊕ 3V₁ ⊕ V₂ and V_{½}^{⊗6} = 5V₀ ⊕ 9V₁ ⊕ 5V₂ ⊕ V₃ are correct (dimensions 16 and 64).
The Catalan table is correct.

**Lean `frame_projector`, `frame_symm`.** Let S w = Σ⟨v_i,w⟩ v_i with S v_i = c v_i for all i. Then S² = cS and S is symmetric.
So S/c is the orthogonal projector onto span{v_i}, and its rank equals tr(S)/c.

**Lean `frame4`, `frame6`** (kernel `decide`, integer vectors, unnormalised with ‖v‖² = 2^n):

| Sites | Pairings | S v = c v | tr S | dim span | Projector |
|---|---|---|---|---|---|
| 4 | 3 | c = 6 | 12 | 2 | P₄ = (2/3)Σ Q_π |
| 6 | 15 | c = 24 | 120 | 5 | P₆ = (1/3)Σ Q_π |

For 4 sites the overlaps are exactly ½.
- span{pairings} = Inv(V_{½}^{⊗2n}) is the Rumer–Teller–Weyl / first fundamental theorem for SL₂. It is EXTERN-classical
  and not formalised.
- The general coefficient is P_{2n} = (C_n/(2n−1)!!) Σ_π Q_π. This follows by Schur, since Inv is the irreducible S_{2n}-module
  (n,n) (EXTERN-classical). The coefficient is 2/3, 1/3, 2/15, 2/45, 4/315 for 2n = 4, …, 12.

**Consequence (the owner's point, now exact).** The Haar projectors have norm 1. Pairing overlaps of ½ are frame redundancy,
not contraction. A single-channel product estimate would manufacture an artificial gap.

**Maxwell control.** For U(1), Inv(⊗_k e^{in_kθ}) is 1-dimensional if Σ±n_k = 0 and 0 otherwise. The projector again has norm 1.
- The **only** SU(2)/U(1) difference in this section is the multiplicity C_n > 1.
- Multiplicity acts on Eval only through the recoupling phases (6j symbols), never through norms.

## 4. New: the isotropic realisation of fused surface factors does not exist as a factor

**Proposition 4.1 (BEWIESEN, elementary).**
- Claim: in the full isotropic Wilson measure on Z⁴, no nonempty set E of links can be integrated exactly so that the result
  contains a planar heat-kernel factor K_A = k_β^{*A}.
- Planar convolution ∫ Π_{p∈face} f(U_p) dU_int = f^{*A}(U_∂) requires every interior link to occur in **exactly two** factors of
  the integrand, both in the face.
- In the Wilson measure every link occurs in 6 plaquette factors. The 4 off-plane factors depend on the interior links, so they
  can be put neither into h (which must not depend on the integrated surface variables through K) nor into K.
- Conditioned on the off-plane variables, the face is a 2D model with link-dependent external fields of strength up to 4β, not
  a heat kernel.

**Corollary 4.2.** Fused factors exist only **sector-wise**:
- Fused factors appear only after the character expansion of the off-plane plaquettes (foam form, T093 §4.1), on spin sectors in
  which the off-plane plaquettes at interior links carry spin 0 (2-valent support, T093 §4.2).
- The owner's ε_A, the Grüss product bound and κ ≤ ¼ then hold **per sector**.
- To get a bound for the measure, the sectors must be summed.
- Summing |sector bounds| is exactly the positive (sign-blind) foam gas of T093 §4.6, which (i) holds verbatim for U(1) and
  (ii) fails Kotecký–Preiss for β > β₀.

**Proposition 4.3 (Maxwell transfer; BEWIESEN modulo EXTERN).**
- Suppose a construction uses only:
  - (a) fused planar factors with ‖K−1‖ ≤ ε, obtained sector-wise and summed in absolute value;
  - (b) the product bound of §1;
  - (c) exact Haar projectors (§3, norm 1);
  - (d) exact conditional reconstruction (§5) with bounded temporal diameter.
- Then the same construction applies to U(1):
  - (a) holds with ε_A^{U(1)} ≲ β^{1/2} e^{−A/(2β)} (T092);
  - (b)–(d) are group-free.
- It would give κ < 1, hence exponential clustering of gauge-invariant local observables in 4D U(1) at large β. That contradicts
  the massless Coulomb phase (Guth 1980; Fröhlich–Spencer 1982; EXTERN, recalled, not re-read).
- So no such construction exists.
- The requested isotropic geometry must contain at least one step that is false for U(1). By §2 and §3, the only candidate is a
  **sign-sensitive** use of the C_n-dimensional recoupling (6j phases) or of the Z₂-only grading.
- The owner's main obligation is therefore **identical to (C1) of T093**, not a separate geometric problem.

## 5. Reconstruction by conditional expectation (owner §8) — checked

- Cov(F,G) = E Cov(F,G|Z) + Cov(E[F|Z], E[G|Z]) is the law of total covariance. Under conditional independence the first term
  vanishes. Correct.
- **Caveat (new).** By 4.2 the components are spin-sector dependent and therefore random. "Bounded temporal diameter" needs a
  uniform bound on the polymer size distribution, which is again the convergence that fails in T093 §4.6(iii). So it is not
  independent of (C1).

## 6. Status

| Part | Status |
|---|---|
| D_AB ≤ L_A L_B (Grüss; Lean `gruss`); c ≤ (9/4)εε; κ ≤ ¼; area threshold | BEWIESEN (s,t calculus on paper) |
| Exact link integral; ‖H‖² identity; staple test; U(1) analogue | BEWIESEN (Bessel EXTERN-classical) |
| P₄ = (2/3)ΣQ, P₆ = (1/3)ΣQ, dims 2 and 5, overlaps ½ | BEWIESEN (Lean, kernel `decide`) |
| span{pairings} = Inv; general coefficient C_n/(2n−1)!! | EXTERN-classical |
| 4.1: no isotropic fused factor; 4.2: sector-wise only | BEWIESEN |
| 4.3: Maxwell transfer ⇒ the realisation needs a non-U(1) step ⇒ = (C1) | BEWIESEN modulo Coulomb phase (EXTERN) |
| (C1) sign-sensitive SO(3)×Z₂ resummation; nonabelian IR gap | OFFEN |
