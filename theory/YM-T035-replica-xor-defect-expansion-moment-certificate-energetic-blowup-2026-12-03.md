# YM-T035 — 4D Wilson theory: replica XOR defect expansion, spectral moment certificate, energetic (L) condition

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT. No numerics used.
Source: owner proposals 2026-12-03 (replica/RGB defect graph; "Every Basis Sees the Blow-Up" v4.0 transfer),
independently re-derived by Claude; adversarial referee: §5. Works directly on the finite 4D Wilson lattice, not a
substitute model.

## 1. Replica XOR defect expansion (BEWIESEN)

Finite lattice, link variables, Haar measure, plaquette weights w(U_p) = exp((β/N)Re tr U_p) > 0. Two replicas
(U⁰, U¹) ~ μ⊗μ. For b ∈ {0,1}^E, S_b swaps U_e⁰ ↔ U_e¹ on {b_e = 1}.
- **Group law.** S_bS_c = S_{b⊕c}; each S_b preserves the product Haar measure.
- **Decomposition.** W_p(b) := w(U_p^{(b)})w(U_p^{(1−b)}) depends on b only through b|_{∂p} (16 patterns).
  m_p := min_{b|_{∂p}} W_p(b), D_p := W_p(0) − m_p ≥ 0. Then
  Π_pW_p(0) = Σ_{𝒟⊆P} Π_{p∉𝒟}m_p Π_{p∈𝒟}D_p, all terms ≥ 0.
- **Invariance.** Under the change of variables S_c, the 16 values {W_p(b)} are permuted (b ↦ b⊕c), so m_p ∘ S_c = m_p
  for every c. If c is constant on ∂p, W_p ∘ S_c = W_p (full swap of a plaquette is the replica symmetry), hence
  D_p ∘ S_c = D_p.
- **Cancellation theorem.** Let F_A, F_B be real, bounded, supported on link sets A, B. Fix 𝒟. Let C_A be the union
  of A and the links of all 𝒟-components (hyperedges = plaquettes in 𝒟, joined by shared links) meeting A. If C_A ∩ B = ∅,
  the swap S_c with c = 1_{C_A} leaves the 𝒟-term weight invariant (every p ∈ 𝒟 has ∂p ⊂ C_A or ∂p ∩ C_A = ∅;
  m-factors are invariant anyway), maps F_A⁰ − F_A¹ ↦ −(F_A⁰ − F_A¹), and fixes F_B⁰ − F_B¹. So that term vanishes in
  2Cov(F_A, F_B) = E(F_A⁰ − F_A¹)(F_B⁰ − F_B¹). Hence
  **|Cov(F_A, F_B)| ≤ 2‖F_A‖_∞‖F_B‖_∞ P_𝒟(A ↔ B)**, P_𝒟 the positive weighting of 𝒟 (times μ⊗μ).
- Gauge invariance plays no role (no gauge fixing; Haar is swap-invariant). The RGB colouring red (reaches A) /
  blue (reaches B) / neutral is bookkeeping for connectivity; collisions red–blue are exactly {A ↔ B}.

**Defect probability (BEWIESEN, referee-corrected).** Given the fields, the events {p ∈ 𝒟} are independent with
P(p ∈ 𝒟 | fields) = 1 − e^{−δ_p}, δ_p := log W_p(0) − min_b log W_p(b) ∈ [0, osc]. This is an **upper** bound
1 − e^{−osc}; no lower bound in terms of osc exists (P = 0 if W_p(0) is minimal). An earlier draft claimed a lower
bound 1 − e^{−2 osc}: WIDERLEGT.
**Weak coupling (OFFEN, heuristic).** W_p(0) is near its maximum e^{2β}-scale, while mixed plaquettes combine links of
two independent replicas and are effectively Haar-random without gauge fixing, so δ_p ≈ 2β(1 − o(1)) and P → 1: the
microscopic defect hypergraph percolates; the bound is useful only for renormalised blocks at fixed physical scale (OFFEN:
whether block effective weights admit a positive product representation so that §1 survives block integration).

## 2. Spectral moment certificate (BEWIESEN; equivalent, not weaker)

T = e^{−ℓH} ≥ 0, ψ vacuum-orthogonal, c_k = ⟨ψ, T^kψ⟩ = ∫_{[0,1]}x^k dν_ψ.
- If q c_{2k} − c_{2k+1} ≥ 0 for all k, then supp ν_ψ ⊂ [0, q]: otherwise c_{2k+1}/c_{2k} → max supp ν_ψ > q.
  Conversely supp ⊂ [0, q] gives the inequality. So the certificate is **equivalent** to the spectral bound for ψ.
