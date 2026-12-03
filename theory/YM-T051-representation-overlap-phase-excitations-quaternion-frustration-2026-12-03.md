# YM-T051 — Representation overlap without magnetic energy; phase excitations; quaternion averaging identity

Date: 2026-12-03. Labels: BEWIESEN, WIDERLEGT, OFFEN, ZITAT. No numerics.
Source: owner derivations (2026-12-03). Claude verified §1–§3 and added §4 (G4 abelian twin) and §5 (SU(2) projection
split). The adversarial referee is **pending**.
Note: the paper "Algebraic Frustration and Spectral Gap in Lattice Yang–Mills Theory" is unidentified and is not used.

## 1. Representation diameter does not force magnetic energy (WIDERLEGT as a thesis; BEWIESEN computation)

**Setting.** Single SU(2) plaquette with orthonormal characters χ_j in L²(Haar).

**Computation.**
1. Fusion: χ_{1/2}χ_j = χ_{j+1/2} + χ_{j−1/2}. So ½Tr U acts tridiagonally with off-diagonal entries ½.
2. Take ψ_N = √(2/(N+1)) Σ_{n=1}^N sin(πn/(N+1)) χ_{j₀+n/2}. Its coefficients vanish at n = 0 and n = N+1.
3. Then ⟨1 − ½Tr U⟩_{ψ_N} = 1 − cos(π/(N+1)) ~ π²/(2N²) → 0. This is the path-graph eigenvector.

**Conclusion.** "Growing representation diameter ⇒ linear magnetic energy" is WIDERLEGT. The electric energy of ψ_N
grows, so this is not a gap counter-witness.

## 2. Phase excitations leave H_B unchanged (BEWIESEN; ground-state transform, T050 §1)

**Setting.** Let ψ_θ = e^{iθF}Ω with F real, smooth and gauge-invariant.

**Statements.**
- |ψ_θ|² = |Ω|², so ⟨H_B⟩ is unchanged.
- ⟨ψ_θ, (H − E₀)ψ_θ⟩ = (g²θ²/2a) ∫|∇F|² dν.
- The extra energy is purely electric. Electric and magnetic energy must therefore be treated jointly.
- For small θ, the vacuum-orthogonal part reproduces the Poincaré quotient of ν (T050 §1).

## 3. Quaternion averaging identity (BEWIESEN)

**Setting.** Unit quaternions U_i, all transported to common endpoints, with ⟨U, V⟩ = ½Tr(U†V). Take weights w_i ≥ 0,
Σw_i = 1, and set M = Σ w_iU_i.

**Identity.** 1 − |M|² = Σ_{i,j} w_iw_j (1 − ½Tr(U_i†U_j)).

**Properties.**
- The right side consists of closed relative holonomies. It is gauge-invariant and non-negative.
- The projection is Q(M) = M/|M| (the nearest group element). Its derivative is bounded by 1/|M|.
- The singular set {|M|² ≤ 1 − ε} is contained in {weighted relative curvature ≥ ε}.

## 4. G4: the identities have abelian twins (Claude)

- **§3 has a U(1) twin.** For U(1) with complex averaging, 1 − |M|² = Σ w_iw_j(1 − cos(θ_i − θ_j)) verbatim. The identity
  is therefore abelian-blind and cannot be the non-abelian source of mass. Compact U(1) in the Coulomb phase obeys it
  and is massless.
- **Per-plaquette uncertainty relations are local.** Electric versus magnetic uncertainty on one plaquette gives local
  oscillator frequencies of order 1/a (UV) in both U(1) and SU(2). Collective modes with ω ~ |k| escape it. G4 fails.
- **A genuinely non-abelian algebraic input is still missing.** One candidate is the su(2) commutation
  [E^a, E^b] = iε^{abc}E^c: zero-point Casimir j(j+1) > j², and ΔE_xΔE_y ≥ ½|⟨E_z⟩|. These have no U(1) analogue.
  Whether they act vacuum-relatively and collectively is OFFEN.

## 5. SU(2) projection: what OBL-AVG requires (heuristic split, OFFEN)

- **Small field (|M| ≥ ½).** Q is smooth. Linearising U_i = exp(iaA_i) gives Q(M) = exp(iaĀ + O(a²[A, A])). This is the
  T049 Maxwell filter plus commutator corrections of relative order g, which are perturbatively controllable (Bałaban
  setting; ZITAT CMP 98).
- **Singular set.** By §3 the singular set is a large-curvature set. Its rarity is not enough (T048 §2). OBL-AVG for
  SU(2) therefore reduces to the small-field perturbation of T049 plus OBL-EXIT on the singular set.

## 6. Gribov (owner; ZITAT)

The Gribov–Zwanziger propagator has complex poles and violates reflection positivity. Its infrared suppression is not a
physical gap.

| item | label |
|---|---|
| fusion computation; diameter ⇏ magnetic energy | BEWIESEN / thesis WIDERLEGT |
| phase identity (H_B unchanged, energy purely electric) | BEWIESEN |
| quaternion frustration identity | BEWIESEN |
| §3 abelian-blind (U(1) twin), local uncertainty fails G4 | BEWIESEN (twin) / heuristic (G4) |
| vacuum-relative electric–magnetic uncertainty relation | OFFEN — must be non-abelian (su(2) commutators) to pass G4 |
| OBL-AVG SU(2) = small-field perturbation + OBL-EXIT | OFFEN (heuristic reduction) |

## 7. Referee corrections (2026-12-03)

**§1.**
- Take j₀ ≥ 0; the recursion breaks at χ_{1/2}χ_0 = χ_{1/2}.
- ψ_N is one example of a general fact: any class function peaked at U = 1 spans many representations at low magnetic
  energy.

**§2.** Ω must be real and positive (Perron–Frobenius). The energy sits entirely in the vacuum-orthogonal part. The
small-θ denominator is 1 − |∫e^{iθF}dν|² ≈ θ²Var_ν F.

**§3.**
- The singular-set relation is an equality.
- "Relative curvature" means loop holonomy. Relating it to plaquette curvature needs a non-abelian Stokes or area bound,
  which is not given here.

**§4.**
- The U(1) twin holds; "massless" refers to d = 4 at weak coupling (3D compact U(1) is gapped: Polyakov,
  Göpfert–Mack).
- The per-plaquette G4 statement is **heuristic**, not proved.
- **WRONG (Claude's candidates withdrawn).** The proposed su(2) inputs say nothing about the vacuum sector:
  - the zero-point Casimir vanishes on j = 0, exactly like U(1) n = 0;
  - gauge covariance forces ⟨E^a⟩ = 0 in gauge-invariant states, so ΔE_xΔE_y ≥ ½|⟨E_z⟩| reduces to 0 ≥ 0.
  - A valid non-abelian input must be vacuum-relative and collective (multi-link).

**§5.**
- **WRONG formula.** In the average, Σw_iw_j[A_i, A_j] = 0, and A_i² is scalar and is removed by the normalisation. So
  Q(M) = exp(iaĀ + O(a³)). Commutators enter only through BCH inside each path product.
- **GAP.** |M| ≥ ½ allows relative holonomy of order one. That is not Bałaban's small-field region, so an
  intermediate field band is covered by neither perturbation nor the singular set.
- The reduction "OBL-AVG(SU(2)) = T049 + OBL-EXIT" is **incomplete**. It must also cover the intermediate band.
