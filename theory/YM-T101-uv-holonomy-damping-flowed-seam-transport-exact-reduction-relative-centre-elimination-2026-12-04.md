# YM-T101 — UV holonomy damping, flowed seam transport (exact reduction, ordering obstruction), relative centre elimination

Date: 2026-12-04. Input: owner/ChatGPT "Ultraviolet Cancellation and Exact Renormalized Seam Reconstruction" §1–§6. T079–T100 kept.
Lean: `formal/YM001/UVHolonomy.lean` (bessel_ratio, ratio_mono, geom_le_exp, deficit_lower, greedy_indep, second_deriv_unit,
laplace_deg_one). It compiles with standard axioms only.

## 1. Referee of the UV holonomy bound (owner correct)

**Steps checked:**
- E[Ad U_e | rest] = (I₃/I₁)(s)·Ad Q. The conditional law of Q⁻¹U_e is conjugation invariant, so its Ad-mean is a scalar,
  equal to E χ₁/3 = I₃/I₁.
- I₁ − I₃ = (4/s)I₂ and I₃ ≤ I₂ give s/(s+4) ≤ I₂/I₁ and I₃/I₁ ≤ s/(s+4) ≤ 6β/(6β+4) (Lean `bessel_ratio`, `ratio_mono`).
- Conflict graph of loop links has degree ≤ 6·3 = 18. The greedy independent set has |S| ≥ ⌈n/19⌉ (Lean `greedy_indep`, for an
  arbitrary symmetric relation of degree d).
- Conditional independence plus ‖Π O_i M_j‖_op ≤ Π‖M_j‖ give |Eχ₁(U_γ)| ≤ 3ρ^{⌈n/19⌉}, with ρ = 6β/(6β+4) ≤ e^{−4/(6β+4)}
  (Lean `geom_le_exp`).
- For a non-tree link, s_e ≥ 3/(6β+4) (Lean `deficit_lower`).
- B₁ ≥ 3(2N_F − L₃L₄ + 1)/(6β+4).

**Additions:**
- (a) The lasso Û_e = W_x U_e W_y⁻¹ is a conjugate of the holonomy of the **simple** fundamental cycle of e: the common tree segment
  cancels. So the simple-loop hypothesis is met, and χ₁ is unchanged.
- (b) The bound holds verbatim under ν_τ (‖h_τ‖ ≤ 6), and for every representation with a Bessel ratio below 1.
- (c) For E χ₁(U_γ(a)) → 0 one needs only n/β → ∞, i.e. β(a) = o(1/a). This is far weaker than the one-loop trajectory.
- (d) This turns the T100 §3 heuristic into a theorem: the right-hand side of the seam bound is ≥ (4β/(6β+4))(2N_F − L₃L₄ + 1)
  = Θ(L³).
  - It is a statement about the **bound**, not about W(T) itself. A lower bound on W(T) does not follow, because the cross term
    β√(n₁A(β)B₁) ≍ L³√(log β) is of the same order.
- (e) **Maxwell control.** The same argument for U(1) gives E[e^{iθ_e} | rest] = (I₁/I₀)(s) < 1, so there is a perimeter-law decay
  of unsmoothed charge-1 loops in the **gapless** Coulomb phase.
  - UV holonomy damping therefore carries no spectral-gap information. The control passes, and it confirms the owner's warning.
- Reference: Simon–Yaffe 1982 (perimeter-law upper bound). EXTERN, not reread; it is not needed, since the SU(2) proof above is
  self-contained.

## 2. Primary sources (read 2026-12-04, arXiv HTML)

**Lüscher 0907.5491:**
- Exact on a finite lattice:
  - The flow U̇ = Z(U)U exists, is unique for all t ∈ ℝ (compact manifold), and is invertible with non-vanishing Jacobian (§3.1–3.2).
  - Jacobian (3.8): ln det = ∫₀ᵗ Σ ∂^a Z^a; for SU(3) Wilson, (3.9): −(16/3)∫W₀.
- Not exact: the trivialising map exists only as a formal series in t (4.11). Convergence is "plausible", not proven.

**Lüscher 1006.4518:**
- Exact: finite-lattice diffeomorphism (§4.1), monotone S_w, Jacobian (4.3).
- Perturbative only: √(8t) smoothing radius (continuum kernel) and the finiteness of ⟨E⟩ (NLO, dim. reg.).
- Numerical only: the lattice evidence ("strongly support the conjecture").

**Lüscher–Weisz 1101.0963:**
- Finiteness of flowed correlation functions to **all orders of renormalised perturbation theory**.
- No nonperturbative or continuum bound is claimed. The lattice case is stated only as an expectation (§8.4).

**Consequence:** nothing nonperturbative about UV finiteness of flowed observables can be imported.

## 3. Exact flow facts for SU(2) (BEWIESEN)

**Lemma 3.1 (normalisation).**
- With T^a ≅ e_a/2 and W₀ = Σ_{x,μ≠ν} tr U = 4(|P| − A), Lüscher's 0907 Wilson flow in SU(2) is exactly V̇ = −grad A, for the
  round metric on S³ per link.
