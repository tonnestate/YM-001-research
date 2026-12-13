# YM-T097 — Fixed-lattice twist entropy: F_v = (3/2)log β + log log β + O_Λ(1); corrections to T096

Date: 2026-12-04. Input: owner/ChatGPT "complete singular background integration" §1–§11. T079–T096 kept.
T096 is amended by an erratum to Lemma 4.3 and a scope note for Thm 4.1; no other T096 text was changed.
Lean: `formal/YM001/FixedLatticeEntropy.lean` (comm_sub, normSq_comm_sub_one, anticomm_char, rare_class_dominates). It compiles
with standard axioms only.

## 1. Referee: the owner's fixed-lattice asymptotics are correct

Throughout, Λ is a fixed periodic 4-torus and A = Σ_p ½‖U_p − 1‖², using ‖·‖ = ℍ-norm and 1 − ½Tr C = ½‖C − 1‖².

**Prop 1.1 (two-sided reduction to four holonomies, BEWIESEN).**
- Setup:
  - Use a maximal-tree gauge. Choose base loops γ_μ and one non-tree link on each, and substitute that link by H_μ = hol(γ_μ). The
    substitution is a translation, so it preserves Haar measure.
  - For every other non-tree link e, fix a word w_e in the four generators with [fundamental cycle of e] = w_e in
    π₁(2-skeleton) = ℤ⁴. Put K_e^ref(H) := w_e(H).
- Then, with constants depending only on Λ,

      c_Λ (Σ_e ‖K_e − K_e^ref(H)‖² + Q(H)) ≤ A₀(U) ≤ C_Λ (Σ_e ‖K_e − K_e^ref(H)‖² + Q(H)),   Q = Σ_{μ<ν} ‖[H_μ,H_ν] − 1‖².

- *Proof.*
  - The lower bound:
    - The fundamental cycle of e and the loop w_e(γ) are homotopic in the 2-skeleton. They therefore differ by a fixed finite product
      of conjugated plaquettes.
    - ‖gUg⁻¹ − 1‖ = ‖U − 1‖ and ‖AB − 1‖ ≤ ‖A − 1‖ + ‖B − 1‖. Hence ‖K_e − w_e(H)‖ ≤ Σ_{used p} ‖U_p − 1‖ ≤ C√A₀.
    - The same argument applied to the null-homotopic loop γ_μγ_νγ_μ⁻¹γ_ν⁻¹ bounds Q.
  - The upper bound:
    - At K = K^ref(H), each plaquette is a word in the kernel of F₄ → ℤ⁴, i.e. a fixed product of conjugated commutators.
      So ‖U_p − 1‖ ≤ C Σ‖[H_μ,H_ν] − 1‖, and therefore A₀(K^ref(H), H) ≤ C·Q.
    - Moving K away from K^ref changes each plaquette by at most the sum of its link deviations.
  - Both bounds are global on the compact configuration space; there is no small-field restriction. ∎
- Twisted model: τ_p are central and pass through all conjugations. The same proof gives Q_τ, with the (1,2) term replaced by
  ‖H₁H₂ + H₂H₁‖².
- Integrating K by left invariance, each factor ∫e^{−cβ‖K−K⁰‖²}dK ≍ β^{−3/2}, uniformly in K⁰. Hence

      Z₀ ≍_Λ β^{−3(M−4)/2} J₀(c_±β),   Z_τ ≍_Λ β^{−3(M−4)/2} J_τ(c_±β).

**Lemma 1.2 (quaternion identities, Lean).**
- HK − KH = 2 v_H × v_K (`comm_sub`).
- For units, ‖[H,K] − 1‖² = ‖HK − KH‖² (`normSq_comm_sub_one`).
- Hence Q = 4 Σ_{μ<ν} ‖v_μ × v_ν‖².

