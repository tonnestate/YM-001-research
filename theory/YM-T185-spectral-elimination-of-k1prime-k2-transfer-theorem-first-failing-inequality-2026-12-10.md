# YM-T185 — YM-K2-SPECTRAL: exact spectral elimination, the transfer theorem and the first failing inequality

Date: 2026-12-10. Reuses T057, T084 §1 (two-scale theorem), T085 (Theorem PF, §3), T159 Satz 87/91, T160 Satz 92, T184.
Status: Lemma 150 BEWIESEN; Satz 151 BEWIESEN; Prop 152 BEWIESEN; Beispiel 153 BEWIESEN. The implication 'spectral identities + K1 ⇒ gap' is WIDERLEGT (Beispiel 153). Eliminating K1′/K2 fails: they come back restricted to Ran P_s and remain OFFEN. Refuter 2026-12-10: confirmed 0.85 (fixes incorporated). Π is T084's block σ-algebra. The covariant nonabelian version is OFFEN (T084). For T184's sharp blocking, (R) is badly conditioned.

## 0. Notation
- L²(μ_Ω), ground-state representation; q(f) = ⟨f, Hf⟩, with the vacuum subtracted.
- m := c_G/ℓ★.
- P_s := 1_{[0,m)}(H) − |Ω⟩⟨Ω| is the retained spectral space without the vacuum. Q_s := I − P_s − |Ω⟩⟨Ω|.
- Π := E[·|𝔅_{ℓ★}] is the existing coarse conditional expectation (T084), and Π^⊥ = I − Π.
- s(p) := inf_{u∈Ran Π^⊥} q(p+u) (T084).
- K1 in the form used here: q(p) ≥ κ‖p‖² for centred p ∈ Ran Π (coarse marginal gap, T159 §5: m_IR ≥ gap/(1+C₋₁)).

## 1. Lemma 150 (spectral identities and exact reduction) — BEWIESEN
P_s H Q_s = 0, Q_s H Q_s ≥ m Q_s, and gap(H) ≥ min(m, inf spec(H|Ran P_s)).
In particular gap(H) ≥ m ⇔ Ran P_s = {0} (for a simple vacuum).

*Proof.* Spectral theorem; H = P_sHP_s ⊕ Q_sHQ_s on Ω^⊥. ∎

**Consequence.** The construction loses nothing, but it moves the whole problem into the unknown space Ran P_s. No mass gap is assumed and no low-energy state is excluded, because P_s contains all of them.

## 2. Satz 151 (transfer theorem) — BEWIESEN
Assume:
- **(R)** ‖Π^⊥ψ‖² ≤ θ‖ψ‖² for all ψ ∈ Ran P_s, with θ < 1 (reconstruction of the retained space by coarse observables);
- **(T_s)** s(p) ≥ q(p)/K for all p ∈ Π(Ran P_s) (energy angle, needed only on the image of the retained space);
- **K1** as in §0.

Then q(ψ) ≥ κ(1−θ)/K·‖ψ‖² on Ran P_s, so
gap(H) ≥ min(c_G/ℓ★, κ(1−θ)/K).

*Proof.*
1. ψ − Πψ ∈ Ran Π^⊥, so q(ψ) ≥ s(Πψ) by the definition of s.
2. (T_s) gives s(Πψ) ≥ q(Πψ)/K.
3. K1 gives q(Πψ)/K ≥ κ‖Πψ‖²/K. Πψ is centred because Π1 = 1 and ψ ⊥ Ω = 1.
4. (R) gives ‖Πψ‖² = ‖ψ‖² − ‖Π^⊥ψ‖² ≥ (1−θ)‖ψ‖².
5. Lemma 150 finishes the proof. ∎

**Comparison of spaces.** (R) is exactly the statement "Ran P_s is θ-close to the coarse observable space Ran Π". The map Π: Ran P_s → Ran Π is then injective with ‖Πψ‖ ≥ √(1−θ)‖ψ‖. It is not surjective, and Satz 151 does not need surjectivity.