- The 1006 flow has t₁₀₀₆ = 2t.

**Lemma 3.2 (Jacobian).**
- Re U_p is a degree-1 harmonic in each of its 4 links, and Σ_a X_a² Re(XU) = −3Re(XU) (Lean `second_deriv_unit`,
  `laplace_deg_one`). Hence ΔA = 12(|P| − A) exactly.
- Liouville's formula then gives

      log J_{Φ_t}(U) = 12 ∫₀ᵗ (A(Φ_sU) − |P|) ds.

- This agrees with Lüscher (3.9): the SU(3) constant 16/3 = 4C_F, and here 4·3·(1/4)·4 = 12 in these units.
- The same holds for the twisted flow Φ^τ with A_τ, because τ is central.

**Owner's composite cost, explicit.** For T_t = Φ_t⁻¹TΦ_t with the untwisted flow,

    W(T_t) = E₀[ β(A_τ(T_tU) − A₀(U)) + 12 ∫₀ᵗ (A₀(Φ_s T_tU) − A₀(Φ_sU)) ds ].

- The Jacobian part has the β-independent coefficient 12 per unit lattice flow time.

**Prop 3.3 (exact reduction).**
- For every measurable bijection Φ with measurable inverse, and every T,

      W(Φ⁻¹TΦ) = F_v + D_KL(T_*Φ_*μ₀ ‖ Φ_*μ_τ)        (KL is invariant under a common bijection).

- If T fixes the V-links in E_fix, then

      inf_T W(Φ⁻¹TΦ) = F_v + D_KL(Φ_*μ₀|_{E_fix} ‖ Φ_*μ_τ|_{E_fix}).

  The infimum is attained by conditional matching in V-coordinates (T100 §4 argument).
- So the owner's "UV cancellation" question is **exactly** the question whether the flowed fixed-link marginals of the twisted and
  untwisted ensembles are close in KL. Nothing else in the conjugated construction can help.
- **Correction (T102 §1, owner):** this characterises the *conjugated-transport method*, not C1. Small KL of the flowed fixed marginals is
  **sufficient** for a small Jensen bound. A small F_v does not imply it, so failure of the transport criterion does not refute C1.

## 4. Ordering obstruction (BEWIESEN in the Gaussian/Maxwell control; the mechanism is general)

**Setting:** noncompact U(1), A₀ = ½‖dθ‖², twisted A_τ = ½‖dθ + ω‖² with flux cochain ω, μ₀ Gaussian, Φ_t = e^{−t d*d}.

**Exact facts:**
- Z_τ/Z₀ = e^{−(β/2)‖Hω‖²} (H = harmonic projection), so F_v = (β/2)‖Hω‖².
- For the shift T: V ↦ V + η, the conjugate is T_t: θ ↦ θ + e^{t d*d}η, with J ≡ 1 and an exactly constant flow Jacobian. Hence

      W(T_t) = F_v + (β/2)‖d e^{t d*d}η + (1−H)ω‖².

**Consequences:**
- T_t is optimal iff η = e^{−t d*d}η*, where dη* = −(1−H)ω. That is, the insertion in flowed variables must be the **flowed** classical
  minimiser.
- A sharp seam insertion η (supported on E₁ ∪ E₂) has components at the top of the spectrum, and the cost grows like
  e^{2tλ_max}‖P_{UV}η‖². The order Φ⁻¹∘T∘Φ **amplifies** the UV content of the insertion by the backward heat kernel, instead of
  removing it.
- The order that removes it is Φ∘T∘Φ⁻¹: in linear theory, the shift by e^{−t d*d}η, i.e. a thick seam of width √t. In the nonlinear
  theory this means a smoothly profiled insertion. Φ⁻¹ applied to rough U is not needed: one inserts the smooth profile directly.
- In the Gaussian control the flow Jacobian is constant, so there is **no** Jacobian–action cancellation at all.
  - In SU(2) the only field-dependent Jacobian part is 12∫(A₀(Φ_sT_tU) − A₀(Φ_sU))ds.
  - Heuristically this term increases the cost of a sharp insertion; it is not sign-definite. Not proved.

**Status of the owner's §3 programme:**
- With the sharp seam T, the flowed transport T_t is not a UV renormalisation of T. In the control it is exponentially worse.
- Pursue instead the smooth-profile seam transport.
- Its Jensen cost is still ≥ F_v. For abelian theory it is exact only for the harmonic profile, at classical cost (Maxwell:
  F_v ≍ β).
- For SU(2) the twist eater removes the classical cost, but the adjoint-line mismatch remains on the scale of the profile width.
  OFFEN.

## 5. Relative centre elimination (owner §4 correct; extension)

**Identity.**
- If τ = δz on C, with z = 1 on fixed links, then U_e ↦ z_eU_e is Haar-preserving and A_τ(zU) = A₀(U). Hence
  Z_{τ,C}(U_∂) = Z_{0,C}(U_∂).
