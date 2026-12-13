# YM-T152 — The inverted problem: structure of a hypothetical gapless sector

Date: 2026-12-05. Order: "Invert the Problem: Exclude Gapless Yang–Mills Dynamics".
Labels follow the YM-001 convention. Do NOT read any statement here as a proof of the mass gap.

## 0. Setting
- **Lattice.** Fixed lattice spacing a, gauge group G compact (SU(N), G₂, or U(1) as control).
  - Kogut–Susskind Hamiltonian: H = (g²/2)Σ_e E_e² + V(U), where V = Σ_p v(U_p) ≥ 0 is a multiplication operator.
  - Wilson transfer matrix: T = e^{−aH_W} ≥ 0. Positivity holds because the kinetic kernel e^{(β/2)Re tr UV†} has positive character coefficients.
- **Vacuum.** Ω > 0 is the unique ground state (Perron–Frobenius, finite volume).
- **Gaplessness.** A sequence ψ_k ⊥ Ω, ‖ψ_k‖ = 1, with ⟨ψ_k, (H−E₀)ψ_k⟩ → 0. This means in the infinite-volume limit for fixed a, or in physical units for a → 0.

## 1. Satz 62 (ground-state transform / f-sum rule): BEWIESEN (finite volume)
For every smooth gauge-invariant function f of the time-zero links:
  ⟨fΩ, (H − E₀) fΩ⟩ = (g²/2) ∫ Σ_e |∇_e f|² dμ_Ω,   with dμ_Ω := Ω² dU.

*Proof.*
- (H − E₀)(fΩ) = −(g²/2)[Ω Δf + 2∇f·∇Ω], because HΩ = E₀Ω and V is a multiplication operator.
- Integrating by parts on the compact manifold G^E gives the claim. The magnetic term V **drops out**: the interaction enters only through Ω. ∎

**Consequences.**
- Every ψ ⊥ Ω in the gauge-invariant space can be written ψ = fΩ with ∫f dμ_Ω = 0, since Ω > 0.
- Hence the gap equals (g²/2)/C_P(μ_Ω), where C_P is the Poincaré constant of the vacuum measure μ_Ω for the link Dirichlet form, **restricted to gauge-invariant (Gauss-law) f**.
  - REFUTE: over all f on G^E one obtains the unprojected gap, which includes charged sectors. For example, a single fundamental link costs (g²/2)C₂(F), which is less than a plaquette state.
- So the owner's target form 1 ≤ C‖(H−E₀)^{1/2}ψ‖² is **exactly** the Poincaré inequality Var_{μ_Ω}(f) ≤ C(g²/2) E_{μ_Ω}Σ|∇f|².
- The inverted problem is therefore equivalent to: **gaplessness ⇔ the time-zero vacuum measure has no Poincaré inequality** (C_P = ∞ in the limit).

## 2. Satz 63 (maximal correlation): BEWIESEN (Wilson, T ≥ 0)
- Let (U_t)_{t∈ℤ} be the time slices of the infinite-time Euclidean Gibbs measure on a spatially finite slab. This is a stationary reversible Markov chain with invariant law μ_Ω and transfer kernel Q = Ω⁻¹(T/λ₀)Ω.
- Since Q ≥ 0 is self-adjoint on L²(μ_Ω):
  λ₁/λ₀ = sup_{f ⊥ 1} corr(f(U₀), f(U₁)) = ρ_max(U₀, U₁) (Hirschfeld–Gebelein–Rényi), so am = −ln ρ_max.
- **Gauge restriction (REFUTE).** In temporal gauge the slice chain uses the unprojected T. f must therefore range over **gauge-invariant** functions, or the time links must be integrated out (kernel P₀KP₀). Otherwise the supremum gives the lowest charged (static-pair) sector.
- **Notation.** μ_Ω here is the vacuum of the Wilson H_W, whereas in Satz 62 and 66 it is the vacuum of the KS H. They are different measures.
- T > 0 holds strictly.
- **Gaplessness ⇔ there are gauge-invariant time-slice observables whose correlation with themselves one time step later tends to 1.**
- In the continuum: m_phys = −τ⁻¹ ln ρ_max(U₀, U_τ) at physical τ.

