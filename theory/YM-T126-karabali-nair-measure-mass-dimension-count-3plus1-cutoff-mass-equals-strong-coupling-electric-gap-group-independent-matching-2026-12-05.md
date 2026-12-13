# YM-T126 — Karabali–Nair measure mass: dimension count, 3+1 cutoff mass = strong-coupling electric gap, group-independent matching

Date: 2026-12-05. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT. No numerics beyond the closed-form arithmetic in §3.
Starting point: T125 criterion 1–4, as revised by the owner on 2026-12-05. Collective effects whose elementary pieces are
perturbative are admitted, and no single configuration has to carry the transmutation exponent.

Not repeated here (already in the programme):
- orbit-space O'Neill/Lott/Bakry–Émery: T013, T066–T070, T103, T104;
- Gribov/GZ: T051 §6;
- sign frustration: T051;
- Savvidy/Nielsen–Olesen: T013 §15, T053.

The Karabali–Nair (KN) mechanism had not been examined anywhere in T001–T125.

## 0. Sources (ZITAT, full text read 2026-12-05 via pdftotext)

**[KKN]** Karabali, Kim, Nair, hep-th/9705087, §2.
- The measure on C = A/G is dμ(C) = dμ(H) e^{2c_A S(H)} (2.24), with S the hermitian WZW action (2.21).
- The coefficient 2c_A comes from the regularised coincident-point limit (2.22–2.23). KKN call this
  "essentially the anomaly calculation in two dimensions", regulator-independent once gauge invariance is kept.
- T J_a = m J_a with m = e² c_A/(2π) (2.44). It rests on the same coincident-point limit (2.23).

**[F]** Freidel, hep-th/0604185.
- 3+1 corner variables.
- g²T·:V: = M :V: with M = g² N μ/(2(2π)^{3/2}), where μ is the UV regulator (eq. 111). The text says "valid only in the
  strong coupling regime".
- Intro and §6: "the eigenvalue, having a dimension of a mass, is cutoff dependent". The continuum limit is named as the
  main open problem. The RG requirement (129) is stated, not derived.
- Read only partly: Introduction, §2, §3.1, the passage around eq. (111) and the conclusion.

## 1. Dimension count of the measure mass (BEWIESEN, elementary)

**Setting.** d spatial dimensions, Hamiltonian H = (g²/2)∫E² + (1/2g²)∫B².
- Let F be a gauge-invariant composite that is linear in A at leading order (KN current J, Coulomb-dressed field
  A_C = A^{h(A)}, corner variables).
- The kinetic operator acts on F as −(g²/2)∫δ²F/δA δA.
- The order-A² part of F is annihilated: the trace runs over a single colour index, so f^{aac} = 0. (Proof for A_C: the
  second-order term is P_T([A_T,θ₁] − ½[∂θ₁,θ₁]), with θ₁ = −∂^{-2}∂·A.)
- The first non-vanishing contribution therefore comes from the order-A³ part of F. One colour pair is contracted
  (f^{acd}f^{bcd} = c_A δ^{ab}), and one coincident-point kernel K_d(x,x) of a Green function of the form ∂/∂² is left.

**Claim.** T F = g² c_A (K_d(x,x)_reg) F + (higher order). Here K_d(x,x)_reg has mass dimension d − 2, and there is no
other dimensionful parameter. Hence:
- **d = 2.** K is dimensionless. With a gauge-invariant regulator it equals a pure number, the anomaly coefficient
  [KKN 2.23]. So m = g² c_A/(2π) is finite and regulator-independent. g² has dimension of mass, so this is a physical
  mass with no transmutation needed.
- **d = 3.** K = κ μ with a regulator-dependent κ. A finite, μ-independent part would need a mass scale that does not
  exist at the order considered. So M = κ c_A g² μ, which is [F] eq. (111) with κ = 1/(2(2π)^{3/2}) in Freidel's regulator.

**Controls.**
- U(1): c_A = 0, so the term vanishes and Maxwell stays massless.
- G₂: c_A = 4 > 0. The term exists with no centre involved.
- Both controls pass.

## 2. In 3+1, the KN mass is the strong-coupling electric gap (BEWIESEN as a scaling identity; WIDERLEGT as a continuum mechanism)

**Scaling identity.**
- On the lattice, μ ∼ 1/a, so M ∼ c_A g²/a. This is the same scaling as the strong-coupling electric gap of T080
  (m a ∼ g², volume-uniform, rigorous for g⁴ > 18160).
