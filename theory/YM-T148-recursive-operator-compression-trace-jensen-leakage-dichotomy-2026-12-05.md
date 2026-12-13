# YM-T148 — Recursive operator compression: trace-Jensen step, leakage dichotomy (2026-12-05)

Owner proposal: A_{j+1} = W_j*A_jW_j, with Π_j = W_jW_j*, ε_j = 1 − Tr A_{j+1}/Tr A_j, and P(A₀) ≥ P(A_N)Π(1−ε_j)².

## 1. Owner identities checked: BEWIESEN
- **Recursion.** Satz 53(b) with B = Π_jA_jΠ_j gives 1+R = 1/(1−ε_j). W*A_jW and ΠA_jΠ have the same nonzero spectrum, so P(A_j) ≥ P(A_{j+1})(1−ε_j)². Inducting over j gives the owner formula.
- **Leakage.** ε_j = Tr((I−Π)A)/Tr A = ‖(I−Π)A^{1/2}‖²_HS/‖A^{1/2}‖²_HS. ✓
- **Defect.** W*T²W − (W*TW)² = W*T(I−Π)TW ≥ 0 — requires T = T* (true for the reflection-positive transfer matrix). ✓
- **Caveat (owner's own point).** A_j here is the compression of **T^n** itself: spatial reduction only, with all n fine time steps intact. Computing A_N would still need the full fine time evolution.

## 2. Satz 54 (space–time step via trace Jensen). BEWIESEN
**Lemma (trace Jensen).** For an isometry (or contraction with f(0)=0, Hansen–Pedersen) W, X ≥ 0 and convex f on [0,∞): Tr f(W*XW) ≤ Tr W*f(X)W.
*Proof.* Let W*XW = Σμ_k|u_k⟩⟨u_k|. Then μ_k = ⟨Wu_k, X Wu_k⟩. Scalar Jensen with the spectral measure of X in the unit vector Wu_k gives f(μ_k) ≤ ⟨Wu_k, f(X)Wu_k⟩. Summing over k gives the claim. ∎

**Step.** Define T_{j+1} := W_j*T_j^{L}W_j (time blocked by L, space by W_j), with n_{j+1} = n_j/L. Conditions (REFUTE 2026-12-05): T_j ≥ 0, T_j = T_j*, and n_{j+1} ≥ 1 (so t^{n_{j+1}} and t^{2n_{j+1}} are convex; for p < 1 the inequality reverses). Then:
- Tr T_{j+1}^{2n_{j+1}} ≤ Tr W*T_j^{2n_j}W ≤ Tr T_j^{2n_j}, by the lemma with f(t) = t^{2n_{j+1}};
- Tr T_{j+1}^{n_{j+1}} ≤ Tr T_j^{n_j}.

Hence
  P(T_j^{n_j}) ≥ P(T_{j+1}^{n_{j+1}})/(1+R_j)²,  R_j := Tr T_j^{n_j}/Tr T_{j+1}^{n_{j+1}} − 1 ≥ 0,
  P(A₀) ≥ P(T_N^{n_N})·Π_j(1+R_j)^{−2}.

This is the owner recursion for **genuine** space–time RG. It does not require W*T^LW = (W*TW)^L; the defect enters R_j positively. Exact telescoping of the defect:
  W*T^nW − (W*TW)^n = Σ_{k=2}^{n} (W*TW)^{n−k}·W*T(I−Π)T^{k−1}W.
The sum is ≥ 0 in trace by the lemma; the individual terms are not necessarily ≥ 0.

## 3. Satz 55 (leakage dichotomy). BEWIESEN; exactly solvable demo in Rust
**(a) Lower bound on the leakage.**
- λ₀(W*XW) ≤ λ₀(X)·[F + μ(1−F)], where F = ‖ΠΩ‖² (maximal vacuum fidelity of range W) and μ = λ₁/λ₀.
  This is variational: ⟨w,Xw⟩ ≤ λ₀|⟨w,Ω⟩|² + λ₁(1−|⟨w,Ω⟩|²) and |⟨w,Ω⟩|² ≤ F for unit w in range Π.
- With the coarse excitation weight R^{exc}_{j+1} := Tr T_{j+1}^{m}/λ₀(T_{j+1})^{m} − 1 and m = n_{j+1}:
  1 + R_j ≥ [λ₀(T_j^L)/λ₀(T_{j+1})]^{n_{j+1}} / (1 + R^{exc}_{j+1}),
so log(1+R_j) + log(1+R^{exc}_{j+1}) ≥ n_{j+1}·δ_j with δ_j = −log(λ₀(T_{j+1})/λ₀(T_j)^L). δ_j vanishes only if range(W_j) contains the level-j vacuum exactly. For product structures the infidelity adds up per removed mode, which makes R_j **extensive**: ≈ N_j·n_{j+1}·(1−F_mode)(1−q^L) — extensivity holds for product T and product W only.

**Demo** (`compute/ym_barrier/src/bin/compress_leak.rs`): N independent UV modes with T_k = diag(1, e^{−1}), n = ℓ/a = 32.

| 1−F per mode | N | exact −log P(A) | certificate 2 log(1+R) |
|---|---|---|---|
| 1e−3 | 1e6 | 2.5e−8 | 4.0e4 |
| 1e−6 | 1e4 | 2.5e−10 | 0.40 |
| 1e−9 | 1e6 | 2.5e−8 | 4.0e−2 |

- The true purity defect of the UV modes is negligible, e^{−ℓω} each.
- The compression certificate nevertheless fails unless N·n·(1−F) ≲ 10⁻³, i.e. a per-mode vacuum infidelity ≲ 10⁻³·a⁴/ℓ⁴ (with N ~ (ℓ/a)³ and n = ℓ/a).
- **Route dependence (REFUTE):** the demo instantiates Satz 54 with L = 1 (compress every time step). Compressing T^n directly (§1 route) gives 1+R ≈ Π(1+(1−F)) per mode, with no factor n; the a⁴/ℓ⁴ threshold is therefore route-dependent (per-mode infidelity ≲ a³/ℓ³ for the §1 route).
- In interacting YM, non-Gaussianity per mode is ~g(a)⁴ ~ 1/log²(1/a). So Gaussian or perturbative isometries of fixed order fail as a → 0. Isometries would need errors per mode ≤ a⁴. (Vermutung for the YM application; the model is exact.)

**(b) Ratio route with exact cancellation.** Write log[Tr T_j^{m}/Tr T_{j+1}^{m/L}] = m·φ_j + ψ_j(m). Exactly:
  log P(T_j^{n}) − log P(T_{j+1}^{n/L}) = ψ_j(2n) − 2ψ_j(n).
REFUTE: since φ_j is arbitrary, ψ(2n)−2ψ(n) is simply the log-ratio of the two purities; the identity is a tautology with no content by itself. What remains is the non-linearity ψ_j(2n) − 2ψ_j(n). That is a **wrap-locality statement in the time direction**: the dependence of the compressed partition function on the time period beyond the linear term, which is exponentially small in n only if the leakage is local in time.

**Dichotomy (Satz 55).** The operator compression route either
- (a) uses positive one-sided leakage, which needs isometries containing the vacuum with per-mode infidelity ≤ O(a⁴/ℓ⁴) at every level — **stronger** than wrap-locality; or
- (b) uses exact cancellation and leads **exactly** to a time-direction wrap-locality obligation of the T146 type.

**Within isometric/contractive linear compressions it does not bypass the UV wrap-locality obligation** (0.8). (a)/(b) are not exhaustive in general: isospectral Feshbach–Schur/smooth-Feshbach maps (Bach–Fröhlich–Sigal) keep λ₀ exactly with F < 1 and are not covered; conditional expectations/partial traces reverse the recursion; minorants B ≤ A (Satz 53a) not addressed. General verdict 0.5. The identification of (b) with T146 is **Vermutung/analogy**: T_{j+1} = W*T^LW is anisotropic and is not Bałaban's effective action; the hypercubic-symmetry equivalence is withdrawn.

**Positive yield.**
- Satz 54 gives a clean, one-sided recursion that is useful **after** the UV levels. In the IR at level 0 there is no UV mode mass: N is fixed and n₀ = ℓ/a₀ is fixed. There R_j can be small with a strongly correlated W (MERA/PNP compression) and is no longer extensive in a.
- Hence the proposed architecture:
  - UV via ratio route (b) = T146;
  - IR at level 0 via the positive route (a), with Satz 53/54 plus certified compression of T₀ (finite, a-independent).

## 4. Status
| Item | Status |
|---|---|
| owner recursion, leakage identity, defect | BEWIESEN (§1) |
| Satz 54 space–time step (trace Jensen) | BEWIESEN |
| Satz 55(a) bounds | BEWIESEN (with gap μ<1); extensivity only product case; YM magnitudes Vermutung |
| Satz 55(b) | identity tautological; ≡T146 Vermutung |
| bypass of UV wrap-locality | no bypass within isometric/contractive linear compressions (0.8); in general OFFEN (0.5): Feshbach–Schur probe pending |
| level-0 IR via route (a) | OFFEN: construct a gauge-compatible, certifiably compressed W at level 0 |

Bałaban 1989 (CMP 122, doi 10.1007/BF01238433): not read (paywalled; no access in this session). EXTERN, open.

Reproduce: `cd compute/ym_barrier && cargo build --release --bin compress_leak && ./target/release/compress_leak` (2026-12-05).


REFUTE 2026-12-05 (fresh context, agent af45a98194f4afadd): §1 confirmed 0.95; Satz 54 confirmed 0.9 (conditions added); 55(a) prototype 0.75; 55(b) and dichotomy research — corrections applied inline above. Next probe: Feshbach–Schur effective operator for the demo mode.

Addendum 2026-12-05 (T150): the per-mode precision requirement in §3 applies only to certificates that evaluate extensive quantities **separately** (isometric W, or λ₀ and Z computed independently). The Feshbach/vacuum-dominance route of T150 has no leakage term: by Satz 58 it is equivalent within a factor of 2 to −ln P. It is controlled by relative excitation energies, since R_exc = Σ e^{−n(E_i−E₀)}.
