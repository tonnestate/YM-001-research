# YM-T086 — Small-/large-field reconstruction: referee, local escape, corridor localisation, scale localisation

Date: 2026-12-03. Input: owner/ChatGPT small-field/large-field reconstruction theorem and necessary condition.
Builds on T084 (two-scale, d* conversion) and T085 (PF, large-field constraint §4b). T079–T085 are unchanged.
Notation, fibre b fixed: K_b f = E[f(X) | Y, BX=b], S_b = K_b*K_b (self-adjoint Markov on L²(ν_b), kernel ≥ 0),
D_b(f) = ⟨f,(I−S_b)f⟩ = E[Var(f|Y,b)]. ρ_b² := ‖S_b‖ on centred functions, so D_b ≥ (1−ρ_b²)Var_b.

## 1. Owner theorem (BEWIESEN, hypothesis made explicit)

**Hypotheses.** Partition the fibre into G ⊔ L. Put m_G = E[f | X∈G, b].
- (SF) D_b(f) ≥ η_G ‖1_G (f − m_G)‖² for all f. (This is the form the proof uses; it bounds the full D_b(f), not D_b(1_G f).)
- (KL) ‖1_L S_b 1_L‖ ≤ 1 − ε_L.

**Claim.** D_b(f) ≥ η* Var_b(f), η* = [1/η_G + (1+η_G^{−1/2})²/ε_L]⁻¹.

*Proof.*
1. S_b 1 = 1, so D_b is invariant under adding constants. Write f − m_G = u + w, u = 1_G(f−m_G), w = 1_L(f−m_G). This is exact;
   only the **constant** m_G is subtracted, so no two-valued correction appears and D_b(f − m_G) = D_b(f).
2. (SF): ‖u‖² ≤ D_b(f)/η_G.
3. 0 ⪯ S_b ⪯ I gives D_b(u) ≤ ‖u‖². √D_b is a seminorm, so √D_b(w) ≤ √D_b(f) + ‖u‖ ≤ (1 + η_G^{−1/2})√D_b(f).
4. (KL), w supported in L: D_b(w) ≥ ‖w‖² − ⟨w,1_L S_b 1_L w⟩ ≥ ε_L ‖w‖².
5. Var_b(f) ≤ ‖f − m_G‖² = ‖u‖² + ‖w‖² ≤ [1/η_G + (1+η_G^{−1/2})²/ε_L] D_b(f). ∎

Conversion (T084 §1–2, I − R^{2r} ⪯ 2(I − R^r), τ = ℓ*): d* ≥ η*/(2ℓ*). Correct.

**Necessary condition (BEWIESEN, slightly sharper).** S_b 1 = 1 gives ⟨1_L,S_b1_L⟩ = ν_b(L) − ⟨1_G,S_b1_L⟩, and
0 ≤ S_b 1_L ≤ 1 gives ⟨1_G,S_b1_L⟩ ≤ min(ν_b(G), ν_b(L)). With (KL) applied to 1_L:

    ε_L ≤ ⟨1_G, S_b 1_L⟩ / ν_b(L) ≤ min(1, ν_b(G)/ν_b(L)).

A global all-small-field event has ν_b(G) ≤ e^{−c|Λ|} → 0, so ε_L → 0 and η* → 0. The owner's conclusion holds: no global split.

## 2. Local escape lemma (BEWIESEN)

S_b is symmetric in L²(ν_b) with a nonnegative kernel. The Schur test with weight 1 gives

    ‖1_L S_b 1_L‖ ≤ sup_{x∈L} S_b(x, L),   so   ε_L ≥ inf_{x∈L} S_b(x, G) ≥ inf_y ν_b(G | Y = y).

The last step holds because S_b(x,·) = ∫ k(x,dy) ν_b(· | Y=y).

So (KL) is a **pointwise escape estimate**: from every large-field configuration, the two-time chain X → Y → X′ lands in G with
probability ≥ ε. The averaged version of the same quantity is exactly the necessary condition of §1, so the two are consistent.
No rare-event bound on the global supremum enters.

## 3. Spatial localisation: corridors and tensorisation (BEWIESEN)

**Construction.**
- Σ = the union of the block-boundary site layers at scale ℓ*. A corridor C is the set of links with an endpoint in Σ × ℝ, for **all
  Euclidean times**.
- Cells c are the connected components of the complement, each a spatial cell interior times ℝ.

**Lemma 3.1 (Markov decoupling).** Given b and the corridor field Z_C, the pairs (X_c, Y_c) are independent across cells.
- A plaquette containing no C-link has all four vertices off Σ, at mutual distance ≤ 1, so it lies in a single cell.
- Each block constraint (covariant averaging in axial gauge inside the block) involves only that block's links, i.e. corridor links
  plus one cell's links.
- Conditioning on all times removes the nonlocal ground-state weights Ω(x)Ω(y). Conditioning on [0,2τ] alone would not.

**Lemma 3.2 (Witsenhausen).** For independent pairs, S = ⊗_c S_c. On ⊗_c(ℂ1 ⊕ H_c⁰), S acts on the summand ⊗_{c∈A}H_c⁰ with
norm Π_{c∈A} ρ_c² ≤ max_c ρ_c² for A ≠ ∅. Hence ρ² = max_c ρ_c².

**Theorem 3.3.** Let η_loc := inf over cells c and corridor histories ζ of η*_c(ζ), the §1 constant of cell c with its local G_c, L_c.
Then, uniformly in the volume,

    D_b(f) ≥ E Var(f | Y, Z_C, b) ≥ η_loc · E Var(f | Z_C, b).

The first step holds because conditioning on more lowers the expected variance; the second is Lemmas 3.1–3.2 and §1 cellwise.