**Prop 1.3 (J₀ ≍ β^{−3} log β, BEWIESEN; owner computation checked in full).**
- Let r = max_μ |v_μ|, attained at v₁ = r n, and write v_μ = t_μ n + w_μ with w_μ ⊥ n. Then Q ≥ 4r² Σ_{μ≥2} |w_μ|².
- **Singular region r ≤ r₀.** The Haar density in the v-coordinates near ±1 is ≍ 1. The volume factors are:
  - v₁: r² dr;
  - three parallel parts t_μ: r³;
  - six transverse components w_μ: min(r², 1/(βr²)) for each μ.
  - This gives ∫₀^{r₀} min(r¹¹, β^{−3}r^{−1}) dr. The crossover is at r = β^{−1/4}, and the integral is
    β^{−3}(1/12 + log r₀ + ¼ log β).
- **Lower bound.** Restrict to β^{−1/4} ≤ r ≤ r₀, |t_μ| ≤ r/4, |w_μ| ≤ c/(√β r).
  - On this set: r²|w|² ≤ c²/β; |t||w| ≤ c/(4√β); and |w_μ × w_ν|² ≤ c⁴/(β²r⁴) ≤ c⁴/β, using r⁴ ≥ 1/β.
  - So βQ ≤ C. The constraint "v₁ is maximal" holds for small c, since c²/(βr²) ≤ c²r².
  - The volume is ≍ β^{−3} ∫ dr/r ≍ β^{−3} log β.
- **Regular region r ≥ r₀.** Q ≥ 4r₀² Σ|w_μ|².
  - The two coordinates of a uniform point of S³ ⊂ ℝ⁴ orthogonal to (1, n) are uniform on the unit disc (Archimedes in 4D). Their
    density is therefore bounded, including at the equator s = 0.
  - Integrating these six components gives ≍ β^{−3}.
- Hence J₀ ≍ β^{−3} log β. The log is the marginality of the 4-matrix SU(2) commuting integral (Q is quartic, the radial measure is
  r¹¹ dr, and 12 − 12 = 0). This is consistent with the Austing–Wheater fact that convergence starts only at D = 5. That source was
  not reread here; it is used only as a consistency remark.

**Prop 1.4 (J_τ ≍ β^{−9/2}, BEWIESEN).**
- Min set:
  - H₁H₂ = −H₂H₁ with units forces Re H₁ = Re H₂ = 0 and v₁·v₂ = 0 (Lean `anticomm_char`: s₂ = s₂(s₁² + |v₁|²) = 0 by an exact
    linear combination).
  - The commutant of {v₁, v₂} gives H₃, H₄ = ±1.
  - So the min set is compact and 3-dimensional, a copy of SO(3) for each of the 4 sign choices.
- Normal Hessian at (i, j, ±1, ±1):
  - The anticommutator's derivative has rank 3: δs₁ ↦ v₂, δs₂ ↦ v₁, and v₁·v₂.
  - For H₃, |i×v₃|² + |j×v₃|² = v₃ₓ² + v₃ᵧ² + 2v₃_z² is positive definite; the same holds for H₄.
  - [H₃,H₄] is quartic and does not enter.
  - So the rank is 9 = 12 − 3. By compactness Q_τ ≥ c·dist² globally, and Morse–Bott Laplace gives J_τ ≍ β^{−9/2}.

**Theorem 1.5 (fixed lattice, BEWIESEN).**

    Z₀ ≍_Λ β^{−(3M−6)/2} log β,   Z_τ ≍_Λ β^{−(3M−3)/2},   Z_τ/Z₀ ≍_Λ β^{−3/2}/log β,
    F_v(β,Λ) = (3/2) log β + log log β + O_Λ(1).

- This replaces the heuristic of T096 (R4). The log log β comes from the central stratum of the **untwisted** moduli, which the
  twisted sector lacks.
- Maxwell control: for U(1), Z_τ/Z₀ = e^{−β·L₃L₄N(1−cos π/N)(1+o(1))}, which is exponential, not polynomial.
- The constants are not uniform in Λ: the relator lengths grow with L. No continuum or volume claim follows.

## 2. Local counterpart (BEWIESEN, from T095)

