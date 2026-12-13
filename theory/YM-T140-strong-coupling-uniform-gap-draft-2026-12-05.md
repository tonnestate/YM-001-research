# YM-T140: Volume-uniform strong-coupling gap for SU(2) Kogut–Susskind (draft)

Date: 2026-12-05. Labels BEWIESEN / BEDINGT / WIDERLEGT / OFFEN / EXTERN / ZITAT, as in `/root/.claude/CLAUDE.md` ("Wissenschaftliche Methode").
Inputs: T138 §1–§5 and §8, T139 §1–§3 and §8. T139 §8 named Yarotsky as EXTERN "from memory". This note reads the primary sources and closes the strong-coupling question up to non-explicit constants.

## 0. Result in one paragraph

**Satz T140-A (BEDINGT).** The proof is mine. It depends on one cited theorem, ZITAT Yarotsky JSP 118 (2005) Thm 1, whose constants c₁, c₂ are not explicit.

Let Γ be any finite subgraph of Z³ (open boundary). Take plaquettes = unit squares with all 4 edges in Γ (any subset of them also works). Consider H = κΣ_e C_e − γΣ_p tr U_p on the gauge-invariant space. Then:

  E₁ − E₀ ≥ 3κ − 24 c₂ γ = κ(3 − C γ/κ), with C = 24 c₂,

whenever γ/κ < c₀ := min{c₁/8, 1/(184 c₂)}. The ground state is unique.

- c₁ and c₂ depend only on the dimension 3 and the range set Λ₀ = {0, e₁, e₂, e₃}. They do not depend on Γ.
- On the full (non-gauge-invariant) space the same hypotheses give a gap ≥ 3κ/4 − 6c₂γ (Satz T140-B).
- Periodic L³ tori:
  - A uniform gap > 0 of unspecified size: BEDINGT on ZITAT Yarotsky CMP 261 (2006) Thm 1.
  - The form 3κ − Cγ: OFFEN.
  - **WIDERLEGT for L ≤ 3:** the unperturbed gauge-invariant gap is 3κ only when the graph has girth ≥ 4 (§4).

**Not obtained:** numerical values of c₁, c₂ (OFFEN, §7).

## 1. Literature actually read (ZITAT / EXTERN)

The arXiv PDFs were fetched on 2026-12-05 (hashes in §8). The theorem statements and proof sketches were read.

**[Y05] D. A. Yarotsky, "Quasi-particles in weak perturbations of non-interacting quantum lattice systems", arXiv math-ph/0411042 = J. Stat. Phys. 118 (2005).**

*Setting (§1 of the paper):*
- Sites x ∈ Z^ν with Hilbert spaces H_x, possibly infinite-dimensional.
- H₀ = Σ_x h_x, where each h_x ≥ 0 is self-adjoint and possibly unbounded, with a non-degenerate ground state Ω_x, h_xΩ_x = 0, and h_x ≥ 1 on H_x ⊖ Ω_x.
- Φ = Σ_x φ_x, where φ_x is self-adjoint and bounded on H_{Λ₀+x} for a fixed finite Λ₀.
- In a finite Λ ⊂ Z^ν: H_Λ = Σ_{x∈Λ} h_x + Σ_{x: Λ₀+x⊂Λ} φ_x.
- Translation invariance is assumed only from Thm 4 on.

*Thm 1, ZITAT (statement read):*
- There is c₁(Λ₀) such that if sup_x‖φ_x‖ < c₁, then for **every finite Λ**, H_Λ has a non-degenerate ground state Ω_Λ.
- There is c₂(Λ₀) such that Spec(H_Λ − E_Λ) ⊂ ∪_{a ∈ Spec H_{Λ,0}} {z : |z − a| ≤ c₂ sup‖φ_x‖ · a}.
- In particular the gap is ≥ 1 − c₂ sup‖φ_x‖.

*Proof status:*
- Yarotsky attributes Thms 1–3 to Albanese CMP 134 (1990), Kennedy–Tasaki CMP 147 (1992) and Yarotsky J. Math. Phys. 45 (2004) 2134. These sources were **not read**: EXTERN.
- The §2 sketch in [Y05] was read. It uses an exp-ansatz for the ground state, a contraction mapping, and a weighted norm |||·||| in which the renormalised perturbation is relatively bounded by H̃₀, with Neumann series (15).

