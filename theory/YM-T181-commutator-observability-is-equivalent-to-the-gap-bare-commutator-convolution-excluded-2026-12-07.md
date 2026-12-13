# YM-T181 — Kommutator-Observabilität ist äquivalent zur Lücke; nackte Kommutator-Faltung ausgeschlossen (2026-12-07)

Status (Refuter 2026-12-07, confirmed mit Korrekturen, 0.88): §0 BEWIESEN; Lemma 142 Hauptschranke BEWIESEN, Caveat (ii) korrigiert; Satz 143 BEWIESEN (qualitative Äquivalenz); Prop 144 BEDINGT (räumliche Dimension ≥ 2). Anlass: Owner-Vorschlag 2026-12-07 (Fragen 4/5, Block-Dobrushin).

## 0. Abgleich der Owner-Punkte 1–2 mit dem Bestand
Konvention des Owners: E R(U) = e^{−s c_R/2} (Generator Δ/2). Dann
- q_R(s) = 1 − ½C_A C_R s² + O(s³) = Lemma 119 (T172) umgerechnet; der Refuter von T180 bestätigte den Koeffizienten.
- SU(2)-fund.: q = 1 − ¾(1−e^{−s})² = Lemma 120 (Code-Konvention exp(−2sC): ¾(1−e^{−4s})²). Die Tabelle (0.993208 / 0.883886 / 0.700318 / 0.439266 / ¼) ist nachgerechnet.
- Haar: E R(C) = I/d_R² = Lemma 118. Mit einem Haar⊗Haar-Anteil ε der gemeinsamen Verteilung folgt ‖E R(C)‖ ≤ 1−ε(1−1/d_R²) (Mischung, Dreiecksungleichung) — BEWIESEN, trivial.
- Darstellungsuniform mit d_min = kleinste nichttriviale Dimension: SU(2) 1−¾ε, SU(3) 1−(8/9)ε, G₂ 1−(48/49)ε, U(1) 1 (keine Kontraktion).
- Allgemeiner Heat-Kernel-Fall ohne Haar-Anteil: Satz 141 (T180), Rate c_* (G₂: c(7), nicht c(adj)).

