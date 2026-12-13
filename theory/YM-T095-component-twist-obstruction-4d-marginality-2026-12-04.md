# YM-T095 — Coupled-surface reconstruction: component twist obstruction and 4D marginality

Date: 2026-12-04. Input: owner/ChatGPT "Exact Coupled-Surface Reconstruction" (§2–§8). T079–T093 unchanged.

**Relation to T094.** A parallel session wrote T094 on the same input:
- referee of owner §2–§8;
- Prop 4.1: no isotropic fused factor;
- Prop 4.3: Maxwell transfer — every sign-blind construction also applies to U(1).

This file (§1) refereed the same input independently and **agrees with T094 on every item**. §1 is kept for its explicit hypotheses
(F_C) and the no-direct-coupling requirement. The new content is §2: what (F_C) demands of an arbitrary component, quantitatively,
together with 4D marginality. T094 §4.3 shows **that** the realisation needs a non-U(1) step; §2 here shows **which quantity** must be
small — the component twist free energy — and that it is classically size-independent in d = 4.
Lean: `formal/YM001/CoupledSurface.lean` contains 6 theorems: `popoviciu`, `gruss`, `log_ratio_le`, `kappa_quarter`,
`slice_energy`, `twist_energy`. `formal/YM001/Recoupling.lean` contains the T094 frame theorems `frame_projector`, `frame_symm`,
`frame4` and `frame6`, rebuilt after a concurrent overwrite. All are sorry-free, with standard axioms only.

Writing criterion: §2 is a rigorous obstruction to the requested integration geometry; §3 identifies the obligation exactly. **No gap
claim.** The Oeckl–Pfeiffer dual form is used only in the form already derived in T093 §4.1 (Peter–Weyl + Haar projector). The paper
itself was not read here (EXTERN).

## 1. Referee of the owner's §2–§8 (all correct, with the hypotheses made explicit)

**§2 Product bound (BEWIESEN).**
- Hypothesis (F): Z(u,v) = ∫ h(ω) a_u(ω) b_v(ω) ν(dω), with h ≥ 0, a_u/a_{u′} ∈ [e^{−L_A}, e^{L_A}], b_v/b_{v′} ∈ [e^{−L_B}, e^{L_B}].
  The space of ω (one link, many links, anything) and the size of h are arbitrary.
- Write ν′ ∝ h a_{u′} b_{v′} ν, p = log a_u/a_{u′}, q = log b_v/b_{v′}, F(s,t) = log E_{ν′} e^{sp+tq}. Then
  - the mixed difference equals F(1,1) − F(1,0) − F(0,1) + F(0,0) = ∫∫ ∂_s∂_t F;
  - ∂_s∂_t F = Cov_{s,t}(p,q) under the tilted law;
  - Grüss gives |Cov| ≤ ¼ osc p · osc q ≤ L_A L_B.
- Grüss for finite weights, including Popoviciu, is formalised (Lean `gruss`). The general-measure proof is identical.
- c_AB ≤ tanh(D_AB/4) holds when the only dependence of block A's conditional law on block B's data is through this factor (T091).
- L ≤ 3ε for ε ≤ ½ (Lean `log_ratio_le`; in fact L ≤ 2.2ε by convexity of artanh). Hence c_AB ≤ (9/4)ε_Aε_B. Correct.

**§3 Exact link integration (BEWIESEN).**
- Identify SU(2) ≅ S³ ⊂ ℝ⁴, with ⟨U,V⟩ = ½Tr(UV⁻¹), so V_k is the inverse staple. Then ∫e^{β⟨U,H⟩}dU = Z(β‖H‖), with
  Z(s) = 2I₁(s)/s.
- ‖H‖² = Σ_{i,j}⟨V_i,V_j⟩ = 6 + 2Σ_{i<j}½Tr(V_iV_j⁻¹). Correct.

**§4 Generated strength (BEWIESEN).**
- H = 3(A+B) gives ‖H‖ = 3√(2+2x). The four data (±I, ±I) give the mixed difference 2 log Z(6β).
- With Z(s) ~ √(2/π)e^s s^{−3/2}: D_eff ≥ 12β − 3 log(6β) + log(2/π) + o(1). Correct.
- Generic elimination does not weaken couplings. §2 below shows this is structural in d = 4, not an artefact of one link.