- Both come from the same structure: the kinetic (electric) term acting on gauge-invariant composites, with the colour
  contraction giving c_A (the Casimir on the lattice).
- [F] itself places the result in the strong-coupling regime. So in 3+1 the KN mechanism and the strong-coupling gap
  are one mechanism, written once in the continuum (corner variables) and once on the lattice (spin network).

**Criterion 1 fails.**
- Along the continuum limit, g²(μ) μ → ∞.
- The KN eigenvalue therefore does not give a finite physical mass. It is a UV-scale quantity that the true vacuum must
  compensate at weak coupling (compare the BE degeneration in T013 §3).
- Status: WIDERLEGT as a stand-alone continuum mechanism. As a strong-coupling statement it stays BEWIESEN (T080).

## 3. Wilsonian matching: the KN scale is group-independent (BEDINGT, one loop)

**Picture.**
- Read μ as the Wilsonian block scale and g(μ) as the coupling there, with g²(μ) = 1/(2b₀ ln(μ/Λ)) and
  b₀ = 11c_A/(48π²) ([F] eq. 129 has the same leading term).
- The KN eigenvalue measured in block units is M(μ)/μ = κ c_A g²(μ). It grows monotonically toward the IR.

**Crossover.**
- The KN (electric) term dominates the block's own scale once M(μ)/μ ≥ 1. This happens at
  ln(μ*/Λ) = κ c_A/(2b₀) = 24π²κ/11.
- c_A cancels between the KN coefficient and b₀. So μ*/Λ is the same for every compact simple G, including G₂.
  Numerically μ*/Λ ≈ e^{0.684} ≈ 1.98, in Freidel's regulator with the one-loop Λ. The number is scheme-dependent; the
  G-independence holds at one loop.
- U(1): b₀ = 0 and c_A = 0, so the crossover never occurs.
- Criteria 1–3 are met at this heuristic level: the scale is ∝ Λ, it lives in infinite volume, it vanishes for Maxwell,
  and it needs no centre. Criterion 4 is met because the eigenvalue belongs to the full kinetic operator, not to a
  projection.

**Why only BEDINGT.**
- Using a one-loop running coupling at the crossover, where g² ∼ 1/(κc_A), is not controlled.
- That the strong-coupling gap of the block theory survives the block map is the content of the paused RG chain. This
  section names the mechanism and its scale; it does not prove it.

## 4. Consequence for the research question

The question was: which collective interaction turns 1/L into a finite mass? On the evidence of §§1–3 plus T080 and T125:

**(M) Mechanism (BEDINGT).**
- Antiscreening carries the effective coupling of the Wilsonian block theory to O(1) at μ* ∼ Λ.
- There the electric (KN, Casimir) term of the full kinetic operator dominates on gauge-invariant composites. Its
  eigenvalue κ c_A g² μ then becomes μ-independent in block units, of order μ*.
- The ingredients and their roles:
  - nonabelian recoupling supplies the factor c_A, both in the KN term and in b₀;
  - transverse fluctuations supply the running;
  - the vacuum is rebuilt from the Gaussian form to the electric-dominated form across μ*.
- No single configuration carries e^{−1/(2b₀g²)}. The exponent comes from integrating the running.

**What is still open (OFFEN).**
- No bulk phase transition between the T080 region and weak coupling. [F] (§6) names the same point.
- For U(1) the transition exists, and T125 explains why structurally: the Coulomb phase is the spontaneous breaking of
  the continuous 1-form symmetry. SU(2) and G₂ have no continuous generalised symmetry whose breaking could produce a
  gapless phase.
- Turning that into a statement about the absence of a transition is the next concrete question.

| item | label |
|---|---|
| KKN measure and mass come from the 2D anomaly coefficient | ZITAT |
| dimension count: d=2 finite, d=3 ∝ g² c_A μ | BEWIESEN |
| order-A² composites annihilated by T (f^{aac} = 0) | BEWIESEN |
| 3+1 KN mass ≡ strong-coupling electric gap (scaling g²/a) | BEWIESEN (scaling) |
| KN as a stand-alone continuum mechanism | WIDERLEGT (criterion 1) |
| group-independent crossover μ*/Λ (c_A cancels) | BEDINGT (one loop) |
| no phase transition strong → weak for SU(2), G₂ | OFFEN, next |
