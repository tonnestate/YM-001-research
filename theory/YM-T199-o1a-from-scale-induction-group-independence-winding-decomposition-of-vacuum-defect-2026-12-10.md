# YM-T199 — O1a from the T198 induction, group independence, and the exact winding decomposition of V(L)

Date: 2026-12-10. Setting as in T198 (d = 4, Wilson action, lattice units). EXTERN inputs are only (RP) and (TM),
as in T198. Labels: BEWIESEN, BEDINGT, OFFEN, EMPIRISCH.

## 1. O1a along dyadic cubic volumes (Satz 216, BEDINGT on (S0) and (V) holding uniformly in a; owner's derivation, checked)

Assume Satz 215 holds with n_0 = L_0. Then E_1(L_k) ≥ μ. For t ≥ n_k:

    S_{L_k}(t) = Σ_{j≥1} e^{−(t−n_k)E_j} e^{−n_k E_j} ≤ e^{−μ(t−n_k)} S_{L_k}(n_k) ≤ e^{−μt}/32.

With t = n_k = L_k this gives Tr_{Ω⊥} e^{−L_k H_{L_k}} = S_{L_k}(L_k) ≤ e^{−μL_k}/32 → 0.

Physical units: μ = a·m and L_k = L_phys/a. If (S0) and (V) hold with physical m, uniformly in a, then
D(L, L) := sup_a Tr_{Ω⊥} e^{−L H_{a,L}} ≤ e^{−mL}/32 along dyadic L. This is the thermal clause of (O1a).

The second clause of (O1), sup_{a,L} ‖ψ_F‖_Ω < ∞, is **not** covered.

## 2. Group independence (BEWIESEN as a statement about the proofs)

Satz 214, Satz 215 and §1 use only three things:
- reflection positivity of the Wilson action;
- positivity and trace class of the directional transfer matrices;
- elementary inequalities.

Osterwalder–Seiler RP and the Lüscher transfer-matrix construction are formulated for an arbitrary compact
gauge group (EXTERN, as in T190). Hence these statements hold verbatim for every compact simple G.

On this route the covariant block averages Q are not used, so (AVG_G), (IR_Q) and (ρ_fib) are not needed.
(S0) and (V) must still be proved for each G.

## 3. Exact winding decomposition of the vacuum defect (Satz 217)

### Definitions

Each quantity below is the free energy of the excitations of a transfer matrix acting along a compact direction
of length L. Its cross-section is infinite in the remaining directions.

- φ := bulk vacuum energy per 3-volume.
- σ_A(L) := lim_ℓ ℓ^{−3} log(1 + S_{(ℓ,ℓ,ℓ)}(L)). This equals the thermal pressure divided by T, at T = 1/L.
- σ_B(L) := lim_ℓ ℓ^{−2} log(1 + S_{(L,ℓ,ℓ)}(L)).
- σ_C(L) := lim_ℓ ℓ^{−1} log(1 + S_{(L,L,ℓ)}(L)).

All three satisfy σ ≥ 0.

### Identity

Apply Z = λ0^L (1 + S) once for each compact direction:

    E0(L) = L³φ − L²σ_A(L) − Lσ_B(L) − σ_C(L).

Consequently

    V(L) = E0(2L) − 8E0(L) = 4L²(2σ_A(L) − σ_A(2L)) + 2L(4σ_B(L) − σ_B(2L)) + 8σ_C(L) − σ_C(2L),

and therefore

    V(L) ≤ 8 ( L²σ_A(L) + Lσ_B(L) + σ_C(L) ).        (W)

(W) involves only quantities at time length L. No vacuum energy at scales 2L or 4L appears.

### Status of the identity

- BEWIESEN modulo the existence of the free-energy limits and their interchange. These are standard by
  subadditivity for bounded finite-range interactions; the interchange is to be written out.
- EMPIRISCH check on the Gaussian lattice scalar, M = 0.5 and M = 0.2, L = 2…16 (solver/ym_winding_decomp/main.rs,
  results/ym_winding_decomp.txt):
  - the residual of the E0 identity is ≤ 6·10⁻¹⁰ absolute, on E0 values up to 4·10³;
  - (W) is nearly tight: for M = 0.5, V(4) = 0.6431 vs 0.6505, V(8) = 0.05927 vs 0.05941, V(16) = 1.0983·10⁻³ vs
    1.0983·10⁻³.
