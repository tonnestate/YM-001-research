# YM-T178 — Krümmungsdominanz nur bei schwacher Kopplung; spektrale W1-Dobrushin-Kopplung (2026-12-07)

Status: Refuter 2026-12-07: research 0.80. Lemma 134 confirmed 0.93; ursprüngliche Folgerung „jede Kopplung blockiert“ und Bem. 136 GEKILLT (Gegenargument: W1-Wärmebad-Dobrushin nutzt Faser-Spektrallücken, nicht Krümmung) — Satz 137 übernommen. Probe aus T177 Bem. 131.

## Lemma 134 (Krümmungsdominanz nur bei schwacher Kopplung) — BEWIESEN (elementar)
M_i kompakte Riemann-Mannigfaltigkeit, H glatt, K_i(u_{≠i}) := inf_{u_i} λ_min(Ric_{M_i} + ∇_i²H(u)). M_i randlos. Am Maximum x* von H(·,u_{≠i}) gilt ∇_i²H(x*) ≤ 0, nach Weyl K_i(u_{≠i}) ≤ λ_min Ric(x*) ≤ sup_x λ_min Ric_x.
Folgerung: Krümmungsdominanz K_i − Σ_jκ_ij ≥ v₀ > 0 (Voraussetzung NUR der synchronen Langevin-Kopplung und der Otto–Reznikoff-Krümmungsform; nicht der Reflexionskopplung (Chen–Wang, Eberle, EXTERN) und nicht der Wärmebad-Ollivier/Dobrushin-Kopplung) impliziert Σ_jκ_ij < sup Ric_{M_i}, unabhängig von der Feldstärke. SU(2)-Link, S³ Einheitsradius (Ric=2), Wilson S=βΣ(1−½Re tr U_p), d=4: Σκ=18β ⇒ β < 1/9.
Beispiel: vMF e^{a x₀} auf Sⁿ: Hess(−a x₀) = a x₀ g, am Antipoden −a g ⇒ K = (n−1) − a; die spektrale Lücke ist dagegen ≈ a (T176 Bem. 132).

## Bemerkung 135 (TV-Dobrushin) — Verweis
TV-Einflussmatrix: Einzellink-Notwendigkeitsschranke β < 0.215117 (T170 Lemma 110, BEWIESEN). Für Blockvarianten T170/T166-Decken.

## Satz 137 (spektrale W1-Dobrushin-Schranke) — Herleitung Refuter 2026-12-07, von mir nachgerechnet; BEWIESEN (Standard-Bausteine)
Wärmebad-Kern μ_i^{u_{≠i}}, Pfad u(s) in Koordinate j, f 1-Lipschitz auf M_i: d/ds E f = −Cov(f, ∂_sH); Cauchy–Schwarz + Poincaré (zweimal) ⇒
|Cov| ≤ ρ_i⁻¹‖∇_if‖₂‖∇_i∂_sH‖₂ ≤ κ_ij|u_j'|/ρ_i(u(s)), κ_ij := sup‖∇_i∇_jH‖. Also W1-Dobrushin-Koeffizient C_ij ≤ sup_u κ_ij/ρ_i(u_{≠i}).
Folgerung: uniforme spektrale Dominanz Σ_jκ_ij/ρ_i ≤ 1−δ ⇒ W1-Dobrushin (Dobrushin 1970, beliebige Metrik; EXTERN) ⇒ Eindeutigkeit + Abfall. Lokal, ohne Krümmung, ohne DGE. (Äquivalent zu uniformem V_i>0 aus T163 — vgl. Satz 97.)
Kontrolle Wilson SU(2), d=4, großes β: 18β/6β = 3 > 1 — scheitert konsistent mit V≈−12β (T177 Bem. 132).

## Bemerkung 136 (Schluss für H176) — korrigiert, research
~~Pfadweise Kopplung ausgeschlossen; Kopplungsanalogon = genau DGE; nur RG bleibt~~ (Refuter: falsch). Blockiert sind nur synchrone/Krümmungs- und TV-Einzelplatzkopplungen bei starkem Feld. Spektrale Dominanz HAT ein lokales Kopplungsanalogon (Satz 137); das eigentliche Hindernis für H176 ist die Nicht-Uniformität (seltene Defekte).
Offener, konkreter Weg: H176 ⇒ starke Mischung als Bad-Site-/Disagreement-Perkolationsargument (van den Berg–Maes, Dyer–Frieze, Hayes–Vigoda; EXTERN) mit konfigurationsabhängigen W1-Koeffizienten C_ij(u) ≤ κ_ij/ρ_i(u): gute Plätze kontrahieren (Zeilensumme ≤1−δ), Defekte expandieren (≤ A); Bedingung: Defektperkolation unterkritisch genug gegenüber A/(1−δ). Eichnullmoden (Lemma 110) müssen in jedem Weg behandelt werden (Axialeichung, T167).
Eberle-Rate „~exp(−c·neg·diam²)“: EXTERN, ungeprüft.
