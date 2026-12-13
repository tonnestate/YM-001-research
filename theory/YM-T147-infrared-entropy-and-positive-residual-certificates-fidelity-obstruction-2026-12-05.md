# YM-T147 — IR certificate: entropy route, positive residual route, fidelity obstruction (2026-12-05)

Context:
- T143 Satz 24: P_i = Z(D_i x)/Z(x)² = Tr ρ_i², with ρ_i = T^n/Tr T^n and the transfer matrix in direction i.
- Q = P₁⁸P₂⁴P₃²P₄. Target: −log Q ≤ log(450/449) = 2.2247e−3.
- Owner proposals (2026-12-05): (A) an entropy certificate; (B) a positive residual R with nested projectors.

## 1. Satz 47 (entropy route). BEWIESEN.
**Claim.** −log P_i ≤ S(ρ_i), hence −log Q ≤ 8S₁ + 4S₂ + 2S₃ + S₄. Sufficient condition: S_i ≤ 2.2247e−3/15 = 1.4831e−4.

**Proof.** −log Tr ρ² is the Rényi-2 entropy, and Rényi entropies decrease in the order. ∎

**Strength.** S ≥ −log P **always**, so the entropy route is strictly harder than the purity condition itself. If e^{−ℓΔ} dominates, S ≈ (ℓΔ + 1)e^{−ℓΔ} while −log P ≈ 2e^{−ℓΔ}. The loss factor is (ℓΔ+1)/2 ≈ 7 at the threshold.

Model evidence (§6): the entropy route needs √σℓ ≥ 3.85, the residual route ≥ 3.48. Giusti–Pepe measure the entropy **numerically** (EXTERN, see source check). That gives no rigorous upper bound.

## 2. Satz 48 (positive residual, owner formula). BEWIESEN, and sharp.
**Claim.** For A ≥ 0 trace class, v normalized, and R(v) = Tr[(I − |v⟩⟨v|)A]/⟨v,Av⟩:
  Tr A²/(Tr A)² ≥ (1+R)^{−2}.
Hence Q ≥ [(1+R₁)¹⁶(1+R₂)⁸(1+R₃)⁴(1+R₄)²]^{−1}. With log(1+R) ≤ R the sufficient condition is R_i ≤ 2.2247e−3/30 = 7.4157e−5.

**Proof.**
- Tr A = ⟨v,Av⟩(1+R).
- Tr A² ≥ ⟨v,A²v⟩ ≥ ⟨v,Av⟩² by Cauchy–Schwarz. ∎

**Sharpness.** For v = Ω, the ground state of A, write μ_k = λ_k/λ₀ (k ≥ 1). Then R = Σμ_k and
  −log P = 2 log(1+R) − log(1 + Σμ_k²).
The loss is second order, so the residual route is **equivalent** to the original condition up to O(R²). It is a reformulation with a positivity structure, **not a weakening**.

## 3. Satz 49 (fidelity obstruction). BEWIESEN; free-field validation in Rust.
**Claim.** Let F = |⟨v,Ω⟩|² and μ = λ₁/λ₀ < 1. Then
  R(v) ≥ (1−F)(1−μ) / (F + μ(1−F)).
Exact inversion: R(v) ≤ r ⇒ F ≥ 1 − r/((1+r)(1−μ)). For a degenerate ground state or μ → 1 (SU(2) flux sectors in a small box) the bound is vacuous, but not false.

**Proof.**
- ⟨v,Av⟩ = Σλ_k|c_k|² ≤ λ₀F + λ₁(1−F).
- Tr A ≥ λ₀.
- Then R ≥ λ₀/(λ₀F + λ₁(1−F)) − 1. ∎

**Validation** (`compute/ym_barrier/src/bin/vac_fidelity.rs`; empirical evidence for Yang–Mills, exact computation for the free field).
- Setup: free scalar, fixed physical mℓ = 4, lattice n³ = (ℓ/a)³. The best product Gaussian has fidelity log F = −0.0096·(ℓ/a)³ with a constant per-site loss: −3.9e−2 at n = 2, −4.07 at n = 8, −2506 at n = 64.
- Consequence: R(v) ≥ 53.6 = 1/μ − 1 already from n = 16. The certificate fails by a factor 7e5.
- ~~every trial state of fixed complexity has F → 0~~ **Withdrawn (REFUTE + owner).** Shown only for **ultralocal, translation-invariant product Gaussians**. Counterexample to the general claim: the correlated Gaussian with kernel √(−Δ+m′²), m′ℓ = 2, has F ≈ 0.91 independent of a (refuter, scratch f.py), and the free vacuum is itself a fixed-complexity Gaussian. Also, the per-site values given above (−3.9e−2 … −2506) are **total** log F; per site the value drifts from −4.9e−3 to −9.6e−3.