## 3. Satz 64 (forced escape at fixed a): BEWIESEN
- Let F(Λ₀) be the functions of the links in a fixed finite spatial region Λ₀.
- In infinite volume at fixed β, the conditional law of U₁|_{Λ₀}, given everything else, has a Haar density in [e^{−2βK n_p(Λ₀)}, e^{2βK n_p(Λ₀)}]. Here n_p is the number of plaquettes that touch Λ₀ and contain a link of U₁|_{Λ₀}, and K = max|Re tr|.
- So the joint law of (U₀|_{Λ₀}, U₁|_{Λ₀}) is ≥ δ·(product of marginals) with δ = e^{−4βK n_p(Λ₀)}.
- The Doeblin bound gives sup_{f∈F(Λ₀), f⊥1} corr(f(U₀), f(U₁)) ≤ 1 − δ < 1.
- **Consequence.** Witnesses of gaplessness at fixed a must have supports with n_p(Λ_k) ≳ (4βK)⁻¹ ln(1/(1−ρ_k)). They **escape to infinitely large regions**; inside a fixed region they cannot exist.
- **In the continuum (a → 0) the constant degenerates.** A fixed physical region contains (ℓ/a)³ links, and β → ∞. Escape to "complex UV sectors" is then not excluded.
  - In finite physical volume this is exactly the failure of **asymptotic compactness** in Kuwae–Shioya Def. 2.12 (ZITAT: "for any net {u_α} … lim(E_α(u_α) + ‖u_α‖²) < ∞, there exists a strongly convergent subnet").
  - Under compact convergence their Satz 2.6 (ZITAT: "n_α((a,b]) = n((a,b]) for sufficiently large α") transfers eigenvalue counts.
  - So a-uniform asymptotic compactness, together with Mosco convergence of the energy forms, is the precise anti-escape condition. Because their compact convergence requires compact resolvent, it applies to finite physical volume only.

## 4. Satz 65 (abelian no-go for certificates): BEDINGT on a formalisation still to be given (downgraded after REFUTE)
**Proven is only the tautology:** a theorem whose hypotheses Maxwell (or the U(1) photon phase) also satisfies cannot conclude a gap.
- "Constraint types U(1) also satisfies" is not formalised. The SU(N) loop equations with the splitting terms removed are **not** the U(1) loop equations: coefficients, 1/N terms and trace normalisation differ.
- Any feature not shared with U(1) can suffice, for example π₁(U(1)) = ℤ versus simply connected SU(N), or quantitative coefficients. Nothing has to vanish identically.
- The no-go is regime-specific: compact U(1) at strong coupling is gapped.

The original formulation follows, read with this restriction:
- Free Maxwell theory on ℝ⁴ satisfies Gauss's law, reflection positivity, spectral positivity, its Ward identities and its (Gaussian) Schwinger–Dyson equations. It is gapless; T151 gives explicit numbers.
- 4D compact U(1) lattice gauge theory at weak coupling has a massless photon phase (Guth 1980; Fröhlich–Spencer 1982; EXTERN, not read).
- **Therefore** every argument, including every positive-semidefinite or Schwinger–Dyson certificate, that uses only constraint types U(1) also satisfies, in their abelian form, **cannot** exclude a gapless sector.
- A contradiction must use a structure that vanishes identically for U(1). Candidates: structure constants f^{abc} (non-commuting E_e), Mandelstam/trace identities, the splitting terms of the SU(N) loop equations, and the Ricci curvature of G (§5).
- **Requirement for owner item 2.** A PNP elimination over Wilson-loop variables (Liu–Yang direct/indirect equations) can expose a contradiction only through the nonabelian splitting and trace relations. A U(1)-compatible subsystem is always feasible in the gapless photon phase.