- For a box component with boundary data fixed by its neighbours there are no free holonomies.
- The minimum of the twisted action is then the classical twist cost ≥ ½ (T095 Thm 2.3), so F_tw ≥ (2/3)β − c(β)|C| (T095 Thm 2.4).
- Theorem 1.5 has no local analogue. Its polynomial suppression is a global-torus effect, like twist eating itself (T096 §3).

## 3. Correction of T096 Lemma 4.3 (owner correct; T096 erratum entered)

- ν₀(G₁) ≤ ε_P is correct. The inference "confinement cannot come from regular backgrounds" is **false**.
- Exactly, E_{ν₀}[R 1_G] = (Z_τ/Z₀) ν_τ(G), with dν_τ/dν₀ = R/E_{ν₀}R.
- Counterexample (Lean `rare_class_dominates`): ν₀(G₁) = ε/(1+ε) and R|_{G₁} = 1/ε give a G₁-contribution 1/(1+ε) → 1, with
  E R = 1.
- What remains true: T096 Thm 4.1 holds for the twisted measure too (its proof only uses |½Tr(τU)| ≤ 1). Hence at fixed β,

      E_{ν₀}[R 1_{G₀∪G₁}] = (Z_τ/Z₀) ν_τ(G₀ ∪ G₁) ≤ ν_τ(monopole-free) ≤ (1 − p_m e^{−108β})^{|Λ|/8} → 0.

- The owner's remark that "vanishing under one measure does not control the twisted contribution" is right in general. In this
  case, though, the bound is available under both measures.

## 4. Scope of T096 Thm 4.1 in the continuum (owner correct)

- Fix a physical box with |Λ| ≍ (R/a)⁴ and β ≈ 8b₀ log(1/a), where b₀ = 11/(24π²); this is the one-loop trajectory, used only for
  scaling.
- The bound becomes exp[−cR⁴ a^{108·8b₀ − 4}], with exponent 396/π² − 4 ≈ 36.1 > 0, so the bound tends to 1.
- Thm 4.1 is therefore a fixed-β thermodynamic statement only. It gives no continuum monopole density.
- T096 had stated "fixed β, L → ∞ first", but did not exclude the continuum reading explicitly. A scope note has been added there.

## 5. Principal obligations (not advanced in this turn)

- **(V) / C1, local physical-scale twist ratio.**
  - Theorem 1.5 is global and fixed-lattice. Its constants degrade with Λ, and it carries no information at fixed physical size as
    a → 0.
  - The local ratio for a physical box must control, under both ν₀ and ν_τ: monopole configurations, the T095 classical cost
    ≥ ½β per box, and fluctuation entropy across scales.
  - No estimate is obtained. OFFEN.
- **Centre-neutral sector.** It is independent of all twist data (T096 R8: tensor obstruction, trivial-centre G). OFFEN.
- **Nonabelian IR mass gap**, uniform in a and L: OFFEN (principal).

## 6. Status

| part | status |
|---|---|
| two-sided reduction A₀ ≍_Λ Σ‖K−K^ref‖² + Q (also twisted) | BEWIESEN |
| [H,K] identities, Q = 4Σ‖v_μ×v_ν‖² | BEWIESEN (Lean) |
| J₀ ≍ β^{−3} log β (singular central stratum, marginal) | BEWIESEN |
| twisted min set; J_τ ≍ β^{−9/2} | BEWIESEN (min set in Lean) |
| Z_τ/Z₀ ≍_Λ β^{−3/2}/log β; F_v = (3/2)log β + log log β + O_Λ(1) | BEWIESEN (fixed Λ) |
| T096 Lemma 4.3 interpretation | WIDERLEGT (erratum); bound itself BEWIESEN |
| regular backgrounds negligible at fixed β, \|Λ\| → ∞ (both measures) | BEWIESEN (T096 Thm 4.1) |
| Thm 4.1 in fixed physical box as a → 0 | inconclusive (bound → 1) |
| (V)/C1, neutral sector, IR gap | OFFEN |
