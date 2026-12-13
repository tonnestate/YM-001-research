# YM-T145 — Renormalized finite-volume seed: normalization bookkeeping, uniform reduction of log Q_a to one level-0 inequality (2026-12-05)

Source: OpenAI construction, summary.md Part III, lines 223–455. Read from a local clone in the scratchpad (`ymi/repo`). The construction itself is EXTERN (Lean-claimed; T130 §0).
Quoted facts (ZITAT, summary.md):
- (Z1) ρ_m = exp(v|Λ_m| − βK − L − E)·G relative to Haar (l. 232).
- (Z2) ∫k_β(V,U)dV = 1 exactly, so ∫ρ_m = Z_Wilson at every level. The step needs no small-field assumption (l. 255–256).
- (Z3) The reset produces a new coupling, a new vacuum constant, and subtracts flat values (l. 352–355).
- (Z4) The bare coupling is tuned per (N,p) so that β_{N,p,0} = β̄. There is an analytic family with level-0 coupling β̄+b for |b| < r_*, uniform in N and p (l. 367).
- (Z5) The cluster bound: removing all polymers that meet Y changes log Ξ by ≤ |Y|γ/(1−q), uniformly in volume. Activities are weighted by e^{a·cov_B} (l. 283–290).
- (Z6) The kernel is local (patch radius (J+3)L), and the pull-back window grows by a bounded width per step (l. 248, 294).
- (Z7) The four links that wrap the torus are not integrated in the determinant budget (l. 413).
- (Z8) Fixed-level convergence as N → ∞ (III.12, l. 437–447).

## 1. Normalization bookkeeping (revised after REFUTE, 2026-12-05)

Notation: a is the lattice spacing. The cluster weight of (Z5) is written e^{(κ+δ)cov_B}.

Corrections to the quotes:
- (Z5): the weight is e^{(κ+δ)cov_B}, not e^{a·cov_B}.
- (Z7) does **not** apply. It concerns the terminal cell torus of the chessboard root, not how the RG carries the holonomies of the physical torus. The RG does not treat wrap links separately: on short tori the kernel counts edges with multiplicity (III-1 l.93), and regular activities have zero affine Hessian only when they do not wrap (III-9 l.89).
- **The vacuum constants depend on the volume:** v_x = |Λ|⁻¹ log H_x(1) is computed on the whole torus (III-9 Lemma 4.9). The correction δ is likewise read off over the whole torus.

**Satz 34 (BEWIESEN as algebra).**
- Define ρ̂_m := ρ_m·e^{−v_m|Λ_m|}, the density with its extracted scalars removed.
- With (Z2) and the reset (Z3), iterating gives log Z_a(L) = Σ_{m=0}^{N−1} V_m(L) + log ∫ρ̂_0^{(L)} dU, where V_m(L) is the scalar extracted at reset m.
- Hence log Q_a = log Q̃_0 + Σ_m [V_m(2ℓ) − 16V_m(ℓ)], with Q̃_0 := ∫ρ̂_0^{(2ℓ)} / (∫ρ̂_0^{(ℓ)})^16. Defining it with ρ̂ avoids the double count.

**What cancels.** Nothing cancels exactly except the identity itself.
- Each bracket V_m(2ℓ) − 16V_m(ℓ) is a difference of global quantities. It is small only if v_m, δ_m and the per-level couplings depend on the volume only through wrapping effects.
- The activities of the two tori differ by the global v and δ, by the per-level coupling gaps Δβ_m, and by the global covariance (window law e^{−v r}).
- Retained physical sectors (holonomies, center/flux sectors): they are not extracted by the RG, so they sit in ρ̂_0 and in the remainders. They are not handled separately.

**Hypothesis H-W (wrap locality; OFFEN, to be derived from III-5/III-9).** Run both tori at one common bare coupling. Then, for all levels m and with c independent of a:

  |v_m(2ℓ) − v_m(ℓ)| + |δ_m(2ℓ) − δ_m(ℓ)| + |Δβ_m| ≤ C e^{−c ℓ D_m}.