## 5. Satz 66 (Bakry–Émery for μ_Ω; the nonabelian curvature): BEWIESEN (lattice, finite volume)
- Define L := (g²/2)(Δ − ∇V_Ω·∇) with V_Ω = −2 ln Ω on G^E. By Satz 62, L ≅ −(H − E₀).
- Bochner identity: Γ₂(f) = (g²/2)²[‖Hess f‖² + Ric_G(∇f,∇f) + Hess V_Ω(∇f,∇f)].
- For simple G, Ric_G = κ_G·g_G with κ_G > 0. In the E² normalization of SU(2), S³ has radius 2, so κ = 1/2. For G₂, κ > 0 and there is no centre. For U(1)/tori, κ = 0.
- **Satz.** If Ric_G + Hess V_Ω ≥ κ on supp μ_Ω, then gap ≥ (g²/2)κ, with all constants in lattice units.
- **Corollary 67 (corrected after REFUTE), BEWIESEN.** In every gapless realization with G simple, at fixed a, along the volume sequence: liminf_V inf_{supp μ_Ω} λ_min(Hess V_Ω) ≤ −κ_G.
  - This replaces "in every volume": finite-volume gaps are always positive.
  - It is only a necessary condition, and a weak one, because Bakry–Émery is far from sharp.
  - For U(1) this requirement is empty (κ = 0): it is enough that Hess V_Ω is soft, e.g. ≈ (2/g²)|k| → 0 for long-wavelength photons.

**Single-plaquette diagnostic** (Rust `plaquette_bakry_emery`, finite differences n = 4000). The refuter checked grid convergence: gaps agree to 5 digits at n = 1000/4000/16000. This is evidence, not a certificate, and it tests class functions only, not Satz 66 on G^E:

| g² | SU(2) gap | inf κ_BE (SU(2)) | U(1) gap | inf κ_BE (U(1)) |
|---|---|---|---|---|
| 8 | 12.0018 | +8.000 | 16.0016 | −0.50 |
| 2 | 3.1139 | +2.000 | 4.1010 | −2.24 |
| 0.5 | 2.4787 | +0.526 | 2.5543 | −13.3 |
| 0.1 | 2.7647 | +0.132 | 2.7775 | −77.2 |

- For U(1), Bakry–Émery fails for every g². REFUTE: this failure is **forced** and carries no dynamical content. On a flat circle ∫(ln w)″ = 0, so every non-constant density has inf κ < 0.
- For SU(2) it holds for every g², through the Jacobian term −(ln sin²θ)″ = 2/sin²θ ≥ 2, i.e. the S³ curvature.
- The structural difference therefore rests on the SU(2) side only.
- **But** the SU(2) BE constant is κ ≈ g² (the ratio κ/g² is 1.00 to 1.15 for g² ≥ 0.25 and 1.32 at g² = 0.1; corrected from "≈ 1.3g²") as g → 0, while the true plaquette gap stays O(1). The curvature mechanism is real but too weak by a factor g² in lattice units. Heuristic, not a theorem (REFUTE): if Bakry–Émery held uniformly, the physical gap would be ≥ g²κ/(2a) → ∞. Under asymptotic-freedom scaling (EXTERN) Bakry–Émery must therefore fail as a → 0. The earlier statement that it is "defeated in larger volumes" is withdrawn: Cor. 67 concerns hypothetical gapless realizations, not the actual vacuum.

## 6. Misumi (arXiv:2612.00849): kinematic vs dynamic
Read status: abstract and Theorems 1–5 verbatim; the rest only as an extracted summary.
- **Kinematic.** "The flux removes all compact adjoint zero modes, giving a free gap" with ω₀ = 2 arcsinh sin(π/2N), in lattice units, at fixed transverse size N.
- **Dynamic.** The glueball lies below 2m_ch by g₀⁴ f(d)/L. This is a bound state from the attractive tree amplitude in the flux-symmetric channel.
- **What survives decompactification: nothing proven.** The author writes: "This is not the continuum limit at fixed physical L, which requires N→∞". The constants are not uniform in N.
  - The binding energy ~ g₀⁴/L → 0 as L → ∞.
  - The gap itself is kinematic, a ~ 1/L effect of the compactification.
- **Transferable insight.** The binding is a nonabelian attraction (it is absent for U(1)). It is a two-particle threshold effect, not a mechanism that removes the lowest one-particle excitation. **Not imported** into ℝ⁴.