**[Y06] D. A. Yarotsky, CMP 261 (2006) 799–819, arXiv math-ph/0412040.**

*Setting:*
- H₀ = Σh_x with h_x on Λ₀+x, "classical" (a function of a product partition of unity) and gapped ≥ 1.
- Perturbation φ_x relatively form-bounded with constants α, β.
- Λ is a periodic cubic volume, the interaction is translation invariant.

*Thm 1, ZITAT (statement read):* for α, β small (depending only on ν, Λ₀) there is a unique ground state with a gap γ_Y > 0 independent of Λ.

*Proof status:* the space-time cluster expansion (Lemmas 1–4) was read. The final cluster step is "standard" and was not checked.

**Independent secondary reading, EXTERN.** Henheik–Teufel–Wessel, arXiv:2106.13780 = LMP 112:9 (2022), restate [Yarotsky JMP 2004] in the same way:
- infinite-dimensional H_x, unbounded on-site h_x with gap g;
- bounded finite-range Φ with ‖Φ‖ < c;
- unique ground state with gap g̃ > 0 independent of Λ.

Their footnote 1 notes differences in boundary treatment, fixed by extending Λ. That is the same device as Lemma 2 below.

**Not read:** Kennedy–Tasaki 1992, Bravyi–Hastings–Michalakis 2010, Michalakis–Zwolak 2013. They are **not used**.
- BHM and MZ concern frustration-free H₀ with LTQO, which would be an alternative route.
- Here H₀ is on-site (non-interacting) after Lemma 2, so the simpler [Y05] class suffices.

## 2. Embedding (BEWIESEN)

**Lemma 1 (gauge reduction).**
- Let 𝓗 = ⊗_{e∈E} L²(SU(2)), and let the gauge group 𝒢 = SU(2)^V act by T_g, with (T_gψ)(U) = ψ(g_{s(e)} U_e g_{t(e)}⁻¹).
- C_e is the bi-invariant Laplacian and tr U_p is a class function of the holonomy, so [H, T_g] = 0. The gauge-invariant space is 𝓗_inv = Ran P_𝒢, with P_𝒢 = ∫T_g dg.
- **Claim.** If H on 𝓗 has a non-degenerate ground state Ω, then Ω ∈ 𝓗_inv, E₀^inv = E₀, and E₁^inv ≥ E₁^full.
- *Proof.*
  - the ray CΩ is 𝒢-invariant, so T_gΩ = χ(g)Ω with χ a continuous character of SU(2)^V.
  - SU(2) is perfect, since every element is a commutator, so χ ≡ 1.
  - Then 𝓗_inv ⊖ Ω ⊂ 𝓗 ⊖ Ω, which gives E₁^inv ≥ E₁^full by min–max. ∎
- H has compact resolvent on a finite graph (ΣC_e has eigenvalues of finite multiplicity tending to ∞, and V is bounded), so E₁ is an eigenvalue.

**Lemma 2 (KS on a finite Γ ⊂ Z³ is an instance of [Y05]).**
- *Edge assignment.* Assign the edge (x, x+e_i) to the site x. Set H_x = ⊗_{edges assigned to x} L²(SU(2)) (between 0 and 3 factors).
- *Padding.* Let Λ = V(Γ) ∪ (V(Γ) + {e₁, e₂, e₃}). Sites without edges get H_y = C², h_y = |1⟩⟨1|, a decoupled dummy; this is harmless by the remark below.
- *Units.* Let u = 3κ/4 and h_x = (4/3)Σ_{e assigned to x} C_e.
  - h_x ≥ 0, its unique ground state is the constant function (all j = 0), and its next eigenvalue is (4/3)(3/4) = 1.
  - **Hypothesis (1) of [Y05] is therefore satisfied exactly.**
- *Perturbation.* The plaquette p(x; i, j) based at x has edges assigned to x, x+e_i, x+e_j ∈ Λ₀+x, with Λ₀ = {0, e₁, e₂, e₃}.
  - Set φ_x = −(γ/u) Σ_{i<j, p(x;i,j) present} tr U_p.
  - Then ‖φ_x‖ ≤ 3 · 2γ/u = **8γ/κ** (using ‖tr U‖ = 2).
  - Every present plaquette occurs in exactly one φ_x with Λ₀+x ⊂ Λ (padding).
