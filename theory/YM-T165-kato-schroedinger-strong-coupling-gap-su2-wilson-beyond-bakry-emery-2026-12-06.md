# YM-T165 — Starkkopplungs-Lücke für SU(2)-Wilson über Bakry–Émery hinaus: Kato–Schrödinger (Satz 99/100) + H/3-Lemma

Datum 2026-12-06. Baut auf T164 (Satz 99, Satz 100, §9). Euklidische Gitter-Yang–Mills, SU(2), Wilson-Wirkung, Langevin-
Dynamik auf Links x_l ∈ S³ (Einheitsradius, Ric = 2), μ ∝ exp(β Σ_p ½tr U_p) = exp(β Σ_p x_l·w_p), w_p Staple.
Normierung: Shen–Zhu–Zhu (SZZ, CMP 400 (2023), ZITAT aus T007) schreiben S = Nβ_SZZ Σ Re Tr U_p, also β = 4β_SZZ für N = 2.

## 1. Lemma (H/3, BEWIESEN)
Für H = −G·x auf S³ (G ∈ ℝ⁴ fest) und μ_G ∝ e^{−H}: −L_G + G·x ≥ 0 auf L²(μ_G).
*Beweis.* Grundzustandstransformation: −L_G ≅ −Δ + W_H, W_H = |∇H|²/4 − ΔH/2, ΔH = 3G·x (Hess(a·x) = −(a·x)g auf S³).
Also W_H + G·x = |∇H|²/4 − ΔH/6 ≥ |∇H|²/36 − ΔH/6 = W_{H/3}, und −Δ + W_{H/3} ≅ −L für e^{−H/3}, also ≥ 0. ∎
Numerische Kontrolle: r_single(b) = λ₀(−L_b + 2 + b x₀) ≥ 2 und monoton (T164 §5: 2.000, 2.042, 2.166, 2.647, …).

## 2. Satz 101 (BEWIESEN; Refuter confirmed 0.88, Primärquelle SZZ arXiv:2204.12737 gelesen vom Refuter)
SU(2)-Wilson auf endlichem Volumen (beliebige Randbedingungen bzw. Torus mit Seitenlänge L ≥ 2), Langevin-Generator L.
Die Schranke ist volumen- und randunabhängig. Dann
    gap(L) ≥ 2 − 6(d−1)β,   positiv für β < 1/(3(d−1))  (d = 4: β < 1/9, d.h. β_SZZ < 1/(12(d−1)) = 1/36).
*Beweis.* Satz 99 mit Blöcken = Links: V_l = Ric + λ_min(Hess_l H) − Σ_{l'}κ_{ll'}. Pro Plaquette p ∋ l: Hess_l-Beitrag
β(x_l·w_p)g; Mischhesse zu jedem der drei Partnerlinks ≤ β in Norm (Einheitsquaternionen-Multiplikation orthogonal) —
Σκ ≤ 3·2(d−1)β. Mit G_l = βΣ_p w_p: V_l ≥ 2 + G_l·x_l − 6(d−1)β. Satz 100 mit Cluster {l} (Staples als Rand fixiert):
λ₀(−L_l + V_l) ≥ λ₀(−L_l + G_l·x_l) + 2 − 6(d−1)β ≥ 2 − 6(d−1)β nach dem Lemma (bedingte Verteilung von x_l ist μ_{G_l}). ∎
**Kontrolle:** Die punktweise Fassung (Bakry–Émery, inf V ≥ 2 − |G| − 6(d−1)β ≥ 2 − 8(d−1)β) ergibt β < 1/(4(d−1)), d.h.
β_SZZ < 1/(16(d−1)) — **genau die SZZ-Schwelle**. Damit stimmt die Normierung, und Satz 101 verbessert SZZ um den Faktor 4/3
im Starkkopplungsbereich. Vergleich (heterogen: Dobrushin betrifft Eindeutigkeit/Einfluss, nicht direkt die Lücke): Dobrushin (T090/T091) β < 1/18
(g² > 72); SZZ β < 1/12 (g² > 48); Satz 101 β < 1/9 (g² > 36), d = 4. Nicht scharf: bei b = 0 ist die bedingte Lücke 3,
r aber 2.
**Maxwell-Kontrolle:** U(1) (S¹, Ric = 0): dieselbe Rechnung gibt gap ≥ 0 − 6(d−1)β — leer, wie T164 §2 verlangt (U(1)
hat im Starkkopplungsbereich zwar eine Lücke, aber diese Methode sieht sie nicht; keine falsche Positivaussage).