## 7. Literature (read status)
- **Liu–Yang** (2601.04316) and **Guo–Li–Yang–Zhu** (2502.14421): SDP bounds on **Wilson-loop expectations**, i.e. vacuum moments of μ_Ω. Moments give only **upper** bounds on the gap, via trial functions in Satz 62/63. A lower bound needs a Poincaré certificate over an infinite function space. EXTERN (abstract + §§1–2).
- **Shen–Zhu–Zhu** (2204.12737): Bakry–Émery for the Euclidean Langevin dynamics, mass gap at |β| < 1/(16(d−1)) for SU(N) (ZITAT, abstract). This is the Euclidean analogue of Satz 66 at strong coupling. The theorem text is not read.
- **Buchholz–Verch** (hep-th/9501063): scaling algebras and the classification of scaling limits (abstract + §§1–2 read). Use: the language for "which structure survives at low energy". No gap content. EXTERN.
- **Kuwae–Shioya** (CAG 11, 2003): Def. 2.12/2.13 and Satz 2.6, read (see §3).

## 8. Assessment of the owner targets
- **(5) Contradiction 1 ≤ C‖H^{1/2}ψ_k‖².** By Satz 62 this is **literally** a Poincaré inequality for μ_Ω.
  - Every structural derivation of a finite C is a mass-gap proof. There is no logically weaker inverted path.
  - The constant must come from (i) group curvature (Satz 66, too weak at weak coupling and defeated by non-convexity) and (ii) a multiscale/block decomposition of μ_Ω that uses spatial mixing.
  - By Euclidean symmetry, spatial mixing of the slice measure equals temporal mixing, so (ii) is circular unless it is driven by the RG.
- **The seed certificate can be dropped only if** a multiscale Poincaré inequality for μ_Ω can be closed scale by scale (Zegarlinski / Lu–Yau type). Its inputs would be (a) Ric_G > 0 at the scale where the effective coupling is O(1), and (b) UV control at the fine scales.
  - This is OFFEN. It is the only inverted route not excluded by Satz 65.
- **Do not confuse** uniqueness of the vacuum (Perron–Frobenius, always true at finite volume) with isolation of λ₀. Satz 64 shows the difference: isolation holds locally, and gaplessness requires escape.

## 9. Status
| Item | Status |
|---|---|
| Satz 62 f-sum rule / gap = (g²/2)/C_P(μ_Ω) | BEWIESEN (finite volume) |
| Satz 63 gap = −ln ρ_max(U₀,U₁) | BEWIESEN |
| Satz 64 escape lemma (fixed a); KS asymptotic compactness = anti-escape condition | BEWIESEN / ZITAT |
| Satz 65 abelian no-go for certificates | tautology BEWIESEN; general form BEDINGT on a formalisation |
| Satz 66 / Cor. 67 Bakry–Émery, necessary non-convexity ≥ κ_G (liminf) | BEWIESEN (lattice), weak |
| single-plaquette SU(2) vs U(1) curvature diagnostic | empirical evidence (grid-converged; U(1) failure forced) |
| Misumi transfer to ℝ⁴ | not possible (kinematic gap; no uniformity in N) |
| explicit obstruction to gaplessness (continuum) | OFFEN: equivalent to a Poincaré inequality for μ_Ω, uniform in a |

**Cube runs (diagnostic, finite model):** N = 5, g² = 3: SU(2) gap ∈ [4.1175, 4.4559], U(1) ∈ [5.9643, 5.9806] (`results/cube5.txt`). N = 5, g² = 2.5: SU(2) gap ∈ [1.4582, 3.6810] (η² = 0.13; N = 4 had no certificate), U(1) ∈ [4.9503, 4.9607] (`results/cube5_g25.txt`).

Reproduce: `cd compute/ym_barrier && cargo build --release --bin plaquette_bakry_emery && ./target/release/plaquette_bakry_emery` (2026-12-05).

REFUTE 2026-12-05 (fresh context): Satz 62 0.9 and Satz 63 0.85 (gauge restriction added); Satz 64 0.9; Satz 65 overstated → BEDINGT; Satz 66 0.85; Cor. 67 quantifier corrected; diagnostic numbers correct, interpretation corrected (κ ≈ g², U(1) failure forced). Verdict: prototype.
