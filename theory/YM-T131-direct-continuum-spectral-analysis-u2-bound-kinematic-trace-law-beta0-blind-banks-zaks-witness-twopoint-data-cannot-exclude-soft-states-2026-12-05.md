# YM-T131 — Direkte Kontinuums-Spektralanalyse der OpenAI-Konstruktion (2026-12-05)

Gegenstand: per Phase ξ der OS-Raum H_ξ, H_ξ ≥ 0, Spektralmaß μ_{AΩ_ξ}, Spurfeld Θ, OPE
(Quelle: OpenAI-YM-20261028, Lean `YM/EveryPhase/{Decay,Light,Shell}.lean`, `summary.md`; gelesen).
Keine Rückführung auf Gitter-Clustering.

## 1. Herkunft von μ_{AΩ}((0,u]) ≤ M_A u² — BEWIESEN (Lesebefund Lean)

`light_bound` (Light.lean:221) = `dyadic` ∘ `annulus`. Benutzte Eingaben, vollständig:
- `word_bound`: Gesamtmasse μ(ℝ⁴) ≤ M (für w und reverseP J w);
- `late`: zeitgemittelter Kommutator verschwindet für ‖x‖ > R (Lokalität);
- `cave`: Träger von μ, ν im Vorwärtskegel |p| ≤ E (Spektrumsbedingung);
- Raumdimension 3: Bump vom Radius 2u, Fourier-Schranke ~ vol(B_{2u}) ~ u³, eine Potenz verbraucht → u².
`decay`/`inverse_square` (Decay.lean) machen daraus 0 ≤ ⟨A,(e^{-sH}−P₀)A⟩ ≤ M Γ(3) s^{-2}.

Verlust der nichtabelschen Information: **vollständig, an der ersten Zeile**. Kein Schritt
benutzt Wirkung, Kopplung, f^{abc}, OPE oder Θ. Die Schranke gilt wörtlich für jede lokale
Wightman-Theorie in 3+1 mit Spektrumsbedingung. Sättigung: freies masseloses Skalarfeld
(∫_{|p|<u} d³p/2|p| ~ u²). Maxwell-Kontrolle: eichinvariantes F erreicht nur u⁴
(Matrixelement ~|p|), unterschreitet also die Schranke; G₂: Schranke gilt unverändert.

## 2. Spurkanal Θ: was nichtabelsch ist und was das impliziert

(a) Spurgesetz r⁸log²(1/r)G_Θ(r) → 3 dim𝔤/π⁴ ist nichtabelsch im Sinne Maxwell ↛
(Maxwell: Θ ≡ 0). ZITAT summary.md:672: „The amplitude does not depend on the value of the
one-loop coefficient“ — κ_G kürzt sich ((4d₂/κ_G)² = 1).

(b) **Satz 1 (BEWIESEN, elementar).** Sei ρ ≥ 0 die Källén–Lehmann-Dichte von Θ,
G_Θ(r) = ∫ ρ(s) Δ(r;√s) ds, Δ(r;m) = m K₁(mr)/(4π² r). Für jedes m ∈ (0,1], ε > 0 ist
ρ' = ρ + ε δ_{m²} positiv und hat dasselbe Spurgesetz, denn ε Δ(r;m) = O(r^{-2}) = o(r^{-8}log^{-2}).
Eine Niederenergie-Summenregel ∫ρ(s)ds/s = C (NSVZ-Typ) bleibt erfüllbar, indem man Gewicht
ε/m² · s₀ bei einem s₀ mit ρ(s₀) > 0 abzieht. ⇒ **UV-Spurgesetz + Spektralpositivität +
endliche Summenregel schließen beliebig weiches Spektralgewicht nicht aus.**
Kein Rust-Lauf nötig: die Zulässigkeit ist durch die explizite δ-Störung exakt gezeigt
(Rechnung geprüft, nicht pauschal verworfen).

(c) **Lorentz-Selektionsregel (BEWIESEN).** ⟨0|Θ|p,h⟩ = 0 für jedes masselose Einteilchen-
zustand: Kovarianz + Erhaltung ⇒ ⟨0|T_μν|p⟩ ∝ p_μp_ν, Spur ∝ p² = 0. Θ sieht masselose Zustände
erst ab Zweiteilchen (ρ_Θ ~ s² nahe 0). Folge: der Θ-Kanal ist der IR-schwächste Kanal; ein
Gap-Beweis allein über Θ-Korrelatoren kann weiche Einteilchenzustände prinzipiell nicht sehen.

## 3. Zeuge: Banks–Zaks (EXTERN, perturbativ kontrolliert, nicht rigoros)

SU(N) + N_f masselose Quarks, N_f knapp unter 11N/2: asymptotisch frei, Θ = β(g)/(2g)F² +
(Quark-EOM-Terme = 0), führendes Spurgesetz identisch (β₀ kürzt sich, Fermionen tragen erst
in höherer Ordnung bei), RP, Spektralpositivität, Positivität von det D (vektoriell) — und ein
IR-Fixpunkt g*² = O(ε), also **gaplos**. Adjungierte Variante (N_f^adj Weyl nahe 5.5) erhält
zusätzlich die Zentrumssymmetrie und ist ebenfalls IR-konform.

**Folgerung (BEDINGT auf Existenz der Banks–Zaks-Kontinuumstheorie):** Keine Kombination aus
{lokaler Feldalgebra, führender OPE, Spurgesetz, Θ-Ward-/Schalenidentitäten, RP,
Spektralpositivität, rekonstruiertem H ≥ 0, Zentrumssymmetrie} impliziert eine Masselücke.
Ein Gap-Beweis muss eine Eingabe benutzen, die für Banks–Zaks **falsch** ist.

