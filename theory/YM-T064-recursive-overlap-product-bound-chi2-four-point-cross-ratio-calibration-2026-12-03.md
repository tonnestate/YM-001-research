# YM-T064 — Recursive overlap product bound; χ² and four-point cross-ratio bounds on c_k; Gaussian calibration

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, heuristic, G9 labels.
Source: owner derivation (2026-12-03, "rekursive Vakuumierung"), checked by Claude. Referee: see §6.
Direction control: §1 is a known sufficient scheme (ZITAT). §2 are exact inequalities. §3 is type (2): the sup-norm
four-point criterion is strictly stronger than the gap (fails for the massive free field), so it is not a viable target;
L²-type quantities (top canonical correlation, χ²) remain.

## 1. Recursive product bound (BEWIESEN as a scheme; ZITAT)
Martinelli (LNM 1717, 1999), Bertini–Cancrini–Cesi (AIHP 38 (2002)), Caputo–Parisi (cited by owner; unchecked):
averaging the two-block bound (T062 §1) over m_k disjoint overlap positions gives C_{k+1} ≤ C_k(1 + 1/m_k)/(1 − c_k), so
C_global(a) ≤ C_0(a)Π_k(1 + 1/m_k)/(1 − c_k(a)), Δ_phys(a) ≥ C_0(a)⁻¹Π_k(1 − c_k)/(1 + 1/m_k) (in the normalisation of
the physical Dirichlet form, T058). Product > 0 iff c_k < 1, Σc_k < ∞, Σ1/m_k < ∞ (m_k ~ ℓ_k^{1/3} suffices on geometric
scales). Hypothesis: every conditional estimate uniform in blocks and boundary conditions ξ.
G9: one sufficient scheme; the global two-colour split (T062 §7) needs no summability.

## 2. Bounds on the maximal correlation (BEWIESEN)
Two block regions X, Y given ξ, overlap integrated out; joint density p_ξ, marginals p_X, p_Y; r = p_ξ/(p_X p_Y).
- **χ².** c² ≤ χ²(P_XY ‖ P_X⊗P_Y) = ∫(p − p_Xp_Y)²/(p_Xp_Y): χ² = Σσ_i² (non-trivial squared singular values of the
  conditional-expectation operator, when Hilbert–Schmidt) ≥ σ_1² = c².
- **Four-point cross ratio.** D(x,x′,y,y′) = log[p(x,y)p(x′,y′)/(p(x,y′)p(x′,y))] (marginals cancel).
  Identity (Claude): 4Cov(f(X),g(Y)) = ∫(f(x) − f(x′))(g(y) − g(y′))[p(x,y)p(x′,y′) − p(x,y′)p(x′,y)].
  With |D| ≤ ε: |p p − p p| ≤ (e^ε − 1)p(x,y′)p(x′,y); Cauchy–Schwarz under p(x,y′)p(x′,y) (whose x, x′ marginals are
  independent p_X) gives |Cov| ≤ ((e^ε − 1)/2)σ_fσ_g, i.e. **c ≤ (e^ε − 1)/2** — owner's c ≤ e^ε − 1 holds with a factor
  2 to spare. Possibly sharper: tanh(ε/4) (Birkhoff–Hopf projective contraction; ZITAT from memory, applicability to the
  L² maximal correlation unchecked).

## 3. Calibration: the sup-norm cross-ratio criterion is too strong (BEWIESEN; type (2))
- Free Gaussian field, **massive or massless**: after integrating the overlap, log p(x,y) = −½xᵀP_Xx − ½yᵀP_Yy − xᵀJy + c
  with J ≠ 0 (finite overlap width), so D = −(x − x′)ᵀJ(y − y′) is unbounded: sup|D| = ∞.
- Hence "gap ⇒ sup_ξ,x,x′,y,y′ |D_ξ| ≤ ε_k with Σ ε_k < ∞" is **WIDERLEGT** (massive free field: gap m, sup|D| = ∞) —
  same logic as T045 Prop 1.1. The sup criterion cannot be the calibrated target.
- Compact SU(2): |D| is bounded but worst-case; it scales with interface area × effective coupling and, along β(a), with
  the T057-type factor ~(b/a)³/g² (G5 degeneration, as T044 §1 Doeblin). Not uniform in a (heuristic, strongly expected).