The local necessary condition ε_{L,c} ≤ ν(G_c | ζ)/ν(L_c | ζ) is harmless whenever ν(G_c | ζ) is bounded below; there is no
volume factor.

**Corridor recovery (OFFEN, precise).** We need a constant K_AT, uniform in |Λ| and a, with

    Var(f | b) ≤ K_AT Σ_{i=1}^{n} E Var(f | Z_{C_i}, b)    (AT)

for n shifted corridor systems that together cover every link by a cell interior. Then d* ≥ η_loc/(2 n K_AT ℓ*).
- The corridors intersect, so σ(Z_{C_i}) share variables and the two-algebra lemma (Var ≤ 2(1−ε)⁻²ΣE Var(·|F_i), ε = ‖P₁P₂ − P₀‖)
  does not apply directly, because ε = 1.
- (AT) is a Cesi/Martinelli–Olivieri block-approximate tensorisation. It needs strong spatial mixing of the **fibre** measure ν_b.
- The fibre is massive through the block constraint (T084 §2a: −Δ|_F ⪰ c/ℓ*², c ≥ 4), so (AT) is a UV statement at correlation length
  ≲ ℓ*, **not** an IR statement. Gaussian case: plausible via Combes–Thomas, not proved here. Interacting case: needs Bałaban's
  background-field propagator decay (§5).

## 4. Scale localisation is forced (BEWIESEN as implication; fail fast)

Theorem 3.3 fixes |Λ| → ∞ but not a → 0. A physical cell contains N_c = (ℓ*/a)⁴ plaquettes.

**Proposition 4.1.** Suppose each plaquette is large with conditional probability ≥ π(a), uniformly in the outside configuration.
Then ν(G_c | ζ) ≤ (1 − π(a))^{N_c/κ}, where κ is the number of plaquettes sharing a link: pick a set of N_c/κ plaquettes with
pairwise disjoint links and condition sequentially.

- If N_c π(a) → ∞, then ν(G_c) → 0. By §1 then ε_{L,c} → 0 and η_loc → 0 **as a → 0**. This is the owner's obstruction, recurring
  in the scale direction.
- For a fixed threshold δ, Gaussian tail and g(a)² ≈ 1/(2b₀ log(1/a)): π(a) ≈ a^{C b₀ δ²}. Since b₀ = 22/(48π²) and δ is bounded on
  SU(2), N_c π(a) → ∞ is the generic case.
- The quantitative exponent is not computed, by owner directive (no constant optimisation).
- The same holds for Bałaban-type thresholds p(g) with e^{−p(g(a))} ≫ a⁴: large fields at the finest scale occur with positive
  density in every physical cell.

**Consequence.** Large-field polymers must be localised in **space and scale**. At scale k:
- the cell is one block of scale k+1, which contains L⁴ blocks of scale k (a fixed number, independent of a);
- G/L is defined by the scale-k effective field with threshold depending on g_k;
- the local escape bound is ε_k ≥ inf_y ν(G_cell^{(k)} | y, ζ) ≥ 1 − L⁴ C e^{−p(g_k)}. This is uniform in a and tends to 1 in the UV,
  because g_k → 0;
- this rests on per-block suppression uniform in the conditioning, Bałaban type, **EXTERN**.

Theorem 3.3 then applies scale by scale with η_loc,k ≥ η > 0, a-uniform in the UV.

**Remaining multiscale obligation (MS, OFFEN).** We need a chain rule that combines the per-scale fibre bounds D^{(k)} ≥ η Var^{(k)}
(the scale-k effective field given the block data at scale k+1) into the scale-ℓ* bound on the full fibre.
- The martingale decomposition Var(f | b_J) = Σ_k E Var(E[f|𝔅_k] | 𝔅_{k+1}) is orthogonal. But D_b is defined with the fine-lattice
  Y, and the components are not energy-orthogonal.
- So T083's inverse-gap lemma does not apply verbatim. A strong-data-processing-type chain rule across scales is needed.

## 5. Bałaban background-field propagators (OBL-8; text not accessible)

- Project Euclid pages for CMP 99 (1985) 389–434 ("Propagators for lattice gauge theories in a background field") and CMP 109 (1987)
  returned empty bodies to the fetcher on 2026-12-03. No theorem-level statement could be read.
- What T086 needs from those papers, stated as the precise interface:
  - (B1) for small-field backgrounds at scale k, the covariant fluctuation propagator decays as C e^{−δ|x−y|/a_k}, uniformly in the
    background and in a; this feeds (AT) and η_G;
  - (B2) per-block large-field suppression uniform in the conditioning; this feeds §4 ε_k.
- Neither is used as proved. **EXTERN**: the owner or another route must supply the PDF.

## 6. Status

| part | status |
|---|---|
| owner η* theorem, d* ≥ η*/(2ℓ*) | BEWIESEN |
| necessary condition ε_L ≤ min(1, ν(G)/ν(L)); global split excluded | BEWIESEN |
| local escape lemma ε_L ≥ inf_{x∈L} S(x,G) | BEWIESEN |
| corridor decoupling + Witsenhausen: D_b ≥ η_loc E Var(·\|Z_C,b), volume-uniform | BEWIESEN |
| physical-size cells: η_loc → 0 as a → 0 (Prop 4.1) ⇒ scale localisation forced | BEWIESEN (implication) |
| per-scale escape ε_k → 1 in the UV | BEDINGT on (B2), EXTERN |
| corridor recovery (AT), uniform in \|Λ\|, a | OFFEN (UV fibre mixing; needs (B1)) |
| multiscale chain rule (MS) | OFFEN |
| nonabelian IR gap m_IR / m_B | OFFEN (core, untouched) |
