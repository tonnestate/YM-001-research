# YM-T141: Explicit constants for the strong-coupling gap of SU(2) Kogut–Susskind

Date: 2026-12-05. Labels BEWIESEN / BEDINGT / WIDERLEGT / OFFEN / EXTERN / ZITAT as in `/root/.claude/CLAUDE.md` ("Wissenschaftliche Methode").
Input: T140 §1–§5, §9. Goal: replace the non-explicit c₁, c₂ of [Y05] Thm 1 with numbers, so that T140-A no longer depends on an unread proof.

## 0. Result

**Satz T141-A (BEDINGT, see §10).** Let Γ be a finite subgraph of Z³ (open boundary), or the periodic torus (Z/L)³ with L ≥ 4. Let 𝒫 be any set of plaquettes whose 4 edges lie in Γ. Set H = κ Σ_e C_e − γ Σ_{p∈𝒫} tr U_p on 𝓗_inv, with κ > 0, γ ∈ R and λ := |γ|/κ. If

  **λ < λ₀ := 5.82 · 10⁻¹¹**,

then H has a unique ground state in 𝓗_inv, and

  **E₁^inv − E₀ ≥ 3κ − C|γ|, with C := 5.15 · 10¹⁰**, uniformly in Γ (and in L ≥ 4).

Precise numbers: C = 4/Φ* and λ₀ = 3Φ*/4, with Φ* = 7.7603·10⁻¹¹ (§6, script output).

**Satz T141-B (full space, same status).** If λ < 2.91·10⁻¹¹, then on 𝓗 (no gauge projection) the ground state is unique and E₁ − E₀ ≥ 3κ/4 − 2.58·10¹⁰ |γ|.