- Correct calibration quantity: for Gaussians, c_k = top canonical correlation σ_1 between X and Y given ξ, computed
  from the covariance; massive: expected σ_1 ≲ e^{−m w_k} (summable for w_k ∝ ℓ_k); massless: σ_1 = F(w_k/ℓ_k) ≠ 0
  (scale invariance, transverse sector, zero modes removed). Both OFFEN as lattice proofs; this is Maxwell step 1 of
  the owner's plan, in L² form.
- χ² is extensive in the interface area (Σσ_i² over ~(ℓ/a)² modes): c ≤ σ_1 directly is better than c² ≤ χ².

## 4. Plan (owner), restated with §3
1. Maxwell: σ_1(k) for the transverse Gaussian slice measure — exact.
2. SU(2): σ_1(k) (or an L² surrogate) from the actual transfer operator / ν.
3. Behaviour under recursive block contraction.
4. Product bound including C_0(a) as a → 0 (T057's C_0 is not uniform in a: OBL (LP) uniform in a).

## 5. Status
| item | label |
|---|---|
| recursive product bound, Σc_k, Σ1/m_k < ∞ sufficient | BEWIESEN (ZITAT scheme) |
| c² ≤ χ² | BEWIESEN |
| sup|D| ≤ ε ⇒ c ≤ (e^ε − 1)/2 | BEWIESEN |
| sup-norm D criterion implied by gap | WIDERLEGT (massive Gaussian) |
| sup-norm D for SU(2) uniform in a | heuristic: fails (G5) |
| σ_1 decay: massive e^{−mw}, massless F(w/ℓ) on lattice | OFFEN (calibration) |
| SU(2) σ_1 summable, C_0 uniform in a | OFFEN — the core |

Verification: Claude re-derived §1–§2 (sharper constant), added §3. Referee: §6.

## 6. Referee corrections (2026-12-03; numerics 2400 random tables; two WRONG)
- **§1 citation.** Caputo–Parisi = "Block factorization of the relative entropy via spatial mixing", CMP 388 (2021),
  arXiv:2004.10574: entropy/MLSI block factorisation from strong spatial mixing for finite nearest-neighbour spins —
  related, not the source of the averaged L² recursion, and its hypotheses do not cover ν.
- **§3 WRONG (internal).** "summable for w_k ∝ ℓ_k" contradicts Σ1/m_k < ∞: with w_k ∝ ℓ_k, m_k ≲ ℓ_k/w_k = O(1).
  Fix: w_k = m_k ~ ℓ_k^{1/3} (Martinelli); massive e^{−mℓ_k^{1/3}} still summable. Massless: w_k/ℓ_k → 0, F → 1 — the
  failure is stronger.
- **§2.** c ≤ (e^ε − 1)/2 confirmed (0 violations; loose by ≈ 2). tanh(ε/4): 0 violations, sharp on symmetric 2×2
  tables (ε = 4 artanh c), but no source found for the L² maximal correlation; rigorous chain gives only
  c ≤ √tanh(ε/4) (ρ² = η_χ² ≤ η_TV ≤ tanh(ε/4); Birkhoff–Hopf: Cohen–Fausti arXiv:2309.02413, Reeb et al.
  arXiv:1102.5170). Label c ≤ tanh(ε/4): conjecture, numerically sharp (OFFEN).
- **§3 WRONG (G9, wrongful exclusion), corrected.** T64-W1 holds for **non-compact** spins only; for compact SU(2) the
  failure uniform in a is heuristic (G5). "Not a viable target" withdrawn; OFFEN remain: (i) typical-set versions
  (|D| ≤ ε on q-mass 1 − δ, tail via moments/hypercontractivity — L^p alone is not enough because q is not a product in
  (Δf, Δg)); (ii) good/bad boundary-condition schemes (Martinelli–Olivieri–Schonmann type: bound only for ξ outside a
  small set); (iii) L^p(q) bounds on e^D − 1 with an extra moment input.
- **§3 heuristics.** Massive σ_1 ≲ e^{−mw} without area prefactor (every transverse mode has mass ≥ m; σ_1 is a maximum).
  Massless σ_1 = F(w/ℓ, aspect ratios) in the continuum limit, O(a/ℓ) lattice corrections, on L²^G with zero modes and
  holonomies removed.
- **§4.** c² ≤ χ² is useless once χ² = ∞ (possible in the continuum).
