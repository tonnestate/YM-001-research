# YM-T167 — Eichfixierte Lücke von T166: Axialeichung, frustrierter Rand, Stabilisator-Decke (2026-12-06)

Frage: T166 (a) deckelt ρ_B ≤ 3 über die Resteichsymmetrie an einem inneren Platz. In Axialeichung (alle Links in
Richtung 0 gleich 1) gibt es keine lokale Resteichsymmetrie mehr. Kann ρ_B dort mit β wachsen und Satz 97 bei β★ ≈ 2 retten?

## 1. Lemma 105 (BEWIESEN): Stabilisator-Decke
Ist die bedingte Blockdichte für einen Rand invariant unter dem Stabilisator O(3)_a ⊂ O(4) eines Einheitsvektors a,
gleichzeitig auf alle Blocklinks angewandt, so gilt ρ_B ≤ 3/s − 1 mit s := E sin²ψ_l und ψ_l := ∠(x_l, a), für jeden Link l ∈ B.
*Beweis.* Die Marginale von x_l ist O(3)_a-invariant. Für f = v·x_l mit v ⊥ a gilt E f = 0 und E f² = |v|² s/3.
Außerdem ist E|∇f|² = |v|² − E f². Der Rayleigh-Quotient ist also 3/s − 1. ∎
(Haar ist der Spezialfall s = 3/4, Quotient 3, vgl. T166 (a).)

## 2. Anwendung: Axialeichung, Block = ein räumlicher Link über 2 Zeitschichten (d = 4)
**Variablen.** Axialeichung mit offener (oder unendlicher) Zeitrichtung, Wilson mit R = 0. Auf dem periodischen Torus bleibt eine
Zeitschicht P(x) frei (Polyakov); U₀ ≡ 1 überall wäre eine Einschränkung des Maßes, keine Eichfixierung. Es bleibt eine
Resteichsymmetrie: zeitunabhängige g(x), also nicht zeitlokal. Faddeev–Popov ist trivial, das Maß ist e^{−H}·∏Haar auf den räumlichen Links.
**Übertragung.** Die Eichgruppe wirkt isometrisch. Für eichinvariante f gilt deshalb E_orig|∇f|² ≥ E_axial|∇F|² bei gleicher Varianz,
also gap_orig|inv ≥ gap_axial. Eine Lücke in Axialvariablen ist damit ein gültiges Zertifikat.
Ein Block ist B = {x₁ = x_l(t₀), x₂ = x_l(t₀+1)}.
**Rand.**
- Zeitliche Plaquetten liefern βx_l(t₀−1)·x₁ und βx_l(t₀+2)·x₂. Wähle x_l(t₀−1) = a und x_l(t₀+2) = −a.
- Räumliche Stapel (je 2(d−2) = 4 pro Link) heben sich paarweise auf (±q).
- Die innere zeitliche Plaquette gibt βx₁·x₂.
**Dichte.** Damit ∝ exp(β(a·x₁ − a·x₂ + x₁·x₂)), also O(3)_a-invariant. Lemma 105 gilt.
**Quadratur** (EMPIRISCH, `axial_chain`, Mittelpunktsregel n³, n = 200 und 400 stimmen auf 1e−5 überein):
| β | 0 | 0.5 | 1 | 2 | 4 | 8 | 20 | 50 |
|---|---|---|---|---|---|---|---|---|
| s | 0.750 | 0.744 | 0.733 | 0.714 | 0.702 | 0.711 | 0.733 | 0.743 |
| ρ_B ≤ 3/s − 1 | 3.00 | 3.03 | 3.09 | 3.20 | 3.27 | 3.22 | 3.10 | 3.04 |

Für β → ∞ geht s → 3/4. Am frustrierten Optimum liegt x₁ bei 60°, x₂ bei 120° von a, also sin² = 3/4. Die Decke bleibt ≈ 3 gleichmäßig in β.

**Nachbarn.** κ_BC ≥ β, wie in T166 (c). Für zeitliche Paare ist M = I, die Norm β wird bei x = y erreicht. Der Block hat
- 6(d−2) = 12 Kettennachbarn über räumliche Plaquetten (Zeitfenster ausgerichtet),
- 2 zeitliche Nachbarn,

