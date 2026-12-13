# YM-T177 — Satz 98 auf ℝⁿ; H176 als möglicher Weg zu starker Mischung; Konsolidierung T170–T176 (2026-12-06)

Status: Refuter 2026-12-06: prototype 0.70; Lemma 130 nach Korrektur tragfähig, Bem. 131 umgeschrieben (Original: kill), Bem. 132 confirmed 0.85, Tabelle korrigiert. Schließt die Bedingtheit von T176 Prop 128 (Refuter-Probe 1) und ordnet H176 ein.

## Lemma 130 (Satz 98/98.1 für Fasern ℝ^{n_i}) — Beweisskizze, Prüfung ausstehend
Setting: X = Π_i ℝ^{n_i} (oder gemischt mit kompakten Faktoren), μ = e^{−H}dx/Z, H ∈ C^∞ mit
 (H1) Hess H ≥ −c·Id (c<∞), (H2) W := ¼|∇H|² − ½ΔH → +∞ für |x|→∞ (Witten-Confinement).
Dann: (a) L = Δ − ∇H·∇ ist auf C_c^∞ wesentlich selbstadjungiert in L²(μ) (vollständige Mannigfaltigkeit, Ric+Hess H ≥ −c; Bakry–Gentil–Ledoux 2014 Kor. 3.2.2/Thm 3.2.1, EXTERN-Standard).
(b) Konjugation f = e^{H/2}g bildet −L unitär auf −Δ+W ab; (H2) ⇒ kompakte Resolvente ⇒ diskretes Spektrum, erste Anregung existiert, glatt (elliptische Regularität).
(c) Integrierte Bochner-UNGLEICHUNG E(Lf)² ≥ E[|∇²f|² + Hess H(∇f,∇f)] auf D(L): Gleichheit auf C_c^∞ (partielle Integration), Übergang per Abschluss — |∇²f|² über (H1), Hess-H-Term nur via Fatou (Hess H nach oben unbeschränkt, z.B. φ⁴), daher nur „≥“; genügt für Satz 98.
 (H3) sup_u ‖∇_i∇_jH(u)‖ < ∞ (κ_ij endlich) und u↦ρ_i(u_{≠i}) messbar — zusätzlich nötig. Im nichtkompakten Fall kann inf ρ_i = 0 sein: (a) von Satz 98 dann trivial, (b)/(c) unberührt.
 (H1) ist für die wesentliche Selbstadjungiertheit (a) nicht nötig (vollständige gewichtete Mannigfaltigkeit).
(d) Bedingte Fasermaße μ(·|u_{≠i}) erfüllen (H1),(H2) in u_i gleichmäßig auf Kompakta von u_{≠i} ⇒ Faser-Spektralsatz, ρ_i(u_{≠i}) > 0.
Mit (a)–(d) laufen die Schritte von Satz 98 (punktweise Bochner, Turm-Eigenschaft, Perron) wortgleich; Satz 98.1 ist reine Algebra.
φ⁴ aus T176: Hess H ≥ −2β·Id, W ≈ β²Σφ_i⁶ → ∞, κ_ij=2Jβ ⇒ (H1)–(H3) erfüllt. Lemma 130 trägt nur die η-Kontraposition in T176; das Gegenbeispiel selbst (gap→0, T176 (iv)) braucht Satz 98 nicht. Prop 128 bleibt bedingt auf LRO (EXTERN FILS 1978) und auf die nicht ausgeschriebene Defekt-Seltenheit (discovery).

