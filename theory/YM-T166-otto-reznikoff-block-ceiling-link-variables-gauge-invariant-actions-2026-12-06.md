# YM-T166 — Obere Schranke für Satz 97 (Otto–Reznikoff) in Linkvariablen: Block-Decke 3 − N̄·β (2026-12-06)

Zweck: entscheiden, ob Satz 97 (T162) auf der Grobmarginalen ν★ (T158 K1, T165 Satz 103) mit *irgendeiner* lokalen
Blockzerlegung der Links über die Einzellink-Schwelle β★ < 1/6 hinauskommt. Ergebnis: nein (für die untersuchten Klassen);
Blöcke verschlechtern die Schwelle sogar.

## 1. Satz 104 (BEWIESEN, eigene Herleitung; Refuter: siehe unten)
**Setting.** Periodisches Gitter, d ≥ 2, Seitenlänge L ≥ 3; Linkvariablen x_l ∈ S³ ≅ SU(2) (Einheitssphäre, Produktmetrik).
Dichte e^{−H} mit H = −β★Σ_p x_l·M_p x_{l'} + R (Wilson-Teil in der Normierung von T165: je Plaquette bilinear mit
orthogonalem M_p aus den beiden übrigen Links). H eichinvariant. Partition 𝓑 der Links in Blöcke; ρ_B, κ_BC, M wie Satz 97.
Setze r_pair := sup über Linkpaare (l,l') mit gemeinsamer Plaquette von sup_u ‖∇_l∇_{l'}R(u)‖, N_B := #{C ≠ B : B und C
haben eine gemeinsame Plaquette}, N̄ := Mittel von N_B über 𝓑.

**Aussage.**
(a) Enthält B einen inneren Platz s (alle 2d Links an s liegen in B), so ist ρ_B ≤ 3, für jedes β★ und jedes eichinvariante R.
(b) Einzellink-Block, reines Wilson (R = 0): ρ_l = 3 genau. Mit R: ρ_l ≤ 3e^{o} (o wie Satz 103).
(c) Haben B ≠ C eine gemeinsame Plaquette, so ist κ_BC ≥ β★ − r_pair.
(d) Folglich, wenn jeder Block (a) oder (b) erfüllt: λ_min(M) ≤ ρ̄ − N̄·(β★ − r_pair), ρ̄ := Mittel der ρ_B (≤ 3 bzw. ≤ 3e^{o}).

