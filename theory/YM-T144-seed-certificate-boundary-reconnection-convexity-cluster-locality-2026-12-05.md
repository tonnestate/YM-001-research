# YM-T144 — Seed certificate by boundary reconnection: interpolation, convexity, cluster locality (2026-12-05)

Setting: 4D Wilson action S = (β/d_F) Σ_p Re χ_F(U_p) on periodic tori. The goal is log Q(n) ≥ log(449/450), with Q(n) = Z((2n)⁴)/Z(n⁴)^16. With Satz 27 (T143, u' ≤ 62u²) this gives m ≥ ln(1/(62u₀))/n₀ on every torus (2^j n₀)⁴.

## 1. Identical link variables, reconnection

**Satz 29 (BEWIESEN).**
- Cut the (2n)⁴ torus at x_i ≡ n−½ (mod n) for i = 1..4. Sites, links and plaquettes are then in bijection with those of 16 disjoint n⁴ tori: a link (s, i) with s_i ≡ n−1 ends at s+e_i in the connected wiring and at s+e_i−n e_i, its own block, in the disconnected wiring.
- Plaquettes that do not cross a cut are identical in both wirings (S_bulk). The crossing plaquettes are counted by N_b = 6(2n)⁴(1−(1−1/n)²) = 96(2n³−n²).
- They enter as A_0 (block-periodic wiring) and A_1 (connected wiring), with S_t = S_bulk + (1−t)A_0 + tA_1.
- Then Z_0 = Z(n⁴)^16 and Z_1 = Z((2n)⁴), and

  log Q = ∫₀¹ ⟨A_1 − A_0⟩_t dt,  (log Z)''(t) = Var_t(A_1−A_0) ≥ 0,  Q = ⟨e^{A_1−A_0}⟩_0 (exact).

  (β is absorbed into A, as in the user's notation β∫⟨A_1−A_0⟩.)

**Satz 30 (BEWIESEN): ⟨A_1⟩_0 = 0 for n ≥ 2 and any compact G with nontrivial irreducible F.**
- Under t = 0 the 16 blocks are independent and each is gauge invariant at its own sites.
- A connected-wiring plaquette decomposes into open link strings lying in different blocks (up to 3 blocks at corners: B(s), B(s+e_i), B(s+e_j)).
- Each string has distinct endpoints when n ≥ 2. Haar averaging the gauge transformation at one endpoint gives ∫ρ_F(g)dg = 0. ∎
- Convexity therefore gives the tangent certificate

  log Q ≥ −⟨A_0⟩_0 = −β N_b w_n(β),  where w_n = ⟨(1/d_F)Re χ_F(U_p)⟩ on n⁴ at the wrap plaquettes.

**Satz 31 (BEWIESEN; corrected after REFUTE): optimality of the tangent under convexity alone.**
- If only f(0), f'(0) and f'' ≥ 0 are known, the best lower bound for f(1)−f(0) is f'(0). If f' is known on [0,t₀], the best convex bound is ∫₀^{t₀}f' + (1−t₀)f'(t₀).
  - Proof: the function equal to f(0)+f'(0)t on [0,1] is convex and attains it.
- Any improvement needs exact f'(t_k) at interior points. The left Riemann sum Σ f'(t_k)Δt_k is a rigorous lower bound, with error ≤ (f'(1)−f'(0))·max Δt.
- At weak coupling f'(1)−f'(0) ≈ 2βN_b w = O(β n³). So the number of exact expectations required grows like βn³/10⁻³.

**Satz 32 (BEWIESEN): rigorous plaquette bound.**
- SU(2), 4D (6 staples per link): conditional on all other links, U_l has density ∝ e^{(βr/2)tr(U_l V)}, where M = Σ staples = rV, V ∈ SU(2), 0 ≤ r ≤ 6.
- Hence E[U_l | rest] = (I₂(βr)/I₁(βr)) V⁻¹. Then |w| ≤ I₂(6β)/I₁(6β) ≤ 6β/4 = 1.5β (using I_{ν+1}/I_ν ≤ x/(2ν+2)).
- General G: |w| ≤ (e^{6β}−1)e^{6β}. This follows from the Haar mean of (1/d)Re χ_F(US) being 0 and bounding the tilt.
- Result: log Q ≥ −1.5β²N_b for SU(2).

## 2. Cancellation of the unchanged bulk and surface: cluster locality

**Satz 33 (BEDINGT on Kotecký–Preiss, read in Ueltschi's form via T141 [U04]).**
- Character expansion: e^{(β/2)tr U} = c_0 Σ_j d_j a_j χ_j(U), with a_j = I_{2j+1}(β)/I_1(β) ≤ (β/2)^{2j}/(2j+1)!.
- Polymers are link-connected plaquette sets X with all reps j ≥ ½. They satisfy |w(X)| ≤ ε^{|X|} with ε = Σ_j(2j+1)²a_j ≤ y e^y + e^y − 1 (y = β/2).
- Hard-core interaction = sharing a link. Link-adjacency degree D = 20; non-vanishing polymers have |X| ≥ 6 for n ≥ 3. On n = 2 a plane 2-torus has |X| = 4, which does not affect the certified rows (n₀ ≥ 10). Connected sets of size N through p number ≤ (eD)^N.
- If r⁶/(1−r) ≤ a/21 with r = eDε e^{a+b}, then Σ_{C∋p, |C|≥k} |φ(C)| ≤ a e^{−bk}.
- Locality: clusters of total size < n do not wrap the n⁴ torus. Under the 16-to-1 covering map, each such cluster on n⁴ has exactly 16 lifts in (2n)⁴. The 16 copies therefore contain them exactly as often as (2n)⁴, with equal Ursell weights. So they cancel exactly, bulk and surface alike.
- Hence |log Q| ≤ (N_p((2n)⁴) + 16N_p(n⁴))·a e^{−bn} = 192 n⁴ a e^{−bn}.
- This is the algebraic cancellation the user asked for. The remainder is controlled by the wrapping clusters only.

## 3. Certified computations (`seed_cert`; f64 with a 1e−12 outward factor, closed-form Bessel bounds)

Target: |log Q| ≤ log(450/449) = 2.2247e−3.

| certificate | n₀ | β range certified | lattice mass bound m ≥ (example) |
|---|---|---|---|
| tangent (Satz 30+32) | 2 | β ≤ 1.1346e−3 | 1.684 at β = 5.7e−4 |
| tangent | 4 | β ≤ 3.714e−4 | 0.842 |
| tangent | 8 | β ≤ 1.269e−4 | 0.421 |
| cluster (Satz 33) | 10 | β = 1e−3 | 0.222 |
| cluster | 32 | β = 3e−3 | 0.089 |
| cluster | 126 | β = 5e−3 | 0.016 |
| cluster | — | β = 6e−3 | no n₀ ≤ 398 found (KP itself feasible up to β ≈ 6.36e−3) |

- **Korollar (BEWIESEN for the tangent rows; BEDINGT on KP for the cluster rows).** For 4D SU(2) Wilson theory with β ≤ 1.13e−3, every torus (2^{j+1})⁴ has transfer-matrix gap ≥ ln(1/(62u₀))/2 > 0, uniformly in j. With KP (BEDINGT) it extends to β ≤ 5e−3 (n₀ = 126). Both statements depend on T143 Satz 27.
- This is a closed, certified seed. It lies only at extreme strong coupling, so it is new in method (volume uniformity from two partition-function ratios) but not in content (Osterwalder–Seiler).
- Remark (not a control): Satz 30/32 hold for U(1) as well. The certificate already fails about 1000× below the Coulomb transition, so it does not discriminate.

## 4. Continuum scaling of the certificate

- **Tangent.** At weak coupling w → 1 − O(1/β), so the bound behaves like −β·192(ℓ/a)³ → −∞ as a → 0. It is useless outside β ≈ 10⁻³. This is a defect of the estimate, not of the theory. Vermutung (heuristic): the true −log Q ~ (volume prefactor)·e^{−mℓ}.
- **Cluster.** It needs ε(β)·eD·e^{a+b} < 1, i.e. β < β_KP ≈ 6.36e−3 with this crude counting. The scaling region of SU(2) is β ≈ 2.3–3, a factor of ~500 away. Discovery (unsupported): sharper counting (closed surfaces, |C| ≥ 4n for wrapping clusters) presumably gains much less than a factor of 500. Probe: recount Satz 33 with wrapping clusters of size ≥ 4n and recompute β_max(n₀).
- **Riemann-sum route (Satz 31).** With exact f'(t_k), the number of points required is ≳ 2βN_b/10⁻³ ≈ 4·10⁵·β(ℓ/a)³. Each point is a 4D expectation value, which is not certifiable at weak coupling.
- **Conclusion.** With the tools of this programme the seed condition is now closed at strong coupling. At weak coupling it requires a convergent expansion that works on scales ℓ√σ ≈ 3.5, i.e. a multiscale (Balaban-type) control of exactly the cancellation in Satz 33: wrapping clusters at scale ℓ, with all local clusters removed scale by scale.
- What is missing is precise: a polymer representation of log Q at weak coupling with activity decaying in units of ℓ, uniform in a. OFFEN, and not refuted.

## 5. Ledger
- BEWIESEN: Satz 29–32 and the tangent-seed corollary. BEDINGT: Satz 33 and the cluster seeds (KP).
- ruled_out (as certificates, not as a route to the theorem): the first-order tangent and any single-scale convexity bound in the continuum limit (Satz 31 + §4).
- OFFEN: a multiscale cluster representation of log Q; |C| ≥ 4n counting.
- Next probe: sharpen Satz 33 to closed-surface counting with wrapping length ≥ 4n, and compare the certified β_max(n₀) with the strong-coupling series estimate of log Q.

## 6. REFUTE (2026-12-05, fresh context)
Verdicts:
- Satz 29 confirmed (0.95); 30 confirmed (0.92); 31 prototype, corrected above (0.8); 32 confirmed (0.9); 33 BEDINGT (0.75).
- Code confirmed (0.85); not formally interval-rigorous, because libm is not correctly rounded.
- §3–4: research (0.6), corrections applied.

No kills. The tangent seed survives (n₀ = 2, β ≤ 1.1346e−3), conditional on T143 Satz 27.

## 7. Sharpened locality (Satz 33′, BEDINGT on KP; own argument, refuter check pending)

**Claim: a non-cancelling cluster has |C| ≥ 4n (n ≥ 3).**
- A cluster whose support does not map injectively mod n spans ≥ n in some direction i, so it crosses n consecutive slices x_i = c+½.
- Each polymer covers each of its links ≥ 2 times. Its crossing links (direction i, at one slice) form a graph whose edges are its crossing plaquettes (each contains exactly 2 crossing links) and in which every vertex has degree ≥ 2.
- Such a graph contains a cycle. The transverse lattice has girth 4 for transverse side ≥ 3, so every crossed slice contributes ≥ 4 plaquettes.
- Hence |log Q| ≤ 192 n⁴ a e^{−4bn}.

**Results (`SHARP=1 seed_cert`):**

| β | n₀ | bound on \|log Q\| | m ≥ (lattice units) |
|---|---|---|---|
| 1e−3 | 4 | 8.2e−10 | 4.20 |
| 2e−3 | 4 | 5.4e−5 | 1.43 |
| 3e−3 | 6 | 4.7e−4 | 0.588 |
| 4e−3 | 12 | 1.6e−4 | 0.386 |
| 5e−3 | 26 | 5.6e−4 | 0.129 |
| 6e−3 | 146 | 2.0e−3 | 0.0145 |
| 6.3e−3 | — | KP radius reached | — |

- n₀ shrinks a lot, but the β radius stays capped by the KP condition (≈ 6.36e−3).
- Remaining slack in the activity and count:
  - |∫Πχ| ≤ Π d_j is lossy by roughly Π d_j^{−1/2} per link;
  - eD = 54 is well above the real growth constant of 4D plaquette animals.
- Discovery (unverified estimate): together these two would gain at most a factor of about 10–20 in β, giving β ≲ 0.1, still ≥ 20× below the scaling region (β ≈ 2.3).
- Probe: exact closed-surface activity (6j/recoupling, as in the T139 ks_graph machinery) plus an animal count via transfer-matrix enumeration.
- The weak-coupling seed thus remains bound to a multiscale representation (§4). OFFEN.