- With one q for a dense vacuum-orthogonal family: Δ ≥ −log q/ℓ (spectral projection E((q,1]) kills a dense set).
- Equally (T033 §2): decay ⟨ψ_F, e^{−tH}ψ_F⟩ ≤ C_F e^{−mt} with F-dependent C_F on a dense family ⇒ Δ ≥ m.
- **No finite set of moments suffices** (two-atom measures; T034 §2). Loop equations + reflection positivity would
  have to give the inequality for **all** k: OFFEN.

## 3. Energetic transfer of the blow-up theorem: (L) fails exactly on the valley (BEWIESEN)

ZITAT (owner paper, local copy basis_blowup-v4.0, Thm 4.1, Prop 5.5, checked in source): under (R) rank, (L) local
intersection, (E) edge intersection, every spanning family has G[K_d] in its support-overlap graph (Hall); for q ≥ 4
colours (L) fails and the conclusion is false. H_B depends on the coordinate system.
- **Trace identity.** Σ_j‖[X, e_j]‖² = tr(ad_Xᵀad_X) = C_A‖X‖² for every orthonormal basis (su(2): Σ_j|X × e_j|² = 2|X|²).
  Basis-independent, but it controls only the total.
- **Energetic (L).** With w(u, v) = ‖[u, v]‖² (su(2): |u|²|v|² − (u·v)²): for su(2), w(u, v) > 0 for all nonzero
  non-parallel u, v; w = 0 exactly on parallel pairs. For compact simple 𝔤 the zero-coupling space of one background X
  is the centraliser z(X), dim ≥ rank G, equality iff X regular (the Cartan photons). So the energetic (L) **fails
  exactly on the commuting set** (BEWIESEN).
- **Relation to Prop 5.5 (analogy, not a theorem).** For su(2) every orthonormal basis is fully coupled
  (|e_i × e_j| = 1), so the failure set is invisible to bases and there is no Prop-5.5-type basis. For rank ≥ 2 an
  orthonormal basis containing a Cartan basis has no coupling edges among its Cartan elements: a genuine Prop-5.5
  analogue. The original (L) also uses a block structure that the energetic version lacks.
- **Several backgrounds.** Σ_b ad_{X_b}ᵀad_{X_b} ⪰ 0 has kernel exactly the joint centraliser; for su(2) with two
  backgrounds λ_min ≍ |X^b × X^c|²/M² (T034 B3). In the block model P(λ_min < η) ≤ Cη (T032 Thm 3.3): (L) holds
  **in probability**, never deterministically.
- **Consequence.** An energetic blow-up theorem can only be probabilistic/energetic. A quantitative trivial-centraliser
  (small-ball) statement for the coarse block variables of the 4D measure (B2 of YM-CONTINUUM-01) is a **necessary
  component** of it (OFFEN); equivalence is not shown. Whether it implies E_YM(F) ≥ c_G Var F is OFFEN (T034: q = 0 and sum-rule inputs alone do not).

## 4. Status

| item | label |
|---|---|
| XOR swap group, positive min/defect expansion, cancellation, covariance ≤ 2‖F_A‖‖F_B‖P(A↔B) | BEWIESEN |
| P(p ∈ 𝒟 | fields) = 1 − e^{−δ_p} ≤ 1 − e^{−osc} | BEWIESEN |
| lower bound 1 − e^{−2 osc} | WIDERLEGT |
| microscopic defects percolate at weak coupling (δ_p ≈ 2β) | OFFEN (heuristic) |
| positive representation of renormalised block weights; physical-scale bound on P(A↔B) | OFFEN |
| moment certificate ⇔ spectral bound; dense family ⇒ gap | BEWIESEN |
| loop equations + RP ⇒ certificate for all k | OFFEN |
| trace identity; energetic (L) fails exactly on the centraliser (Cartan) | BEWIESEN |
| Prop-5.5 analogue (rank ≥ 2 only) | analogy, not a theorem |
| probabilistic (L) in 4D block variables (general G); energetic blow-up ⇒ gap | OFFEN |

## 5. Verification

Adversarial referee (2026-12-03): §1 XOR group, expansion, invariance (also partly swapped inactive plaquettes),
component construction, constant 2, P_𝒟 — OK; osc lower bound REFUTED (corrected above); §2 OK (kernel of T and
ν({0}) harmless; density must be in Ω⊥); §3 trace identity, centraliser, joint kernel, su(2) λ_min OK; Prop-5.5 analogy
and "exactly B2" overstated (corrected). Claude re-derived §1–§3.
