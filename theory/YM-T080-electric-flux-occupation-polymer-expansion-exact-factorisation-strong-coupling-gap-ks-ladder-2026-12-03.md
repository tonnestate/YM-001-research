# YM-T080 — Electric-flux occupation: exact factorisation, cluster bounds, strong-coupling gap of the KS ladder

Date: 2026-12-03. Input: owner correction "T079 → electric flux occupation" (reconstructed ladder H_el, obstruction t = x_i·x_j).
Author: Claude. Status labels per DIRECTION-CONTROL. T079 is kept unchanged as a CONDITIONAL result under its hypothesis (H3).
Its threshold g⁴ > 13.44 is **not** transferred.

## 1. Verification of the reconstructed electric operator (BEWIESEN)

Setup:
- Ladder with plaquettes 1..L and rungs 0..L. Rung k lies between plaquettes k and k+1.
- Tree = all bottom links + all rungs. U_i = top link of plaquette i (= plaquette holonomy in this gauge).
- Generators are normalised with −Σ_α (L^α)² = C = j(j+1).
- KS electric term: H_el = (g²/2a) Σ_e E_e².

Field on each link type:
- **Top link i:** E² = C_i.
- **Rungs:** Gauss law at the upper vertex k gives E_{r_k} = L_{k+1} − R_k = A_k, with R_0 = L_{L+1} = 0. This matches the owner.
- **Bottom links:** Gauss law at the lower vertices, telescoped from the right end (vertex L, which has only b_L and r_L), gives
  E_{b_k} = Σ_{m=k}^{L} A_m = −R_k + Σ_{j=k+1}^{L}(L_j − R_j) = B_k. This matches the owner.
- No global constraint is needed for this form. The left-telescoped form −Σ_{y≤k}A_{y−1} agrees with it exactly on the global
  singlets, since Σ_j(L_j − R_j) = 0 there.

Link count: L + (L+1) + L = 3L + 1.

**Two plaquettes (L = 2), on global singlets:**
- top: C₁ + C₂
- rungs: A₀ = L₁ → C₁; A₁ = L₂ − R₁; A₂ = −R₂ → C₂
- bottom: B₂ = −R₂ → C₂; B₁ = −R₁ + L₂ − R₂ = −L₁ (singlet) → C₁

Total: H_el = (g²/2a)(4C₁ + 4C₂ + 2·cross(L₂, R₁)) = (g²/a)(2C_U + 2C_V − T), with T the rung cross term. The established two-plaquette
operator is reproduced. The step B₁ = −L₁ uses the residual global Gauss law, so the identity holds on the physical
(global-singlet) space only.

**Obstruction (BEWIESEN).** For i < k < j and t = x_i·x_j (invariant under conjugation, ∫t = 0):
- R_k t = 0, and only m = j contributes to B_k t, so B_k t = (L_j − R_j) t.
- L_j − R_j generates conjugation of U_j, and x_j spans the spin-1 part of V_{1/2}⊗V̄_{1/2}. Hence −Σ_α(B_k^α)² t = 1·2·t = 2t.
- Every intermediate bottom link therefore carries j = 1, i.e. electric energy (g²/2a)·2 = g²/a.

Consequently (H3) of T079 is false for this operator: WIDERLEGT for plaquette occupation (T079 §0/§7).

## 2. Flux occupation and the exact electric bound (BEWIESEN)

Physical space: ℋ = L²(G^E)^{G^V}. By Peter–Weyl it has the orthonormal spin-network basis (j_e)_e, (ι_v)_v.

Definitions: p_e = P_{j_e = 0}, q_e = I − p_e, and P_S = Π_{e∈S} q_e Π_{e∉S} p_e. Then ℋ = ⊕_S ℋ_S, with S finite (2^{|E|} sectors)
and each ℋ_S infinite-dimensional (no cutoff).

