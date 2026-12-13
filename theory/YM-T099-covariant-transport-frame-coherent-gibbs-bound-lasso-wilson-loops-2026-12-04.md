# YM-T099 — Covariant transports: centrality, exact measure preservation, frame-coherent Gibbs bound with lasso Wilson loops

Date: 2026-12-04. Continues T098 §5, obligation (F). T079–T098 kept.
Lean: `formal/YM001/CovariantTransport.lean` (covariant_central, conj_close, mul_close, re_lipschitz). It compiles with standard
axioms; `covariant_central` uses only `propext`.

## 1. Structure of covariant transports (BEWIESEN)

**Lemma 1.1 (single-link covariance forces the centre; Lean `covariant_central`).**
- Let f : G → G satisfy f(kUk′⁻¹) = k f(U) k′⁻¹ for all k, k′. Then f(U) = U·z with z central.
- For SU(2), z = ±1. A gauge-covariant transport acting link-by-link is therefore a Z₂ link transformation: it moves τ by a coboundary
  and nothing else.
- Every non-trivial covariant transport must use **paths**, i.e. parallel transporters. It is necessarily non-local.

**Lemma 1.2 (triangular transports preserve Haar exactly).**
- Order the links. Let T act as U_e ↦ h_e(U_{<e})·U_e, where h_e depends only on links earlier in the order (original or already
  transformed).
- Then T is a bijection (its inverse is again triangular), and it preserves product Haar measure (Fubini plus left invariance of each
  fibre). Its Jacobian is ≡ 1.
- **Correction to T098 §5 (F):** the Jacobian is not the obstacle. Covariant insertions g_e = W A W⁻¹, with W built from links outside
  the modified set (e.g. a spanning tree), give exactly Haar-preserving transports. The open issue is **frame coherence**, quantified
  below.

## 2. Frame-coherent Gibbs bound (BEWIESEN)

**Setting.**
- Fix a spanning tree 𝒯 rooted at o, with W_v = tree transporter o → v.
- Choose a link set S disjoint from 𝒯 and elements A_e ∈ SU(2), e ∈ S.
- Define T: U_e ↦ W_{s(e)} A_e W_{s(e)}⁻¹ U_e for e ∈ S. T is Haar-preserving (Lemma 1.2).
- For a plaquette p with base corner v₀, its corner insertions are W_{v_i} A_i^{±} W_{v_i}⁻¹.
- Lasso Λ_{p,i} := W_{v₀}⁻¹ π_i W_{v_i}, where π_i is the transport along p from v₀ to v_i. This is the holonomy of the closed loop
  λ_{p,i}: o → v₀ → (along p) → v_i → o.

**Identity.**
- Telescoping gives P′_p = W_{v₀} (Π_i Λ_{p,i} A_i^{±} Λ_{p,i}⁻¹) W_{v₀}⁻¹ U_p.

**Lemma 2.1 (per-plaquette error).**
- Let κ_p := 1 − ½Tr(τ_p Π_i A_i^{±}) be the classical twisted cost of the insertion pattern on the trivial field. Then

      |Δ𝒜_p − κ_p| ≤ v_p + ‖U_p − 1‖ + 2 Σ_i ‖Λ_{p,i} − 1‖.

- The steps are Lean `conj_close` (‖ΛAΛ⋆ − A‖ ≤ 2‖Λ−1‖), `mul_close` (errors add over unit products) and `re_lipschitz`.

**Theorem 2.2.** Let S* be the set of plaquettes that carry an insertion or have τ_p = −1. With T098 Lemma 2.1 (E v_p ≤ A(β)),
Cauchy–Schwarz, and ‖Λ − 1‖² = 2(1 − ½Tr Λ):

    F_v ≤ β [ κ(T) + |S*|·(A(β) + √(2A(β))) + 2√2 Σ_{p∈S*} Σ_i √(1 − ⟨½Tr W(λ_{p,i})⟩₀) ].

- Here κ(T) = Σ_p κ_p is the classical twisted action of T applied to U ≡ 1. The inequality comes from Gibbs–Jensen
  (T098 Lemma 5.1).
- This is a rigorous, volume-explicit, nonabelian **upper** bound on the vortex free energy (the C1 direction).
- Its only dynamical inputs are A(β), which is proved, and fundamental-representation **lasso Wilson loops**.
- Compared with T098 Lemma 5.2: covariant insertions from a common root keep the commutator algebra, so κ can vanish (twist eater).
  The price is the lasso terms.
- Maxwell control: for U(1) the lassos drop out (conjugation is trivial). The bound becomes β[κ + |S*|(A + √(2A))], with the classical
  U(1) twist cost κ ≥ L₃L₄N(1 − cos π/N) (T096 R3), which is not small. That is consistent.

## 3. Assessment of the route (heuristic, labelled)

- Theorem 2.2 cannot by itself give C1 (F_v → 0 at physical scale).
  - Even with κ = 0 (twist eater on the torus), the fluctuation term is β|S*|√(2A(β)) ≍ |S*|√(β log β).
  - A twist insertion pattern meets every cycle in the twisted directions, so |S*| ≳ L³. This growth is not proved here for general
    covariant patterns.
- The lasso terms are small only if the lasso Wilson loops are near 1.
  - Under C1, the Tomboulis–Yaffe inequality (EXTERN) gives an area law, and long lassos have ⟨W⟩ ≈ 0.
  - Any spanning tree of a grid has adjacent pairs with tree distance ≍ L, so some lassos are long; the average stretch is only
    ≍ log L.
- First-order (Jensen) transport bounds therefore become large precisely in the regime where C1 would hold: the route is
  self-defeating.
- C1 has to come from **entropy**, i.e. the twisted ensemble being re-sampled rather than deterministically transported, for example
  via reflection positivity or cluster/RG control of F_v. This matches T095: the classical cost is 4D-marginal, and smallness can only
  come from fluctuations.
- Precise remaining form of (F):
  - an F_v bound exploiting second-order (entropy) effects, such as Z_τ/Z₀ = E₀[e^{−βΔ𝒜}] beyond Jensen (cumulants or large
    deviations of Δ𝒜 under ν₀);
  - and, for transports at all, frame coherence only up to the scale where lasso loops stay controlled.
- OFFEN.

## 4. Centre-neutral sector

No progress in this turn. The T096 R8 obstruction stands: twist data are blind to neutral factors, and groups with trivial centre
have no twists. OFFEN.

## 5. Status

| part | status |
|---|---|
| covariant single-link maps = centre multiplication | BEWIESEN (Lean) |
| triangular covariant transports exactly Haar-preserving; T098 (F) Jacobian framing corrected | BEWIESEN |
| P′ = W(ΠΛAΛ⁻¹)W⁻¹U_p; per-plaquette error ≤ v_p + ‖U_p−1‖ + 2Σ‖Λ−1‖ | BEWIESEN (Lean core) |
| frame-coherent Gibbs bound F_v ≤ β[κ + \|S*\|(A+√(2A)) + 2√2 Σ√(1−⟨W(λ)⟩)] | BEWIESEN |
| Jensen-transport route to C1 self-defeating (cut size, lasso area law) | heuristic (TY EXTERN, cut lemma not proved) |
| (F′) entropy/beyond-Jensen F_v bound; (V)/C1; neutral sector; IR gap | OFFEN |