## 1. Lemma 142 (Doeblin aus Oszillation) — BEWIESEN
Sei p(U,V|η) = e^{−S(U,V;η)}/Z_η bzgl. Haar⊗Haar. Dann gilt p ≥ e^{−osc_{U,V}S}, denn Z_η ≤ e^{−inf S}. Also ist ε₀ = e^{−M} der Haar-Anteil, sofern sup osc ≤ M.
Grenzen:
- (i) Für Wilson ist osc = O(β·#Plaketten). Gleichmäßigkeit in a ist nur auf Blockskala ℓ★ für die effektive Wirkung denkbar. Das IST die Crossover-Kontrolle K2: Bałaban kontrolliert nur das Small-Field-Regime bei kleinem g_k. → OFFEN, identisch mit dem K2-Kern aus T177/T178.
- (ii) KORRIGIERT. Doeblin gibt pro Block eine Gesamt-TV-Schranke 1−ε₀. Daraus folgt Σ_j C_ij ≤ k(1−ε₀) bei k Nachbarblöcken, also Dobrushin für ε₀ > 1−1/k. Disagreement-Percolation (van den Berg–Maes 1994, EXTERN, nicht nachgelesen) liefert Eindeutigkeit und exponentiellen Zerfall für 1−ε₀ < p_c^site des Blockgraphen. ε₀ reicht also nur im Regime starker Unordnung; für ε₀ = e^{−M} mit großem M nicht. Kontrolle: Ising bei tiefer Temperatur hat ε₀ > 0 und trotzdem keine Eindeutigkeit.

## 2. Satz 143 (Vergleich ⇔ Lücke) — BEWIESEN
Voraussetzungen:
- H Hilbertraum, Ω Einheitsvektor, P = |Ω⟩⟨Ω|.
- T selbstadjungiert mit 0 ≤ T ≤ I und TΩ = Ω (Transfermatrix, Reflexionspositivität).
- Q selbstadjungiert mit −I ≤ Q ≤ I.
- γ_Q := inf_{g⊥Ω,‖g‖=1} ⟨g,(I−Q)g⟩.

Aussagen:
- (a) Gilt (V): ⟨f,(I−T^n)f⟩ ≥ κ⟨f,(I−Q)f⟩ ∀f mit κ > 0, dann ist QΩ = Ω und ‖T^n−P‖ ≤ 1−κγ_Q.
- (b) Ist ‖T^n−P‖ = 1−γ mit γ > 0 und QΩ = Ω, dann gilt (V) mit κ = γ/2 (bzw. κ = γ, falls Q ≥ 0).

*Beweis.*
- (a) Mit f = Ω ist die linke Seite 0. Also ist ⟨Ω,(I−Q)Ω⟩ = 0, und wegen I−Q ≥ 0 folgt (I−Q)Ω = 0. Für g ⊥ Ω gilt ⟨g,(I−T^n)g⟩ ≥ κγ_Q‖g‖². Da T^n ≥ 0 ist und Ω reduziert, folgt die Normschranke.
- (b) Zerlege f = cΩ + g. Beide Formen sehen nur g: ⟨g,(I−T^n)g⟩ ≥ γ‖g‖² ≥ (γ/2)⟨g,(I−Q)g⟩, weil I−Q ≤ 2I (bzw. ≤ I, falls Q ≥ 0). ∎

Folgerung: Bei gleichmäßigem γ_Q > 0 ist „kein Kanal entgeht dauerhaft der Kontraktion“ (V) qualitativ äquivalent zur Lücke von T^n (Lücke > 0 ⇔ ∃κ > 0; Konstanten: gap ≥ κγ_Q, κ ≥ γ/2), also nicht schwächer. Der Gewinn der Umformulierung kann nur im *Beweisweg* für (V) liegen. Damit ist die Umformulierung zulässig, verschiebt aber keine Schwierigkeit.

## 3. Prop 144 (nackte Kommutator-Faltung scheidet aus) — BEDINGT: räumliche Dimension ≥ 2
Setting:
- G kompakt, zusammenhängend, einfach.
- H = L²(G^E, Haar), eichinvariante Funktionen der räumlichen Links.
- Q_C f(U) := E f(U_ℓ C_ℓ)_ℓ mit unabhängigen C_ℓ =d [A,B], wobei A, B Heat-Kernel-Zufallsvariablen zur Zeit s > 0 sind.

Aussage: Q_C ist eichkovariant, denn das Gesetz von C ist konjugationsinvariant. Q_C wirkt auf ⊗_ℓ R_ℓ als Skalar Π_ℓ q_{R_ℓ}, und nach Satz 141 gilt q_R < 1 für jedes nichttriviale R (d_R ≥ 2, c_* > 0). Weiter gilt q_R > −1, weil C für s > 0 volle Träger-Umgebung von 1 hat. Also ist kein Produkt Π q = 1 außer für die triviale Markierung, und Q_C f = f ⇔ f konstant. Der Grundzustand Ω der Gitter-Transfermatrix ist bei räumlicher Dimension ≥ 2 für endliches g nicht konstant (magnetischer Term; Refuter-Numerik: eine Plakette SU(2), Überlapp mit der Konstanten 0.61–0.999 für Kogut–Susskind bzw. 0.82–0.99 für Wilson, stets < 1). In 1+1 D ist Ω konstant und Prop 144 gilt nicht; 2D-YM hat trotzdem eine Lücke, das ist konsistent. Mit Satz 143(a) folgt: (V) mit Q = Q_C ist für jedes κ > 0 FALSCH.

Konsequenz: Ein brauchbares Q muss Ω fixieren, z. B. durch Doob/Grundzustandstransformation oder Metropolisierung von Q_C bzgl. Ω². Dessen γ_Q hängt dann von Ω ab und ist selbst eine nichttriviale Frage. Kontrolle: Maxwell/U(1) gibt q ≡ 1, also Q_C = I. (V) ist dann trivial wahr, aber γ_Q = 0, die Lücke folgt nicht — konsistent.

## 4. Was bleibt (präzisiert)
- F4 = osc-Kontrolle der effektiven Blockwirkung bei ℓ★, gleichmäßig in a, L, η: OFFEN, = K2-Crossover.
- F5 = (V) mit Ω-angepasstem Q: äquivalent zur Lücke (Satz 143). Inhalt nur über einen Beweisweg, der Satz 141 auf bedingte Blockholonomien anwendet. OFFEN.
- K1 über die gewichtete Block-Einflussmatrix (Dobrushin mit Gewichten, Standard, EXTERN): braucht Einträge A_ij pro Nachbar, nicht nur ε₀ (Lemma 142 (ii)). OFFEN.
Provenienz: Satz 143 ist Standard-Dirichletform-Vergleich (Diaconis–Saloff-Coste-Typ, nicht nachgelesen, EXTERN). Neu ist nur die Anwendung (Prop 144).
