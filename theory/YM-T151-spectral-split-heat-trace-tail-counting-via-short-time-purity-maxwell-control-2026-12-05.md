# YM-T151 — Spectral split, heat-trace tail and counting via short-time purity (Maxwell control)

Date: 2026-12-05. Order: "Certified spectral counting and energy nuclearity".

**Correction to T150 §5.** The claim that "states at E ~ 1/a only contribute e^{−ℓ/a} and are harmless" is **withdrawn**, as the owner points out. Their number grows with a → 0, and a single exponentially small weight proves nothing. In the Maxwell control (§3, column t = 2a) the heat trace at a lattice-fixed time grows like M³. Correct label after REFUTE: **the argument is invalid; the statement is OFFEN** for YM. It is not a counterexample: for Maxwell at physical ℓ the high states are in fact harmless (t = 1 column).

## 1. Satz 59 (owner split). BEWIESEN
For ℓ ≥ t0 > 0 and every E* > 0:
  R_exc(ℓ) ≤ Σ_{0<ΔE_i≤E*} e^{−ℓΔE_i} + e^{−(ℓ−t0)E*}·R_exc(t0),  with ΔE_i = E_i − E₀.

*Proof.* For ΔE > E*: e^{−ℓΔE} = e^{−(ℓ−t0)ΔE}e^{−t0ΔE} ≤ e^{−(ℓ−t0)E*}e^{−t0ΔE}. Summing gives at most e^{−(ℓ−t0)E*}R_exc(t0). ∎
- Needs R_exc(t0) < ∞. No unique vacuum is needed if the low sum runs over 0 ≤ ΔE_i ≤ E* for i ≥ 1, so that further vacua are counted there.

## 2. Satz 61 (tail and counting via short-time purity). BEWIESEN
Let f(t) := −ln P(T^t) = 2 ln Z(t) − ln Z(2t) for the same spatial box. By T150 Satz 58:
- (a) ln(1+R_exc(t0)) ≤ f(t0). The tail term in Satz 59 is therefore ≤ e^{−(ℓ−t0)E*}(e^{f(t0)} − 1).
- (b) N(E) := #{i : 0 < ΔE_i ≤ E} ≤ e^{t0E}·R_exc(t0) ≤ e^{t0E}(e^{f(t0)} − 1).

**Reduction.** The whole high-energy part and an a-uniform counting bound need only an **a-uniform finiteness** (not smallness) of the purity defect f(t0) at one physical time t0 < ℓ. (REFUTE: since ln(1+R) ≤ f ≤ 2 ln(1+R), this is the same hypothesis as a-uniform finiteness of R_exc(t0). The gain is finiteness at a shorter time instead of smallness at ℓ, not a weaker type of statement.)
- In f(t0) = 2 ln Z(t0) − ln Z(2t0), the extensive vacuum energy cancels exactly: 2·t0 − 2t0 = 0.
- f(t0) is a difference of box free energies at temperatures 1/t0 and 1/(2t0).

## 3. Maxwell control (Rust `heat_trace_maxwell`)
Setup: free non-compact U(1), torus ℓ = 1, M sites, 2 polarizations, zero modes excluded. Exact Fock formula: ln(1+R_exc(t)) = −2Σ ln(1−e^{−tω_k}).

| M | t = 1 | t = 0.5 | t = 0.25 | t = 2a |
|---|---|---|---|---|
| 4 | 0.0547 | 1.713 | 13.73 | 1.71 |
| 8 | 0.0312 | 1.209 | 17.81 | 17.81 |
| 16 | 0.0273 | 1.028 | 14.03 | 153 |
| 32 | 0.0264 | 0.995 | 12.63 | 1246 |
| 64 | 0.0262 | 0.987 | 12.38 | 9995 |

- At **fixed physical** t, ln(1+R_exc) converges as a → 0. At t = 1 the convergence is O(a²) (differences 8.8e−4, 2.2e−4); the extrapolated value is ≈ 0.0261.
  - At t = 0.25 the sequence is non-monotone. Stefan–Boltzmann 14.0 gives only the right scale; the gap to 12.38 is a finite-size effect.
  - This is evidence. For the free field an a-uniform proof follows easily from sin x ≥ 2x/π.
- **Zero modes.** In the non-compact theory the k = 0 modes have continuous spectrum, so Z = f = ∞. The control therefore covers only the oscillator sector. Compact U(1) adds a-independent flux sectors, which only enlarge R_exc, so the negative control is robust.
- At **lattice-fixed** t = 2a it grows like M³. This confirms the owner's objection: the split is uniform only with a physical t0.
- **Split at ℓ = 1, M = 32** (exact R_exc = 2.678e−2):

| t0 | E* | N(E*) | low | tail bound | sum |
|---|---|---|---|---|---|
| 0.5 | 1.5·2π | 36 | 2.600e−2 | 1.53e−2 | 4.13e−2 |
| 0.5 | 2.5·2π | 526 | 2.676e−2 | 6.6e−4 | 2.742e−2 |
| 0.5 | 3.5·2π | 5554 | 2.678e−2 | 2.9e−5 | 2.681e−2 |
| 0.25 | 2.5·2π | 526 | — | 2.34 | (useless) |

