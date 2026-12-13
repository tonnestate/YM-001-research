# YM-T188 — YM-FINAL-K5: conditional continuum transfer, audit of the Lean existence statement, exact remaining obstruction

Date: 2026-12-10. Reuses T033 (P1–P3), T044 (P4), T046, T130 (Theorem A), T158, FINAL-PROOF-01 Lemma A.
Status: Satz 166 BEDINGT on (E1′); the Lean statement (E1) alone is not enough (refuter, counterexample §3a). Lemma 163, Lemma 164 and Prop 165 BEWIESEN. Audit §1 done by reading the statement; no build. Remaining obstructions O1/O2 exact. Refuter: see the end.

## 1. Audit of the external construction (E1)
Source: local clone of github.com/yang-mills-group/OpenAI-YM-20261028, commit 3456e5e (2026-11-05), toolchain leanprover/lean4:v4.32.0, 9477 .lean files. Location: session scratchpad `ymi/lean`.

**Checks:**
- `sha256sum -c SOURCES.sha256`: 9507 OK, 0 failures. This shows internal consistency only, not provenance.
- `comparator.json`: theorem `YangMills.jointExistence`; permitted axioms propext, Quot.sound, Classical.choice.
- The only `sorry` is in `Challenge.lean`, the template.
- No `native_decide`, `implemented_by` or `@[extern]`, and no `axiom` declarations in `ChallengeSpec.lean`.
- **Not built.** The toolchain is absent. The axiom check by `#print axioms` is therefore EXTERN.

**Statement (ChallengeSpec.lean:186):** ∀ g : GaugeGroup, IsSimple g → ∃ C : WilsonFamily g, WilsonRegularity C ∧ ∀ volume sequences p ∃ refinement q ∃ hierarchy T, T.Properties(p∘q).

**Group coverage.**
- GaugeGroup is a closed subgroup of U(n+1) with Lie algebra 𝔤. IsSimple means 𝔤 is nonabelian and has no proper ideals.
- So every compact group with simple Lie algebra is covered: SU(N), Sp(N), SO(N≥5), G₂, F₄, E₆–E₈, and also non-connected groups. ✓
- **Caveat:** WilsonFamily is **existential**. β/log(1/a) → slope > 0 with an arbitrary slope; the summary says "β̄ chosen large". So the mass premise must hold **for the family C constructed there**.

**Lattice and limit.**
- The lattice is a periodic **4-torus** of side `period p` in physical units, symmetric in all 4 directions (PublicWilson.lean:35–57).
- Converges (PublicWilson.lean:85): smeared n-point moments of tokens, with test functions supported on separated points. First N → ∞ at fixed p, then p along the refinement. The limit is the mixture `correlation none`.

**Reconstruction (Properties.reconstruction).**
- Wightman axioms; faithful, injective, nontrivial fields (`acts`).
- Token surjectivity (`represents`, `covers`).
- Phase mixture with full support.
- Analytic continuation, whose root is the Euclidean correlation of the selected phase and whose boundary is the Wightman VEV. This is the OS ↔ Wightman link.

**Nontriviality (TraceTest).** The dimension-4 field `centeredTrace` (a token image, by `represents`) satisfies:
- r⁸ log²(1/r)·⟨tr F²(r/2) tr F²(−r/2)⟩ → 3 dim 𝔤/π⁴, the asymptotic-freedom normalisation;
- it is not equal near 0 to any finite Wick profile of massive or massless modes.

So it is non-Gaussian and nonfree. ✓ (the statement; the proof is EXTERN)

**Mass gap:** not part of the statement (as stated in T130).

## 2. Definitions
- (M_H) **Hamiltonian premise** (output of K1∧K1′∧K2 via P7): for the family C there is m > 0 with gap(H_{a,L}) ≥ m on Ω^⊥, uniformly in a and L. Here H_{a,L} = −a⁻¹ log T̂ is the Wilson transfer matrix with periodic spatial side L and the vacuum state Ω_{a,L} (time extent ∞).
- (UC_m^T) **Torus clustering:** |⟨θ(τ_tF)F⟩_{N,p} − ⟨θτ_tF⟩⟨F⟩| ≤ C_F e^{−mt} for t₀(F) ≤ t ≤ L_p/2, uniformly in N, p. This is the moment on the torus of the family.
  - *Correction to T130:* without the upper bound t ≤ L_p/2, (UC_m) is false on every periodic torus, because the correlation at t = L_p − s equals the one at s.

## 3. Satz 166 (conditional continuum transfer) — BEDINGT on (E1′)
**(E1′)** = (E1) + the token family is closed under time reflection and conjugation + OS positivity of every phase + the phase structure M(w)/Gelfand spectrum of T130 §1. The last three are not in the Lean statement: they appear only in summary.md/faq.md and are EXTERN and unverified.

**§3a (refuter counterexample to (E1) alone).** Converges ties the lattice only to the mixture `correlation none`. Wightman theory and TraceTest hang on `correlation (some selected)`, and the link is only `mixture`. Take Character = {1,2}, S₁ = a gapless positive theory, S₂ = 2S_mix − S₁ (not positive). All statement fields hold, S_mix clusters, and the selected theory is gapless. Also, the Wightman axioms (PublicTheory:270–278) already contain uniqueVacuum, so (i) adds nothing for the Wightman theory.

