# YM-T077 — Parity Dirichlet form: XOR energy identity, its identity with the centre-flip pencil, cut bound, G₂ control

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, OFFEN, ZITAT, EXTERN BEHAUPTET, heuristic.
Source: owner direction change "kollektive Zustandsübergänge" and the XOR energy identity (2026-12-03), re-derived by
Claude. Referee: pending.
Direction control: §1 is an exact identity. §3 is an upper-bound (counter-witness) tool; under G10 it is not a gap
route. §4 is a rigorous scope restriction (type 2).

## 1. Parity decomposition and energy identity (BEWIESEN; owner, proof by Claude)

**Setting.**
- The flip group C¹ = {±1}^E acts by T_s. Its characters split the gauge-invariant space as ⊕_b H_b, with b = 2j mod 2
  per link. Gauge invariance forces b ∈ Z₁ (cycle space), and Ω is supported on b ∈ B₁ (T074).
- Projectors: P_b = 2^{−|E|}Σ_s(−1)^{⟨b,s⟩}T_s.
- The electric term preserves each H_b. Multiplication by W_p maps H_{b⊕∂p} → H_b.
- Write H = K′ − γΣ_pW_p, with K′ = κΣC_e + γ|P| diagonal in b.

**Ground-state equation by components.** (K′ − E₀)Ω_b = γΣ_p W_pΩ_{b⊕∂p}.

**Identity.** For real c and ψ_c = Σ_b c_bΩ_b, with τ_{b,p} = ⟨Ω_b, W_pΩ_{b⊕∂p}⟩ (real, symmetric under
b ↔ b⊕∂p) and t_{b,p} = γτ_{b,p}:

  ‖ψ_c‖² = Σπ_bc_b², π_b = ‖Ω_b‖²,
  ⟨ψ_c,(H−E₀)ψ_c⟩ = γΣ_{b,p}τ_{b,p}(c_b² − c_bc_{b⊕∂p}) = ½Σ_{b,p}t_{b,p}(c_b − c_{b⊕∂p})².

The owner's formula is confirmed.

**Cut bound (BEWIESEN).** For c = 1_S − π(S), ψ ⊥ Ω and ‖ψ‖² = π(S)(1−π(S)). The energy is the sum of t_{b,p} over
crossing pairs, so

  Δ ≤ Σ_{b∈S, b⊕∂p∉S} t_{b,p} / (π(S)(1−π(S))).

## 2. The parity form is the T075 pencil in Fourier coordinates (BEWIESEN; Claude)

- T_sΩ = Σ_b(−1)^{⟨b,s⟩}Ω_b. The Fourier transform on the finite group C¹/Z¹ ≅ B̂₁ is invertible, so
  span{T_zΩ : z ∈ B²} = span{Ω_b : b ∈ B₁, Ω_b ≠ 0}.
- π_b is the Fourier transform of the Gram function z ↦ ⟨Ω,T_zΩ⟩, which is T075's G.
- τ_{b,p} = ⟨Ω, P_bW_pΩ⟩ is the Fourier transform of s ↦ ⟨Ω, T_s(W_pΩ)⟩.
- So the owner's attack OBL-XOR-ENERGY/CUT lives on exactly the subspace of OBL-XOR (T075 §3). That subspace is
  finite-dimensional per volume and *not* H-invariant (the electric term mixes amplitudes within H_b).

## 3. What the parity form can and cannot give (BEWIESEN as logic)

- **Upper bounds.** Cut bounds and the pencil floor bound Δ from above. A sequence of cuts with normalised crossing
  energy → 0 in physical units would be a rigorous lattice counter-witness. That counts under the acceptance rule if it
  survives a → 0.
- **Lower bounds.** A Cheeger or Poincaré bound for the parity graph (needs t ≥ 0) gives a floor only on
  span{Ω_b}. By G10:
  - this is a Q-compression with Q not commuting with H;
  - the complement is the whole within-sector amplitude space (functions f·Ω_b with non-constant f);
  - the back-reaction QHQ⊥ is the full electric coupling.
- The owner's OBL-COMPLEMENT is therefore not a residual item. It is the complete gap problem inside each parity
  sector. The parity graph controls only the sector-to-sector part.

## 4. G₂ / SO(3) control (BEWIESEN; scope restriction, Claude)

For G with trivial centre (G₂; and SO(3) as a gauge group), there is no flip group: C¹ is trivial, there is one parity
class, the parity graph has a single vertex, and span{Ω_b} = ℂΩ.
- Jaffe–Witten require a gap for every compact simple G, G₂ included (ZITAT, claymath.org problem statement).
- **Consequence:** the XOR/parity mechanism cannot be the universal source of the gap. For SU(2) it can at most give
  counter-witnesses or a centre-specific part of a proof. The universal source must also be present for G₂.
