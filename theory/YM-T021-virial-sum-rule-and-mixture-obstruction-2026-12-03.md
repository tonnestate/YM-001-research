# YM-T021 — Local virial sum rule, dilation witness criterion, mixture obstruction

Date: 2026-12-03. Labels as before. This is an independent check of the owner's derivation. Chain: open or
periodic, g = 1, K = H − E_0.

## 0. Correction (owner) — accepted

- [H, L_i²] ≠ 0, because V_ij = ½r_i²r_j²(1 − (ω_i·ω_j)²) couples the angular orders ℓ_i.
- Only the parity of ℓ_i is conserved. T019 1.2 states only this and remains correct.
- The suggestion in the T019/T020 chat replies, "centrifugal barrier for ℓ_i ≥ 2, then a scalar radial
  chain", is **WIDERLEGT**: the radial subspace is not H-invariant.

## 1. Sum rule — BEWIESEN under the form-domain condition A_wΩ ∈ Q(H)

The condition is standard for virial arguments with homogeneous potentials. It is not worked out here.

- Setup: A_w = Σ_i w_i(X_i·∇_i + 3/2) is anti-symmetric, and U_t = e^{tA_w} is the owner's dilation.
- U_{−t}HU_t = Σ_i e^{2tw_i}T_i + Σ_{i∼j} e^{−2t(w_i+w_j)}V_ij. This is exact, since V_ij has bidegree
  (2,2).
- Derivative at 0: W_w := H′(0) = [H, A_w], so W_wΩ = K A_wΩ.
- Therefore:
  - ⟨Ω, W_wΩ⟩ = 0 (the local virial theorem; A_wΩ ⊥ Ω, since Ω is real);
  - ⟨W_wΩ, K^{−1}W_wΩ⟩ = ⟨A_wΩ, K A_wΩ⟩ = ½E″(0)-term
    = 2Σw_i²⟨T_i⟩ + 2Σ_{i∼j}(w_i+w_j)²⟨V_ij⟩.
- This agrees with the owner's formula. The derivation here is direct, without second-order perturbation
  theory.

Bound:
- Local virial gives ⟨T_i⟩ = ⟨V_{i−1,i} + V_{i,i+1}⟩ ≤ 2V_*.
- (w_i + w_j)² ≤ 2(w_i² + w_j²).
- Hence ≤ 12V_*‖w‖². ✓
- V_* < ∞:
  - periodic: V_* = E_0/(3n) ≤ 0.4725 (exact, by translation invariance);
  - open: V_* ≤ ½ sup E|X_i|²|X_{i+1}|² < ∞ (T018, crude).
- Spectral consequence: ‖P_{(0,ε]}W_wΩ‖² ≤ ε·12V_*‖w‖². ✓
- Uniform weights w ≡ 1: W = 2(H − 3V), so WΩ = −6V_cΩ, and ⟨V_c, K^{−1}V_c⟩ = 12⟨V⟩/36 = E_0/9. ✓

## 2. What the sum rule says exactly — BEWIESEN

- It is precisely the energy of the dilation test vectors: ⟨A_wΩ, K A_wΩ⟩ ≤ 12V_*‖w‖².
- With the local scores s_i := X_i·∇_i log Ω + 3/2 we have ‖A_wΩ‖² = Var_μ(Σ_i w_i s_i), and
  Δ_n ≤ 12V_*‖w‖² / Var_μ(Σw_is_i).
- **Dilation counter-witness criterion:** the gap closes if
  χ_s(w) := Var_μ(Σw_is_i)/‖w‖² → ∞ for some w-family.
- Conversely, χ_s bounded only excludes this family as a counter-witness. It is not a gap proof.
- The family lies in the fully even, SO(3)-invariant sector, so it is the relevant test family for Δ^{(0)}.

## 3. Owner's mixture counterexample — BEWIESEN

μ = ½N(0,I)^{⊗n} + ½N(0,2I)^{⊗n}, F = (1/n)Σ|X_i|².
- Var F = ½(6/n + 24/n) + (3/2)² = 9/4 + 15/n.
- ½E|∇F|² = 2E F/n = 9/n.
- The quotient is ≤ 4/n.

Hypotheses satisfied:
- flip symmetry;
- SO(3) invariance;
- uniform moments;
- no nematic two-point long-range order (product structure within each component);
- local coercivity: Gaussian components give the oscillator form ½∇*∇ ≅ −½Δ + |x|²/(8s²) − 3/(4s);
  both sides are linear in μ, so mixtures inherit it.

Conclusion: moments, coercivity, symmetry and the absence of nematic long-range order do **not** imply a
gap. The obstruction is a global scale mode (phase coexistence of two widths).
In this example χ_s(1) ~ n, i.e. Var(Σs_i) ~ n². The criterion of 2 detects exactly this mode.

## 4. Status

| item | status |
|---|---|
| [H, L_i²] ≠ 0, radial reduction | WIDERLEGT (owner) |
| virial sum rule, bound 12V_*‖w‖², E_0/9 identity | BEWIESEN (A_wΩ ∈ Q(H) as technical condition) |
| dilation counter-witness criterion χ_s → ∞ | BEWIESEN (as criterion) |
| mixture obstruction | BEWIESEN |
| χ_s(w) bounded for the true Ω | OFFEN — next sharp question |
| even-sector gap (OBL-TENS) | OFFEN |

## 5. Correction (owner, 2026-12-03; see T023)

The claim in §3, "in this example χ_s(1) ~ n, i.e. Var(Σs_i) ~ n²; the criterion of §2 detects exactly
this mode", is **WIDERLEGT**.
- Condition on the mixture component.
- The score is the posterior expectation of the component scores ½(3 − |X_i|²/σ²). These are independent,
  each with variance 3/2.
- Jensen then gives Var(Σw_is_i) ≤ (3/2)‖w‖².
- So the mixture has a bounded score but no gap. The dilation criterion does **not** see this scale mode.
- The mixture obstruction itself (§3: local properties do not imply a gap) remains BEWIESEN.