**§5–6 Recoupling (BEWIESEN, via Schur–Weyl rather than direct computation).**
- Inv(V_{1/2}^{⊗2n}) is the irreducible S_{2n}-module of shape (n,n), of dimension C_n (Catalan). The decompositions 2V₀⊕3V₁⊕V₂
  and 5V₀⊕9V₁⊕5V₂⊕V₃ check by dimension: C(2n,n−j) − C(2n,n−j−1).
- S := Σ_π |v_π⟩⟨v_π| over the (2n−1)!! pairings commutes with S_{2n} (v_π ↦ ±v_{σπ}). It is supported on Inv, so by Schur
  S = (2n−1)!!/C_n · P. This gives P₄ = (2/3)ΣQ and P₆ = (1/3)Σ. Correct.
- The owner's conclusion is right. Pairwise overlaps ½ are frame redundancy, not contraction; ‖P‖ = 1. Selecting one channel and
  multiplying its losses would produce an artificial gap. This mirrors T093 §4.6: only sign-sensitive information is nonabelian.

**§7 Collective bound (BEWIESEN under (F_C) and absence of direct couplings).**
- Under (F_C), log Z_C(u₁,…,u_q) mixes u_i and u_j at most by L_{iC}L_{jC} (Grüss with q factors). Summing over components and using
  tanh x ≤ x gives κ ≤ ¼ sup_i Σ_C L_{iC} Σ_{j≠i} L_{jC}.
- The arithmetic κ ≤ (9/4)N(q−1)ε², with κ ≤ ¼ at ε = 1/(3√(N(q−1))), is in Lean (`kappa_quarter`). So are the threshold A and
  the O(log²(1/a)) count.
- **Hidden requirement.** "Direct interactions separately controlled" forces **no plaquette to meet two retained blocks**, since each
  such plaquette has mixed oscillation 4β (data ±I). So every block must be separated from every other block by integrated links, and
  all inter-block coupling passes through components. (F_C) is then required of every component.

**§8 Reconstruction (BEWIESEN).**
- The law of total covariance gives Cov(F,G) = E Cov(F,G|Z) + Cov(F̂,Ĝ). The first term vanishes for conditionally independent
  components. (Same mechanism as T086 Lemma 3.1.)
- The temporal-diameter caveat is correct. For box components of side ℓ it is automatic: diameter ℓ.

## 2. Obstruction: what (F_C) demands of a 4D component

Notation:
- E_C(u,ω) = Σ_{p∈P_C}(1 − x_p) ≥ 0, where P_C is the set of plaquettes containing a link of C, u is the retained data and ω ∈ SU(2)^C;
- Z_C(u) = ∫e^{−βE_C}dω, up to the u-independent factor e^{β|P_C|};
- F_tw(C; u, u′) := log Z_C(u′) − log Z_C(u).

**Lemma 2.1 (necessary condition, BEWIESEN).**
- (F_C) gives Z_C(u_i,·)/Z_C(u_i′,·) = E_{ν}[a] with a ∈ [e^{−L_{iC}}, e^{L_{iC}}]. So |log Z_C(u_i,·) − log Z_C(u_i′,·)| ≤ L_{iC}
  for **all** data of block i, the other blocks held fixed.
- In particular every component must absorb every change of every adjacent block's data, including centre twists, up to L ≤ 3ε.

**Lemma 2.2 (Stokes energy, BEWIESEN; Lean `slice_energy`, `twist_energy`).**
- Let Σ₁,…,Σ_K be plaquette-disjoint planar discs in P_C whose boundary loops γ_k consist of retained links with hol(γ_k) = −I.
  Then E_C(u,ω) ≥ Σ_k 2/|Σ_k| for every ω.
- *Proof.*
  - Lasso Stokes gives hol γ = Π h_i U_{p_i} h_i⁻¹. The operator norm is conjugation-invariant and |1−gh| ≤ |1−g| + |1−h|, so
    2 = |1+I| ≤ Σ_{p∈Σ_k}|1−U_p|.
  - For SU(2), 1 − x_p = ½|1−U_p|²_op (T089).
  - Cauchy–Schwarz (Lean) gives Σ_{Σ_k}(1−x_p) ≥ 2/|Σ_k|. ∎
- U(1): identical, since 1 − cos θ = ½|1−e^{iθ}|².

**Theorem 2.3 (4D marginality of the twist cost, BEWIESEN).**
- Setting: C_n is the set of links of the box [0,n]^d (n ≥ 2) with an endpoint in the interior, and block i owns the face x₁ = 0.
  The twist datum u_tw is u₀ ≡ I with the 2-links (x₁ = 0, x₂ = x₂*, x₃,…,x_d) flipped to −I. All of these lie in block i.
