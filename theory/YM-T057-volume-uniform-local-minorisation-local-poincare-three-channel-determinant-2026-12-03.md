# YM-T057 — Volume-uniform local minorisation of the KS vacuum; (LP) uniform in L; three-channel determinant; G4 at fixed a

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, OFFEN, ZITAT, heuristic, analogy. Numerics: floating-point checks of the
three-channel identity (3000 random SU(2) triples; max errors 1e-16), not used as proof.
Source: owner derivations (2026-12-03: volume-uniform minorisation; three-channel determinant), checked by Claude.
Adversarial referee: pending.
Direction control: §1 closes the minorisation gap of T055 §7 at fixed a. §2 closes the (LP)-uniformity gap of T056 §8
at fixed a and fixed block size. §3 thereby decides the G4 question of T056 at fixed a: the mass sits in (AT). §5 is
a new exact local identity. Nothing here gives a lower bound on the gap.

## 1. Volume-uniform minorisation (BEWIESEN; owner)

Setting: KS Hamiltonian on L²(G^E), finite volume, S a finite set of links, ξ the exterior configuration.
- Write H = H_S + H_{S^c} + V_∂, where H_S is the electric Laplacian on S only, H_{S^c} contains the electric terms
  outside S and the plaquettes not touching S, and V_∂ collects **all** plaquettes touching S (including those inside
  S), shifted so that 0 ≤ V_∂ ≤ J_S. J_S = (number of such plaquettes)·(2/(g²a)) depends on S, a, g, not on L.
- Feynman–Kac (Brownian motion on G^E, independent per link): e^{−tJ_S}K_t^{(0)} ≤ K_t ≤ K_t^{(0)} pointwise, with
  K_t^{(0)} = k_t^{⊗S} ⊗ K_t^{S^c} (heat kernels on S, the S^c-dynamics outside).
- Ground state: e^{−tH} is positivity improving on L²(G^E), so the ground state Ω > 0 is unique; it commutes with
  gauge transformations, hence is gauge-invariant and equals the physical vacuum (no projection needed).
- From Ω = e^{tE₀}e^{−tH}Ω and the kernel sandwich, for x, x′ ∈ G^S and the same ξ:
  Ω(x, ξ)/Ω(x′, ξ) ≥ e^{−tJ_S} r(t)^{|S|},  r(t) = min k_t / max k_t > 0.
- Hence, uniformly in ξ and L: e^{−2tJ_S}r^{2|S|} ≤ dν_S(·|ξ)/dHaar ≤ e^{2tJ_S}r^{−2|S|}.
- Identical for compact U(1).

## 2. Local Poincaré uniform in L (BEWIESEN, consequence)

By Holley–Stroock (ZITAT 1987) the conditional block measure ν_S(·|ξ) satisfies a Poincaré inequality with
C_loc(S) ≤ e^{4tJ_S} r(t)^{−4|S|}·C_Haar(S), uniformly in ξ and L. So (LP) of T056 §5 holds **uniformly in L at fixed
a for every fixed finite block S**. This closes the T056 §8 gap ("(LP) uniform in L unproved") in that regime.

**G5 (BEWIESEN as a statement about the bound).** For a physical block of side b, |S| ~ 3(b/a)³ and J_S ~ (b/a)³/g²,
so the bound degenerates like exp(+C(b/a)³/g²) — the same super-exponential loss as the T044 Doeblin bound. Weak
coupling (lattice units): J_S ~ 1/g², and short-time heat-kernel asymptotics on the compact group (ZITAT: explicit
SU(2) character expansion / Varadhan) give r(τ) ≈ e^{−c/τ} at Laplacian time τ = g²t/2. Optimising t gives
ε_{a,g} := e^{−2tJ_S}r^{2|S|} ≥ c·e^{−C|S|/g²}.
Warning (heuristic): the form e^{−C/g²} resembles dimensional transmutation a·m ~ e^{−1/(2b₀g²)}, but C here is a
geometric short-time constant, unrelated to b₀. The resemblance is not evidence.

## 3. G4 decided at fixed a: the mass sits in (AT) (BEDINGT on a ZITAT)

Compact U(1) in 4D at weak coupling is in the Coulomb phase and massless as L → ∞ (ZITAT Guth 1980; Fröhlich–Spencer
1982, Euclidean Villain/Wilson; transfer to the KS Hamiltonian assumed). §2 holds for U(1). If (AT) held uniformly in
L with fixed-size collared blocks, the composition lemma (T056 §5) would give a gap uniform in L at fixed a — a
contradiction. Hence **(AT) uniformly in L fails for Coulomb U(1) at fixed a**, and in T056's decomposition the entire
mass content sits in (AT) = OBL-ATENS. (At physical block size as a → 0, (LP) is also open, §2.)

## 4. Plaquette-span bound unconditional at fixed a (BEWIESEN), still no gap bound

T055 §4 now holds without hypothesis: 𝓔(F) ≥ (3g²ε_{a,g}/8a) Σ_p |c_p|² with ε_{a,g} = e^{−2tJ_S}r(t)^{26}
(13-link edge star; the bound uses the joint star law, implied by the conditional one). Direction unchanged: the
plaquette span is not total, so this gives no lower bound on Δ (T054 §3, T055 §7); a variance upper bound is also
still missing.

## 5. Three-channel determinant (BEWIESEN; owner)