also N = 14, und zwar für Bulk-Blöcke. Folge mit T166 (d) und einem Bulk-Testvektor: λ_min(M) ≤ 3.28 − 14β★ + O(β★/L_t).
Der Scan sup_β(3/s−1) = 3.274 (β ∈ [2,8], Schritt 0.25; Refuter) stützt die Zahl 3.28. Die Schranke ist < 0 für β★ ≳ 0.24, insbesondere bei β★ ≈ 2.
Zum Vergleich: Einzellinks in Axialeichung haben ρ_l = 3 (Stapel aufhebbar) und N = 6d − 10 = 14.
- Bei offener Zeitrichtung (alle Zeilen ≤ 14) gibt Gershgorin die Untergrenze 3 − 14β★.
- Der Bulk-Testvektor gibt die Obergrenze 3 − 14β★ + O(β★/L_t).
- Gleichheit gilt nur für L_t → ∞. Auf dem Torus mit Polyakov-Schicht (Zeilen bis 18) liefert Gershgorin nur 3 − 18β★.
Das ist eine kleine Verbesserung gegenüber 3 − 18β★ ohne Eichfixierung, aber keine Rettung.

## 3. Einordnung
- **Mechanismus** (gezeigt nur in Axialeichung, für Einzellinks und Zeit-2-Ketten, R = 0; mit R ≠ 0 nur bis auf den
  Holley–Stroock-Faktor e^{osc R}, da R nicht O(3)_a-invariant ist): ρ_B ist ein Infimum über *alle* Ränder. Frustrierte Ränder erhalten eine
  Stabilisatorsymmetrie und halten die Links O(1) vom Symmetriezentrum entfernt. Dann bleibt ρ_B ≈ 3, während Σκ ∝ β wächst.
  Axialeichung entfernt die Eich-Haar-Marginale (T166 a), aber nicht diese Frustrationsdecke.
- **Vermutung (OFFEN):** Für jede lokale Blockzerlegung in jeder lokalen Eichfixierung gibt es einen Rand mit ρ_B ≤ C
  (C unabhängig von β und der Blockgröße). Gilt zusätzlich κ_BC ≥ cβ★ für Nachbarblöcke (in Eichungen mit nichttrivialer FP-Determinante unbewiesen), so wäre Satz 97
  mit sup-κ für β★ ≳ C/(cN̄) generell tot. Stützend (kein Beweis): Lange Zeitketten mit frustrierter Endverdrillung haben ein
  mittleres Glied nahe 90°, also s ≈ 1 und Decke ≈ 2 (Refuter).
  Belegt sind nur Einzellinks und 2-Ketten in Axialeichung (dieser Eintrag) sowie Blöcke mit innerem Platz (T166).
- **Nicht ausgeschlossen:** Verfahren ohne Gleichmäßigkeit über Ränder. Gewichtete/typische Ränder (T163 Satz 98 mit
  Eigenfunktionsgewicht), Mehrskalen-Bakry–Émery über Polchinski-Fluss (2610.35759, nur Treffer, nicht gelesen) oder
  Martinelli–Olivieri-Endlichgrößenkriterien in Boxen ≫ ξ (aus Erinnerung, EXTERN). Diese sind der verbleibende lokale Weg zu K1.

## Reproduce
```
cd /root/fruits/research/YM-001/compute/ym_barrier && cargo build --release --bin axial_chain && ./target/release/axial_chain 400
```
axial_chain.rs sha256 f30464c715887f44…, 2026-12-06.

## Refuter
2026-12-06 confirmed 0.87 (Kern: Lemma 105, Tabelle, Decke < 0 bei β★ ≈ 2).
- Nachgerechnet: n = 100/200/400 auf 1e−4, unabhängiges MC-Rayleigh (β = 2: 3.198 vs 3.206).
- Korrigiert:
  - Torus-Setting: offene Zeitrichtung bzw. Polyakov-Schicht;
  - 'exakt' → Gershgorin + Bulk-Testvektor, Gleichheit nur für L_t → ∞;
  - §3 auf Axialeichung eingeschränkt, R ≠ 0 als Annahme ergänzt;
  - Übertragung gap_orig ≥ gap_axial ergänzt.