- This answers the owner's OBL-UNIVERSALITY test for this mechanism before any computation.
- The G4/Maxwell analogue is compact U(1) with Z_N ⊂ U(1). That control is left OFFEN.

## 5. Open (registered)

**OBL-XOR-ENERGY (OFFEN).** The sign of τ_{b,p}.
- It is ≥ 0 iff s ↦ ⟨Ω, T_s(W_pΩ)⟩ is positive-definite on the dual group restricted to the relevant classes.
- Not implied by Ω > 0.
- At weak coupling the leading terms are positive (Ω_b ≈ 2^{−·}Ω near the identity), but that is heuristic.
- Planned test: exact diagonalisation on the smallest graph with two coupled cycles (theta graph, three plaquette loops).
  This is discovery only.

**OBL-XOR (T075).** The cut and pencil floor in physical units. This remains the counter-witness search.

**Jaffe–Witten §6 remark** on non-classical variables or dualities, and on flat directions bound by quantisation:
EXTERN BEHAUPTET (not fetched here). The flat-direction example is the Simon mechanism (T075 §5d).

**Owner hypothesis "global incompatibility of admissible transitions"** (analogy to PNP blow-up): heuristic. Not
identified with any PNP object (standing constraint).

## 6. Status

| item | label |
|---|---|
| parity energy identity ½Σt(c_b − c_b′)² | BEWIESEN |
| cut bound Δ ≤ crossing/π(S)(1−π(S)) | BEWIESEN (upper bound) |
| span{Ω_b} = span{T_zΩ}; π, τ Fourier transforms of the T075 pencil | BEWIESEN |
| lower bounds on the parity graph are compressions; OBL-COMPLEMENT = full in-sector gap | BEWIESEN (G10 logic) |
| centre/parity mechanism cannot be universal (G₂, SO(3)) | BEWIESEN |
| OBL-XOR-ENERGY sign of τ | OFFEN |

## 7. Referee corrections (adversarial referee, 2026-12-03)

- **§1 OK.** The identity also holds for complex c, as ½Σt|c_b − c_b′|². The cut bound does not need t ≥ 0.
- **§2 OK, but one sub-claim and its reason are wrong.** The non-invariance of span{Ω_b} was asserted, not proved, and
  its stated reason is wrong: the electric term *preserves* each H_b. Non-invariance comes from W_pΩ_b leaving the
  span. Status: OFFEN; to be shown in the one-plaquette model or at second order in strong coupling.
- **§3 reworded.** H_b is not H-invariant, since W_p leaves it, so "gap problem inside each sector" is wrong. Correct
  form: the complement ⊕_b(H_b ⊖ ℂΩ_b) carries the full problem, coupling included. "Non-constant f" means
  ⟨Ω_b,fΩ_b⟩ = 0; Ω_b has zeros.
- **§3 added (heuristic).** span{T_zΩ} contains only thin, lattice-scale centre flips. At weak coupling, π is close to
  uniform and every cut gives Δ ≲ O(γ) ~ 1/(g²a). That diverges in physical units, so the counter-witness route via
  OBL-XOR is very likely empty as a → 0. This is flagged, not proved.
- **§4.** G₂ is a clean control (trivial centre, simply connected). SO(3) is dropped from the BEWIESEN line: it has the
  same Lie algebra, so it is no independent universality test, and it keeps Z₂ structure (π₁ = Z₂, Mack–Petkova
  monopoles). "Not universal" describes the mechanism; it is no reason to drop it (G9). A centre-specific SU(2) proof
  remains admissible.
- **§5, OBL-XOR-ENERGY, new BEWIESEN facts:**
  - row sums Σ_pτ_{b,p} = γ⁻¹⟨Ω_b,(K′−E₀)Ω_b⟩ > 0, using E₀ < γ|P|;
  - τ > 0 exactly for a single loop.
  - Leading strong- and weak-coupling orders are positive (heuristic).
  - There is no Perron–Frobenius/Bochner argument: s ↦ ⟨Ω,T_sW_pΩ⟩ is not of the form ⟨φ,T_sφ⟩, and SU(2) Weingarten
    signs can be negative.
  - "Not implied by Ω > 0" becomes "not known to follow".
  - The likeliest place for a negative τ is the d = 3 single cube, where a link lies in four plaquettes.