H_el = (g²/2a) Σ_e C_e is diagonal in the spin-network basis, commutes with every P_S, and

    H_el ⪰ μ₁ Σ_e q_e,   μ₁ = (g²/2a)(3/4) = 3g²/(8a).

**Support facts.**
- (i) A vertex at which exactly one link of S meets has Inv(V_j) = 0 for j ≠ 0. So ℋ_S ≠ 0 only if every vertex of S has
  S-degree ≥ 2.
- (ii) Hence a nonempty admissible S contains a cycle, and |S| ≥ girth = 4 (ladder and cubic lattice; periodic torus with L ≥ 4).
- (iii) ℋ_∅ = ℂΩ₀ with Ω₀ = 1 (rank one).

## 3. Exact factorisation (BEWIESEN)

Call S₁, S₂ ⊆ S **vertex-separated** if no vertex is incident to links of both. Let comp(S) be the components of S under
**vertex** adjacency (two links are adjacent if they share a vertex).

**Lemma 3.1.** ℋ_S ≅ ⊗_{c∈comp(S)} ℋ_c^∘, where ℋ_c^∘ is spanned by spin networks supported exactly on c (all j_e ≥ ½ on c,
invariant intertwiners at the vertices of c).

*Proof.* Peter–Weyl gives L²(G^E) = ⊕_j ⊗_e (V_{j_e} ⊗ V_{j_e}^*). Gauge invariance projects at each vertex v onto
Inv(⊗_{e∋v} V_{j_e}), and links with j_e = 0 contribute ℂ. Every vertex with a nontrivial intertwiner space is incident only to
links of a single component. So the vertex projections group by component. ∎

**Independence fails under link-disjointness alone (required counterexample).** Take two plaquette loops (j = ½) that share only a
corner v, which happens in the 2D bulk and in 3D. At v, Inv(V_{½}^{⊗4}) is two-dimensional. The product of the two single-loop
states is one vector in it; the other ("crossing") intertwiner entangles them, and the plaquette operator of either loop mixes
both. Two supports with no common link are therefore **not** independent. Vertex adjacency is required.

In the ladder (vertex degree ≤ 3) two components of S-degree ≥ 2 cannot share a vertex, so vertex adjacency = link adjacency there.
In 3D it does not.

**Locality of the operators.**
- x_p = ½ tr U_p is multiplication by a function of U_{∂p}. It commutes with p_e for e ∉ ∂p, and it acts only on the labels of
  ∂p and the intertwiners at V(p), the four corners.