**Consequence for the route (heuristic / Vermutung, not BEWIESEN; corrected after REFUTE).**
- A uniformly certifiable residual requires v with vacuum fidelity 1 − O(10⁻⁴) on (ℓ/a)³ degrees of freedom. That is a state carrying the full UV structure.
- The natural choice v = T^{n′}φ/‖·‖ gives R = Z_per(x)·⟨φ,T^{2n′}φ⟩/⟨φ,T^{n+2n′}φ⟩ − 1. This is again a ratio of partition functions with extensive cancellation: **the original problem with open boundaries**.
- The residual route therefore does not decouple IR from UV. It inherits the T145/T146 machinery: UV wrap-locality plus the level-0 IR inequality.
- Positive part: inside the RG framework v can be chosen as the **level-0 vacuum** of the effective action (after T145 Satz 34). Then R refers only to the finite level-0 problem. This is where Satz 48 + nested projectors make sense (§4).

## 4. Nested projectors: physical decomposition (exact identity; bounds OFFEN)
- Exact positive decomposition by 't Hooft electric flux e ∈ Z₂³ (centre of SU(2)) and by momentum:
  Tr A = Σ_e Z_e,  Z_e = 2^{−3} Σ_m (−1)^{e·m} Z[twist m].
  Each Z_e ≥ 0, because Z_e is a projector trace with a Gauss-law-compatible projection.
- Hence R(Ω) = Σ_{e≠0} Z_e/λ₀ + R_{e=0}:
  - flux sectors e ≠ 0 are torelons; they need **upper bounds on electric-flux free energies**, a confinement-type input;
  - the e = 0 sector contains glueballs and momentum states.