- The tail is tamed only if E*(ℓ − t0) ≳ f(t0) + ln(1/ε).
- The price is the number N(E*) of low states that have to be certified: here 5554 for 0.1% accuracy.
- Satz 61 checked: ln(1+R) ≤ f ≤ 2 ln(1+R) for t0 = 0.25, 0.5, 1. N(2.5·2π) = 526 is ≤ e^{t0E}(e^f − 1) in all three cases.
- **Negative control.** R_exc(ℓ) = 0.027 ≫ 1.1e−3: Maxwell fails the target, consistent with T147.

## 4. What closes the UV part (BEDINGT / OFFEN)
- **Needed:** an a-uniform bound |f(t0)| ≤ C_f for one physical t0 < ℓ, on each bootstrap box.
- **Candidate source:** UV stability of the type e^{−C|Λ|} ≤ Z_a(Λ)·e^{E_a|Λ|} ≤ e^{C|Λ|}. Here the counterterm E_a|Λ| must be **exactly volume-proportional and independent of the box shape**. Then f(t0) ≤ 4C·|box|·t0 uniformly in a (corrected from 3C). Two conditions: C must be **per physical volume**, since with |Λ| counted in lattice sites the bound blows up like a⁻⁴; and the counterterm must be identical for time extents t0 and 2t0 with no surface term.
- This is EXTERN and unread (Bałaban, UV stability, CMP 1987–89). It must be checked against the source before it is used, in particular the counterterm form on tori of different time extent (2t0 vs t0).
- **Secondary source** (source construction, `ymi/repo/provenance.md:1392–1394`). Bałaban, "Large Field Renormalization II", CMP 122 (1989) 355–392, is listed there as "**Conditional** four-dimensional ultraviolet stability". The source's effective-density representation `YM.RG.Rep` (glossary.md:503) carries a vacuum energy v per site, i.e. a volume counterterm. EXTERN at second hand: the condition and the counterterm form are unchecked.
- **Caveat.** A crude C_f forces E* ~ (C_f + 7)/(ℓ − t0). By Satz 61(b) the number of low states to be certified then grows up to e^{t0E* + C_f}. Crude UV constants are therefore not enough; the low sector needs an **explicit** C_f of order 1–10.

## 5. Literature
- **Tong–Albert–McClean–Preskill–Su**, arXiv:2110.06942, Quantum 6, 816 (2022). EXTERN, partly read: abstract and §§1–2 verbatim.
  - They truncate the local electric quantum number at Λ.
  - For LGTs (r = 0) the dynamics bound is Λ = Λ0 + Õ((χT+1) polylog(Nε⁻¹)).
  - The eigenstate bound needs a gap δ. This is known only from §1–2 and a summary; §5 itself is unread.
  - Quote: "we have not studied the approach to the continuum limit".
  - Use: truncation control for the **low-sector** KS computations at fixed a (complements T138/T139). It gives **no** a-uniform bound.
- **Buchholz–Wichmann** (CMP 106, 1986) and **Buchholz–Junglas** (CMP 121, 1989): not read (paywall). EXTERN.
  - Known heuristic link (REFUTE): Buchholz–Wichmann motivate nuclearity by box bounds Tr e^{−βH_V} ≲ e^{cVβ^{−3}}. The link remains heuristic here.
  - Not identified with a global trace bound. Energy nuclearity is a property of **local** maps A ↦ e^{−βH}AΩ in the continuum net, whereas Satz 59/61 need the **global** box trace Tr e^{−t0(H_box−E₀)}.
  - For 4D YM, nuclearity is unproven: it is a target formulation, not a tool.
  - Whether Buchholz–Junglas derive box partition functions from nuclearity is OFFEN until read.

## 6. Status
| Item | Status |
|---|---|
| T150 §5 "high states harmless" | argument invalid (count grows); statement OFFEN for YM |
| Satz 59 split | BEWIESEN |
| Satz 61 tail/counting via f(t0) | BEWIESEN + Maxwell numerics |
| a-uniform f(t0) for YM | OFFEN; BEDINGT on UV stability with volume counterterm (EXTERN, unread) |
| low sector up to E* (gap plus certified counting) | OFFEN = IR problem at level 0 |
| nuclearity ⇒ global trace | not identified; OFFEN |

Reproduce: `cd compute/ym_barrier && cargo build --release --bin heat_trace_maxwell && ./target/release/heat_trace_maxwell` (2026-12-05).

REFUTE 2026-12-05 (fresh context): Satz 59/61 confirmed 0.92 (hypotheses added; reduction is a restatement as finiteness at t0); Maxwell formula 0.9 (zero-mode caveat added); table completed (M = 8 row); 3C→4C with the physical-unit condition; literature labels refined. Verdict: research grade.