**Satz 35′ (BEDINGT on H-W and Z5).**
- Under H-W: |Σ_m [V_m(2ℓ) − 16V_m(ℓ)]| ≤ Σ_m 32 (ℓD_m)⁴ C' e^{−c ℓ D_m} =: ε_UV(ℓ).
- This bound is a-uniform: it is dominated by m = 0, and D_m ≥ 3^m.
- The former bound via |b| (shift on the analytic family) is withdrawn. Shifting by b changes every V_m(ℓ) by (ℓD_m)⁴∂_b v_m·b, which gives an a-divergent sum.
- Mapping to the requested certificate log Q_a ≥ log Q̃_cert − 16ε₁ − ε₂: ε₁ and ε₂ are meaningful only as these wrapping remainders. As absolute errors of log Z they would be ~(ℓ/a)⁴.

**Satz 36′ (BEDINGT on H-W, Z4, Z8).**
- Seed condition: there are ℓ (with 4 | ℓ and ℓ ≥ n_min, III-2.2), b₀ > 0 and η > 0 such that

  inf_{|b|≤b₀} log Q̃_0^{(∞)}(ℓ; β̄+b) ≥ log(449/450) + 2ε_UV(ℓ) + η,

  where b₀ covers the spread of the per-volume tunings β_{N,p}.
- Under this condition, Q_a ≥ 449/450 holds at every bare coupling β_{N,p}. By Satz 27 (T143), each Wilson measure at that bare coupling then has transfer gap ≥ ln(1/(62u))/ℓ on all tori (2^jℓ)⁴. This removes the need to transfer the gap between bare couplings.
- The construction's volumes are n_p = 4(M+p+1). They contain 2^jℓ only along the subsequence p_j with n_{p_j} = 2^jℓ, and only if ℓ ≥ 4(M+2).
- T130 Theorem A then applies to limits along subsequences of (p_j). Because uniqueness of the limit is not claimed, these may differ from the published limit along their own subsequence. OFFEN.
- Withdrawn: the extension to coarser levels k > 0. The step bounds only hold in the band [β̂/2, 2β̂].
- Invertibility of the shooting map b ↦ β_bare is not stated in the source. OFFEN.

## 2. Exact positive control (2D; `q2d_exact`, empirical evidence, reproducible, f64 without interval bounds)

2D Wilson on a torus: Z_a(ℓ) = c_0^A Σ_ρ r_ρ(β)^A, with A = (ℓ/a)². The scalar c_0^A cancels exactly in Q_a = Z(2ℓ)/Z(ℓ)⁴. The exact b×b decimation r → r^{b²}, A → A/b² leaves Q_a invariant, so ε₁ = ε₂ = 0.
Bessel ratios by backward continued fraction.

| G | gℓ | log Q_a, n = ℓ/a = 4 / 64 / 1024 | continuum | ≥ log(449/450) = −2.2247e−3 |
|---|---|---|---|---|
| SU(2) | 4 | −4.94e−3 / −9.874e−3 / −9.9031e−3 | −9.9032e−3 | no |
| SU(2) | 4.5 | −7.5e−4 / −2.0044e−3 / −2.01382e−3 | −2.01386e−3 | yes |
| SU(2) | 5 | −9.8e−5 / −3.368e−4 / −3.3925e−4 | −3.3926e−4 | yes |
| U(1) | 4.5 | −8.7e−7 / −3.126e−4 / −3.2048e−4 | −3.2051e−4 | yes |

- Q_a converges like O(a²).
- Every lattice value lies above the continuum value, monotonically in n (empirical evidence; all 60 checked (gℓ, n) pairs). In 2D the seed holds at gℓ ∈ {4.5, 5, 6}, uniformly along the trajectory. Values between these are interpolation.
- 2D is a control of the bookkeeping only. There is no IR problem in 2D (U(1) is also gapped). The decimation invariance is trivial, and neither wrapping clusters nor bare-coupling mismatch are tested.

## 3. Why Q̃_0 is the core (estimate, discovery)
- The level-0 coupling β̄ is "chosen large" (non-explicit).
- One-loop running backwards, Δβ = −κ_G log(scale), with κ_G(SU(2)) = 11·2/(24π²) = 0.0929, reaches β = O(1) only at scale ξ₀ ~ exp((β̄ − O(1))/κ_G) in level-0 units (e.g. β̄ = 10 gives ~e^{100}). The construction's β and Wilson's β_W differ in normalization (Wilson slope 11N²/(12π²) = 0.371 for SU(2)); the thresholds below must be converted (OFFEN).
- For ℓ ≪ ξ₀, Q̃_0 is perturbative. The torus holonomy moduli and electric-flux sectors are light, so u = O(1); compare the gapless control in T143 and the small-box flux energies O(g²/ℓ).
- So the inequality presumably needs ℓ of order a few ξ₀; the factor 3.5 from T143 is a heuristic, not derived here. That is not computable; it requires continuing the exact block steps (Z2, valid for all β) through the crossover β̂ ≫ 1 → β ≲ 6e−3, where T144's strong-coupling seed applies.
- The construction's step bounds hold only in the band β ∈ [β̂/2, 2β̂] with β̂ large. T144's bounds hold only for Wilson-type actions, not effective ones.
- **Precisely what is missing:** step bounds through the crossover for the exact kernel, uniform over the effective activities. OFFEN; not refuted.