Assume (E1′) and (UC_m^T). Then for every limit point (refinement q) of the construction:
- (i) S^mix is a single phase; the vacuum is unique and ker H = ℂΩ;
- (ii) spec(H) ⊆ {0} ∪ [m, ∞) on the whole OS space;
- (iii) the Wightman theory has mass gap ≥ m and is nontrivial (TraceTest);
- (iv) this holds for every compact G with simple 𝔤.

Uniqueness across different limit points is not needed: every limit point carries its own statement.

*Proof.*
- **Task 1, moment convergence on a total family.**
  - For smeared words F with test function in a positive slab, F and θτ_tF are separated. Converges therefore gives convergence of ⟨θ(τ_tF)F⟩_{N,p} for every real t, with τ_t acting exactly on the test function and no lattice translation needed.
  - The limit is S^mix. By definition of the OS reconstruction, these are the transfer moments ⟨ψ_F, e^{−tH}ψ_F⟩.
  - The bound in (UC_m^T) is uniform in N and p and passes to the limit for t ≥ t₀. As p → ∞ the upper limit L_p/2 → ∞.
- **Task 2, totality.**
  - The OS space is the completion of the positive-time smeared words modulo null vectors, so the family is total by construction.
  - `represents`/`covers` ensure that tokens generate all fields. `root`/`boundary` carry this over to the Wightman space. This is part of (E1). (Lemma A is not needed on this route. It remains available for cyclic subspaces.)
- **Task 3, compatibility of lattice H with the continuum generator.**
  - On this route only moments enter: e^{−tH} is defined by OS time translation of S. Its moments are limits of the torus moments (Task 1).
  - No operator convergence H_{a,L} → H is required.
  - The lattice H enters only through the premise (see §4).
- **Task 4, vacuum selection and no further zero-energy states.**
  - Phase collapse is T130 Theorem A step 2: X is a single point.
  - For ψ = AΩ: ⟨ψ, e^{−sH}ψ⟩ → ‖P₀ψ‖² (spectral theorem) and also → |⟨Ω,ψ⟩|² by clustering. Hence P₀ψ = ⟨Ω,ψ⟩Ω on a dense set, so P₀ = |Ω⟩⟨Ω|.
  - Gap (ii) and Wightman (iii): T130 Theorem A steps 3–4.
  - (iv) comes from the audit in §1. ∎

## 4. From (M_H) to (UC_m^T): the exact remaining obstruction
**Lemma 163 (vacuum clustering) — BEWIESEN.**
- (M_H) gives |⟨θ(τ_tF)F⟩_{Ω_{a,L}} − ⟨⟩⟨⟩| ≤ e^{ma}‖ψ_F‖²_{Ω_{a,L}} e^{−m·dist}. This follows from the spectral theorem for the vacuum state with time extent ∞; dist is the time separation of the supports.
- C_F = sup_{a,L}‖ψ_{F,a,L}‖²_Ω is finite only if the second moments of the smeared words **in the vacuum state** are bounded uniformly. (E1) bounds only torus moments.

**Lemma 164 (thermal decomposition) — BEWIESEN.**
- On the torus with time extent L_t = L_p: ⟨·⟩_{N,p} = Tr(e^{−L_tH}·)/Tr e^{−L_tH}.
- With e^{−sH} = P₀ + R_s and ‖R_s‖ ≤ e^{−ms}, the torus truncation equals the vacuum truncation plus e^{−m(L_t−t)} terms plus a remainder.
- The remainder involves Z_⊥ := Tr_{Ω^⊥}e^{−L_tH} (the trace of R_{L_t}). It is only small if Z_⊥ → 0 as L_p → ∞, uniformly in a.

**Prop 165 (the premise alone does not suffice) — BEWIESEN, abstract.**
- Take H_a = 0 ⊕ m·I_{N(a)} with multiplicity N(a) → ∞. The gap is exactly m, uniformly.
- Z_⊥ = N(a)e^{−mL_t}, and the thermal state tends to the uniform mixture on the excited level.
- Truncated torus correlations then do not decay, so (UC_m^T) fails.
- The gap bound does not control the density of states.

**Exact remaining obstructions (beyond K1∧K1′∧K2 and (E1)):**
- **O1 (state compatibility).** One of:
  - (O1a) sup_a Tr_{Ω^⊥} e^{−sH_{a,L}} ≤ D(s,L) with D(L,L) → 0 as L → ∞ (thermal suppression; a UV density-of-states statement in physical units), together with sup_{a,L}‖ψ_F‖²_Ω < ∞;
  - (O1b) the external construction for the vacuum states (time extent ∞, or L_t/L → ∞).
  - Both are OFFEN. The concrete implication (M_H) ⇒ (UC_m^T) for the Wilson family is OFFEN; only the abstract implication is refuted (Prop 165).
- **O2 (Hamiltonian form).** R1-H/T158 formulates K1–K2 for the Kogut–Susskind Hamiltonian. (M_H) needs the **isotropic Wilson transfer matrix of the family C** at its β(a). There is no theorem connecting the two. OFFEN. If K1–K2 are proved directly for −a⁻¹ log T̂, O2 disappears.
- **Equivalent closing form.** If the premise is given in Euclidean torus form (UC_m^T), then Satz 166 is complete modulo (E1′); the Lean statement (E1) alone is not enough (§3a). O1 is a real gap; its necessity is not proved. The family C is existential, so (M_H) must be shown for a family that is given only by its existence.

**Refuter 2026-12-10:** research 0.85. Satz 166 relabelled BEDINGT(E1′); Lemma 163, Lemma 164 and Prop 165 confirmed (Prop 165 only abstract); O1 and O2 real gaps.
