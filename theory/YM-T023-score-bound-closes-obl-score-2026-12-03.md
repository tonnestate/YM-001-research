# YM-T023 — OBL-SCORE closed: the score is a conditional expectation of Gaussian scores

Date: 2026-12-03. Labels as before. This is an independent check of the owner's derivation.
Score: s_i = X_i·∇_i log Ω + 3/2 = ½(X_i·∇_i log p + 3), with p = Ω².

## 1. Mixture identity — BEWIESEN

- Let I be an independent set of the chain graph. Examples: the even sites of the open chain or of a
  periodic chain of even length; the colour classes of a 3-colouring.
- Given the paths ω_{∉I}, the sites in I are conditionally independent. X_i(0) ~ N(0, Σ_{i,ω}) (T020 §1),
  and Σ_{i,ω} depends only on the neighbouring paths.
- So p(x_I | x_{∉I}) = ∫ Π_{i∈I} q_i(x_i|ω) P(dω | x_{∉I}). The mixing law does not depend on x_I.
- Hence, for i ∈ I: ∇_i log p(x) = E[∇_i log q_i(x_i|ω) | X(0) = x] (posterior expectation).
- It follows that Σ_{i∈I} w_is_i = E[Σ_{i∈I} w_i s̃_i | X(0)], with s̃_i = ½(3 − X_iᵀΣ_{i,ω}⁻¹X_i).
- Given ω, X_iᵀΣ⁻¹X_i ~ χ²₃ independently. So E[s̃_i|ω] = 0 and Var = 6/4 = 3/2, independent of Σ.

## 2. Bound — BEWIESEN

- By Jensen: ‖Σ_{i∈I} w_is_i‖² ≤ (3/2)Σ_{i∈I}w_i².
- With k colour classes and (Σ_c a_c)² ≤ kΣa_c²: Var(Σw_is_i) ≤ (3/2)k‖w‖².
- Hence χ_s ≤ 3 (open chain; periodic chain of even length) and χ_s ≤ 9/2 (periodic chain of odd length).
- Owner's constants confirmed.

## 3. Limit T → ∞ without path DLR on ℝ — BEWIESEN

- Integration by parts gives E[hS_w] = −½E[Σw_iX_i·∇_ih] for all h ∈ C_c^∞.
- This holds for every μ_T (finite-T path measure with a Gaussian boundary, T020 §1). The structure of 1–2
  holds there exactly, so |E_{μ_T}[hS_w]| ≤ √(χ)‖w‖·‖h‖_{L²(μ_T)}.
- Both sides converge under μ_T ⇀ μ, because h ∈ C_c^∞.
- Duality then gives the bound for μ. This avoids the technical DLR point of T022.

## 4. Consequence: dilation test vectors are not counter-witnesses — BEWIESEN

- Energy: ⟨A_wΩ, K A_wΩ⟩ ≥ 2Σw_i²⟨T_i⟩.
- Heisenberg fibrewise (‖∇ψ‖²‖xψ‖² ≥ (9/4)‖ψ‖⁴ in ℝ³), then Cauchy–Schwarz over the fibres:
  ⟨T_i⟩ ≥ 9/(8E|X_i|²).
- Norm: ‖A_wΩ‖² ≤ 3‖w‖².
- So the Rayleigh quotient of A_wΩ is ≥ 3/(4 sup E|X_i|²) ≥ 7.8·10⁻⁴ (T018: E r² ≤ 952), uniformly in
  n and w.

## 5. Limits of the result

- By T021 §5, bounded score does **not** exclude collective scale modes. The mixture example has
  χ_s ≤ 3/2 and no gap.
- OBL-SCALE (T022, Var(Σ|X_i|²) = O(n)) remains OFFEN.
- The same Jensen argument fails there: Var(E[Σ|X_i|² | ω]) = Var(Σ tr Σ_{i,ω}) is exactly the
  correlation of covariance fluctuations, the core of OBL-TENS-w.