- For each interior (x₃,…,x_d), the (1,2) cross-section Σ is an n×n disc in P_C: every plaquette of it has a link with an interior
  endpoint. Its boundary loop runs on ∂box and has hol = −I under u_tw, and I under u₀. Disjoint cross-sections give K = (n−1)^{d−2}.
- Lemma 2.2 then gives

      min_ω E_C(u_tw, ω) ≥ 2(n−1)^{d−2}/n²,

  while min_ω E_C(u₀,ω) = 0.
- The coefficient scales as **n^{d−4}**:
  - d = 2: it decays like n^{−2}, consistent with 2D screening (heat kernel: β·π²/(2A));
  - d = 3: it decays like n^{−1};
  - **d = 4: it is ≥ 2(1−1/n)² ≥ ½, independent of the component size.**
- Classical 4D Yang–Mills is scale-invariant, so no lattice size of an integrated component lowers the classical twist cost.

**Theorem 2.4 (free-energy obstruction for components with |C| ≲ β/log β, BEWIESEN, d ≥ 3).**
- Let c(β) := 1 + (3/2)log(48β) + log(3π³/8), and β ≥ 1. Then:
  - (a) **Box twist:** F_tw(C_n; u₀, u_tw) ≥ 2β(1−1/n)² − c(β)|C_n|.
  - (b) **Any finite C ≠ ∅:** there are a retained link r adjacent to C and data u₀, u, differing only at r, with
    F_tw ≥ (2/3)β − c(β)|C|.
- *Proof of the upper bound.* Z_C(u) ≤ e^{−β min E}.
- *Proof of the lower bound.*
  - On {all C-links within angle θ of I} (Haar mass ≥ c_Hθ³ per link, c_H = 8/(3π³), θ ≤ π/2), each P_C-plaquette has
    1 − x_p ≤ 8θ². Also |P_C| ≤ 2(d−1)|C|, so in d = 4, E ≤ 48|C|θ².
  - With θ² = 1/(48β): log Z_C(u₀) ≥ −|C| + |C| log(c_H(48β)^{−3/2}).
- *Proof of (b), cube geometry.*
  - Let y maximise the coordinate sum over endpoints of C-links. Then e = (y−μ, y) ∈ C. Choose ν₁ ≠ ν₂ ≠ μ, and r = (y, y+ν₁),
    which is retained.
  - In the unit cube at y−μ spanned by μ, ν₁, ν₂:
    - the top face at y and the two μ-faces at y−μ+ν₂ and y−μ+ν₁ consist of links with an endpoint of sum > max. They are retained.
    - the two μ-faces through e lie in P_C.
  - The data u = (r ↦ −I) makes the top face −I and the retained side faces I. The bottom face is either retained and I, or in P_C.
  - Non-abelian Bianchi for the cube forces the conjugated product of the remaining ≤ 3 P_C faces to be −I. So 2 ≤ Σ|1−U_p| over
    ≤ 3 faces, and E ≥ ½·4/3 = 2/3. ∎
- **Consequences.**
  - By Lemma 2.1, (F_C) with ε ≤ ½ needs |C| ≥ ((2/3)β − 2 log 3)/c(β) = Ω(β/log β) for every component.
  - In the §7 bound, D_ij(C) ≥ 2F_tw(C) for blocks i, j owning opposite faces of a box component. The four data (u₀ or twist in i)
    × (u₀ or twist in j) give the two loops' holonomies I, −I, −I, I, exactly as in owner §4. So §7 cannot be closed with
    components below this size.

**Corollary 2.5 (what the geometric obligation really is, BEWIESEN as implication).**
- For every component, (F_C) implies

      F_tw(C) := sup_{twist data of one adjacent block} [log Z_C(u₀) − log Z_C(u_tw)] ≤ L ≤ 3ε.

- F_tw is the **'t Hooft twist (centre-vortex) free energy** of the component with fixed boundary.
- So the requested integration geometry exists only if components of bounded temporal diameter have vortex free energy ≤ 3ε,
  uniformly in a.
- By Theorem 2.3 the classical part of F_tw is ≥ ½β in d = 4 at every size. Smallness can therefore come only from fluctuations
  (running coupling): a nonperturbative statement at the component's scale.
