# YM-T071 — Formula audit: kinematic vs action-dependent results; the T067 counter-estimate holds for every class-function plaquette potential

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, EXTERN BEHAUPTET. No numerics.
Source: owner message (2026-12-03: Yang–Mills 1954, Clay formulation, extended potential v_λ = v + λv²), checked by
Claude. Adversarial referee: §5.
Direction control: the owner's audit question "same classical dynamics ⇒ same quantum spectrum?" is node E1 plus
universality (R1/R2 of the tree). §2 is a type-(2) robustness statement for an existing counter-witness; §3 sorts the
existing results. No progress on the gap is claimed.

## 1. Formulation facts (EXTERN BEHAUPTET, owner's source check; consistent with Claude's knowledge)

- Yang–Mills (Phys. Rev. 96 (1954) 191) derive F = ∂A − ∂A + g[A,A] from D = ∂ + gA (algebraic identity) and choose
  L = −¼F² by analogy with electrodynamics; they state they could not conclude anything about the mass of the b quantum.
- Jaffe–Witten (Clay): existence of quantum YM on ℝ⁴ satisfying OS/Wightman-type axioms, with local operators
  corresponding to gauge-invariant local polynomials in F, short-distance behaviour as in asymptotic freedom, and mass
  gap Δ > 0. The lattice action is not part of the problem: any regularisation whose continuum limit has these
  properties is admissible. So a lattice action is a tool, not a premise.
- Classical scaling: 4D action invariant, spatial energy E_R = E₁/R (T068 §1). The classical theory has no mass scale;
  a gap must come from quantum scale breaking (dimensional transmutation). This is already the G5 scaling rule.

## 2. Robustness of T67-W1 over gauge-invariant plaquette potentials (BEWIESEN; Claude)

Let v be any continuous class function on SU(2) with v ≥ 0, v(I) = 0, and H_v = κΣ(−Δ_e) + (1/(g²a))Σ_p v(U_p).
Example: v_λ = v + λv², λ ≥ 0 (owner); v(−I) = 2, v_λ(−I) = 2 + 4λ.
- Step 1 of T067 §4 (oscillation bound from a single-link Hessian lower bound) is kinematic and unchanged.
- Step 2: E_Haar[v(U_eW)] = E_Haar[v] =: c_v for every fixed W (Haar invariance; plaquettes with 4 distinct links).
  For SU(2), ½tr U = cos θ with density (2/π)sin²θ: E[cos θ] = 0, E[cos²θ] = ¼, so c_v = 1 and c_{v_λ} = 1 + 5λ/4.
- Step 3: the product trial state concentrated at spread ~g around I has v(U_p) = O(g²) for every v with v = O(|θ|²) near
  I (true for v_λ), so E_0 ≤ C|E|/a and the vacuum plaquette mean is ≤ C_v′g².
- Step 4 gives h_e ≥ (2/D_G²) log(c_v/(C_v′g²)).
So the ambient pointwise Bakry–Émery failure at weak coupling is not an artefact of the Wilson potential: it holds for
the whole class with a quadratic minimum at I (the class with the same classical continuum limit).

## 3. Audit of YM-001 results by premise (BEWIESEN as a classification of what each proof uses)

| result | uses | depends on the action? |
|---|---|---|
| T066 §2 Witten/Bochner, min formula | Riemannian geometry, ν = e^{−F}dU | no (any F) |
| T069 connection form, O'Neill, orbit volume, Lott/Besse identity | group action, metric | no (kinematic) |
| T070 χ > 0 on regular connections | su(2) rank 2, graph connectivity | no (kinematic) |
| T067 §1–§3 differentiated Riccati, f-sum rule | KS kinetic term, F from H | form yes, structure no |
| T067 §4 / T67-W1 ambient BE failure | Haar mean c_v > 0, v quadratic at I | robust over that class (§2) |
| T068 §2 Maxwell coherent witness | free Maxwell | Maxwell only (control) |
| gap, OBL-PHYS, OBL-BRIDGE | continuum limit | yes — through E1/universality |