- The dominant term is σ_C. It decays at rate ≈ M, for example σ_C(8)/σ_C(16) ≈ 60 ≈ e^{0.51·8}.

### Consequence for (V)

Write τ(L) := L²σ_A(L) + Lσ_B(L) + σ_C(L). Then (V) holds as soon as

    τ(L_k) ≤ e^{−2μ n_k} / (2048 n_k).

## 4. RP cannot bound the σ's (Satz 218, BEWIESEN, algebra)

Apply Satz 214(c) in the infinite directions, starting at ℓ_0 = L:

    σ_A(L) ≤ L^{−3} log(1 + S_L(L)) + L^{−2} Σ_{i≥0} 8^{−i−1} V(2^i L).

Inserting this into (W) gives

    8L²σ_A ≤ 8 S_L(L)/L + V(L) + Σ_{i≥1} 8^{−i} V(2^i L).

The coefficient of V(L) is exactly 1, because the chessboard inequality is tight in the bulk. Starting at
ℓ_0 = 2L instead reproduces V(L) through S_{2L}(L), again with coefficient 1. Hence no RP-only closure exists.
An upper bound on the σ's must come from dynamics.

## 5. What has to be estimated: thermal suppression (OFFEN)

σ_A, σ_B and σ_C are thermal free energies at temperature 1/L. The geometries have 0, 1 or 2 additional spatial
directions compactified to L.

Mechanism (EMPIRISCH in the Gaussian; heuristic for SU(2)):
- σ_X(L) ≈ (density of states per unit volume) × e^{−L·E_gap(X)}.
- In SU(2), σ_A(L) is of order T⁴ above the deconfinement temperature (Casimir/gluon-gas regime). It is
  exponentially small only below that temperature.
- Hence physically L_0 > 1/T_c.

Exact remaining dynamical estimates, uniformly in a for L ≥ L_0:
- **(Θ)** τ(L) ≤ e^{−2μL}/(2048 L).
- **(Θ′)** The ingredients of (Θ):
  - a gap ≥ 2μ of the transfer matrices on the cross-sections (∞,∞,∞), (L,∞,∞) and (L,L,∞);
  - a density-of-states bound per unit volume of the form log(1 + S) ≤ Vol·C e^{−2μL}, i.e. no Hagedorn-type
    growth below T = 1/L_0.

The gaps on partially infinite cross-sections are not supplied by Satz 215, which is cubic only.

## 6. Status

| Statement | Status |
|---|---|
| Satz 216: O1a thermal clause along dyadic cubic L, given (S0) and (V) uniformly in a | BEDINGT (proof elementary) |
| ‖ψ_F‖ clause of O1 | OFFEN |
| Satz 214/215/216 for every compact simple G; (AVG_G), (IR_Q), (ρ_fib) not needed on this route | BEWIESEN (RP, TM EXTERN for general G) |
| Satz 217: E0 winding identity, V decomposition, bound (W) | BEWIESEN modulo limit interchange; EMPIRISCH check to 10⁻¹⁰ |
| Satz 218: RP-chessboard bounds on σ are circular (coefficient 1) | BEWIESEN |
| (Θ)/(Θ′) thermal suppression for SU(2), uniformly in a | OFFEN — exact remaining IR estimate |
| (S0), E1′, continuum identification | OFFEN |

THEOREM A: NOT ESTABLISHED.

## Nachtrag 2026-12-10 (T200 + refuter)
Corrections: "dominant term σ_C" → "all three terms comparable, ∝ e^{−ML}"; §2 "not needed" → BEDINGT, modulo "uniform dyadic gap ∧ z_L → 0 ⇒ (UC_m^T)/(M-sep)", not yet written; (Θ′) WIDERLEGT as stated; "L_0 > 1/T_c" heuristic. WIDERLEGT: §4 "no RP-only closure exists" and the row "(Θ)/(Θ′) exact remaining IR estimate" (T200 Satz 220 gives V from (S0′)). Satz 217 identity and Satz 216 stand.