*Beweis.*
(a) Eichtransformation g an s wirkt nur auf Links an s, alle in B; H ist invariant, also auch jede bedingte Dichte
μ_B^{bc} (Ränder fest). Damit ist die Marginale von x_l (l an s) unter Links-/Rechtsmultiplikation invariant, also Haar.
Testfunktion f = a·x_l: Var f = |a|²/4, E|∇f|² = E(|a|² − (a·x_l)²) = 3|a|²/4, Quotient 3 ⇒ gap(μ_B^{bc}) ≤ 3 für jeden
Rand, also ρ_B ≤ 3.
(b) Für d ≥ 2 hat l 2(d−1) ≥ 2 Stapel; Rand so wählen, dass die Stapelsumme verschwindet (paarweise ±q). Dann ist die bedingte
Dichte Haar bzw. e^{−R}·Haar; gap(Haar auf S³) = 3, mit Holley–Stroock gap ≤ 3e^{osc R} ≤ 3e^{o}. Untere Seite: vMF-Lemma (T165).
(c) Für L ≥ 3 liegen l ∈ B, l' ∈ C in genau einer gemeinsamen Plaquette. Riemannsche Mischhesse von β★x·My auf S³×S³ ist
β★P_x M P_y (Tangentialprojektionen); bei x = My bildet M den Raum y^⊥ isometrisch auf x^⊥ ab, Norm = β★, und x = My ist
wählbar (x, y frei, M hängt nur von den beiden anderen Links ab). An dieser Konfiguration ‖∇_l∇_{l'}H‖ ≥ β★ − r_pair, und
der (l,l')-Teilblock hat höchstens die Operatornorm von ∇_B∇_C H.
(d) M ist symmetrisch; Rayleigh mit dem konstanten Vektor: λ_min(M) ≤ (1/|𝓑|)⟨1,M1⟩ = ρ̄ − (1/|𝓑|)Σ_B Σ_{C≠B}κ_BC
≤ ρ̄ − N̄(β★ − r_pair). ∎

**Zusatz (Schärfe bei Einzellinks; periodisch, L ≥ 3, R = 0).** Für reines Wilson und Einzellink-Blöcke (L ≥ 3) ist N_l = 6(d−1), κ_ll' = β★, ρ_l = 3:
obere und untere Schranke (Satz 102, Gershgorin) fallen zusammen, λ_min(M) = 3 − 6(d−1)β★ exakt. Satz 102 ist also der
genaue Wert von Satz 97 mit Einzellinks auf dem periodischen Torus, nicht nur eine Abschätzung davon (Satz 102 selbst gilt für beliebige Ränder).

## 2. Nachbarzahlen (EMPIRISCH, exakt gezählt; `block_neighbors`, Rust)
| Zerlegung | d | N_B (alle Blöcke gleich) | innerer Platz | Schwelle β★ < 3/N̄ (R = 0) |
|---|---|---|---|---|
| Einzellinks | 4 | 18 = 6(d−1) | nein, (b) | 1/6 |
| Würfel Seite m = 2,3,4,5 (Link ↦ Block des unteren Endpunkts) | 4 | 20 = d(d+1) | ja | 3/20 |
| Schachbrett-Sterne (gerader Endpunkt) | 4 | 24 = 2d(d−1) | ja | 1/8 |
| Würfel m = 2 | 3 / 2 | 12 / 6 = d(d+1) | ja | 1/4 / 1/2 |
Bedingung L/m ≥ 3 (bei L/m = 2 fallen ±μ-Nachbarn zusammen; L = 6, m = 3 gibt 10 — zulässige Zerlegung, Decke 3 − 10β★ dann schwächer). Herleitung von
d(d+1): 2d Flächennachbarn plus d(d−1) Diagonalnachbarn z+μ−ν (Plaquette in der Würfelecke mit (x+μ,ν) und (x+ν,μ)).

## 3. Folgen
- **Lokale Würfel- (L/m ≥ 3) und Sternzerlegungen helfen Satz 97 in Linkvariablen nicht.** Decke 3 − 20β★ bzw. 3 − 24β★
  (R = 0), schlechter als die bewiesene Einzellink-Schwelle 3 − 18β★. Für Zerlegungen mit kleinem N̄ (Slabs N = 2, Würfel
  L/m = 2 N = 10, Gesamtblock N = 0) ist die Decke schwächer bzw. leer; dort ist ρ_B selbst die offene Größe. Der Grund: ρ_B bleibt ≤ 3 (Eich-Haar-Marginale, a), während
  κ_BC als Supremum der Operatornorm mit der Blockgröße nicht fällt (c).
- **Satz 97 auf ν★ (T162 §2, T165 Satz 103), BEDINGT** auf R★ eichinvariant an inneren Grobplätzen und Einheits-S³-Produktmetrik
  (OFFEN, T165): mit Einzellinks nötig β★ < 3e^{o}/18 + r_pair, mit Würfeln (L/m ≥ 3) bzw. Sternen β★ < 3/20 + r_pair bzw.
  3/24 + r_pair (d = 4); allgemein für Klasse (a) nur β★ < 3/N̄ + r_pair. Bei β★ ≈ 2 scheitert damit jede Zerlegung der Klasse
  (a) mit N̄ ≥ 2 (Decke ≤ 3 − 2(2 − r_pair) < 0 für r_pair < 1/2), Slabs eingeschlossen; nicht erfasst sind N̄ < 2 (praktisch
  Zwei-/Gesamtblock-Zerlegungen = ursprüngliches Lückenproblem). Mit der EXTERN-Erreichbarkeit (hep-lat/0609047v2: ein Blockschritt β★ ≈ 2.0–2.5, |β_1| ≲ 0.3) ist das nach einem
  Schritt ausgeschlossen, solange o, r_pair klein sind. Satz 97 in Linkvariablen verlangt für diese Zerlegungsklassen also als *Eingabe*, dass die
  Grobkopplung bereits tief im Starkkopplungsgebiet liegt (ℓ★ ≫ ξ) — eine nichtperturbative Aussage vom Typ der Lücke selbst.
- **DO-NOT-RE-ATTACK:** Satz 97/Otto–Reznikoff auf Würfel-, Stern- oder Einzellink-Zerlegungen von ν★ bei β★ ≥ 3e^{o}/18 + r_pair.
- **Nicht ausgeschlossen (OFFEN):** (i) Blöcke ohne inneren Platz mit R ≠ 0, für die (a)/(b) nicht greift; (ii) Eichfixierung
  oder andere Variablen (Plaquette-/Holonomie-Koordinaten), in denen ρ nicht durch die Eich-Haar-Marginale auf 3 gedeckelt ist;
  (iv) Zerlegungen mit N̄ < 2 bzw. großskalige Blöcke, deren ρ_B T166 nicht beschränkt (≈ ursprüngliches Lückenproblem);
  (iii) gewichtete/zeitabhängige Varianten (Satz 98 punktweise mit Eigenfunktionsgewicht), die nicht über sup κ laufen.
- **Kontrollen.** Maxwell/U(1): gleiche Herleitung auf S¹ gibt ρ_B ≤ 1 und die Decke 1 − N̄β★ — konsistent (U(1) hat nur
  eine Starkkopplungslücke). Zentrumsloses G₂: (a) braucht nur Eichinvarianz und Haar-Marginale, gilt also analog mit der
  Lücke des Laplace auf G₂ (ohne Rechnung, Vermutung).

## Reproduce
```
cd /root/fruits/research/YM-001/compute/ym_barrier && cargo build --release --bin block_neighbors
./target/release/block_neighbors 4 9 3   # d L m (m=0: Sterne); erwartet N=20, alle Blöcke mit innerem Platz
```
block_neighbors.rs sha256 0d78f0ecc4b3d01e…, 2026-12-06.

## Refuter
2026-12-06 confirmed 0.88: (a)–(d), Zusatz, Tabelle nachgerechnet (MC-Rayleigh 2.99876; Mischhessen-Norm 1 bei x = My; Zählungen
reproduziert, sha passt). Korrigiert: Folgen 1–2 waren für allgemeine Klasse (a) überzogen (Gegenbeispiele Slabs N = 2, L/m = 2
N = 10) → auf Zerlegungsklassen eingeschränkt; Voraussetzungen R★ eichinvariant + Metrik ergänzt; Zusatz nur periodisch; Code-
Guard m | L bzw. L gerade ergänzt. Die N̄ ≥ 2-Aussage bei β★ ≈ 2 ist nachträglich von mir ergänzt (einfache Folge von (d), nicht refutiert).