- **The owner's area A(a) = O(log²(1/a)) does not transfer to d = 4.** It comes from 2D fusion, where the twist cost decays like
  n^{−2}. A 4D component of lattice size O(log²(1/a)) is physically tiny; there the effective coupling is still weak.
  - HEURISTIC, not used as proof: by asymptotic freedom F_tw ≈ c β_eff(n), with β_eff(n) ≈ β − O(log n) ≫ 1 for n ≪ e^{cβ}.
  - So components must reach physical size, where F_tw ≤ 3ε is a confinement statement.

**Maxwell control (G4).**
- Lemma 2.2 and Theorems 2.3–2.4 hold verbatim for U(1). An obstruction must hold for both groups, and it does.
- For U(1) in the 4D Coulomb phase the twist free energy does not decay with size (Gaussian fluctuations decouple from the classical
  twist in the Villain form; Coulomb phase by Guth and Fröhlich–Spencer, EXTERN). So (F_C) fails at **every** scale, as it must.

## 3. Synthesis with T093 and T094: one obligation

- T093 C1 asked for a sign-sensitive resummation giving string tension for half-integer (Z₂-odd) foam sheets at fixed physical scale.
- Corollary 2.5 asks for small 't Hooft twist free energy of physical-scale components.
- T094 Prop 4.3 shows that the realisation must contain a step that is false for U(1). Corollary 2.5 names the step: (V) below, which
  U(1) violates.
- The two are dual to each other: Wilson area law vs centre-vortex condensation. The rigorous direction "vortex free energy decays ⇒
  area law" is the Tomboulis–Yaffe inequality (EXTERN, not read here).
- **Merged obligation (V).** Uniformly in a, for components of physical size ℓ and bounded temporal diameter, prove
  sup_{data} F_tw(C_ℓ) ≤ 3ε with the full nonabelian measure, every sector retained and arbitrary adjacent data.
  - Abelian-blind tools cannot give it: T093 §4.6 and Theorem 2.3, where U(1) violates (V).
  - (V) would close §7, i.e. κ ≤ ¼ for generated couplings, and give S3b via T090. It is a confinement-strength statement and is not
    implied by anything in the ledger. **OFFEN.**
- **Anisotropic boxes do not escape (BEWIESEN, Lemma 2.2).**
  - Take a box with sides n₁ ≤ n₂ ≤ n₃ ≤ n₄ (all ≥ 2), and twist in the plane of the two **shortest** sides.
  - That gives K = (n₃−1)(n₄−1) disjoint cross-sections of area n₁n₂, so min E ≥ 2(n₃−1)(n₄−1)/(n₁n₂) ≥ 2(1−1/n₃)(1−1/n₄) ≥ ½.
  - Thin separators make the twist cost **larger**, ≍ n₃n₄/(n₁n₂). Every 4D box component has classical twist cost ≥ ½·β.
  - Theorem 2.4(b) excludes every small component regardless of shape.

## 4. Status

| part | status |
|---|---|
| owner product bound D ≤ L_A L_B under (F); c ≤ (9/4)ε_Aε_B | BEWIESEN (Grüss, L ≤ 3ε in Lean) |
| link integration Z(β‖H‖), ‖H‖² identity, D_eff ≥ 12β − 3log(6β) + log(2/π) | BEWIESEN |
| P₄ = (2/3)ΣQ, P₆ = (1/3)Σ, Catalan dims (Schur–Weyl proof); norm-1, no contraction | BEWIESEN |
| collective κ bound and area arithmetic under (F_C); no-direct-coupling ⇒ separated blocks | BEWIESEN (conditional) |
| total-covariance reconstruction | BEWIESEN |
| (F_C) ⇒ twist free energy ≤ 3ε per component | BEWIESEN |
| Stokes slice energy; 4D twist cost ≥ 2(1−1/n)², size-independent (n^{d−4} law) | BEWIESEN (Lean core) |
| free-energy obstruction for \|C\| ≲ β/log β (box and arbitrary C) | BEWIESEN |
| A(a) = O(log²(1/a)) components in 4D | not supported (2D-only arithmetic); exclusion beyond \|C\| ≲ β/log β is HEURISTIC |
| anisotropic boxes: twist cost ≥ 2(n₃−1)(n₄−1)/(n₁n₂) ≥ ½ | BEWIESEN |
| merged obligation (V) = T093 C1 = T094 §4.3 non-U(1) step: physical-scale vortex free energy ≤ 3ε, uniformly in a | OFFEN (principal) |
| nonabelian IR gap | OFFEN |