## Bemerkung 131 (H176 und starke Mischung) — korrigiert, research
~~H176 ist eine Umschreibung von starker Mischung; (α) wird nicht benötigt~~ (Refuter: falsch). Zwei verschiedene Defektbegriffe: van den Berg–Maes-Disagreement-Perkolation (Kopplung zweier Randbedingungen, p_i = sup TV der Einzelplatz-Bedingten; bei großem β nahe 1) ≠ T163-Defekte D_i={V_i<v₀} (Eigenschaft EINER Konfiguration). Keine Implikation in eine Richtung belegt.
Haltbar: H176 wäre EIN hinreichender Weg zu starker Mischung von ν★ — der Beweis bräuchte ein Kopplungs-/Kontraktionsargument mit konfigurationsabhängigen guten/schlechten Plätzen, das gerade (α) benutzt; starke Mischung ⇒ uniforme Lücke ist bekannt (Stroock–Zegarlinski, Yoshida, Martinelli–Olivieri; EXTERN, ungelesen), braucht aber endliche Reichweite/schnellen Abfall (für ν★ unbekannt) und eichinvariante Behandlung. Status: research; nächste Probe: Implikation H176 ⇒ starke Mischung ausschreiben oder fallen lassen.

## Bemerkung 132 (kompakte S³-Fasern, d=4: Stand) — confirmed 0.85
SU(2)-Linkfaser ist von-Mises–Fisher auf S³ (Morse mit nur Min und Max, keine Index-1-Sättel) ⇒ keine Max-Mode-Schranke wie T176 Prop 129. Auf Gitterskala nahe der Identität: ρ ≈ 6β, Σκ = 18β (je 6=2(d−1) Plaquetten, 18 Nachbarlinks, κ=β; Ric_{S³}=2 ist O(1), vernachlässigbar; die Max-Schranke 18β bindet nicht) ⇒ V ≈ −12β: (α) scheitert überall — Maxwell-artige IR-Struktur, bekannt aus T162 §2/T166. Kompaktes H0 ist für YM nur auf ν★ (Skala ℓ★, effektive Kopplung O(1)) sinnvoll und dort ohne K2-Eingabe nicht entscheidbar.

## Konsolidierung T170–T176 (Stand der Ansätze zu K1)
| Linie | Ergebnis | Status |
|---|---|---|
| Zellen-Dezimierung + einfaches Dobrushin (T170) | ausgeschlossen bei großem β | DO-NOT-RE-ATTACK (nur diese Kombination) |
| Wärmeleitungs-Blockung (T171) | exakte Identitäten; Glättung erzeugt keine künstliche Rate | BEWIESEN (Sätze 112–114, 116 bei b=1); 115-Lesart research, 116 b>1 prototype |
| Kommutator-Kontraktion (T172) | Γ ≈ 2C₂(adj)/C₂(R)δ²; nur für unabhängige Holonomien | Lemma 118/119 BEWIESEN; Lemma 120 Refuter ausstehend; global OFFEN |
| Faltungsverdünnung (T173) | gilt auch für U(1) | kein nicht-abelscher Hebel |
| Fusionswechsel (T174/T175) | topologisch bzw. Mischung; führender Eigenwert Perron-geschützt, C-ungerader Sektor kontrahiert | prototype 0.70/0.80, H175 BEDINGT; Ledger-Vermerk „nicht erneut bei nichtnegativen Amplituden“ |
| Defekt-Reduktion (T163/T176/T177) | (α)+Seltenheit ⇏ DGE (ℝ-Fasern); H176 möglicher Weg zu starker Mischung | Prop 128 BEDINGT (LRO, Seltenheit); H176 research |
Interpretation (Vermutung, OFFEN — keine Befundaussage; T173 endete an U(1)-Hindernis, nicht an ν★): Die lokal/algebraisch kontrollierten Linien enden überwiegend bei einer Eigenschaft der renormierten Grobmarginale ν★ bei ℓ★ (Mischung/Dominanz), die ohne UV-Kontrolle des effektiven Wirkungsflusses (K2, Bałaban-Typ) nicht zugänglich ist. Nächster Ansatzpunkt daher K2-Seite: welche minimale UV-Information (Oszillations-/Polymerschranke der effektiven Wirkung bei ℓ★) würde ν★-Mischung implizieren.
