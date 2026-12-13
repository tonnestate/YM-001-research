# YM-T176 — (α) + seltene Defekte ⇏ DGE (φ⁴-Gegenbeispiel); kompakte Fasern: Max-Mode-Schranke (2026-12-06)

Status: Refuter 2026-12-06: confirmed mit Pflichtkorrekturen (0.80); Prop 128 0.80, Prop 129 0.85. Korrekturen eingearbeitet. Beantwortet T163 §5 (H_inv vs H0) teilweise. Rust: compute/ym_barrier/src/bin/fiber_gap.rs → results/fiber_gap_2026-12-06.txt.
Begriffe aus T163: ρ_i(u_{≠i}) Faserlücke, κ_ij = ‖∇_i∇_jH‖, V_i = ρ_i − Σ_jκ̃_ij, Defekt D_i = {V_i < v₀}, V_i ≥ −K, DGE wie Satz 98.1.

## Proposition 128 (Gegenbeispiel zur ℝ-Faser-Erweiterung von H0) — BEDINGT (LRO EXTERN; Satz 98/98.1 auf ℝⁿ: Standard, Lemma noch nicht ausgeschrieben)
Modell: φ_i ∈ ℝ auf Torus (ℤ/L)^d, d=2, H = β[Σ_i(−aφ_i²+qφ_i⁴) + JΣ_⟨ij⟩(φ_i−φ_j)²], a=1, q=½ (Mulden ±1), J=1 (2dJ=4>a), Einzelplatz-Blöcke.
(i) Faser: U(φ)=β(−φ²+½φ⁴+4(φ−ē)²·…) mit U'' ≥ β(−2+4dJ)=6β>0 (strikt konvex, eindeutiges Minimum) ⇒ Bakry–Émery ρ_i ≥ 6β überall; κ_ij=2Jβ ⇒ Σκ=8β, V_i ≥ −2β =: −K.
(ii) Ausgerichtete Umgebung (φ_j=1): ρ_i ≈ βU''(φ*) ≈ 12β (Semiklassik); gemessen (Sturm, n=6000) ρ/β = 11.805/11.901/11.950/11.974/11.986 (β=5/10/20/40/80) → 12, unabhängig vom Refuter (numpy n=4000) identisch ⇒ V_i ≈ +3.8β =: v₀ (gut). Wand (φ_j=0): ρ/β = 6.188…6.012 → 6 ⇒ V_i ≈ −1.9β (Defekt). (Frühere n=240-Werte unteraufgelöst, verworfen.)
(iii) v₀/(v₀+K) ≈ 0.65 fest in β; D_i hängt nur von ē_i ab (κ konstant). Defektwahrscheinlichkeit bei festem großem β klein (Gauß-Schwänze + Peierls) — plausibel, nicht ausgeschrieben (discovery). Es genügt EIN festes β mit (α), Seltenheit und LRO.
(iv) Symmetrischer Torus, m=Σφ/N: Poincaré gibt Var(m) ≤ E|∇m|²/gap = 1/(N·gap); LRO E m² ≥ m*²>0 (Gitter-Doppelmulde d=2, großes β: Fröhlich–Israel–Lieb–Simon 1978, EXTERN) ⇒ gap ≤ 1/(N m*²) → 0. Keine volumen-uniforme Lücke.
⇒ H0 „(α) für typische Blöcke + seltene Defekte ⇒ DGE“ ist in der ℝ-Faser-Erweiterung FALSCH. (ℝ-Fasern:) DGE trägt nichtlokalen Inhalt (Ausschluss von Phasenkoexistenz). Kontraposition von Satz 98.1: die erste Eigenfunktion hat η ≥ v₀/(v₀+K) − o(1) ≈ 0.65 (nicht magnetisierungsartig; f=g(m) hätte η→0, ist aber keine Eigenfunktion). „η≈1“ GESTRICHEN (discovery; Probe: η der ersten Eigenfunktion einer kleinen φ⁴-Kette).

## Proposition 129 (kompakte 1D-Fasern: Max-Mode-Schranke) — Semiklassik (Helffer–Sjöstrand/Witten, EXTERN) + EMPIRISCH
Für f''−βW'f' auf S¹ mit Morse-W und EINDEUTIGEM Minimum gilt ρ/β → min(min_{Minima} W'', min_{Maxima} |W''|) (Witten-Laplace: Oszillator an jedem kritischen Punkt, am Maximum Eigenwerte |W''|(n+1)).
Z₂-Rotoren W = −h cos2θ − JΣcos(θ−θ_j) (h=1, 2dJ=10): ausgerichtet W''(0)=14, |W''(π)|=6 ⇒ ρ/β→6 (gemessen n=240: 6.11/6.08/6.09; Refuter n=2000: 6.091/6.048/6.025/6.014 → 6), Σκ̃=10β ⇒ V_i ≈ −4β auf ALLEN Blöcken: (α) scheitert global.
Allgemein (Z₂-symmetrisches Platzpotential, V_s''(π)=V_s''(0)>0): |W''(π)| = 2dJ − V_s''(0) < 2dJ ≤ Σκ̃/β ⇒ ausgerichtete Blöcke nie gut (asymptotisch in β, nur cos-Kopplungsfamilie, π muss Maximum sein: 2dJ>V_s''(0)). Erklärt das (α)-Versagen dieser Familie, kein allgemeiner Satz.
Grenze: nur 1D-Faser (S¹, kritische Punkte nur Min/Max). Höherdimensionale Fasern (S³-Links!) haben am Maximum Eigenwert Σ|Krümmungen|; obstruierend sind dort Index-1-Sättel. H0 für kompakte höherdimensionale Fasern: OFFEN.

## Einordnung für K1
DGE ist nicht aus (α)+Seltenheit herleitbar; ein K1-Beweis über Satz 98.1 muss eine nichtlokale Eigenschaft von ν★ benutzen, die Phasenkoexistenz ausschließt (Kandidat: Defekt-Unterkritikalität GLEICHMÄSSIG in Randbedingungen — im Gegenbeispiel verletzt: ±-Rand erzwingt perkolierende Wand). Hypothese H176 (OFFEN): (α) + randbedingungs-uniform unterkritische Defektperkolation ⇒ DGE. Verwandt: Martinelli–Olivieri starke Mischung, van den Berg–Maes Disagreement-Perkolation (EXTERN).
