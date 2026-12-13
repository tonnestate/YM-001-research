# YM-T173 — Exakte Faltungsverdünnung, optimale symmetrische Markierung, U(1)-Hindernis (2026-12-06)

Status: Refuter 2026-12-06: Satz 121 + Lemma 122 confirmed (0.93); H173 research (0.6), Wortlaut korrigiert. Quelle der Fragestellung: Owner-Vorschlag 2026-12-06 („Exact Convolution Dilution and Geometric Decimation“).
Konvention: SU(2), K_b(U)=exp((b/2)ReTr U)/Z(b)=exp(b cos θ)/Z(b), b=β_Wilson (S=βΣ(1−½ReTr U_p)), b=4β_Shen (EXTERN, Owner-Angabe). Z(b)=2I₁(b)/b.

## Satz 121 (optimale vertauschungssymmetrische Zerlegung) — BEWIESEN, Standard (maximale Kopplung / Doeblin-Minorisierung, TV-Überlapp)
Seien w₊,w₋>0 und w_±=b+r_± mit r_±≥0, b unabhängig von ±. Dann b≤min(w₊,w₋), Gleichheit zulässig, und die gewichtete mittlere Markierungswahrscheinlichkeit
(r₊+r₋)/(w₊+w₋) ≥ |w₊−w₋|/(w₊+w₋) = tanh(½|log w₊−log w₋|).
Beweis: r_±≥0 ⇒ b≤min; r₊+r₋=w₊+w₋−2b ≥ |w₊−w₋|. ∎
Grenze: Optimalität nur innerhalb positiver symmetrischer Zerlegungen. Für Produktgewichte ∏_p w_p ist min(∏w₊,∏w₋) nicht faktorisiert, also nicht als lokale Clustermarkierung nutzbar; lokal optimal ist plaquettenweise min, d.h. Shens Form mit gleichmäßiger Schranke über die Konfiguration der übrigen Variablen.
Folgerung (bedingt auf D₀=48²·81², EXTERN): Isolierte Markierungsverbesserung braucht uniform |Δlog w_p| ≲ 6.6·10⁻⁸ — für eine Plaquette bei b=O(1) ausgeschlossen, da Δlog w_p = b·Δcos θ bis 2b reicht.

## Lemma 122 (uniforme Faltungsverdünnung) — BEWIESEN
K_b^{*n}(U)=Σ_j d_j λ_j^n χ_j(U), λ_j=I_{2j+1}(b)/I₁(b)∈(0,1) monoton fallend in j (b>0), d_j=2j+1. Daher
‖K_b^{*n}−1‖∞ = Σ_{j≥1/2} d_j² λ_j^n (Sup bei U=1, alle Terme positiv) ≤ λ_{1/2}^{n−2}(Z(2b)/Z(b)²−1), n≥2,
mit Σ d_j²λ_j² = ‖K_b‖₂²−1 = Z(2b)/Z(b)²−1 (Parseval). Bekannt (Migdal 1975; Driver, Lévy: 2D-YM-Charakter-/Wärmeleitungsentwicklung); keine Neuheit. Unabhängig per scipy reproduziert (Refuter).
Rechnung (nicht zertifiziert, f64): results/conv_dilution_2026-12-06.txt.

## Hindernis H173 (Negativkontrolle U(1)) — Vermutung, Begründung unten
Die identische Verdünnung gilt für U(1): λ_n=I_n(b)/I₀(b)<1, ‖K^{*n}−1‖∞ ≤ λ₁^{n−2}(I₀(2b)/I₀(b)²−1) (n=51 bei b=2 für p*). Eine Gitterzerlegung, deren Restwechselwirkungen ebenfalls nur über Faltungsketten und Lemma 122 kontrolliert werden, würde für U(1) bei großem b in d=4 eine uniform subkritische Markierung und damit exponentielles Clustering liefern — im Widerspruch zur masselosen Coulomb-Phase (Guth 1980; Fröhlich–Spencer 1982; EXTERN).
Folgerung (Kriterium N, klassische Folklore „ein Gap-Beweis muss für 4D-U(1) versagen“): Jede zulässige geometrische Dezimierung muss an einer benannten Stelle für 4D-U(1) versagen, d.h. eine Eigenschaft benutzen, die 4D-U(1) fehlt. „Nicht-abelsch“ ist hinreichend, nicht als notwendig gezeigt (Gegenkontrollen: Z_N bei großem β gapped; 3D-U(1) gapped für alle β, Göpfert–Mack).
Kandidat für diese Stelle: In d≥3 liegt jeder Link in 2(d−1)≥4 Plaquetten. Exakte Integration eines Links ist nur dann eine Faltung, wenn er in genau 2 noch vorhandenen (nicht-konstanten) Plaquetten liegt (2D-Verklebung). Liegt er in ≥3, ist ∫Πᵢ fᵢ(gᵢU)dU eine Projektion auf Inv(⊗V_{jᵢ}) (Clebsch–Gordan, 6j); die λ-Faktoren je Plaquette bleiben, aber der Integrationsschritt erzeugt keine NEUE Verdünnung (klassisch: Drouffe–Zuber 1983, Oeckl–Pfeiffer 2001). U(1): δ(Σnᵢ=0). Shens Konstruktion umgeht das, indem sie alle Plaquetten außerhalb der 2D-Schichten markiert — deren Kopplung b_vert muss dann klein sein. Offene Frage Q173 (OFFEN, keine Evidenz in beide Richtungen): Liefert die Fusion an ≥3-wertigen Links für SU(2)/G₂ eine Kontraktion (z.B. über 6j-Unterdrückung / Lemma 118-119-Typ Kommutatoreffekte), die für U(1) (abelsche Fusion = δ-Zwang, keine Unterdrückung) fehlt?

## Reproduce
cd compute/ym_barrier && cargo run -q --release --bin conv_dilution  (Rust stable, Datum 2026-12-06)