## 3. Einordnung
- Das ist ein Gitter-Starkkopplungsresultat (Konstantenverbesserung), **kein** Fortschritt am Kontinuumsproblem: g² > 36
  liegt weiter im Fenster-Oberbereich (T091: ε_B < g < √72 unkontrolliert → jetzt ε_B < g < 6 für diese Methode).
- Die Verbesserung kommt ausschließlich aus Kato + H/3: Der Feldterm G·x, der bei Bakry–Émery im Worst Case −|G| kostet,
  wird vom bedingten Maß selbst absorbiert. Die Kopplung Σκ = 6(d−1)β (3 : 1-Struktur, T164 §9) bleibt der Engpass.
- Provenienz: **bekannte Methode, neue Anwendung** — Satz 99 ist verwandt mit dem Helffer–Sjöstrand-Kriterium über den
  Witten-Laplace auf 1-Formen bzw. Otto–Reznikoff (EXTERN, aus Erinnerung, nicht gelesen). SZZ arXiv:2204.12737 (ZITAT,
  Refuter las Assumption 1.1, Lemma 4.1, (4.8): S = Nβ Re Tr, Ric = 1 in HS-Metrik = Radius √2 ⇒ Normierung bestätigt).
  Literaturstand (Refuter, 3 Suchen, nicht erschöpfend): arXiv:2401.13299 (SZZ Yang–Mills–Higgs, gelesen) gleiche
  reine-YM-Bedingung; arXiv:2505.16585 (Cao–Nissim–Sheffield, gelesen) Flächengesetz U(N) großes N, β₀(d) nicht explizit;
  arXiv:2610.35286 (Piazza–Shen, nur Treffer) LSI d = 2 alle β. Kein SU(2)-Resultat mit β_SZZ ≥ 1/(12(d−1)) gefunden.
  Neuheit: research-level, nicht etabliert. Offene Provenienzprobe: Helffer 1999–2002, Otto–Reznikoff 2007.
- Keine Massenlücken-Behauptung: uniforme Poincaré + SZZ-Kommutatorargument (Cor. 4.11) würde plausibel exponentiellen
  Zerfall für jeden straffen Limes geben — hier nicht bewiesen, ebenso keine Eindeutigkeit des Limes.

## 4. Satz 102: Otto–Reznikoff (Satz 97) + vMF-Lemma (BEWIESEN; ersetzt Satz 101)
**vMF-Lemma (BEWIESEN; Beweis vom Refuter, von mir nachgerechnet).** Für μ_b ∝ e^{b x·e} auf der Einheits-S^n gilt
gap(μ_b) ≥ n für alle b ≥ 0 (Gleichheit bei b = 0).
*Beweis.* Sektoren f = g(ψ)Y_l; Gewicht w = sin^{n−1}ψ e^{b cosψ}, W = w′/w = (n−1)cotψ − b sinψ.
- l = 1: A = −∂² − W∂ + (n−1)/sin²ψ. Für u_a = sinψ e^{−a cosψ} > 0 gilt Au_a/u_a = n + (b − (n+2)a)cosψ + a(b−a)sin²ψ
  (Kontrolle a = 0: Au = sinψ(n + b cosψ), von Hand). Mit a = b/(n+2): Au/u ≥ n ⇒ Sektorboden ≥ n (Grundzustands-/Barta-
  Darstellung, u ~ sinψ an den Polen).