- P_{S'} x_p P_S ≠ 0 only if S Δ S' ⊆ ∂p.
- A link of ∂p with j = 0 must go to ½, a link with j ≥ 1 stays occupied, and only links with j = ½ can switch either way.
  Hence S' is determined up to ≤ 2⁴ choices, and S' ≠ S leaves ≤ 15.
- Same-sector part: P_S x_p P_S = P_S Q_p x_p Q_p P_S with Q_p = Π_{e∈∂p} q_e. It vanishes unless ∂p ⊆ S.

**Reference operator.**

    H_D := H_el − β Σ_p Q_p x_p Q_p   (β = 2/(g²a)).

- It commutes with all P_S.
- ∂p ⊆ S lies in a single component c of S, and so do all vertices of p. Hence H_D P_S = Σ_{c∈comp(S)} H_D^{(c)}, with H_D^{(c)}
  acting on the factor ℋ_c^∘ only.
- The number of p with ∂p ⊆ S is at most Σ_{e∈S} n_e / 4 ≤ c_L|S|/4, where n_e is the number of plaquettes containing e and
  c_L = max n_e. Since ‖Q_p x_p Q_p‖ ≤ 1:

      H_D P_S ⪰ λ₁ |S| P_S,   λ₁ = μ₁ − c_L β/4.

  Ladder (c_L = 2): λ₁ = (3g²/8 − 1/g²)/a. Cubic 3D (c_L = 4): λ₁ = (3g²/8 − 2/g²)/a.
- H_D Ω₀ = 0, because ∫x = 0.

**Perturbation.** V = −β Σ_p (x_p − Q_p x_p Q_p) consists only of the sector-changing blocks of x_p. It is bounded, so the Dyson series
of e^{−T(H_D+V)} converges in norm.

**Theorem 3.2 (cluster factorisation).**
1. Insert Σ_S P_S on every inter-event slab. A Dyson term then carries a definite sector history S(t).
2. Define the vertex-occupation intervals (v, J): the maximal time intervals during which v is incident to S(t).
3. Events ε = (p, t). Relation: ε ≈ ε' if both plaquettes contain a common vertex v and both times lie in the closure of the same
   interval (v, J). Note that every vertex of p is occupied immediately before or immediately after the event (j = 0 links of ∂p
   become ½).
4. A cluster is a ≈-component together with its occupation history.

Then, with boundary states Ω₀,

    ⟨Ω₀, e^{−TH}Ω₀⟩ = Σ_{compatible families} Π_γ w(γ),

where w(γ) are scalars. Two clusters are compatible iff they occupy no common vertex at a common time.

*Proof.* On each slab, e^{−sH_D}P_S = ⊗_c e^{−sH_D^{(c)}} (Lemma 3.1 and the locality of H_D). Each event acts on the factor(s)
of the components touching V(p), and these belong to its own cluster. A vertex unoccupied at time t carries the rank-one state.
At every time when a cluster has no occupied vertex, its factor is Ω₀-rank-one, and inserting |Ω₀⟩⟨Ω₀| there splits the history
into scalars. Distinct clusters never share a vertex at the same time, so their factors commute and multiply. ∎

## 4. Volume-independent cluster bounds (BEWIESEN, no representation cutoff)

**Activity.** For a cluster with n events and occupied link-time τ = ∫|S(t)|dt:

    |w(γ)| ≤ (15β)^n e^{−λ₁τ}   (≤ 15 off-diagonal blocks per event, each of norm ≤ ‖x_p‖ = 1, summed over sector histories).

**Chain tree.**
- Inside each (v, J), join the events at v consecutively in time. This graph is connected (cliques replaced by paths) and has
  Σ_edges |Δt| ≤ Σ_{(v,J)} |J| ≤ 2τ (each occupied vertex has an occupied link; each link has 2 vertices).
- Split λ₁ = λ_t + λ_k + λ_r. Then e^{−λ_tτ} ≤ Π_edges e^{−(λ_t/2)|Δt|}.

**Geometry constants.**
- N_P = number of plaquettes sharing a vertex with a given one (itself included).
- c_P = number of plaquettes containing a vertex.
- Ladder: N_P = 3, c_P = 2. Cubic 3D: N_P = 33, c_P = 12.

**Lemma 4.1 (tree).** Let a_ε = 2/e and A = 15β e^{a_ε}. If

    60 e^{1+2/e} N_P β ≤ λ_t   (60 e^{1+2/e} = 340.39),

then the rooted cluster sum satisfies r := sup_ε Σ_{γ∋ε} (15β)^{n} e^{a_ε n} Π_edges e^{−(λ_t/2)|Δt|} ≤ eA.

*Proof.* Rooted trees with exponential child sets: R = A exp(N_P (4/λ_t) R). Iterating from R₀ = A stays ≤ eA when
A · 4N_P/λ_t · e ≤ 1. ∎

**Lemma 4.2 (Kotecký–Preiss).** Take a(γ) = a_ε n + (λ_k/2) τ. If additionally

    60 e^{1+2/e} c_P β ≤ λ_k,

then Σ_{γ'≁γ} |w(γ')| e^{a(γ')} ≤ a(γ).

*Proof.*
1. If γ' ≁ γ, some (v, J) of γ overlaps some (v, J') of γ'. J' is opened by an event ε' of γ' at a plaquette containing v
   (c_P choices) at a time s' ∈ [inf J − |J'|, sup J].
2. The leftover weight is e^{−(λ_k/2)τ'}, with |J'| ≤ τ', and τ' e^{−(λ_k/2)τ'} ≤ 2/(eλ_k).
3. Hence the left side is ≤ c_P r Σ_{(v,J)} (|J| + 2/(eλ_k)) ≤ c_P r (2τ + 8n/(eλ_k)).
4. With r ≤ 15e^{1+2/e}β ≤ λ_k/(4c_P): the τ-term is ≤ (λ_k/2)τ, and the n-term is ≤ (2/e)n = a_ε n. ∎

## 5. Arbitrary insertions and the gap (BEWIESEN under §4 conditions)

Exactly as T079 §4, now with flux sectors:
1. Take any ψ ⊥ Ω and A = |ψ⟩⟨Ω|. Decompose A = Σ_{S,S'} P_{S'} A P_S into 4^{|E|} blocks (finite for fixed volume; ℋ_S unrestricted).
2. The insertion slabs are pseudo-events at all vertices of S. Inserted states are arbitrary vectors in ℋ_S, and their decay comes
   only from H_D P_S ⪰ λ₁|S|. No eigenstate tail bound is used, and the argument is not restricted to the cyclic space of Ω₀.
3. A cluster connecting the slabs at 0 and t is nonempty on [0, t], so |S| ≥ 4 there (girth) and τ ≥ 4t. The reserved factor then
   gives e^{−λ_rτ} ≤ e^{−4λ_r t}.
4. Vacuum KP gives the atom of Ω₀ at E* = E₀ and a simple ground state. The truncated correlation is ≤ C_A e^{−4λ_r t}, and the
   Laplace argument excludes spectrum in (E₀, E₀ + 4λ_r).

**Theorem 5.1.** For the SU(2) KS Hamiltonian on the open (or periodic, L ≥ 4) ladder, uniformly in L and without any cutoff,

    σ(H) ∩ (E₀, E₀ + m) = ∅,   m = 4[λ₁ − 340.39 (N_P + c_P) β].

Ladder:

    m = (1.5 g² − 13620/g²)/a,   m > 0 iff g⁴ > 9080 (g² > 95.3).

The same proof holds verbatim on the 3D cubic lattice (Lemma 3.1 with vertex adjacency): m = (1.5 g² − 122550/g²)/a, i.e. g⁴ > 81700.

Sanity check (G8): as β → 0, m → 4λ₁ → 4μ₁ = 3g²/(2a). This is exactly the energy of the minimal flux loop (4 links with j = ½).
The energy origin is the Casimir 3/4 per link, independent of any gap assumption.

Constants are crude, from 15 sector branches, the tree, and KP. They are explicit, not optimised.

## 6. Continuum scaling, separately (G5)

- m·a = 1.5g² − O(1/g²) is a strong-coupling statement. In lattice units it grows like g², not like the dimensional transmutation
  e^{−1/(2b₀g²)} required along β(a) → ∞.
- Strong-coupling polymer expansions have a finite radius in β. For the string tension this is the roughening obstruction (literature
  from memory, OBL-8). The region g⁴ > 9080 lies at a finite distance from the continuum trajectory g(a) → 0.
- Hence **OBL-BRIDGE is not touched.** Reaching it needs a multiscale (renormalisation-group) control that connects to this regime;
  no single-scale cluster expansion suffices.

## 7. Gates

| gate | verdict |
|---|---|
| G1 | closes the strong-coupling sub-case (uniform-in-volume gap) for the real KS ladder and 3D cubic lattice; replaces T079's conditional chain theorem |
| G2 | sufficient in the regime only |
| G4 | U(1): the same proof works (characters e^{±iθ}, branching ≤ 15 → fewer). Compact U(1) is confined and gapped at strong coupling, so there is no conflict |
| G5 | FAILS (§6) |
| G6 | real KS operator (ladder; 3D lattice verbatim), but strong coupling only |
| G7 | own check done; independent adversarial referee requested (pending) |
| G8 | energy origin: link Casimir 3/4, minimal loop 3g²/(2a). Non-circular |
| G9 | nothing excluded beyond what is proved; T079 (H3) is WIDERLEGT for the ladder, but T079 is kept as a conditional result |
| G10 | no compression. Every eliminated sector is controlled by H_D P_S ⪰ λ₁|S| for arbitrary states; vertex adjacency handles back-reaction through intertwiners |

## 8. Open

- OBL-T080-REF: independent referee of Lemma 3.1/Thm 3.2 (intertwiner grouping), the 15-branch bound, and the chain-tree inequality
  Σ|Δt| ≤ 2τ.
- Constant optimisation (optional, not on the critical path).
- OBL-BRIDGE (weak coupling) unchanged.

## 9. G7 referee (independent, 2026-12-03) and fixes

No fatal error. Lemma 3.1, the 15-branch bound, λ₁, Thm 3.2, the chain tree, Lemmas 4.1–4.2, τ ≥ 4t (also for Mayer chains of
clusters) and the constants were all confirmed. Fixes:

1. **Notation (§1 vs §3).** In §1, x_i denotes the **vector** part, x_i^a = ½tr(σ^a U_i) (spin 1 under conjugation), and
   t = Σ_a x_i^a x_j^a. In §3, x_p = ½tr U_p (spin 0). These are two different objects.
2. **β convention — OPEN, owner decision.**
   - Ledger convention (T067, owner): H_B = (2/(g²a))Σ(1 − ½tr U_p), i.e. β = 2/(g²a).
   - Standard KS (x = 2/g⁴) and the classical continuum limit ½B²a³ = (4/(g²a))(1 − ½tr U_p) give **β = 4/(g²a)**.
   - With standard KS: ladder λ₁ = (3g²/8 − 2/g²)/a, m = (1.5g² − 27240/g²)/a, i.e. g⁴ > 18160; 3D g⁴ > 163400.
   - The structure of the proof is unchanged.
3. **§5 made self-contained (sketch → required write-out, OBL-T080-INS).**
   - Insertion slabs are pseudo-events without a plaquette. In Lemma 4.2, an interval J' opened by an insertion is charged to the
     insertion polymer (finite volume, A-dependent constant), not to the c_P count.
   - KP with insertions: insertion-containing polymers are summed separately, with constant C_A.
   - T → ∞: the disconnected part is ⟨Ω,A*Ω⟩⟨Ω,AΩ⟩ = 0 for A = |ψ⟩⟨Ω|, ψ ⊥ Ω.
   - ⟨Ω,Ω₀⟩ > 0: here from the vacuum-KP atom (T079 §4). Alternatively, the Feynman–Kac positivity of e^{−tH} in the Schrödinger
     representation.
4. **Polymer = event set + sector history.** |w| ≤ β^n e^{−λ₁τ} per history, and the factor 15^n belongs to the polymer sum.
   The bounds are identical. The time-varying tensor factorisation is constructed concretely in ⊗_e L²(G), where P_S is a product
   over links.
5. **G4 (U(1)):** the claim is withdrawn to "same structure, constants not computed".

## 10. Owner message 2026-12-03 (late) and the write-out of OBL-T080-INS

**Consistency with the owner's KS form.**
- H_el^KS = α[Σ_i C_i + C_1 + C_L + Σ_i (R_i − L_{i+1})² + Σ_i F_i²], α = g²/(2a), F_i = −R_i + Σ_{k>i} G_k.
  This is §1: top links Σ C_i; end rungs A_0 = L_1 → C_1 and A_L = −R_L → C_L; inner rungs A_i; bottom links B_i = F_i.
- δE_flux = (g²/a)(j − i − 1) is §1 summed over the j−i−1 intermediate bottom links (each j = 1, energy g²/a).
- λ_link = 3g²/(8a) − 1/(g²a) is the ladder λ₁ of §3 (c_L = 2). Everything agrees, so nothing in §1–§4 changes.

**Write-out of §5 (arbitrary insertions; BEWIESEN, structure as KP with a fixed polymer).**
Fixed finite volume. A bounded, ψ arbitrary, A = |ψ⟩⟨Ω| allowed.

1. **Vacuum.** Z_T = ⟨Ω₀, e^{−TH}Ω₀⟩. KP (Lemma 4.2) gives the absolutely convergent Ursell expansion log Z_T = Σ_X φ^T(X).
   - For Ursell clusters, a ≥ (λ_k/2)τ ≥ 2λ_k · lifetime, so Σ_X |φ^T(X)|(1 + lifetime) < ∞ per unit time.
   - Time translation then gives log Z_T = −TE* + B_T with B_T → B.
   - So ∫ e^{−T(E−E*)} dμ₀(E) → e^B ∈ (0, ∞). Hence μ₀((−∞, E*)) = 0 and μ₀({E*}) = e^B.
   - Put Ω = P_{E*}Ω₀/e^{B/2}. Spectral calculus gives e^{−T(H−E*)}Ω₀ → e^{B/2} Ω in norm.
2. **Insertion polymers.**
   - In N_T(t) = ⟨Ω₀, e^{−TH} A* e^{−tH} A e^{−TH} Ω₀⟩, write A = Σ_{S,S'} P_{S'} A P_S (finite sum).
   - The block P_{S'}AP_S acts jointly on ℋ_S → ℋ_{S'} and is not a product over components. So every component of S ∪ S' and every
     cluster touching the slab is merged into a single insertion polymer Γ₀ (resp. Γ_t).
   - Thm 3.2 holds unchanged away from the slabs (rank-one vacuum on unoccupied vertices).
   - KP condition for the fixed polymer Γ: take a(Γ) = a_ε n + (λ_k/2)τ + a_σ |V(S ∪ S')|. A vacuum cluster touching the slab at vertex v
     has total weight ≤ c_P r · 2/(eλ_k), which is ≤ a_σ for a_σ = 2/e. So Σ_{X≁Γ} |φ^T(X)| ≤ a(Γ) < ∞.
3. **Splitting.**

       N_T(t)/Z_{2T+t} = Σ_{Γ₀,Γ_t distinct, compatible} w(Γ₀) w(Γ_t) e^{−Σ_{X≁Γ₀ or X≁Γ_t} φ} + Σ_{Γ connecting} w(Γ) e^{−Σ_{X≁Γ} φ}.

   Three kinds of term involve objects that bridge the two slabs:
   - connecting Γ;
   - pairs Γ₀, Γ_t that are incompatible, i.e. the correction from the unrestricted product;
   - Ursell X touching both, from e^{−Σ_{X≁Γ₀}−Σ_{X≁Γ_t}+Σ_{X≁both}}.

   In each case an occupied structure spans the gap. Its pieces (the extension ℓ₀^+ of Γ₀ after T, the lifetime of X, the extension ℓ_t^−
   of Γ_t before T+t) are nonempty, so each carries ≥ 4 links. Their lengths add up to ≥ t, giving the reserved factor e^{−λ_rτ} ≤ e^{−4λ_r t}.
   All other factors are KP-summable, with a volume-dependent constant.
4. **Limit.**
   - Steps 1 and 3 give F(t) := ⟨AΩ, e^{−t(H−E*)} AΩ⟩ = lim_T N_T(t) e^{(2T+t)E*}/e^B.
   - The product part tends to ⟨Ω, A*Ω⟩⟨Ω, AΩ⟩ (single-slab ratios, same expansion).
   - Hence |F(t) − ⟨Ω, A*Ω⟩⟨Ω, AΩ⟩| ≤ C_A e^{−4λ_r t} for all t ≥ 0, with C_A ≤ ‖A‖² 4^{|E|} e^{c|E|}.
5. **Conclusion.** For A = |ψ⟩⟨Ω| with ψ ⊥ Ω, the product part is 0.
   - μ_ψ has no mass below E*: otherwise F(t) would not stay bounded.
   - μ_ψ has no mass at E* and none in (E*, E* + 4λ_r): because μ_ψ([E*, E*+m−δ]) e^{−t(m−δ)} ≤ C e^{−mt} for every δ > 0.
   - So E* = E₀, the ground state is simple, and the gap is ≥ 4λ_r, uniformly in L (only C_A depends on L).

**Rank-one nonlocal insertions (requested check).**
- (i) Nonlocality only enlarges Γ to the whole slab, and that enters C_A, never the rate. The rate comes from the spanning occupation,
  which is independent of the slab size.
- (ii) No circularity: Ω is fixed by step 1 before A is chosen, and the bound holds for every bounded A.
- (iii) The cyclic space is left: A maps Ω to an arbitrary ψ. Spectrum of H below E* outside the cyclic space of Ω₀ is excluded by
  step 5, not assumed away.
- (iv) In finite volume e^{−t(H−E*)} is bounded for each t (H ≥ E₀ > −∞), so the limit in step 4 is legitimate.
- Verdict: SOUND. Previously the argument was only sketched; it is now written out. An independent referee of step 3 (bookkeeping of the
  bridging terms) is recommended.

## 11. Independent G7 review of §10 (2026-12-03): result and fixes

Verdict: nothing WRONG. Three GAPs, all closed here; the rate 4λ_r is unchanged.

**Lemma 4.3 (KP with decay function; standard: Kotecký–Preiss / Ueltschi form with d).** If
Σ_{γ'≁γ} |w(γ')| e^{a(γ')+d(γ')} ≤ a(γ) for all γ, then Σ_{X≁γ} |φ^T(X)| e^{d(X)} ≤ a(γ), where d(X) = Σ_{γ∈X} d(γ).
- Here d(γ) = λ_r τ(γ).
- The hypothesis holds: Lemma 4.2 used only λ_t + λ_k, so w·e^{λ_r τ} still satisfies it.
- Since the occupied set has minimum degree ≥ 2 and girth 4, τ(X) ≥ 4·span(X).

**Fixes.**
1. **Step 1.** The lifetime weight comes from d, not from a: lifetime ≤ e^{4λ_r·lifetime}/(4λ_r e). Sums are anchored at a probe
   vertex-time weighted like a_σ. Then log Z_T = −TE* + B_T, where B_T collects the clusters that stick out of [0,T]; B_T → B.
2. **Step 2.** Stated correctly: the condition to check is Σ_{γ'≁Γ}|w|e^{a} ≤ a(Γ). Its consequence is Σ_{X≁Γ}|φ| ≤ a(Γ). On the substance:
   - a vacuum cluster whose interval at a slab vertex contains the slab time costs ≤ c_P r · 2/(eλ_k) ≤ 1/(2e) < a_σ = 2/e;
   - event-opened intervals are paid by a_ε n.
3. **Step 3.** Bridging Ursell clusters: Σ_{X≁Γ₀, X≁Γ_t} |φ| ≤ a(Γ₀) e^{−4λ_r·dist(Γ₀,Γ_t)} by Lemma 4.3. Together with e^{−4λ_r(ℓ₀⁺+ℓ_t⁻)}
   from the insertion polymers this gives e^{−4λ_r t}. Incompatible pairs need ℓ₀⁺ + ℓ_t⁻ ≥ t with |S'| ≥ 4.
   Negative or oscillating φ are harmless, because everything is bounded via |φ|. The trivial blocks S = S' = ∅ do not bridge.

Status of §10: **SOUND** (independently refereed; G7 passed for §10). T080 overall: G7 passed for §§1–5 (first review) and §10 (second review).
The β convention is fixed to 4/(g²a) by the owner: ladder g⁴ > 18160, 3D g⁴ > 163400.