## 3. Prop 152 (where each hypothesis lives; no elimination) — BEWIESEN
**(a) (R) ⇐ T084's d_*.**
- If q(f) ≥ d_*‖Π^⊥f‖² for all f with d_* > m/θ, then ‖Π^⊥ψ‖² ≤ q(ψ)/d_* < (m/d_*)‖ψ‖² on Ran P_s.
- By T085 Theorem PF, d_* ≥ 1/(2τ(1+M*)) with M* = C_P J_{ℓ★}.
- With τ = ℓ★ (T085) the condition is 2c_G(1+M*) < θ. Since c_G is free, the only real obligation is **M* < ∞ uniformly in a**. That is the K2/UV obligation of T084 (G2 caveat) and T085 §3, and it is OFFEN. T085 §3 proves that J_{ℓ★} ≤ J_a cannot deliver it.

**(b) (T_s) is K1′ restricted.**
- T159 Satz 91 gives s(p) ≥ q(p)/(1+C₋₁) on all of Ran Π, so (T_s) holds with K = 1+C₋₁. That is the K1′ obligation of T159 §5 / T160 Satz 92 (OFFEN, interacting).
- The restriction to p ∈ Π(Ran P_s) is weaker. No existing result controls it: Satz 87 (θ² = ‖B‖²/(1+‖B‖²)) is exact on all of Ran Π.

**(c) Necessity of (R).**
- Without (R), Ran P_s may contain ψ with Πψ = 0. For such ψ, K1 and (T_s) say nothing.
- Example: a fluctuation mode at energy below m that has no coarse component. In the Gaussian control this is excluded only by d_* (T084 §2).
- Hence (R) is the first inequality in the chain ψ ∈ Ran P_s → Πψ → s → q → K1 that is not available.

**(d) The spectral identities do not imply (R) or (T_s).**
- PHQ = 0 and QHQ ≥ mQ are statements about P_s only. (R) and (T_s) compare P_s with Π, a σ-algebra projection, and H does not commute with Π.
- The commutator [H, Π] is exactly what d_* (fine coercivity) and C₋₁ (fibre transport) measure.

**Beispiel 153 (counterexample to 'spectral construction + K1 suffice') — BEWIESEN.**
- Take L²(μ_x⊗μ_y), H = H_x⊗I + I⊗H_y, Π = E[·|x].
- Let H_x have gap κ on centred functions (K1 holds with κ), and let H_y have gap γ < m.
- Let φ be the first excited state of H_y. Then ψ = 1⊗φ ∈ Ran P_s and Πψ = E[φ]·1 = 0, so (R) fails.
- Lemma 150 holds, but gap(H) = min(κ, γ), which is not controlled by κ.
- So (R) is a genuinely additional hypothesis. It holds only if the fine sector has no excitations below m, which is d_*.
- "First failing" refers to the order of the chain ψ → Πψ → s → q → K1. (T_s) and K1 are equally OFFEN. (R) follows trivially from the goal, so the reduction is not circular but is also not a weakening.

## 4. Result
- The spectral construction is exact.
- K1 transfers to Ran P_s **if** (R) and (T_s) hold (Satz 151).
- **First failing inequality: (R), ‖Π^⊥ψ‖² ≤ θ‖ψ‖² on Ran 1_{[0,c_G/ℓ★)}(H).** Its available proof route is d_* > c_G/(θℓ★) uniformly in a, i.e. T085's M* < ∞. That is OFFEN, and §3 of T085 rules out the J_{ℓ★} ≤ J_a route.
- The second hypothesis, (T_s), is K1′ restricted to Π(Ran P_s).
- So K1′ and K2 are **not** eliminated. Their content is relocated to the restricted forms (R) and (T_s), and nothing is gained or lost.
- K1 itself remains OFFEN (T184).

**Correction 2026-12-10 (T187 refuter).** The route M* = C_P·J < ∞ named here is already WIDERLEGT in the massless Gaussian control: T159 Satz 90 gives C(ℓ) ≥ (4/π²)ln ℓ − π²/4 → ∞. The remaining obligation is d_* or C₋₁ in H⁻¹ form via constructed transport (T160 Satz 92). This is not "M* < ∞".