- *Result.* H/u = Σ_x h_x + Σ_x φ_x, and the dummies tensor in trivially. ∎
- *Remark (dummies).*
  - The spectrum of the padded H₀ is Spec(H₀^KS) + Z_{≥0}, and the dummies sit in their ground state.
  - The inclusion of [Y05] Thm 1 for the padded system therefore restricts the KS spectrum to discs around Spec(H₀^KS) + Z_{≥0}.
  - Below 4 this set is still {0, 1, 2, 8/3, 3, 11/3} (§3). So padding costs nothing.

## 3. Full-space gap (BEDINGT on [Y05] Thm 1)

**Satz T140-B.** If 8γ/κ < c₁, the KS Hamiltonian on 𝓗 (full space) has a unique ground state and

  E₁^full − E₀ ≥ u(1 − 8c₂γ/κ) = 3κ/4 − 6c₂γ, uniformly in Γ.

*Proof.* Lemma 2 plus [Y05] (5). ∎

By Lemma 1, E₁^inv − E₀ ≥ 3κ/4 − 6c₂γ. This is weaker than the target; it is sharpened next.

**H₀ spectrum below 4 (in units u; BEWIESEN by enumeration).**
- (4/3)C(j) takes the values 1, 8/3, 5, … for j = ½, 1, 3/2.
- Sums of these that are < 4: {0, 1, 2, 3, 8/3, 11/3}.
- The next values are 4 and 14/3.

## 4. Gauge-invariant sector: the 3κ threshold

**Lemma 3 (BEWIESEN).** On 𝓗_inv, H₀ = κΣC_e has spectrum ⊂ {0} ∪ [(3κ/4)·girth(Γ), ∞) (discrete). The vacuum is the unique state at 0.

*Proof.*
- Use the spin-network basis.
- Gauge invariance at v requires the incident spins to couple to 0. So no vertex has exactly one non-zero incident edge, by the triangle inequality: a single j ≠ 0 cannot couple to 0.
- The support of a non-vacuum basis state therefore has minimum degree ≥ 2, so it contains a cycle, so it has ≥ girth(Γ) edges.
- Each such edge carries C ≥ 3/4. Equality holds for a minimal cycle at j = ½. ∎

**Consequences.**
- Open Γ ⊂ Z³ with a cycle: girth ≥ 4 (Z³ bipartite), so the H₀ gap is 3κ (BEWIESEN).
- Periodic L³ torus:
  - L = 1: the gap is 3κ/4, from a one-edge Polyakov loop.
  - L = 2: the gap is 3κ/2.
  - L = 3: the gap is 9κ/4.
  - L ≥ 4: the gap is 3κ.
- The task premise "gap 3κ for any size, open or periodic" is therefore **WIDERLEGT for periodic L ≤ 3** (counterexample: the j = ½ Polyakov loop tr Π U_e around a winding cycle, which is gauge-invariant).

**Satz T140-A (BEDINGT on [Y05] Thm 1).**
- *Hypotheses.* Γ ⊂ Z³ finite (open boundary), β := 8γ/κ < c₁, and x := c₂β < 1/23.
- *Conclusion.* The ground state is unique and gauge-invariant, and
  E₁^inv − E₀ ≥ 4u(1 − x) = 3κ(1 − 8c₂γ/κ).

*Proof.*
1. **Spectral windows.** For every γ′ ∈ [0, γ], [Y05] (4) (via Lemma 2 and the Remark) gives
   Spec(H̃(γ′)/u) ⊂ {0} ∪ W ∪ [4(1−x), ∞), with H̃ = H − E₀(γ′) and W = [1−x, (11/3)(1+x)].
   - Radii are c₂β′a ≤ xa.
   - x < 1/23 ⇔ (11/3)(1+x) < 4(1−x).
   - The disc at a = 0 has radius 0.
2. **Riesz projector.** Let P(γ′) be the projector onto W, given by a fixed contour Γ_W that crosses the real axis at (1−x)/2 and inside ((11/3)(1+x), 4(1−x)).
   - Γ_W lies in the resolvent set of H̃(γ′)/u for all γ′ ∈ [0, γ].
   - γ′ ↦ H̃(γ′) = H₀ + γ′V − E₀(γ′) is a bounded-perturbation family, and E₀ is Lipschitz with |ΔE₀| ≤ |Δγ′|‖V‖.
   - So the resolvent is norm-continuous uniformly on the compact Γ_W, and P(γ′) is norm-continuous.
   - P(γ′) has finite rank (compact resolvent).