For A, B, C based at the same edge, same orientation, with vectors a, b, c:
- K_e = ¼·Gram(a, b, c), det K_e = (a·(b×c))²/64.
- W(ABC) − W(ACB) = 2a·(b×c) (quaternion product: only the cross term changes sign under B ↔ C).
- Hence **det K_e = [W(ABC) − W(ACB)]²/256**, and with tr K_e ≤ 3/4 (λ₂λ₃ ≤ (tr/2)²):
  **λ_min(K_e) ≥ [W(ABC) − W(ACB)]²/36.**
- Hierarchy (exact, pointwise):
  one channel |∇_eW(A)|² = [1 − W(A²)]/8; two channels det = [1 − W(ABA⁻¹B⁻¹)]/32; three channels
  det = [W(ABC) − W(ACB)]²/256; four or more: rank ≤ 3, pointwise null directions (configuration-dependent, T055).
- G4: on the Cartan subgroup a, b, c are parallel and all determinants vanish.
- Averaged form (as T055 §2): E_ν[c†K_e c] ≥ E_ν[(W(ABC) − W(ACB))²]|c|²/36 for three channels at e.
- RGB / PNP: analogy only (real 3-dimensional Lie algebra, not the ternary colouring kernel; G9).

## 6. Configuration-dependent coefficients (OFFEN)

For F = Σ c_i(U)W_i: ∇F = Σ c_i∇W_i + Σ W_i∇c_i. The second term can add control or cancel; with c_i themselves loop
products this is the multi-loop family required for totality (T054 §7). OFFEN.

## 7. Status

| item | label |
|---|---|
| volume-uniform two-sided minorisation of ν_S(·\|ξ), fixed a (SU(2) and U(1)) | BEWIESEN |
| (LP) uniform in L for fixed finite blocks, fixed a (Holley–Stroock) | BEWIESEN |
| (LP) bound at physical block size degenerates like exp(C(b/a)³/g²) | BEWIESEN (bound) |
| ε_{a,g} ≥ c e^{−C\|S\|/g²}; resemblance to dimensional transmutation | BEWIESEN modulo ZITAT (Varadhan) / heuristic warning |
| (AT) uniformly in L fails for Coulomb U(1) at fixed a; mass sits in (AT) | BEDINGT (Coulomb gaplessness of KS U(1), ZITAT) |
| plaquette-span Dirichlet bound unconditional at fixed a | BEWIESEN (no Δ bound) |
| det K_e = [W(ABC) − W(ACB)]²/256; λ_min ≥ [ΔW]²/36 | BEWIESEN |
| global compatibility of null spaces; c(U) families | OFFEN |
| OBL-ATENS uniform in a, L | OFFEN; mass sits in (AT) only at fixed a — uniformly in a, (LP) is open too (§9) |

## 8. Sharper constant (owner, 2026-12-03; accepted)

The density ratio itself is bounded by sup ρ/inf ρ = sup_{x,x′}(Ω(x,ξ)/Ω(x′,ξ))² ≤ e^{2tJ_B}r(t)^{−2s_B}, and
Holley–Stroock needs exactly this ratio. With the product-Haar Poincaré constant 1/λ_G (tensorisation, independent
of the number of factors): C_loc ≤ (2a/g²)·e^{2tJ_B}/(λ_G r(t)^{2s_B}), uniformly in L and ξ, for SU(2) and compact
U(1). This improves §2 (the square there was not needed). The owner independently flags the same caveat as §3:
masslessness must be established for the KS Hamiltonian U(1) itself, not imported from the isotropic Euclidean theory
without a transfer theorem.

## 9. Referee corrections (adversarial referee, 2026-12-03; accepted)

Nothing WRONG; §1 split, kernel sandwich, uniqueness/gauge invariance of Ω, the ratio and density bounds, §3 logic,
§4 and all of §5 verified step by step.
- **J_S (SU(2)).** With the convention (1/(g²a))(N − Re tr U_p), N − Re tr U_p ∈ [0, 4] for SU(2): each plaquette
  contributes up to 4/(g²a) (2/(g²a) is the U(1) value). Structure unchanged.
- **§2.** Holley–Stroock needs only sup ρ/inf ρ (as in §8, owner). Typo: J_S ~ (b/a)³/(g²a). At the optimum the
  Laplacian time is τ = O(g²), so the short-time regime applies; Varadhan's limit is uniform including the cut point
  −1 (polynomial prefactor absorbed). Label: BEWIESEN modulo ZITAT.
- **Infinite volume.** The bounds pass to every weak-* limit point of finite-dimensional marginals; existence or
  uniqueness of the infinite-volume vacuum and a DLR structure are not shown. §3 needs only finite-volume uniformity.
- **§3 condition, stated sharply:** gap_L(KS compact U(1), g small) → 0 as L → ∞ (BEDINGT; the cited results are
  Euclidean with lattice time).
- **Scope of "mass sits in (AT)".** Only at fixed a. With fixed lattice-size blocks C_loc ~ e^{C|S|/g²} blows up as
  g → 0 against a·m ~ e^{−1/(2b₀g²)}; uniformly in a, (LP) is open as well.
- **T055 §7** remark "ε ~ min Ω² vanishes as L grows" concerned the joint density on G^E, not the conditional law; it
  is superseded by §1 (pointer added in T055).