## 4. Ledger
- BEWIESEN: Satz 34 (algebra, with ρ̂). BEDINGT: Satz 35′ and 36′ (on H-W and Z4/Z8). Empirical evidence: the 2D control. Withdrawn: exact cancellation of local clusters, the |b| bookkeeping, the Z7 reading, and the extension to levels k > 0.
- OFFEN: H-W; invertibility of the shooting map; the level-0 inequality (finite-volume IR-0, uniform over |b| ≤ b₀); crossover step bounds; explicit constants of the construction (non-explicit by design, chosen in order).
- Probes:
  1. Verify, in units III-9/III-12 or the Lean files `YM/RG/History.lean`, that the vacuum constant v_m is computed from local data only, and how the wrap links are carried (Z7).
  2. Formulate the crossover-step hypothesis H-X: "for the exact kernel at coupling β ∈ [β_s, β̂], the effective activities stay in a norm ball B(β)". Then T144 at level k follows.

## 5. REFUTE (2026-12-05, fresh context): research, 0.8
- Satz 34 confirmed as algebra (0.9).
- Table and Satz 35/36 had real defects: volume-dependent v and δ, the |b| bookkeeping was a-divergent, Z7 was misread, the volume grid is n_p = 4(M+p+1), and there was a gap-transfer issue between bare couplings. All are corrected above (Satz 35′/36′, H-W).
- 2D control reproduced; relabelled as empirical evidence.
- Next probe: III-9/III-12 §4.5 on invertibility of the shooting map and the structure of the volume dependence of v_m, i.e. whether H-W follows from III-5 ("removing polymers meeting Y changes log Ξ by ≤ |Y|γ/(1−q)").

## 6. Probe result: is H-W contained in the construction? (ZITAT, outline/notes/III-9.md)
- **The reset is controlled only up to an extensive error** (l.129):

  |(β'+α)K(V) + L(V) − log(H_x(1)/H_x(V))| ≤ |Λ_m| c_m ε_m,

  with v_x = |Λ_m|⁻¹ log H_x(1) computed on the whole torus (l.138, l.368).
- The size condition is: level-m side ≥ 100(B_m+1) (l.73).
- **Consequence (BEWIESEN, comparison of bounds).** The quantitative statements of the construction only give |V_m(2ℓ) − 16V_m(ℓ)| ≲ 32(ℓD_m)⁴ c_m ε_m. With ε_m ~ β̂_m^{−11/10} and β̂_m ~ κ log D_m, the sum Σ_m (ℓD_m)⁴ ε_m **diverges** as a → 0.
- So the published bounds do not imply an a-uniform ε_UV. H-W is a genuinely new ingredient: wrap-locality of the volume dependence of v_m, δ_m and β_m. The volume dependence would have to be O(e^{−c·side_m}) per site instead of O(ε_m).
- Structurally H-W is plausible: the kernel is local (patch radius (J+3)L), and the polymer expansion (III-5) satisfies the deletion bound |Y|γ/(1−q). Its proof would need the volume-difference structure of H_x(1) and of the two-point readout of δ over the whole torus. Status: Vermutung, OFFEN.
- Shooting: interval shooting by the intermediate value theorem plus "continuity of the inverse of a uniformly increasing family" (l.261, l.288). This makes invertibility of b ↦ β_bare plausible (monotone family), but it is not stated as a lemma. OFFEN.

**Updated conclusion.** The renormalized seed certificate needs two inputs not present in the construction:
- (i) H-W: wrap-locality of the extracted scalars and couplings, as a refinement of the UV error bounds;
- (ii) the a-independent level-0 inequality, which is the finite-volume (IR-0).
Input (i) is a UV statement, plausibly reachable with the existing cluster machinery. Input (ii) is the core.
