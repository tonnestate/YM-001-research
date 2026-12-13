# YM-T132 — IR-Menü pro Phase, Weinberg–Witten-Einschränkung, Notwendigkeit des Zwischenfensters (2026-12-05)

Methode: Scientific-Method-Regel (CLAUDE.md). Status je Aussage; Kontrollen Maxwell (U(1)), G₂.

## H1 (Selbstwiderlegungsversuch T131 §2c): „Lorentz-Kovarianz fehlt pro Phase“
Probe: summary.md Part V. Befund: die Gitterlimes erben keine stetigen Rotationen (summary.md:493),
aber Rotations-Ward-Identitäten (Part VI) setzen sich zu Boost-Identitäten fort ⇒ Lorentz-Kovarianz
pro Phase (Part V, Schritt 3). Urteil: H1 FALSIFIED; T131-Selektionsregel bleibt BEWIESEN (pro Phase).
Konfidenz 0.85 (ZITAT nur der Zusammenfassung; Lean-Beweis nicht selbst nachgebaut).

## Satz 2 (BEDINGT auf Weinberg–Witten-Hypothesen: normierbare masselose Einteilchenzustände)
Pro Phase existiert ein Lorentz-kovarianter erhaltener Spannungstensor mit Ward-Identitäten; alle
Feldwörter sind bosonisch. Weinberg–Witten ⇒ masselose Teilchen haben |h| ≤ 1; Bosonizität ⇒
h ∈ {0, ±1}. Weiche Spektren pro Phase sind damit genau:
- (a) Lücke;
- (b0) masselose Skalare; (b1) masselose Vektoren (Coulomb-Phase);
- (c) teilchenfreies masseloses Kontinuum (IR-CFT).
Zeugen außerhalb reinem YM: (b1) Georgi–Glashow, Maxwell; (c) Banks–Zaks; (b0) Theorien mit Skalaren.
Maxwell-Kontrolle: realisiert (b1), Θ ≡ 0 ✓. G₂: kein Zentrum, keine 1-Form-Symmetrie, (b1) nicht
als Goldstone einer exakten Symmetrie erzwungen ✓.

## Satz 3 (BEDINGT auf Existenz der Banks–Zaks-Kontinuumstheorie; T013 führt BZ bereits als Negativkontrolle)
Jede Eingabe, die (c) für reines YM ausschließt, muss Information aus Skalen enthalten, auf denen die
laufende Kopplung O(1) ist: Auf Skalen mit g ≤ g₀ (perturbativ kontrolliert) sind reines YM und BZ mit
g* < g₀ strukturgleich (gleiche Axiome, gleiche führende OPE, gleiches Spurgesetz). Die Konstruktion
kontrolliert nur den Bereich g ≤ g(1) ~ β̄^{-1/2}. ⇒ Das Zwischenfenster [g_B, g_S] aus T128 ist
**routenunabhängig notwendig**: Gitter-Route (T128) und Kontinuums-Route (T131/T132) treffen
denselben Kern. Das ist ein Notwendigkeitsbefund, keine Umformulierung: er schließt alle
Gap-Beweise aus, die nur UV-kontrollierte Daten benutzen.

## Ledger
| # | Hypothese | Urteil | Beleg |
|---|---|---|---|
| H1 | Lorentz-Kovarianz fehlt pro Phase | FALSIFIED | summary.md Part V Schritt 3 |
| H2 | Kontinuumsstrukturen (OPE, Spur, RP, H≥0, Zentrum) ⇒ Lücke | FALSIFIED (bedingt BZ) | T131 Satz 1, §3 |
| H3 | β̄-Fluss trägt Gap-Information | FALSIFIED | T131 §6 |
| H4 | UV-kontrollierte Daten allein ⇒ Lücke | FALSIFIED (bedingt BZ) | Satz 3 |
| H5 | (b0),(b1),(c) für reines YM ausschließbar ohne g=O(1)-Information | FALSIFIED | Satz 3 |
DO-NOT-RE-ATTACK: H2–H5 (nur mit neuer, BZ-falscher Eingabe wieder öffnen).
Offen: OFFEN-1 Ausschluss (c) über Information im Fenster; OFFEN-2 IR-Skalierungslimes pro Phase
(u²-Konstanten skalieren wie R³, keine Kompaktheit ohne weitere Kontrolle).

## §4 Wo die nichtabelsche Dynamik erhalten bleibt (Lesebefund summary.md:212, 416–422)
- Gitter: Haar-Invarianz ⇒ exakte Schwinger–Dyson-Identitäten (volle nichtabelsche Bewegungsgleichung).
- Kontinuum: deren Produkte mit Slot-Polynomen spannen das linearisierte Maxwell-Gleichungsideal *plus Terme höheren Gewichts*; sie werden im Limes Nullfelder und **erschöpfen N_d**. Die f^{abc}-Information steckt genau in diesen Korrekturen höheren Gewichts (renormierte Feldgleichung) und in den Werten der Schwinger-Funktionen, nicht im Etikettenraum.
- Feldinhaltssatz: F_d ≅ Feldräume der freien 𝔤-Maxwell-Theorie, Grad für Grad.
- Die u²-Herleitung benutzt keines davon (T131 §1).

## §5 Selbstwiderlegung von Satz 3 — FALSIFIED
Satz 3 setzte voraus, dass BZ und reines YM auf kontrollierten Skalen strukturgleich sind. Falsch: der
Feldinhaltssatz (gluonische Felder only, ≅ Maxwell^𝔤) gilt für reines YM und ist für BZ falsch (zusätzliche
Quark-Bilinearformen; Nullideal enthält g j^ν). ~~„Zwischenfenster routenunabhängig notwendig“~~ zurückgezogen.
H4/H5 im Ledger: → INCONCLUSIVE. DO-NOT-RE-ATTACK nur noch H1, H2-ohne-Feldinhalt, H3.

