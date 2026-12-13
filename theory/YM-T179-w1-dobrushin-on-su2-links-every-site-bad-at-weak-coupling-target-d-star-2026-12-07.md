# YM-T179 — W1-Dobrushin auf SU(2)-Links: auf Gitterskala jeder Platz schlecht; Zielaussage (D★) (2026-12-07)

Status: Refuter 2026-12-07: research 0.75. Prop 138 confirmed 0.85; Folgerung 139 eingeschränkt (prototype 0.7); (D★) GEKILLT als Duplikat von T165 Satz 103 mit drei Fehlern — ersetzt durch Verweis. Probe aus T178 (Satz 137).
Konvention: Wilson S=βΣ(1−½Re tr U_p), Link u∈S³⊂ℝ⁴ (Einheitsquaternion), Faser ∝ exp(β⟨u,A⟩), A=Σ_{p∋e} s_p (6 Staples, d=4, |s_p|=1).

## Proposition 138 (W1-Einfluss eines Nachbarlinks) — Beweisskizze
Ändert sich ein Nachbarlink j um den Winkel ε, so dreht sich genau ein Staple s_p um ε (jedes Nachbarpaar teilt genau eine Plaquette), also |A'−A| ≤ ε.
Obere Schranke: Satz 137 C_ij ≤ κ_ij/ρ_i mit κ_ij ≤ β, ρ_i ≥ 3 (vMF-Lemma T165: Lücke ≥ n=3 auf S³); asymptotisch für große Konzentration ρ_i ≈ β|A| (Semiklassik, ohne Beleg hier).
Nahe der Identität (|A|≈6, großes β): C_ij ≈ 1/6 (Rotationskopplung: Drehung, die Â auf Â' abbildet, Winkel ≈ ε/6). Untere Schranke über Mittelwert: |E u − E u'| ≥ m(β|A|)·ε/6·(1−o(1)), m(k)=I₂(k)/I₁(k) (k=β|A|): 0.24/0.57/0.76/0.88/0.95 bei k=1/3/6/12/30 (Refuter, scipy) — „→1“ erst ab k≳10.
Kleines β: C_ij ≤ β/3 ⇒ Zeilensumme ≤ 6β < 1 ⇔ β < 1/6 (= Satz 102 Schwelle, bekannt SZZ/CNS).

## Folgerung 139 (Gitterskala) — eingeschränkt
Zeilensumme nahe Identität bei großem β ≈ 18·(1/6) = 3; temporale Axialeichung 2·1 + 4·3 = 14 Nachbarn ⇒ 14/6 ≈ 2.33. Für translationsinvariante nichtnegative Einflussmatrizen ist der Perron-Radius = Zeilensumme (Umgewichtung hilft nicht).
Korrekte Lesart: Einzellink-W1-Dobrushin und Bad-Site-Argumente IN DIESER Metrik/Koordinatenwahl sind auf Gitterskala leer. KEINE Aussage, dass Defekte physikalisch überall sind (Zeilensumme teils Eich-/Koordinatenartefakt: 3 → 2.33 schon durch Axialeichung).
~~U(1)-Kontrolle konsistent mit Masselosigkeit~~ (Refuter: nicht diskriminierend). Positivkontrolle: SU(2) in d=2 hat 2 Plaquetten × 3 Nachbarn, |A|≈2 ⇒ Zeilensumme ebenfalls 3 > 1, obwohl 2D-YM bei jedem β exponentiell abfällt (Axialeichung: unabhängige 1D-Ketten). ⇒ Das Kriterium ist bei schwacher Kopplung UNINFORMATIV (scheitert auch im gegappten Modell).

## (D★) — GEKILLT, ersetzt durch Verweis auf T165 Satz 103
~~β★ < 1/6 − r/18 ⇒ K1~~ Fehler: (i) Holley–Stroock-Faktor fehlte: korrekt 18β★ + r < 3e^{−o} (o = Einzellink-Oszillation von R; aus Hesse-Schranke o ≤ π²r/2 nur bei uniform glattem R); (ii) ν★ lebt auf dem RÄUMLICHEN 3D-Gitter (Hamilton-Vakuum, OBL-1b): 6(d_s−1)=12 Plaquetten ⇒ 12β★, nicht 18β★; Blockmetrik-Normierung offen (~1/r², T165 Z. 84); (iii) liefert nur den S4-Input (Poincaré-Lücke von ν★), nicht K1/m_B — K1′ (θ<1) zusätzlich nötig. Inhaltlich identisch mit T165 Satz 103 (gap ≥ 3e^{−o} − 6(d−1)β★ − r₂): Dobrushin-Form ⇔ Satz 103, kein neuer Inhalt. Dobrushin mit nichtlokalem R braucht summierbare (exponentiell gewichtete) C_ij für eine Abfallrate.
Einordnung Tomboulis 0707.2179 (Abstract gelesen): Ziel Vortex-freie Energie/Flächengesetz über Interpolation zwischen Dezimierungsschranken und exakter Darstellung — nicht Dobrushin einer Grobmarginale. Ito–Seiler 0711.4930: nur Abstract; der umstrittene Schritt ist gerade die exakte Darstellung. Die frühere Aussage „Einwände treffen nur MK-Flüsse“ GESTRICHEN. Abelsche Lehre bindet jeden Beweis: für U(1), d=4, schwache Kopplung muss jede (D★)-artige Aussage falsch sein.