3. **Gauge content.** [P_𝒢, H(γ′)] = 0, so Q(γ′) := P_𝒢P(γ′) is a norm-continuous family of finite-rank projections. Hence its rank is constant.
   - Q(0) = 0 by Lemma 3: no gauge-invariant H₀ eigenvalue lies in uW ⊂ (0, 3κ).
   - Therefore Q(γ) = 0.
4. **Conclusion.** The ground state is gauge-invariant by Lemma 1. 𝓗_inv ⊖ Ω lies in the spectral subspace of [4(1−x)u, ∞). ∎

**Constants.**
- C = 24c₂ and c₀ = min{c₁/8, 1/(184c₂)}, with c₁, c₂ = c₁,₂(ν = 3, Λ₀ = {0, e₁, e₂, e₃}) from [Y05].
- The proofs in [Y05] and Yarotsky JMP 2004 do not give numerical values: OFFEN.

**Periodic tori (BEDINGT on [Y06] Thm 1).**
- On the L³ torus (L ≥ 3) the KS model fits [Y06] exactly: H_x = L²(SU(2))^{⊗3}; h_x = Σ_{y∈Λ₀+x}(4/3)Σ_{e∈y}C_e, which is classical, a function of the Peter–Weyl isotypic partition, gapped ≥ 1; α = 0; β = sup‖φ_x‖ = 32γ/κ in units 3κ/16; translation invariant.
- Gauge-invariant gap ≥ γ_Y·(3κ/16) > 0 uniformly in L, with γ_Y unspecified. L ≤ 2 is a finite family, covered by Weyl's bound for small γ.
- The 3κ − Cγ form for tori would need the [Y05] inclusion (4) for periodic boundary conditions. [Y05] only remarks "other boundary conditions can be used as well": OFFEN.

## 5. Falsification attempts and checks

**Predictions written before the checks.**
- (P1) No gauge-invariant state of H₀ below 3κ on open Z³ subgraphs.
- (P2) T139 strong-coupling cube data must satisfy gap ≥ 3κ − O(γ).
- (P3) The hypotheses of [Y05] are matched exactly.