- This holds for all β, as an exact identity of the whole SU(2) measure. No monopole variables are integrated separately, so no
  independence assumption enters.

**Extension (Lefschetz).**
- For a box C, H²(C,∂C; Z₂) ≅ H₂(C; Z₂) = 0.
- So **every** closed interior twist with τ = 1 on the ∂C-plaquettes is eliminated exactly.
- For general closed τ, H²(C; Z₂) = 0 gives τ = δz with z on all links of C. Hence

      Z_{τ,C}(U_∂) = Z_{0,C}(z|_∂ U_∂).

**Consequence:**
- All twist data in a box reduce, exactly, to a centre change of the boundary links: a 't Hooft loop on ∂C.
- This is an **equivalent reformulation** of the local vortex free energy (the (V)/C1 object). It removes bookkeeping, not
  difficulty.
- Combined with the seam transport: inside C, the seam can be moved by coboundaries at no cost, and only the boundary class matters.

## 6. Principal obligation and centre-neutral sector

- A uniform physical-scale estimate of the renormalised transport cost is **not obtained**.
- The precise form of what is missing (Prop 3.3): a nonperturbative bound on the KL distance between the fixed-link marginals of
  flowed (or smoothly reconstructed) twisted and untwisted ensembles, uniform in a and L.
  - ~~This is equivalent to (V)/C1 up to the matching term. It is no weaker.~~ ERRATUM (T102 §1): it is sufficient, not equivalent.
- Centre-neutral sector: no progress. §1(e) shows that adjoint UV damping is present in the gapless U(1) phase, so it cannot serve as
  a neutral-sector gap. OFFEN.

## 7. Status

| part | status |
|---|---|
| Bessel ratio bounds, r₁ ≤ 6β/(6β+4) | BEWIESEN (Lean) |
| simple-loop adjoint bound 3ρ^{⌈n/19⌉} ≤ 3e^{−4n/(19(6β+4))}, also under ν_τ | BEWIESEN (Lean: greedy set, ratios, exp step) |
| unsmoothed adjoint lasso deficit → 3/4 at fixed physical perimeter, if β = o(1/a) | BEWIESEN (given β(a)) |
| s_e ≥ 3/(6β+4); T100 seam bound RHS ≥ Θ(L³) | BEWIESEN (T100 §3 heuristic upgraded; bound only, not W) |
| U(1) Coulomb phase has the same UV damping (no gap information) | BEWIESEN (Maxwell control passes) |
| SU(2) Wilson flow = −grad A; log J_t = 12∫(A − \|P\|)ds; Lüscher (3.9) consistent | BEWIESEN (Lean Laplacian core) |
| W(Φ⁻¹TΦ) = F_v + KL(flowed); inf = F_v + KL(flowed fixed marginals) | BEWIESEN |
| order Φ⁻¹TΦ amplifies UV; optimal only for flowed classical minimiser | BEWIESEN (Gaussian control), heuristic (SU(2)) |
| relative centre elimination; box: all twists ≡ boundary centre change | BEWIESEN (equivalent reformulation) |
| Lüscher–Weisz UV finiteness | EXTERN, perturbative only, not imported |
| renormalised transport cost uniform in a, L; (V)/C1; neutral gap; IR gap | OFFEN |

## 8. Addendum (same day, after the owner message was re-sent unchanged): lower bound for W(T) itself

**Lemma 8.1 (free-link deficit, BEWIESEN).**
- Let X = M·Û_e·M' with Û_e free given the rest: conditional density ∝ e^{s⟨Û,Q⟩}.
- Then E[|Im X|² | rest] ≥ 1 − λ_max(E[ÛÛᵀ]) = E sin²θ = (3/4)(1 − I₃/I₁)(s) ≥ 3/(s+4) ≥ 3/(6β+4).
- This is the owner's s_e bound, valid for **any** holonomy containing one conditionally free link, not only lassos.

**Attempted lower bound on W(T) for the sharp seam transport.**
- Per one-seam plaquette, E_qΔA_p = −(4/3)x·y exactly. With Cauchy–Schwarz, E ΔA_p ≥ (4/3)(s_t − √(2a_p s_t)) ≥ −(2/3)A(β)
  (the minimum of s − √(2As) is −A/2).
- Long-cycle non-tree t (cycle length n ≫ 19β) give s_t → 3/4, i.e. a gain of ≈ 1 per plaquette.
- Short-cycle non-tree t can each lose up to (2/3)βA(β) ≍ log β.
- The count of long cycles is ≲ L³/β (multiscale stretch, AKPW-type, EXTERN), while short ones number ≍ L³. So second-moment
  (Cauchy–Schwarz) control **cannot** prove W(T) ≳ L³.
- **Precise obstruction:** a lower bound on the actual Jensen cost of the seam transport needs sign control of E[(x+y)·y] beyond
  second moments.
- T101 §1(d) stands as stated: Θ(L³) is proved for the bound, not for W(T).