Consequence: the geometric (kinematic) layer is model-independent; everything energetic enters through F, i.e. through
the vacuum of a chosen H_v. The owner's question "same classical dynamics ⇒ same quantum spectrum" sits exactly in the
continuum/universality node.

## 4. Open

- **OBL-UNIV (OFFEN; sub-node of E1).** For potentials v with the same quadratic minimum (e.g. v_λ), the continuum limits
  along the respective β-trajectories coincide (same OS theory). Physics expectation: yes (irrelevant operators,
  O(a⁴) at fixed volume); mathematically open in 4D. Note: v_λ adds only single-plaquette class-function terms;
  reflection positivity for such actions needs a check (ZITAT Osterwalder–Seiler for Wilson; general single-plaquette
  class functions: to verify).
- A gap proof for any one admissible regularisation suffices for the Clay problem; a gapless continuum limit of a
  modified action would refute nothing unless it is shown to be the same theory.

Verification: Claude derived §2 (Haar moments, trial-state order) and §3 from the existing files. Referee: §5.

## 5. Referee corrections (adversarial referee, 2026-12-03)

Nothing refuted; §2 holds for a wider class. Fixes:
- **§1.** The Clay problem is for every compact simple G. "Admissible regularisation" means only that the continuum
  limit has the listed properties: existence, OS/Wightman axioms, non-triviality, local operators ↔ gauge-invariant
  local polynomials in F and covariant derivatives, short-distance agreement with asymptotic freedom/perturbative
  renormalisation, Δ > 0. Jaffe–Witten prescribe no construction and no uniqueness.
- **§2 notation.** c_v = E_Haar v is general; c_{v_W} = 1 holds for the Wilson v_W = 1 − ½tr U, and c_{v_λ} = 1 + 5λ/4.
- **§2 hypotheses (weaker than stated).** Needed: v ≥ 0, v ≢ 0 (so c_v > 0; v may vanish at −I), v ∈ C² (pointwise
  ∇²F), and v(U) ≤ C_v|θ|² (from smoothness near I plus boundedness, with |θ(U₁⋯U₄)| ≤ Σ|θ(U_i)|). No quadratic
  minimum is needed. Even v = O(|θ|^p), p < 2, gives h_e → ∞; only the rate log(1/g²) needs the θ² bound.
- **§2 constants.** Only ν = Ω² = e^{−F} and the metric enter; with T066's S³ of radius 2, D_G = 2π and
  h_e ≥ (1/(2π²))·log(c_v/(C_v′g²)). "Same classical continuum limit" needs the Hessian at I matched to the Wilson one
  (otherwise a rescaling of g); v_λ is fine since λv² = O(θ⁴).
- **§3 table.** T066: no dependence on v, but depends on the KS kinetic term (bi-invariant Laplacian). T067 §1–§3:
  identities for any V; the sparsity pattern needs single-plaquette V (true for v_λ, not for rectangle-improved
  actions). T069: the identities are kinematic, but the §4 conditional exclusion and OBL-VALLEY-UB use ν (action-
  dependent via E1). T070: the theorem is kinematic, OBL-CHI-UNIF depends on ν. T067 §4 row: "v ≥ 0, v ≢ 0, v ∈ C²,
  v ≤ C|θ|²".
- **§4 reflection positivity (real issue).** Osterwalder–Seiler (Ann. Phys. 110 (1978) 440) prove RP for Wilson; the
  standard sufficient condition for single-plaquette class-function actions is that e^{−βv} has non-negative character
  coefficients. For v_λ the adjoint coefficient of −v_λ is −λ/4 < 0, and the referee's numerical check finds negative
  character coefficients of e^{−βv_λ} (λ = 1: about −2 to −3 % at β = 0.5–2; λ = 5: −13 %). So the Euclidean v_λ action is
  not covered and its RP is OFFEN, likely false for moderate λ. The Hamiltonian H_v of §2 is defined directly, so §2
  is unaffected. **OBL-UNIV is posed for the Hamiltonian family or for actions of positive type.** "O(a⁴) at fixed
  volume" is heuristic; leading lattice artefacts are usually O(a²).