| Check | Result |
|---|---|
| P1 (Lemma 3) | Proof above. The counterexample search on tori found the Polyakov loops, giving the L ≤ 3 correction. P1 holds for open subgraphs. |
| P2 | T139 §3 (cube, truncation j ≤ ½, *truncated* H, so evidence only): g² = 8 (κ = 4, γ = ¼) gap 12.0156 vs 3κ = 12; g² = 2 (κ = 1, γ = 1) gap 3.6056 vs 3. Not contradicted, n = 2 points. The truncation itself biases the result. |
| P3, local gap | h_x gap exactly 1. ✓ |
| P3, unbounded and infinite-dimensional | Explicitly allowed by [Y05] and restated by HTW. ✓ |
| P3, boundary | Padding (Lemma 2). ✓ |
| P3, translation invariance | Not needed for [Y05] Thm 1. ✓ |
| Alternative: no stability theorem needed? | A direct Weyl bound gives E₁ − E₀ ≥ 3κ − 4γ N_P, which is volume-dependent and useless. Any proof must handle the extensive vacuum shift, i.e. a cluster expansion or a dressing transformation. Splitting W_p into vacuum-preserving and vacuum-creating parts shows that only the vacuum-creating part (Yarotsky's "bounded part β") needs it. The rest is form-bounded by (64γ/3κ)H₀ (elementary). |
| Self-refutation of step 3 (rank continuity) | Needs the contour to be in the resolvent set for **all** γ′ ≤ γ, which holds because [Y05] applies for every smaller coupling. It also needs a finite rank, which holds. No gap found. |

**Ruled out.**
- Using the Gauss-law penalty Λ ΣG_v² (option (a) of the task) as part of a "classical" H₀: G_v² is not a function of the product Peter–Weyl partition, so the [Y06] hypothesis fails.
- A Cartan penalty (G_v³)² would be classical but only gives 2κ, from a single edge at j = 1 with m = m′ = 0.
- Lemma 3 plus the rank continuity argument makes the penalty unnecessary.

## 6. Verdict

| Claim | Status | Confidence |
|---|---|---|
| Lemma 1, Lemma 2, Lemma 3, rank-continuity step | BEWIESEN (mine) | 0.9 |
| Satz T140-B | BEDINGT on ZITAT [Y05] Thm 1 | 0.85 |
| Satz T140-A | BEDINGT on ZITAT [Y05] Thm 1 | 0.8 |
| Periodic tori, uniform gap > 0 (unspecified size) | BEDINGT on ZITAT [Y06] Thm 1 | 0.8 |
| Periodic tori, 3κ − Cγ form | OFFEN | — |
| "3κ for any size, periodic" | WIDERLEGT for L ≤ 3 | — |
| Explicit c₁, c₂ | OFFEN | — |

*Confidence residuals:*
- T140-B and T140-A (both 0.85 and 0.8): the full proof of [Y05] Thm 1 is in JMP 45 (2004), which was not read. The statement is read and is independently restated by HTW 2022 (LR ≈ 4 on prior 0.6).
- T140-A additionally relies on my contour argument, which has not been checked by a refuter.

This is consistent with T139 §8: strong coupling is not the open core. Weak coupling and the continuum remain OFFEN and are unchanged.

## 7. Exact next steps

1. Obtain Yarotsky, J. Math. Phys. 45 (2004) 2134–2152. The arXiv API search `au:Yarotsky` did not list it; next try the publisher DOI. Then track the constants ε, c of Lemma 1 and (14) to numerical values of c₁, c₂ for Λ₀ = {0, e₁, e₂, e₃}, ν = 3.
2. Alternatively, write an own Kotecký–Preiss space-time polymer bound following [Y06] §2, using t₀, ‖T′_I‖ ≤ (2e^{t₀β}·…)^{|I|} with α = 0 and the explicit 3D polymer count. Expected outcome: c₀ ~ 10⁻³–10⁻⁴. This is an estimate, not a result.
3. Run a fresh-context refuter (`scientific-method:refuter`) on §4, steps 1–4, and Lemma 3, before building on T140-A.

## 8. Reproduce

```
mkdir -p $D && cd $D
curl -sL -o yar.pdf https://arxiv.org/pdf/math-ph/0412040       # sha256 f0423f36…cbe39
curl -sL -o y05.pdf https://arxiv.org/pdf/math-ph/0411042       # sha256 b0f7c876…19f3
curl -sL -o htw.pdf https://arxiv.org/pdf/2106.13780            # sha256 2db601fc…dbdb6
pdftotext -layout y05.pdf -  | sed -n 60,145p    # setting + Thm 1 (spectral inclusion (4),(5))
pdftotext -layout yar.pdf -  | sed -n 40,200p    # setting + Thm 1/2 of [Y06]
```

No code was run beyond these fetches. All proofs above are by hand.

## §9 REFUTE (2026-12-05, frischer Kontext, Rubrik refuter.md)

Urteil: **confirmed unter [Y05] Thm 1 (BEDINGT), 0.85.** Zitat erneut gegen arXiv math-ph/0411042 (sha256 b0f7c876…19f3) und math-ph/0412040 (sha256 f0423f36…cbe39) geprüft; alle verwendeten Hypothesen (unbeschränktes h_x ≥ 0, Lücke ≥ 1, beschränktes φ_x, c₁,c₂ nur von Λ₀ abhängig, keine Translationsinvarianz für [Y05]) stimmen. Lemma 1–3, Einbettung (‖φ_x‖ ≤ 8γ/κ), Kontur-/Rangargument (x < 1/23, Riesz-Projektor stetig, Q(0)=0) bestätigt; Polyakov-WIDERLEGT für L ≤ 3 bestätigt.
Eingearbeitete Korrekturen: strikte Ungleichung γ/κ < c₀ (Z. 14); „Strahl CΩ“ (Z. 76); Spektrum „⊂“, diskret (Z. 114); „girth ≥ 4“ statt „= 4“ (Z. 123; 1×2-Rechteckrand hat girth 6). Die Nebenbemerkung in §5 zur Formbeschränktheit des Rests durch (64γ/3κ)H₀ ist **OFFEN** (unbewiesen, nicht tragend).
Restrisiko: Beweis von [Y05] Thm 1 verweist auf [1,10,23], nicht gelesen. Nächster Probe: Beweis in Yarotsky J. Math. Phys. 45 (2004) 2134 bzw. Albanese CMP 134 (1990) lesen → c₁,c₂ explizit → T140-A/B von BEDINGT zu BEWIESEN.