## 4. Was diese Eingabe sein muss (präzisiert, keine Reduktion)

Unterschied reines YM ↔ Banks–Zaks liegt ausschließlich in der nichtperturbativen
IR-Laufkopplung: reines YM hat keinen IR-Fixpunkt. In der Konstruktion steckt das nur in
β = β̄ + κ_G log(1/a) bei *festem endlichem* β̄ (dimensionale Transmutation, eine Skala Λ),
nicht in den abgeleiteten Kontinuumsstrukturen. Konkrete Kandidaten, die Banks–Zaks
unterscheiden:
- K1: Λ-Kovarianz + Abwesenheit einer IR-konformen Grenze: Skalierungslimes λ→∞ von
  S^ξ(A(λ·)…) ist trivial (keine IR-CFT). Für Banks–Zaks nichttrivial. OFFEN.
- K2: a-Theorem-Bilanz a_UV = dim𝔤·a_Vektor gegen zulässige IR-Inhalte: schließt nur
  IR-Theorien mit a_IR ≥ a_UV aus, nicht weiche Spektren. Geprüft: unzureichend.
- K3: Spektralfluss in β̄ (∂/∂β̄ = Einsetzen von ∫Θ): d/dβ̄ inf spec(H_ξ)\{0}. OFFEN, einziger
  Kandidat, der die Konstruktionsdaten direkt nutzt.

## 5. Status
BEWIESEN: §1, Satz 1, Selektionsregel. ZITAT: Spurgesetz β₀-frei. EXTERN: Banks–Zaks-
Gaplosigkeit. BEDINGT: §3-Folgerung. OFFEN: K1, K3. WIDERLEGT: „Spurgesetz/OPE + Positivität
⇒ Gap“. Maxwell-Negativkontrolle (Θ≡0) und G₂-Strukturkontrolle (zentrumslos, Satz 1 gilt) erhalten.

## 6. Zyklus 2: K3 (Spektralfluss in β̄) — WIDERLEGT als Gap-Mechanismus
β̄ ↦ β̄+δ ist bei β = β̄ + κ_G log(1/a) äquivalent zu a ↦ a·e^{-δ/κ_G} (führende Ordnung;
höhere Schleifen ändern nur die Abbildung δ ↦ λ(δ)). Also Theorie(β̄+δ) = Dilatation von
Theorie(β̄): spec(H_{β̄+δ}) = λ(δ)·spec(H_{β̄}). Das ist eine Identität zwischen *verschiedenen*
Theorien, keine Symmetrie einer einzelnen; m = 0 erfüllt sie trivial. Kein Gap-Inhalt.

## 7. Zyklus 2: K1 präzisiert
„Keine IR-CFT“ als Skalierungslimes = superpolynomialer Abfall ⇔ μ_A((0,u]) = O(u^N) ∀N.
Das impliziert keine Lücke (Gegenbeispiel-Dichte e^{-1/E}). Nötig ist exponentieller
Abfall im Kontinuum, d. h. μ_A((0,m)) = 0. K1 bleibt OFFEN, ist aber nur in dieser starken
Form hinreichend; die schwache Form (keine IR-CFT) ist insuffizient (BEWIESEN, Dichtebeispiel).

## 8. Konsolidierter Befund
Die abgeleiteten Kontinuumsstrukturen der Konstruktion (Lokalität, OPE, Spurgesetz, Θ-Ward,
RP, H ≥ 0, β̄-Skalierung) sind sämtlich Banks–Zaks-blind. Gap-relevante Information liegt
nur im nichtperturbativen IR-Verhalten des Maßes bei festem β̄; sie wird von keinem der
publizierten Kontinuumssätze extrahiert. Nächster nicht-redundanter Ansatzpunkt: eine
Größe der Konstruktion, die bei IR-Fixpunkt sich anders verhält — Kandidat: Vorzeichen/
Monotonie der laufenden Kopplung g_{N,p}(m) jenseits des asymptotischen Regimes
(summary.md:637 liefert nur m → ∞).

## Scope-Korrekturen 2026-12-05 (unabhängige REFUTE-first-Prüfung, frischer Kontext)
- Satz 1: bestätigt nur als Aussage über positive Maße (0.8). ~~„Abzug bei s₀“~~ → Abzug von ε'·ρ|_A mit ∫_A ρ/s > 0; Summenregel nur in subtrahierter Form (∫ρ/s divergiert im UV wegen ρ ~ s²/log²s). Keine Aussage über eine realisierende Theorie; höhere Θ-Funktionen nicht erfasst.
- §2c: Selektionsregel bestätigt (0.9; alle Helizitäten). ~~„ρ_Θ ~ s² nahe 0“~~ → IR-Potenz hängt vom IR-Inhalt ab (s⁰ bis s^{Δ−2}).
- §3: Urteil research (0.6). Der Liste fehlte der Feldinhaltssatz der Konstruktion (siehe T132 §4); Banks–Zaks ist dadurch **kein** strukturgleicher Zeuge. Adjungierte BZ-Variante nicht parametrisch klein.
- §6 (K3): **kill** (0.85): Konstruktion gibt nur β = β̄ + κ_G log(1/a) + o(log(1/a)) (summary.md:372), Teilfolgen ohne Eindeutigkeit ⇒ „Dilatation“ unbelegt.
- Spurgesetz gilt nur für die ausgewählte Phase ξ_*, nicht für jede Phase.