- Status: the identity is EXTERN ('t Hooft, Tomboulis–Yaffe; not read, memory only). Upper bounds on Z_e/Z₀ at weak coupling are OFFEN, and this is the actual IR core.
- No mass gap or spectrum is assumed. These upper bounds are exactly the statements that would have to be proved.

## 5. Maxwell negative control (BEDINGT: non-compact U(1) with regularized zero mode; compact U(1) is non-Gaussian)
- Exact oscillator purity: P ≤ Π_k (1−q_k)/(1+q_k), with q_k = e^{−2π|n|/b}, 2 polarizations. Zero-mode and flux sectors only lower P further (purity of a tensor product).
- `ir_residual`: −log P₁ ≥ 5.22e−2, −log P₂ ≥ 0.430, −log P₃ ≥ 1.014, −log P₄ ≥ 1.943. In total −log Q ≥ 6.11 = 2746× the target.
- This is scale-invariant, so it holds **for every ℓ and every a**. The certificate correctly fails without a gap. ✓

## 6. SU(2) spectral model. EVIDENCE ONLY, not a bound.
- Inputs: literature values from memory, **EXTERN, not read**: m₀₊₊/√σ = 3.78, m₂₊₊/√σ = 5.45 (multiplicity 5). Torelons from the Nambu–Goto ground state E = σL√(1 − π/(3σL²)). Momentum states included; multi-particle states neglected.
- Geometries: time extent ℓ; spatial boxes (1,1,1), (2,1,1), (2,2,1), (2,2,2)·ℓ.
- `ir_residual`: residual route 2Σw_iR_i ≤ target from √σℓ ≥ 3.48; entropy route from √σℓ ≥ 3.85. P₁/P₂ torelons dominate.
- This is consistent with T144's estimate of 3.3–3.5. For SU(2) it corresponds to ℓ ≈ 1.6 fm (with √σ ≈ 440 MeV, EXTERN).

## 7. Verdict (calibrated)
| Hypothesis | Verdict | Confidence |
|---|---|---|
| H1: the entropy route weakens the IR obligation | FALSIFIED (it is strictly harder, Satz 47) | 0.95 |
| H2: the residual route with an explicit trial state certifies R ≤ 7.4e−5 uniformly in a | FALSIFIED for trial states of fixed complexity (Satz 49 + free-field computation); research route for the RG level-0 vacuum | 0.9 |
| H3: the flux/momentum decomposition yields independently certifiable pieces | INCONCLUSIVE; missing: upper bounds on Z_e/Z₀ at weak coupling | — |

Reproduce:
```
cd compute/ym_barrier
cargo build --release --bin ir_residual --bin vac_fidelity
./target/release/ir_residual
./target/release/vac_fidelity
```
Toolchain: rustc stable (~/.cargo/bin). Date 2026-12-05.

## 8. Prior-art check (agent, 2026-12-05; status per source)

| Source | Status | Usable? |
|---|---|---|
| anaxia-research/4Y-M (commit 0047c1b, cloned to scratchpad) | Lean code read by the agent: no sorry, standard axioms. **StarCert.lean proves only rational arithmetic plus an implication.** The physics inputs X ≤ ψ and ψ ≤ starBound are **hypotheses**, not proved. Convention: b = β_W in e^{−β_W Σ(1−½Tr U_p)}; range b ≤ 1/3 (strong coupling). "8.39e12" is the lattice size 2024³×1012, not a computation. | Template only; no weak-coupling content |
| Preprints 202611.1282 (companion to 4Y-M) | not read (403). Per README: the gap is conditional on the pressure bound (P), which is open beyond β_W = 0.3626 | no |
| arXiv 2611.11534 (Mihajlovic) | finite-box gap Δ ≥ …(π/16)^{3L³}e^{−48πL³/s}, **not uniform** in L or a; certified interval log(λ₀/λ₁) ∈ [2.27103, 2.27226] at β_W = 0.354 (one site) | no |
| arXiv 2611.39042 (Shen) | exists: anisotropic 3D gap at semi-strong coupling | no (not isotropic 4D) |
| arXiv 2603.17856 | SDP bounds for MPS | method idea |
| hexagonmath 2610.00341v7 | earlier version of 4Y-M | no |
| arXiv 1511.03710, JHEP07(2015)143 | Monte Carlo (EMPIRICAL) | no |
| arXiv 0805.1163 | strong-coupling series, no proven radius | no |
| arXiv 2612.06189 (Meurice) | full text read: roadmap with no theorems | no |

**Result: there is no rigorous bound at fixed physical volume that is uniform in a. All rigorous statements hold at β_W ≲ 0.36.**

Check on 4Y-M's "pressure → ∞ at fixed box as coupling weakens": this is a box fixed **in lattice units**, which in physical units shrinks to the perturbative regime. That agrees with our Maxwell control (§5) and does not contradict a target at fixed **physical** ℓ. Still to check: their datum X versus our P_i. Probe: `grep -n "def \|datum" /tmp/claude-0/s/621659582771/scratchpad/4ym/YangMills/{Refinement,FreePressure,BoundEquiv}.lean`.

## 9. Structure of the level-0 IR problem (BEWIESEN as a structural statement from T145 + source)

- After T145 Satz 34, the IR condition reads log Q̃₀(ℓ; β̄+b) ≥ log(449/450) + 2ε_UV + η for the level-0 effective action. Its coupling is **β̄ (chosen large)** on a torus of side ℓ/a₀ in level-0 units, with the fit condition side ≥ 100(cover+1).
- §5 + §6 show that Q̃₀ ≈ 1 requires a **confining** box (√σℓ ≳ 3.5). At large β̄, one-loop running reaches β = O(1) only at scale ~e^{(β̄−O(1))/κ_G} level-0 units (T145 l.73; for β̄ = 10, ~e^{100}).
- Hence the level-0 seed is the **full nonperturbative crossover** of a lattice theory at weak coupling β̄ on a gigantic torus. **Proved only: full enumeration is infeasible.** ~~not reachable by contraction~~ — withdrawn (owner). Whether exact structural contraction or compression is possible is **OFFEN**, see §13.
- Rigorous lattice results only cover β_W ≲ 0.36 (this check), and our own seed covers β ≤ 1.13e−3 (T144).
- The **IR core, quantified:** bridge the coupling interval [~0.36, β̄₀] in finite volume, where β̄₀ is the smallest β̄ the UV construction admits. Two possible levers:
  1. make β̄₀ explicit and push it down (the source has non-explicit constants);
  2. extend the rigorous seed region (4Y-M/Mihajlovic/T144) upward.

  The interval in between is the Clay core.
- Next concrete IR step (Rust): an explicit lower bound on log Q at the largest β for which a rigorous cluster bound exists, as a comparison with 4Y-M's β_W ≤ 1/3. Our T144 KP radius 6.36e−3 is far below that, so first check whether our convention (β per Tr) maps onto β_W.
- Convention check (T144 l.33): E[U|rest] = I₂(βr)/I₁(βr)·V⁻¹ is the SU(2) heat-bath formula for the weight e^{(β/2)Re Tr(U S)}. So **our β = β_W**, up to a check of the staple normalization.
  - Our rigorous seed region: β_W ≤ 1.13e−3 (tangent, T144); KP radius 6.36e−3.
  - 4Y-M/Mihajlovic claim β_W ≤ 1/3 to 0.354, but with physics inputs that are unproved or not uniform.
  - **Factor ~50–300 between our rigorous region and the claimed literature region.** Next IR step: a sharper character-expansion cluster bound in u = I₂(β)/I₁(β) ≈ β/4 (Rust, exact cancellation of the n ≥ 3 clusters from T144 Satz 33′), aiming for β_W ≈ 0.1–0.3. That pushes the seed region up, without closing the crossover.

## 10. REFUTE T147 (2026-12-05) and owner correction, consolidated
- Satz 47: confirmed. Satz 48: confirmed; sharpness only for v = Ω; requires ⟨v,Av⟩ > 0.
- Satz 49: inequality confirmed. Scope restricted to product states (see §3). H2 corrected: FALSIFIED for ultralocal product states (0.9). For correlated / compressed states (Gaussian covariance, PNP structural compression, RG/MERA): **OFFEN**.
  - Vermutung (discovery): for interacting YM the best *Gaussian* fidelity decays like exp(−Σ_modes O(g(k)⁴)). With asymptotic freedom, Σ_k k³/log²k diverges as a → 0, so non-Gaussian RG corrections would be necessary. That is exactly the kind of structure that PNP compression with scale-dependent corrections would have to carry.
  - Next probe: perturbative non-Gaussianity per mode of the SU(2) vacuum at order g⁴ from the cubic/quartic vertex. Rust: `vac_fidelity` with a φ⁴ perturbation in 2nd-order perturbation theory.
- §4: the twists must lie in the **(i,j) planes containing the transfer direction i** (time-space planes). Z_e = Tr(P_e T^n) ≥ 0, since T ≥ 0 (T143:44) and centre transformations commute with T and P_G.
- §6: **coding error corrected** (D = 4 Nambu–Goto ground state σL√(1 − 2π/(3σL²)) instead of the D = 3 form). New model thresholds: residual route **√σℓ ≥ 3.555**, entropy route **3.905**. The earlier "consistent with T144 3.3–3.5" is ~~withdrawn~~; it now lies slightly above that.

## 11. Satz 51 (flux-sector purity decomposition, owner formula). BEWIESEN; 2D exact validation; G₂ control
**Claim.** ρ commutes with the centre flux projectors P_e (e ∈ Z(G)^3 dual; twists in the time-space planes). Let p_e = Tr(P_e ρ) and ρ_e = P_eρP_e/p_e. Then exactly
  P = Σ_e p_e² P_e ≥ p₀² P₀,  hence  −log P ≤ −2 log p₀ − log P₀,
with p₀ = |Z(G)|^{−3} Σ_h Z_h^{tw}/Z, which for SU(2) is (1/8)Σ_h Z_h^{tw}/Z.

**Proof.**
- The P_e are orthogonal and sum to the identity on the gauge-invariant space; ρ is block diagonal.
- Tr ρ² = Σ_e Tr(P_eρ)²_{block} = Σ p_e² Tr ρ_e².
- The Fourier formula is the character orthogonality of Z₂³. ∎

**Validation** (`compute/ym_barrier/src/bin/flux2d.rs`; 2D exact; the identity is checked by assertion to 1e−10).

| x = g²A | −log P | −2 log p₀ (flux) | −log P₀ (neutral) |
|---|---|---|---|
| 1 | 1.152 | 0.941 | 0.572 |
| 4 | 0.385 | 0.397 | 0.036 |
| 8 | 9.53e−2 | 9.71e−2 | 6.7e−4 |
| 16 | 4.95e−3 | 4.95e−3 | 2.25e−7 |

- Lattice n = 4, 16, 64 converges to the continuum values uniformly in a.
- In 2D SU(2), the **flux part dominates**: the lightest excitation j = ½ is charged (C = 3/4), the lightest neutral one is j = 1 (C = 2). Splitting costs little: −log P lies below the sum.

**G₂ control (centreless, 2D continuum).**
- −2 log p₀ ≡ 0. **The entire certificate sits in the neutral purity** (fundamental 7 with C = 2).
- Consequence for 4D: flux suppression is G-specific. For centreless G (G₂, where strings break) the neutral purity carries **all** the physics.
- **The neutral-sector purity is the universal obligation**, flux suppression an SU(N)-specific complement. This also matches the owner's caution: the glueballs sit in the neutral sector.

**Prior art on flux energies (EXTERN, abstracts / search summaries only, not read).**
- Phys. Rev. D 21, 1574 (1980), "Confinement in SU(N) lattice gauge theories" (authorship not confirmed by the search): studies electric/magnetic flux free energies at weak coupling and states explicitly that confinement **cannot be proved** there.
- Kovács–Tomboulis, hep-lat/0002004 ("Computation of the vortex free energy in SU(2) gauge theory"): **Monte Carlo**, EMPIRICAL.
- Rigorous and known (per the search summary, EXTERN): the vortex free energy is a necessary and sufficient criterion for confinement at weak coupling (Tomboulis–Yaffe).
- So **flux suppression at weak coupling is equivalent to the confinement problem**. There is no rigorous weak-coupling bound on Z_h/Z to reuse.

**Rigorous building block (BEWIESEN, trivial).** |Z_h^{tw}| ≤ Z, because Z_h = Σ_e (−1)^{e·h} Z_e with Z_e ≥ 0. So p₀ ∈ [1/8, 1]. In a perturbative small box, p₀ → 1/8 and −2 log p₀ → 4.16; the certificate then correctly fails.

**Next steps.**
- (i) Neutral purity P₀: the universal core. Seek a lower bound via the neutral transfer matrix restricted to Z(G)-invariant states, comparing with G₂.
- (ii) p₀ at strong coupling from the twisted cluster expansion: rigorous, with an explicit β-range. Rust: extend seed_cert with twist.

## 12. Satz 52 (charged-sector suppression via wrapping clusters, strong coupling). BEDINGT on the KP setup of T144 Satz 33′
**Claim.**
- Setting: SU(2) Wilson on an n⁴ torus; β inside the KP radius of T144 (β ≤ 6.36e−3, convention β = β_W); a twist h ≠ 0 in a time-space plane.
- Then 1 − Z_h^{tw}/Z ≤ 2κ₀·|Λ|·e^{−κ n²}, using the KP constants κ₀, κ of T146 Satz 42 for the character polymers.
- Hence 1 − p₀ ≤ (7/8)·2κ₀|Λ|e^{−κn²}, and −2 log p₀ ≤ 4κ₀|Λ|e^{−κn²}(1 + o(1)).
- No state is enumerated; the whole charged contribution is controlled at once.

**Proof.**
- In the character expansion the twist flips the sign (−1)^{2j} of half-integer representations on the twist stack S.
- A polymer (connected plaquette surface) changes its weight only if it carries odd Z₂ winding through S. Such a surface must span the full cross-section of the orthogonal plane, so it has ≥ n² plaquettes. All other polymers are identical.
- log Z_h − log Z is then a sum over clusters with |supp| ≥ n² only. By KP (T146 S42, cluster tail) it is ≤ 2κ₀|Λ|e^{−κn²}.
- Then use 1 − e^{−x} ≤ x and p₀ = (1/8)Σ_h Z_h/Z. ∎

**Status.** BEDINGT on KP (EXTERN) and on the T144 polymer setup (whose refuter for Satz 33′ is still pending).

**Significance.**
- At strong coupling, flux suppression is **super-exponential in the cross-section**, so the charged part is not the bottleneck there.
- At weak coupling the same statement is the Tomboulis–Yaffe confinement criterion and is OFFEN.
- For G₂ the claim is empty, since there is no centre (control ✓).
- **The rigorous strong-coupling seed is therefore limited by the neutral purity P₀** (T144 tangent/cluster). That is consistent with §11.

## 13. Satz 53 (compressed-operator residual, owner generalization). BEWIESEN
**Claim.** Let A ≥ 0 be trace class and let B satisfy **either** (a) 0 ≤ B ≤ A, **or** (b) B = ΠAΠ for an orthogonal projector Π. Set R_B = Tr(A − B)/Tr B, assuming Tr B > 0. Then
  P(A) ≥ P(B)/(1 + R_B)².

**Proof.** Tr A = (1+R_B)·Tr B, so it suffices to show Tr A² ≥ Tr B².
- (a) Tr A² − Tr B² = Tr[(A−B)^{1/2}(A+B)(A−B)^{1/2}] ≥ 0, since A − B ≥ 0 and A + B ≥ 0.
- (b) Tr(ΠAΠ)² = Tr(ΠAΠA) = ⟨A, ΠAΠ⟩_HS ≤ ‖A‖_HS‖ΠAΠ‖_HS. Hence ‖ΠAΠ‖_HS ≤ ‖A‖_HS. ∎

Satz 48 is the case Π = |v⟩⟨v| in (b), where P(B) = 1. Case (b) needs **no** operator order B ≤ A. That matters, because a compression is generally not ≤ A.

**Requirements on B (BEWIESEN, consequences, no impossibility claim).** For −log Q ≤ log(450/449) it suffices that Σ_i w_i[−log P(B_i) + 2 log(1+R_{B_i})] ≤ 2.2247e−3. So B must have two properties:
- (i) it carries all but ≲ 10⁻⁴ of the trace (R_B small);
- (ii) it is itself almost pure.

Taken together: B ≈ λ₀|Ω⟩⟨Ω| up to 10⁻⁴ in trace weight. B may, however, have a **large rank and any correlation structure**, as long as **Tr B and Tr B² can be certified**. Exactly here structural compression does work:
- Π = WW†, with W the isometry of a correlated ansatz class: Gaussian covariance states, RG/MERA isometries, tensor networks with bounded rank.
- Then Tr(ΠAΠ) and Tr(ΠAΠ)² are contractions within the compressed class. R_B is the **leakage** of the thermal weight out of the class.

**What has been shown, and what is open.**
- Known obstacles, each for a specific class only:
  - product classes: Satz 49 / free field;
  - representation cutoff Π_J (j ≤ J) at a → 0: UV electric fluctuations make R_B grow. That is a heuristic, Vermutung.
- Correlated Gaussian classes are **not** excluded (counterexample in §10).
- A class with R_B ≤ 10⁻⁴ uniformly in a for interacting YM is the **concrete PNP task**. Neither its existence nor its non-existence is proved.
- Natural candidate: W = the exact block-spin isometry of the construction. Then Tr ΠAΠ is the coarse partition function, and R_B is the UV leakage. This is the operator version of the T145/T146 chain, with positive residual terms instead of differences, which could turn the wrap-locality differences into **one-sided** bounds. Discovery; next step:
  - formulate the Euclidean block-spin kernel (∫k dV = 1, III-8) as a transfer-matrix compression;
  - check whether it is positive (Π ≥ 0, WW† ≤ 1) in the time direction. Probe: is the kernel reflection-positive in the time direction (III-8 or II)?
- Ono–Zhang–Po (arXiv:2603.17856, EXTERN abstract via the source-check agent): SDP/SOCP bounds for expectation values of translation-invariant MPS. Possible method for certified **lower** bounds on Tr B and Tr B² (moment relaxations). Not yet applied to gauge theory.

**G₂ control.** Satz 53 is G-independent. For G₂ the whole certificate sits in the neutral sector (§11), so B must carry the neutral glueball structure there. No simplification from flux sectors.
- Validation (b): `compute/ym_barrier/src/bin/compress_check.rs`, 200 random PSD A (half of them near-pure), random projectors of rank 1…23. Worst relative slack +1.79e−3 ≥ 0. The inequality is never violated (assert). Sanity check only; the proof is algebraic.