In T140 notation this gives 24c₂ ≤ 5.2·10¹⁰ and c₀ ≥ 5.8·10⁻¹¹. The proof below is self-contained except for one read, standard theorem (Kotecký–Preiss in Ueltschi's measurable form, §1). It does **not** use [Y05] Thm 1, the T140 spectral windows, or the rank-continuity argument.

**The constants are very pessimistic** (§9). The T140 §7.2 guess "c₀ ~ 10⁻³–10⁻⁴" is not reached by this proof. That does not refute the guess; it only shows that this crude counting does not reach it.

## 1. Literature (route 1 of the task)

| Source | Status | Finding |
|---|---|---|
| Yarotsky, J. Math. Phys. 45 (2004) 2134–2152 ("Perturbations of ground states in weakly interacting quantum spin systems") | **EXTERN, not obtained** | Not on arXiv. The arXiv API queries `au:Yarotsky`, `au:Yarotsky_D AND cat:math-ph`, `ti:"ground states" AND au:Yarotsky` and `all:"weakly interacting quantum spin systems"` (2026-12-05) return only math-ph/0411042, math-ph/0412040 and unrelated papers. A publisher copy is not reachable from here. |
| Albanese, CMP 134 (1990) 1–27 | **EXTERN, not obtained** | Predates arXiv. |
| [Y05] Yarotsky, arXiv math-ph/0411042 (= J. Stat. Phys. 118 (2005)) | **ZITAT** (§2 read again) | §2 states: "We will denote by c and ǫ various (generally different in different formulas) positive constants, which do not depend on the volume Λ, though may depend on the interaction range Λ0". The proof sketch is a contraction in a weighted norm with unspecified ε. **No numbers can be extracted from [Y05]**, and route 1 ends there. |
| [U04] D. Ueltschi, "Cluster expansions and correlation functions", Moscow Math. J. 4 (2004) 511–522, arXiv math-ph/0304003 | **ZITAT** (Thm 1 and its proof's ineq. (5) read) | Measurable Kotecký–Preiss criterion; used in §5. |

**[U04] Thm 1, as read.**
- Setting: (𝒜, µ) a measure space with complex µ, |µ|(𝒜) < ∞, and ζ symmetric with |1+ζ| ≤ 1.
- Hypothesis: there is a ≥ 0 with ∫d|µ|(A′)|ζ(A,A′)|e^{a(A′)} ≤ a(A) for all A, and ∫d|µ|e^{a} < ∞.
- Conclusion 1: Z = exp(Σ_n ∫dµ(A₁)…dµ(A_n) ϕ(A₁…A_n)), absolutely convergent.
- Conclusion 2, ineq. (5): Σ_n ∫d|µ|(A₁)…d|µ|(A_n) Σ_i|ζ(A,A_i)| |ϕ| ≤ a(A).

Its derivation from (4) uses hypothesis (3) only at the single object A. So (5) also holds for an external test object A, such as one space-time cell, provided (3) holds for that A.

## 2. Setting and assumptions

Units: κ = 1, so energies are measured in κ. Write H = H₀ + λ′V with:
- H₀ = Σ_e C_e, where C_e is the Casimir j(j+1) on L²(SU(2)) for edge e;
- V = −Σ_p W_p, with W_p = tr U_p (real for SU(2)) and ‖W_p‖ = 2;
- λ′ = γ/κ. Only |λ′| = λ enters.

Assumptions (all used explicitly):
- (A1) Γ is finite, and every vertex has degree ≤ 6 in Γ.
- (A2) Every cycle of Γ has length ≥ 4 (girth ≥ 4). This holds for subgraphs of Z³, which is bipartite, and for tori with L ≥ 4.
- (A3) Each vertex lies in ≤ 12 plaquettes of 𝒫.
- (A4) The cell graph Γ_vert × Z_M (spatial nearest neighbours plus time ±1) has maximal degree D ≤ 8.

Notation:
- Π_e is the projector onto the constants (j = 0) on edge e, and Π_e^⊥ = 1 − Π_e. C_e ≥ 3/4 on Ran Π_e^⊥.
- P_G = ∫T_g dg is the projector onto 𝓗_inv. Π_e, C_e and W_p commute with every T_g.

## 3. Polymer representation of Z_inv(β) = Tr(P_G e^{−βH})

**Step 3.1 (Dyson expansion; BEWIESEN, standard).**
- The expansion is e^{−βH} = Σ_n λ′ⁿ Σ_{p₁…p_n} ∫_{0<s₁<…<s_n<β} e^{−(β−s_n)H₀}W_{p_n}⋯W_{p₁}e^{−s₁H₀} ds.
- It converges in trace norm. By Hölder (Step 4.1) each term has ‖·‖₁ ≤ 2ⁿ Tr e^{−βH₀}, so the series is bounded by Σ_n (2λβ|𝒫|)ⁿ/n! · Tr e^{−βH₀} < ∞.
- Tr e^{−βH₀} = (Σ_j (2j+1)² e^{−βj(j+1)})^{|E|} < ∞.

**Step 3.2 (gauge insertion; BEWIESEN).**
- Every factor commutes with P_G, and P_G² = P_G. So Tr(P_G X₁⋯X_m) = Tr(P_G X₁ P_G X₂ ⋯ P_G X_m).
- Between consecutive insertions, decompose e^{−ΔH₀} = Σ_S Q_S e^{−ΔH₀}, where Q_S = ⊗_{e∈S}Π_e^⊥ ⊗_{e∉S}Π_e (S = the set of excited edges).
- Since T_g acts trivially on Ran Π_e, Q_S P_G = Π_{S^c} ⊗ Π_S^⊥ ⊗_i P_{G,S_i}. Here S_i are the vertex-connected components of S, and P_{G,S_i} integrates g_v only over v ∈ V(S_i).

**Lemma C (closedness; BEWIESEN, same argument as T140 Lemma 3).** Π^⊥_{S_i} P_{G,S_i} = 0 unless every vertex of S_i has S_i-degree ≥ 2.

*Proof.*
- Suppose v has a single S_i-edge e. Then g_v acts only on the V_{j_e} factor of e, with j_e ≥ ½.
- An invariant vector must lie in the trivial isotypic component of that factor, which forces j_e = 0. This is a contradiction. ∎

*Consequence (by A2 and the handshake lemma).* On every inter-insertion interval with non-zero weight, every component of S(s) has |S_i| ≥ 4 and |V(S_i)| ≤ |S_i|.

**Step 3.3 (polymers; BEWIESEN, by hand).**
- A *configuration* consists of the insertions (p_i, s_i), the post-insertion labels Π/Π^⊥ on the 4 edges of p_i, and (on the circle) the labels at one cut time.
- Two space-time elements are *linked* if, at the same instant, their edge sets share a vertex. The elements are excited edge-intervals and insertion plaquettes; an insertion links all 4 edges of its plaquette.
- *Polymers* are the connected components under this linking.
- This relation is coarser than the true dependence:
  - P_G couples only components that share a vertex;
  - W_p couples only the edges of p;
  - Π_e = |1⟩⟨1| has rank 1, so different polymers using one edge at disjoint times factorize through ⟨1|·|1⟩.
- Hence Z_inv(β) = Σ_{compatible families} Π w(Γ), with compatible meaning "not linked". The rearrangement is justified by the absolute convergence in 3.1.

Shape of the weights:
- A non-wrapping polymer has w(Γ) = ⟨1_{E(Γ)}| (time-ordered product of its pieces) |1_{E(Γ)}⟩, which does not depend on β.
- A wrapping polymer (time projection = the whole circle) has w(Γ) = Tr_{E(Γ)}(⋯).

**Step 3.4 (shape of a polymer; BEWIESEN).** Let Γ be a polymer with time hull of length ℓ(Γ) (ℓ = β if wrapping).
- At every non-insertion time in the hull, Γ's own excited set S_Γ(s) is non-empty: otherwise Γ would split at s.
- S_Γ(s) is a union of closed components, so it has ≥ 4 edges (Lemma C).
- Hence **ℓ(Γ) ≤ ¼∫|S_Γ|ds** and **∫|V(S_Γ)| ≤ ∫|S_Γ|**.

## 4. Weight bounds

**Step 4.1 (Hölder; BEWIESEN).** Let x := 2λ and let n(Γ) be the number of insertions. For β ≥ 1:

  |w(Γ)| ≤ xⁿ K^{∫|S_Γ|/β} e^{−(3/4)∫|S_Γ|}, with K := Σ_{j≥½}(2j+1)² e^{−(j(j+1)−3/4)} = 7.5191.

For non-wrapping Γ the bound holds without the K factor.

*Proof.*
- Apply generalized Hölder for Schatten norms, ‖Π A_i‖₁ ≤ Π‖A_i‖_{p_i} with Σ1/p_i = 1.
- Use p = β/Δ for each interval factor of length Δ and p = ∞ for the W's and P_G's.
- ‖Π^⊥ e^{−ΔC}‖_{β/Δ} = τ(β)^{Δ/β}, where τ(β) = Σ_{j≥½}(2j+1)²e^{−βj(j+1)} ≤ K e^{−3β/4} for β ≥ 1. Also ‖Π_e‖_p = 1 and ‖W_p‖ ≤ 2.
- For non-wrapping Γ, use |⟨1|X|1⟩| ≤ ‖X‖ with ‖Π^⊥e^{−ΔC}‖ = e^{−3Δ/4}. ∎

**Step 4.2 (enhanced weights).** Fix a target rate g′ = 3 − 4δ′ with δ′ ∈ (0, 3/4], and set w̃(Γ) := |w(Γ)| e^{g′ℓ(Γ)}. By 3.4 and 4.1:

  w̃(Γ) ≤ xⁿ e^{−δ_β ∫|S_Γ|}, with δ_β := δ′ − (ln K)/β → δ′.

## 5. Counting and the Kotecký–Preiss criterion

**Cells.** Take β ∈ τN and blocks [kτ, (k+1)τ), k ∈ Z_M with M = β/τ. A cell is (v, k), and C(Γ) is the set of cells (v,k) such that v is touched by Γ during block k.

**Step 5.1 (cell count; BEWIESEN).** N(Γ) := |C(Γ)| ≤ ∫|V(S_Γ)|/τ + 4n(Γ) ≤ ∫|S_Γ|/τ + 4n(Γ).

*Proof.*
- Presence of v changes only at insertions on plaquettes p ∋ v.
- So a cell (v,k) is either the block of such an insertion (at most 4 per insertion) or is covered for the whole block, which contributes τ to ∫|V(S)|. ∎

**Step 5.2 (linking ⇒ shared cell; BEWIESEN).** Two linked polymers share a vertex at some instant, hence they share a cell.

**Step 5.3 (lattice animals; BEWIESEN, self-contained).** The cell graph is Z³×Z_M with max degree D = 8. The number of connected cell sets of size N containing a given cell is ≤ (4D)^{N−1} = 32^{N−1}.
- *Proof.* Encode a spanning tree by its depth-first walk: a Dyck word, ≤ 4^{N−1} choices, times D choices for each forward step.
- *Brute-force check* (Z⁴, N ≤ 5): 1, 8, 84, 936, 10810 ≤ 32^{N−1}; this is the script in §12.
- Every polymer has N ≥ 4, from the 4 vertices of its first insertion; a wrapping polymer has N ≥ 4M.

**Step 5.4 (activity per cell set; BEWIESEN).** Fix η ∈ (0,1) and choose τ := ln(1/η)/δ′. Then for every connected cell set C:

  Σ_{Γ: C(Γ)=C} w̃(Γ) ≤ (η E ε_β)^{|C|}, with E := exp(48 τ x η⁻⁴) and ε_β → 1 as β → ∞.

*Proof.*
1. By 5.1, w̃ ≤ xⁿ e^{−δ_β∫|S|} ≤ η^{N}(xη⁻⁴)ⁿ e^{−(δ_β − δ′)∫|S|}.
2. Sum over configurations whose insertion cells lie in C:
   - an insertion (p, block k) is available only if all 4 cells (v,k), v ∈ p, lie in C;
   - the number of such (p,k) is ≤ (12/4)|C| = 3|C| (by A3);
   - each carries time measure τ and 16 post-labels;
   - time ordering gives a factor 1/n!.
   Hence Σ ≤ exp(48τ xη⁻⁴|C|).
3. Wrapping polymers carry two extra factors, both of which tend to 1:
   - the cut labels: put the cut in the block with the fewest cells, giving ≤ M·8^{|C|/M} ≤ (8^{1/M}M^{1/(4M)})^{|C|}, since |C| ≥ 4M;
   - K^{∫|S|/β}, already in δ_β. ∎

**Step 5.5 (KP; BEWIESEN given ZITAT [U04] Thm 1).** Take a(Γ) := α|C(Γ)|.
- By 5.2 and 5.3: Σ_{Γ′≁Γ} w̃(Γ′)e^{a(Γ′)} ≤ |C(Γ)| · Σ_{N≥4} 32^{N−1}(e^{α}ηEε_β)^N.
- This is ≤ a(Γ) iff z⁴/(32(1−z)) ≤ α, where z := 32e^{α}ηEε_β.
- The same inequality makes (3) hold for a single external cell c. So [U04] (5) gives Σ_{X∋c}|φ̃(X)| ≤ α.
- Here φ̃ denotes cluster terms with weights w̃. Also |φ(X)| e^{g′ ext(X)} ≤ |φ̃(X)|, because ext(X) ≤ Σ_iℓ(Γ_i) for a linked cluster.
- The [U04] finiteness conditions hold because Λ and β are finite.

## 6. Constants (empirische Evidenz for the optimisation; the inequality itself is BEWIESEN)

Let z_α ∈ (0,1) solve z⁴ = 32α(1−z), and let F(α) := z_α/(32e^{α}).

The KP condition (with ε_β → 1, strict inequality) holds iff 48τxη⁻⁴ < ln(F(α)/η). With τ = ln(1/η)/δ′ and x = 2λ this is equivalent to

  λ < δ′ Φ(α,η), with Φ(α,η) := η⁴ ln(F(α)/η) / (96 ln(1/η)).

Optimised by grid search (script §12):

| α | η | F(α) | ln(1/η) = τδ′ | Φ* |
|---|---|---|---|---|
| 0.105 | 0.018837 | 0.023828 | 3.9719 | 7.7603·10⁻¹¹ |

Hence δ′ = λ/Φ* works and **gap ≥ g′ = 3 − 4λ/Φ* = 3 − 5.1544·10¹⁰ λ** (κ units). The gap is positive iff **λ < 3Φ*/4 = 5.8202·10⁻¹¹**.

The script also checks the KP inequality numerically at δ′ ∈ {0.01, 0.25, 0.5, 0.75}.

## 7. From the cluster expansion to the gap (BEWIESEN given 5.5)

1. **Non-wrapping clusters.**
   - Their weights do not depend on β, and incompatibility on the circle equals that on the line when the extent is < β.
   - So Σ_{non-wrap} φ = −β e(β), with e(β) := −Σ_{shapes, ext<β} φ.
   - Set e_∞ := −Σ_{all shapes}φ. By 5.5 applied on circles β′ → ∞ and monotone convergence, Σ_{shapes}|φ|e^{g′ext} ≤ α|V|/τ.
   - Hence |β(e(β) − e_∞)| ≤ β e^{−g′β} α|V|/τ.
2. **Wrapping clusters.** They have Σℓ_i ≥ β and contain a cell of block 0, so |Σ_{wrap}φ| ≤ e^{−g′β} α|V|.
3. **Identification of E₀ and uniqueness.**
   - From 1 and 2: log Z_inv(β) + βe_∞ → 0, so Z_inv e^{βe_∞} → 1.
   - On the other hand Z_inv e^{βE₀} = m₀ + Σ_{E_k>E₀} e^{−β(E_k−E₀)} → m₀, by dominated convergence, since Tr e^{−βH} < ∞.
   - Comparing the two limits gives E₀ = e_∞ and **m₀ = 1**: the invariant ground state is unique.
4. **Gap.** e^{−β(E₁^inv−E₀)} ≤ Z_inv e^{βE₀} − 1 = e^{R(β)} − 1, with |R(β)| ≤ α|V|(β/τ+1)e^{−g′β}.
   - Taking log/β and letting β → ∞ (Λ fixed) gives E₁^inv − E₀ ≥ g′.
   - The margins lnK/β and ε_β disappear in the limit.
   - **Only the rate g′ is uniform; |V| enters only the prefactor.** ∎

## 8. Corollaries

- **T141-B (full space).**
  - Drop P_G. Linking by shared vertex is still coarser than the true dependence.
  - Now ℓ ≤ ∫|S| and |V(S)| ≤ 2|S|, so τ = 2ln(1/η)/δ″ and g′ = 3/4 − δ″.
  - Result: E₁ − E₀ ≥ 3/4 − 2λ/Φ* for λ < 3Φ*/8 = 2.91·10⁻¹¹. BEDINGT as for T141-A.
- **Periodic tori.**
  - (A1)–(A4) hold for L ≥ 4, so the T140 OFFEN item "3κ − Cγ on tori" is closed with the same C (BEDINGT as T141-A).
  - For L = 3, girth 3 gives ℓ ≤ ∫|S|/3, so the gap is ≥ 9/4 − O(λ). This is consistent with the T140 refutation for L ≤ 3.
- **Effect on T140.**
  - T140-A/B no longer need [Y05] Thm 1, the spectral windows (T140 §4 step 1) or the rank continuity (steps 2–3).
  - The conclusion of T140-A holds with 24c₂ := 5.16·10¹⁰ and c₀ := 5.82·10⁻¹¹.

## 9. Falsification and checks

**Predictions written before the computation.**
- P1: the method yields some explicit λ₀ > 0 and C < ∞.
- P2: λ₀ ≪ the T140 §7.2 guess 10⁻³–10⁻⁴, because the counting is crude.
- P3: the girth-4 structure of Lemma C carries over and gives rate 3, not 3/4.

**Outcomes:** P1 ✓, P2 ✓ (5.8·10⁻¹¹), P3 ✓ (Step 3.4).

| Check | Result |
|---|---|
| Animal bound 32^{N−1} (5.3) | brute force for N ≤ 5 in Z⁴: holds, with a large margin |
| KP inequality at the optimum | numeric assert at 4 values of δ′: holds |
| K value | 7.5191 (series to j = 40) |
| Counterexample hunt: an insertion leaving some p-edges in Π before and after | weight 0 (Haar ∫U dU = 0); it only weakens the bound, no gap |
| Counterexample hunt: two polymers on one edge at disjoint times | factorize through rank-1 Π; consistent with 3.3 |
| Counterexample hunt: girth < 4 | the bound degrades exactly as T140 predicts (L = 3: 9/4) |
| Consistency with T139 data (κ = 4, γ = ¼, i.e. λ = 1/16) | far outside λ₀; no test possible (no contradiction, no support) |

**Where the bound is lossy, and why the constants are poor.**
- The η⁻⁴ per insertion (Step 5.1 boundary cells).
- The animal entropy 32 per cell; (e(D−1))^{N−1} ≈ 19^{N−1} from the literature would give about 10× better.
- Both come from the time-block coarse-graining. A tree-graph or branching bound with entropy per insertion instead of per cell should give λ₀ = O(10⁻²–10⁻³). That bound is not written: OFFEN.

**Weakest step.** Step 3.3 (the polymer representation of Tr(P_G e^{−βH}) in continuous time, with vertex-linking, wrapping polymers and cut labels), together with its measure-theoretic match to the [U04] hypotheses.
- It is standard in spirit (Borgs–Kotecký–Ueltschi-type Duhamel polymers), but this instance was written by hand and has **not been checked by a fresh-context refuter**.
- The second weakest is the cut-label entropy for wrapping polymers (5.4, item 3). It only affects ε_β → 1, but it was argued, not written out line by line.

**ruled_out.**
- Route 1 (extract c₁, c₂ from Yarotsky/Albanese): the sources are not obtainable here, and [Y05] itself uses unspecified "c, ǫ" (ZITAT §1).
- Per-cell absorption of the boundary loss with η⁻⁸: replaced by the sharper insertion-cell count η⁻⁴ (Step 5.1).

## 10. Verdict

| Claim | Status | Confidence |
|---|---|---|
| Lemma C, Steps 3.1, 3.2, 3.4, 4.1, 5.1–5.4, 7 | BEWIESEN (mine, by hand; refuter pending) | 0.85 |
| Step 3.3 (polymer representation) | BEWIESEN (mine) — **weakest step**, refuter pending | 0.8 |
| KP theorem used in 5.5 | ZITAT [U04] Thm 1, eq. (5) | 0.97 |
| **Satz T141-A**: λ < 5.82·10⁻¹¹ ⇒ invariant gap ≥ 3κ − 5.15·10¹⁰ γ, unique invariant ground state, uniform in Γ and in tori with L ≥ 4 | **BEDINGT** on [U04] Thm 1 and on the pending refuter check of §3–§7 | 0.8 |
| Satz T141-B (full space) | BEDINGT (same) | 0.8 |
| Yarotsky JMP 2004 / Albanese 1990 constants | EXTERN, not obtained | — |
| λ₀ = O(10⁻³) by a sharper (tree-graph) count | OFFEN | — |

*Derivation of the 0.8.*
- Prior 0.6 for a hand-written cluster expansion being correct as stated.
- Likelihood ratio about 3: every sub-step was checked against an explicit counterexample class (§9), and the numeric KP check passed. This gives odds 1.5·3 = 4.5, i.e. ≈ 0.82.
- Residual unknown: a missed dependence in Step 3.3.

**Upgrade path to BEWIESEN.** A fresh-context refuter (`scientific-method:refuter` rubric) reads §3–§7 and the script. If confirmed, T141-A becomes "BEWIESEN modulo ZITAT [U04]", the same footing as any use of Kotecký–Preiss.

## 11. Next steps

1. Refuter run on §3.3, §5.1, §5.4 and §7, with the exact prompt: "find a configuration where linked-by-vertex fails to imply a shared cell, or where Z_inv ≠ Σ_compatible Π w".
2. Optional sharpening (OFFEN): a tree-graph count with entropy per insertion (x·c per unit time absorbed by the decay 3/4 per edge). Target λ₀ ~ 10⁻³.
3. Update T140 §6/§7 to point here; do not edit T140 before step 1.

## 12. Reproduce

```
# sources (fetched 2026-12-05)
curl -sL -o y05.pdf https://arxiv.org/pdf/math-ph/0411042   # sha256 b0f7c876b690f0fdc7730a88100c5b841352ed339369fe57fa9497c53d6019f3
curl -sL -o ue.pdf  https://arxiv.org/pdf/math-ph/0304003   # sha256 2cc3e036af5b2a46afe95acf0b5863fe5c7d31554debb10a2a5cade4122bdbfc
pdftotext -layout y05.pdf - | sed -n 250,262p   # "c and ǫ various ... constants" (no numbers)
pdftotext -layout ue.pdf  - | sed -n 60,102p    # [U04] Thm 1 and ineq. (5)
curl -s 'https://export.arxiv.org/api/query?search_query=au:Yarotsky_D+AND+cat:math-ph&max_results=20' | grep '<title>'
# constants + animal check (Python 3, stdlib only, < 1 min)
cd /root/fruits/research/YM-001/checks && python3 -I ym_t141_explicit_constants.py
#   sha256 11fa71e104796f069d011d4932e1dac6469215003f0ff4fc9ab002ff66ebb026
#   expected: Phi=7.7603e-11  C=4/Phi=5.1544e+10  threshold 3Phi/4=5.8202e-11 ; K=7.5191 ; N<=5 animal checks pass
```

Toolchain: Python 3 (stdlib), pdftotext. Branch master, no commit (per instruction).

## REFUTE (2026-12-05, fresh context): prototype → confirmed after fixes (0.8)
- No fatal defect found. Factorisation via P_G idempotency, the rank-1 Π_e factorisation, vertex-linking and the 4D animal counts are confirmed.
- §5.4 cut labels: re-cutting is a bijection, because the labels at one time t* fix all labels cyclically, so the configuration sets coincide. The factor M is not needed.
- §5.4 gap closed: ∫|S_Γ| ≤ 3τ|C| (degree ≤ 6, so at most 3 edges per vertex-cell). This gives K^{3/M} per cell, absorbed into ε_β → 1.
- Nit: Q_S P_G = Q_S·∏_i P_{G,S_i}.
- Status: BEWIESEN modulo ZITAT [U04] (Ueltschi KP).
