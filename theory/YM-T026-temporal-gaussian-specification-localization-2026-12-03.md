# YM-T026 — Temporal localisation of the Gaussian specification (Green contraction, KL, information)

Date: 2026-12-03. Labels as before. This is an independent check of the owner's derivation (proposed as
"T025"; T025 holds the first version). It closes the BEDINGT Agmon step of T025 §3.
- The deterministic parts (§1–§3) hold for every A ⪰ 0.
- The probabilistic parts (§4–§6) use the T022 path representation, label BEDINGT technical.
- Notation: P = −∂² + A, q, s(t) = ‖G(t,t)‖. "Good region" means s ≤ S on the relevant interval; it gives
  local coercivity q ≥ (3/(16S²))‖·‖² for functions supported ≥ 4S inside (T025 §2).

## 1. Monotonicity of the Green function — BEWIESEN

- u(t) = G(t,0)e satisfies u″ = Au for t ≠ 0. Hence (|u|²)″ = 2|u′|² + 2uᵀAu ≥ 0, so |u|² is convex on
  each half-line.
- q(u) = eᵀG(0,0)e < ∞ gives ∫|u′|² < ∞, so |u(t)|² = o(|t|).
- A convex o(t) function is non-increasing. So |u|² decreases away from 0.

## 2. Contraction step — BEWIESEN (explicit)

- For χ supported where u is P-harmonic, q(χu) = ∫χ′²|u|². Integrate by parts:
  ∫χ²(|u′|² + uᵀAu) = −∫2χχ′u·u′.
- Take a trapezoid χ: rising on [t, t+a], 1 on [t+a, t+2a], falling on [t+2a, t+3a], inside the good
  region. Monotonicity gives:
  - ∫χ′²|u|² ≤ (2/a)|u(t)|²;
  - ‖χu‖² ≥ a|u(t+2a)|².
- Coercivity then gives |u(t+2a)|² ≤ (32S²/(3a²))|u(t)|².
- With a = 8S: |u(t+16S)|² ≤ |u(t)|²/6. ✓ Owner's constants confirmed. The step can be repeated inside the
  good region, keeping a margin of 4S.

## 3. Dirichlet truncation — BEWIESEN (closes T025 §3)

- Σ^{(L)} is the q-orthogonal projection of u onto H_L = {h vanishing outside (−L, L)}. Hence
  eᵀ(Σ − Σ^{(L)})e = q(u − Π_Lu) ≤ q((1−η)u) = ∫η′²|u|².
  - The identity of §2 applies. At infinity the boundary term vanishes, because (|u|²)′ ≤ 0 tends to 0.
- |u(0)|² = |G(0,0)e|² ≤ S². With about L/(16S) contraction steps:
  ‖Σ − Σ^{(L)}‖ ≤ C S²·6^{−L/(16S)} on {sup_{|τ|≤L} s ≤ S}.
- The owner has prefactor CS; the rate e^{−cL/S} is the same.
- With T025 §4 (S = L^{1/4}): ‖Σ − Σ^{(L)}‖_{L^p} ≤ C_p e^{−c_pL^{3/4}} for every p (path representation).

## 4. Lower bound and relative entropy — BEWIESEN (given the path representation)

- **Lower bound.** Test function h = (1−|t|)_+e: Σ^{(L)} ⪰ I/(2 + ∫_{−1}^{1}‖A‖) for L ≥ 1.
  - ‖A‖ ≤ Σ_{j∼i}|X_j|².
  - By stationarity and T018, the denominator has uniform moments of every order.
- **KL bound.** B = Σ_L^{−1/2}(Σ − Σ_L)Σ_L^{−1/2} ⪰ 0, and KL(γ‖γ_L) = ½(tr B − log det(I+B)) ≤ ¼‖B‖_F²,
  since x − log(1+x) ≤ x²/2 for x ≥ 0.
  - ‖B‖_F ≤ √3(2 + ∫‖A‖)‖Σ − Σ_L‖.
  - Hölder gives E KL ≤ C e^{−cL^{3/4}}. ✓
  - Pinsker gives the total-variation bound.

## 5. Information flow — BEWIESEN (given the path representation)

- Let I be a colour class and W = (W_L, W_ext) the paths of the opposite class.
- Law of X_I(0) given W: Π_i N(0, Σ_i(W)). Here Σ_i^{(L)} is W_L-measurable (Dirichlet window).
- Golden formula: I(X_I(0); W_ext | W_L) = inf_{Q W_L-measurable} E KL(P(·|W) ‖ Q).
- Choose Q = ⊗N(0, Σ_i^{(L)}). KL is additive on products, so I ≤ Σ_{i∈I} E KL_i ≤ C|I|e^{−cL^{3/4}}. ✓

## 6. Consequence for OBL-SCALE — BEWIESEN, with one correction

- |Cov(Y_i, Y_j) − Cov(Y_i^{(L)}, Y_j^{(L)})| ≤ C e^{−cL^{3/4}}, by Cauchy–Schwarz and uniform moments of
  Y = tr Σ.
- **Correction to the owner's step:** a single window L ≍ (log n)^{4/3} does **not** combine with a bound
  of the form e^{aL − bd/L^p}, because the factor e^{aL} is super-polynomial in n.
  - Correct version: choose L per pair, L = d^θ with θ < 1/(1+p).
  - Then |Cov(Y_i, Y_j)| ≤ C e^{a d^θ − b d^{1−pθ}} + C e^{−c d^{3θ/4}}. This is summable, so
    Var(Σ|X_i|²) = O(n).
- The sufficient condition is therefore (OBL-SPACE): |Cov(Y_i^{(L)}, Y_j^{(L)})| ≤ C e^{aL − b d/L^p} for
  all L, d, with fixed a, b, p.
  - Structure: in space, the path measure is a Markov chain of full paths (nearest-neighbour). OBL-SPACE
    is a gap of this spatial transfer operator restricted to window observables.
  - OFFEN. It does not follow automatically from the existence of a transfer operator (owner).
- KL/TV control is **not** an L²-operator contraction. OBL-MIX remains required (owner's remark,
  confirmed).

## 7. Status

| item | status |
|---|---|
| monotonicity of \|G(·,0)e\|², contraction 1/6 per 16S | BEWIESEN (deterministic) |
| Dirichlet truncation e^{−cL/S} | BEWIESEN (deterministic; T025 §3 thereby closed) |
| L^p localisation e^{−cL^{3/4}}, lower bound, KL, mutual information | BEWIESEN, given the T022 path representation (BEDINGT technical) |
| covariance-approximation bound | BEWIESEN |
| OBL-SPACE ⇒ OBL-SCALE (L = d^θ) | BEWIESEN |
| OBL-SPACE | OFFEN |
| OBL-MIX / OBL-ANG / gap | OFFEN |