## §6 Neue Hypothese H6 (Vermutung, OFFEN)
Jede Wightman-Theorie mit (i) Feldräumen ≅ freier 𝔤-Maxwell-Theorie mit Nullideal = renormierte nicht-
lineare Feldgleichung, (ii) nichtfreiem Spurgesetz 3dim𝔤/π⁴, (iii) Lorentz-Kovarianz, Lokalität, H ≥ 0,
eindeutigem Vakuum, hat eine Lücke.
Vorhersage/Ergebnistabelle:
| Ergebnis | Schluss | Nächste Aktion |
|---|---|---|
| Gaploser Zeuge mit (i)–(iii) gefunden | H6 FALSIFIED | Zeugen als Kontrolle aufnehmen |
| Nur Zeugen mit Zusatzfeldern (Higgs, Quarks) | H6 überlebt | Mechanismus: Nullideal ⇒ IR-Ausschluss von (b0),(b1),(c) |
| (i) selbst unzureichend spezifiziert | INCONCLUSIVE | Nullideal in Grad 5–6 explizit aus Lean lesen |
Prüfung 1 (Kandidatenzeugen): freies 𝔤-Maxwell (verletzt ii), Georgi–Glashow/Coulomb (verletzt i: Higgs),
BZ (verletzt i), YM bei θ=π (CP-gebrochen, pro Phase vermutlich gegapt; Konstruktion hat θ=0).
Ergebnis: kein Zeuge gefunden; H6 überlebt Prüfung 1, Konfidenz der Vermutung ~0.6 (nur Suche, kein Beweis).
Nächste Probe: das Nullideal N_5 (Grad 5, enthält ∂_μF^{μν}+Korrektur) in den Lean-Quellen identifizieren
und prüfen, ob die Korrektur höheren Gewichts explizit f^{abc}-abhängig ist (Maxwell-Kontrolle: Korrektur = 0).

## §7 Probe N_d (Lean gelesen) — Ergebnis
`YM/Maxwell/Equation.lean:72`: equationIdeal G d = ker(observable) = Etiketten, die auf allen *freien*
Maxwell-Schalen-Jets verschwinden (lineare Feldgleichung + Bianchi). `YM/MergeProof/Chaletbin.lean:24`:
catalog = (equationIdeal G d).map (bindP C R d N p V) — das Nullideal des Kontinuums ist das **freie**
Maxwell-Ideal unter einer cutoff-abhängigen linearen Umetikettierung V.
⇒ Die nichtlineare (f^{abc}-)Korrektur der Feldgleichung ist im Kontinuum **keine strukturelle Relation**,
sondern in die lineare Normierung V/τ und in die Werte der Schwinger-Funktionen absorbiert.
Maxwell-Kontrolle: identisches Ideal ✓ (der Etikettenraum trennt YM nicht von freiem 𝔤-Maxwell; nur das
Spurgesetz trennt). G₂: Ideal hängt von G nur über 𝔤 und invariante Polynome ab ✓.
Urteil zur Probe: Ergebniszeile 3 der Tabelle verfeinert — (i) ist präzise, aber nur „Feldinhalt =
freier 𝔤-Maxwell + Nichtfreiheit“. H6 lautet damit:
**H6′ (Vermutung, OFFEN):** Lokale Wightman-Theorie, deren Feldräume und Nullideale Grad für Grad mit
freiem 𝔤-Maxwell übereinstimmen, die nichtfrei ist (Spurgesetz 3dim𝔤/π⁴) und ein eindeutiges Vakuum hat,
hat eine Lücke. BZ, Georgi–Glashow, Coulomb-Theorien: ausgeschlossen durch Feldinhalt. Kein Gegenzeuge
bekannt. Konfidenz ~0.6. Nächste Probe: Kann eine IR-CFT (Fall c) einen Etikettenraum ≅ freiem 𝔤-Maxwell
tragen? Test: Zustandssumme der Operator-Dimensionen (Grad-Zählung von F_d vs. Unitaritätsschranken
Δ ≥ 1 + j₁+j₂ für Spin (j₁,j₂)) — als zertifizierte Rust-Zählung durchführbar.

## §8 Probe aus §7 ausgewertet (vor Rust-Lauf geprüft)
Die geplante Zählung F_d vs. Unitaritätsschranken liefert keine Information. Konkreter Grund: freies
𝔤-Maxwell ist selbst eine CFT mit genau diesem Etikettenraum und sättigt jede solche Zählung. Deshalb
wurde kein Rust-Lauf gemacht.
Stattdessen (BEDINGT auf Komargodski–Schwimmer a-Theorem, EXTERN, physikalische Strenge):
UV = freies 𝔤-Maxwell (a_UV = dim𝔤·a_V, AF). IR = freies 𝔤-Maxwell würde Δa = 0 bei nichttrivialem Fluss
(Nichtfreiheit ist bewiesen) bedeuten ⇒ ausgeschlossen. Jede gaplose IR-Phase braucht a_IR < dim𝔤·a_V;
k < dim𝔤 Photonen (Fall b1) oder kleinere CFTs bleiben zulässig.
Ledger: H7 „IR = volle freie Gluonen“ FALSIFIED (bedingt a-Theorem). H6′ weiter OFFEN.
Nächste Probe: Restmenü {k<dim𝔤 Photonen, kleine IR-CFT} gegen die exakte globale Struktur pro Phase
(Zentrum-1-Form-Symmetrie, Ladungskonjugation, Etikettenraum) testen. G₂ (kein Zentrum) zuerst, weil
dort keine 1-Form-Symmetrie Photonen als Goldstone stützen kann.