- l = 0: Ist Lg = −λg, so erfüllt h = g′ (verschwindet an beiden Polen) (A + b cosψ)h = λh, da W′ = −(n−1)/sin²ψ − b cosψ.
  Mit a = 2b/(n+2): (A + b cosψ)u/u = n + a(b−a)sin²ψ ≥ n ⇒ λ ≥ n.
- l ≥ 2 liegt über l = 1 (Zentrifugalterm monoton in l). ∎
Symbolische Kontrolle (Refuter, sympy, Residuum 0) und numerisch `su2_kato 2000|4000 vmf`: min(gap − 3) = −6e−7 bei b = 0.
Monotonie in b: nur EMPIRISCH (401 Werte b ∈ [0, 20]), nicht bewiesen und nicht benötigt.

**Satz 102 (BEWIESEN, Poincaré-/Spektrallückenaussage; Refuter confirmed 0.87).** SU(2)-Wilson, Langevin, endliches
Volumen, beliebige Ränder: gap ≥ 3 − 6(d−1)β; d = 4: β < 1/6 (g² > 24); in SZZ-Einheiten β_SZZ < 1/(8(d−1)).
*Beweis.* Satz 97 (T162; eigener Beweis dort BEWIESEN, Prior Art Otto–Reznikoff/Helffer EXTERN, aus Erinnerung) mit Blöcken =
Links: bedingte Verteilung von x_l ist μ_{G_l} mit |G_l| ≤ 2(d−1)β, also ρ_l ≥ 3 (Lemma, für jedes b). Jede Plaquette ist
bilinear x_l·M x_{l'} mit orthogonalem M ⇒ Mischhesse je Plaquette ≤ β; **Zeilensumme** Σ_{l'}κ_{ll'} ≤ 6(d−1)β (auf dem
L = 2-Torus teilen gegenüberliegende Links zwei Plaquetten, κ_{ll'} bis 2β — nur die Zeilensumme ist sicher). Gershgorin:
λ_min(M) ≥ 3 − 6(d−1)β. ∎
**Ersetzt Satz 101** (Kato sieht bei b = 0 nur 2 statt der wahren Lücke 3). Vergleich heterogen: SZZ beweisen eine
**LSI** bei β_SZZ < 1/(16(d−1)); Satz 102 ist nur Poincaré, dafür mit doppelter Schwelle.
**Literatur (Refuter, nicht erschöpfend):** 2204.12737 SZZ (gelesen) 1/(16(d−1)) LSI+Poincaré; 2401.13299 SZZ-YMH (gelesen)
gleich; 2510.22788 Nissim (gelesen) U(N), β ≤ 10^{−6d}; 2611.39042 Shen (gelesen) nicht explizit; 2505.16585 CNS Flächengesetz;
2610.35286 Piazza–Shen (nur Treffer) d = 2. Keine Schwelle 1/(8(d−1)) oder besser gefunden; Adhikari/Cao/Chatterjee nicht
gezielt gesucht, Otto–Reznikoff 2007 nicht gelesen. Neuheit: research-level, kein Anspruch.
Maxwell: U(1) (S¹): bedingte vMF-Lücke auf S¹ ist ≥ 1 (Lemma mit n = 1), also gap ≥ 1 − 6(d−1)β > 0 für β < 1/18 — eine
Starkkopplungs-Lücke, die U(1) im Gitter tatsächlich hat (kein Widerspruch zur Maxwell-Kontrolle, die das Kontinuum betrifft).

## 5. Satz 103: Störungsform und hinreichendes Kriterium für die S4-Eingabe (Refuter: Satz confirmed 0.85)
**Satz 103 (BEWIESEN als Implikation).** Sei ν eine Dichte e^{−H} auf (S³)^{Links} mit Produktmetrik, H = −β★Σ_p x_l·w_p + R,
R glatt. Setze o := sup_l sup_{u_{≠l}} osc_{x_l}R(·, u_{≠l}) (Oszillation in einer Linkvariablen, Supremum auch über die
festen übrigen Links), r₂ := sup_l Σ_{l'}
sup‖∇_l∇_{l'}R‖. Dann gap ≥ 3e^{−o} − 6(d−1)β★ − r₂.
*Beweis.* Holley–Stroock auf der Faser: ρ_l ≥ e^{−o}·gap(μ_{G_l}) ≥ 3e^{−o} (vMF-Lemma); κ-Zeilensumme ≤ 6(d−1)β★ + r₂;
Satz 97 + Gershgorin. ∎
**Hinreichendes Kriterium (BEDINGT; ~~Reduktion~~ — jede glatte Dichte hat diese Form).** Ist die Grobmarginale ν★ (T158 K1) bei ℓ★ von dieser Form mit 3e^{−o} − 6(d−1)β★ − r₂ ≥ κ > 0,
volumen-uniform, so hat ν★ eine Poincaré-Lücke ≥ κ auf allen (insbesondere eichinvarianten) Funktionen, d. h. q(p) ≥ κ‖p‖² —
die **S4-Eingabe**. ~~Das ist K1 in der Lückenform (m_B > 0)~~ (Refuter: falsch; m_B in T084 §5 ist eine Transferoperator-
Größe, nach T158 S4′ strikt stärker; zu m_B/m_IR fehlt G10, θ < 1, OFFEN). Die Kato-Fassung von K1 in T158 (inf spec(−Δ + ρ_hor + ρ_geo)) wird dabei **nicht**
benutzt; Satz 103 ist ein alternativer Weg über Otto–Reznikoff. Offen: Normierung der Grobvariablen — die Metrik des
Blockraums G^{E_b} (Riemannsche Submersion, T104 Satz 1.2) ist nicht notwendig die Einheits-S³-Produktmetrik; Konstanten
skalieren mit dem Radius (gap ∝ 1/r²). Lebt ν★ auf dem räumlichen (d−1)-Gitter, ist die Plaquettenzahl 6(d_s−1); 18 ist
konservativ.
**Einordnung (ehrlich).** Physikalisch erwartet man im Confinement-Regime, dass die effektive Kopplung bei großen Blöcken
gegen β★ → 0 läuft — dann wäre die Bedingung für hinreichend großes ℓ★Λ erfüllt. Das zu **beweisen** verlangt Kontrolle
von ν★ über das Fenster ε_B < g < √24 (statt √72 bei Dobrushin, T091) — derselbe offene Kern, aber mit niedrigerer
Zielschwelle: g★² > 24·e^{o}-korrigiert statt g² > 72. Kein Zirkelschluss, aber auch kein Beweis von K1.

**Physikalische Erreichbarkeit der Zielschwelle (EXTERN, vom Subagenten gelesen, nicht von mir).** Tomboulis–Velytsky
(hep-lat/0609047v2, PoS LAT2006:077, Tab. 3): ein Dezimierungsschritt (Faktor 2) von β = 2.5 auf 32⁴, Ansatz mit 8
Darstellungen, liefert β_{1/2} ≈ 1.99–2.55 und adjungiert β_1 ∈ [−0.31, 0.12]; keine Iteration berichtet. Damit liegt die
Zielschwelle β★ < 1/6 (Satz 102/103) etwa einen Faktor 12–15 unter den Ein-Schritt-Werten. Erreichbar ist sie — wenn
überhaupt — erst für Blöcke deutlich größer als die Korrelationslänge (ℓ★ ≫ ξ, tief im Confinement-Regime, wo die
effektive Kopplung zum Starkkopplungs-Fixpunkt β = 0 laufen sollte; physikalische Erwartung, nicht belegt). Das ist mit
ℓ★Λ = O(1) (große Konstante) verträglich, aber jede Kontrolle von ν★ bei solchen ℓ★ ist dasselbe offene Fensterproblem.
Zudem gehen höhere Darstellungen in o und r₂ ein (adjungiert |β_1| ~ 0.3 ≫ 1/6 bei einem Schritt).

## Reproduce
Herleitung; numerische Kontrolle des Lemmas: `cd compute/ym_barrier && ./target/release/su2_kato 2000` (Spalte r); vMF-Lemma: `./target/release/su2_kato 2000 vmf`.
