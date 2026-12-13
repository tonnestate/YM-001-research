# YM-T134 — Nichtabelsche Dynamik der Wilson-Hierarchie: Quellenantwort, Dart-Transport, Reichweite (2026-12-05)

Gelesen (ZITAT): outline/notes/VII-2.md (§1–4.2, Lemmata VII.2.d/e), outline/units/III-13.md (III.13.1–7).
Kontrollen: Maxwell (Θ≡0, κ=0), G₂ (C_A≠0, kein Zentrum).

## 1. Mechanismus der Anomalie (aus VII.2)
- Ein Dart ist (J_ab, Y_a, E_a, Q_a, tw) mit Σ_a∂_aJ_ab − E_b = erste Variation der Wirkung in Richtung Y_b,
  **bis 4. Ordnung um die Einheitskonfiguration** (Lemma VII.2.d).
- Block-Spin-Transport: kettenregelmäßige Gleichheit der ersten Variationen von feiner und grober Wirkung
  bis 4. Ordnung am stationären Hintergrund; Abweichung vom Baumniveau × ≤ ½ pro Schritt (VII.2.e).
  Voraussetzungen: Kritikalität, Zweig, positive Preislücke, klassisches Matching (III.6–III.7), also
  Kleinfeldregion und Kopplung im Band [β̂_m/2, 2β̂_m].
- Nichtabelscher Inhalt: der Auszahlungswert −12κ_G (12 geordnete Ebenen × Einschleifenlog des Eich- und
  Geist-Determinanten-Paars). Maxwell: κ = 0, der Dart ist exakt und ohne Anomalie.

## 2. Exakte Quellenantwort durch die RG (BEWIESEN auf Gitterebene, bei endlichem Volumen)
Torus der Seite ℓ_p, Stufen N (Cutoff) … 0 (a_0 = 1). Eichinvariante A bei 0, B bei x, |x| = R ≥ 1.
Z[sA+tB] = ∫e^{−S_W+sA+tB}dU > 0 ist analytisch ⇒ ⟨AB⟩_c = ∂_s∂_t log Z|₀ exakt.
Block-Spin-Kerne sind Markov-Kerne: E_fine[F(V(U))·G] = E_coarse[F·E[G|V]]. III.13 („conditional average of a
coarse observable with convergent coefficients“, Steps 3–4) liefert
  ⟨A B⟩_c^{N,p} = ⟨Ã_0 B̃_0⟩_c^{(0),p} + Rest_N,  Rest_N → 0 (Schachbrett),
mit Ã_0, B̃_0 groben Observablen auf Stufe 0 und dem effektiven Stufe-0-Maß (Gitterabstand 1, Kopplung
β̄ (+s), volle polymerkorrigierte Wirkung). **Die volle nichtabelsche Wechselwirkung, induzierte Operatoren
und die Phasenabhängigkeit sind darin vollständig enthalten**: Phasen entstehen erst im Limes p→∞ dieses Maßes.
Folge (Identität, keine Annahme): Für R ≥ 1 ist die kontinuierliche zusammenhängende Antwort gleich der
zusammenhängenden Korrelation des Stufe-0-Effektivmaßes. Lücke der Phase ξ ⟺ exponentieller Abfall dieser
Stufe-0-Korrelationen in der Phase ξ. Das ist kein Kriterium „gleichmäßiger Gitterlücken“: ein einziges festes
effektives Maß bei Kopplung β̄, unendlichem Volumen, festgelegt durch die Konstruktion.

## 3. Reichweite des Dart-Transports zu großen Abständen (BEWIESEN auf Einschleifenebene der Fahrplanformel)
Den Transport über Stufe 0 hinaus fortzusetzen heißt, Stufen −1, −2, … mit a_{−j} = L^j zu bilden:
β̂_{−j} = β̄ − κ_G j log L. Die Voraussetzungen von VII.2.d gelten, solange β̂ ≥ β_♭ (Bandschwelle der
Konstruktion). Also: j_* = (β̄ − β_♭)/(κ_G log L), Reichweite R_* = e^{(β̄−β_♭)/κ_G}.
Die physikalische Skala ist Λ⁻¹ ≍ e^{β̄/κ_G} (aus β̂_k = β̄ + κ_G log(1/a_k), führend logarithmisch). Daher
  **R_*·Λ ≍ e^{−β_♭/κ_G}**, unabhängig von β̄.
β̄ groß zu wählen verschiebt die kontrollierte Zone nicht relativ zu Λ. Zahlen (κ_G = 11C_A/24π²):
SU(2) (C_A=2): κ = 0.0929; G₂ (C_A=4): κ = 0.1858; SU(3) (C_A=3): κ = 0.1393. Schon β_♭ = 10 ergibt
R_*Λ ≈ e^{−108} (SU(2)), e^{−54} (G₂). Maxwell: κ = 0, Λ = 0 — keine Skala, Transport exakt bei allen R.
Urteil: Die Darts tragen die nichtabelsche Ward-Identität bis R ≲ e^{−β_♭/κ_G}Λ⁻¹, nicht bis R ~ Λ⁻¹.
Der Grund ist strukturell: Darts sind Jets 4. Ordnung um U = 1, und ihre Gültigkeit endet mit der
Kleinfeldunterdrückung e^{−cβθ²}.

## 4. Schussfamilie = Kopplungsquelle bei festem Volumen (III.13.7)
Für |s| < r_* (gleichmäßig in N,p) gibt es genau eine Trajektorie mit Stufe-0-Kopplung β̄ + s.
Korrelationen W_N(z,x) sind holomorph auf |z| < b'(p) mit Limiten f(z,x). Die Scheibe b' hängt von p und
den Etiketten ab; das ist ausdrücklich nicht gleichmäßig (III.13 §5).
Exakte Gitterformel: ∂_s⟨O_1…O_n⟩ = −⟨O_1…O_n ; ∂_sS^{(0)}⟩_c (Insertion der Stufe-0-Wirkungsdichte,
über den Torus integriert). Das ist die Quellenformel mit der globalen Quelle „Kopplung“, also integriertes Θ
auf Skala 1.

## 5. Neue IR-Einschränkung aus der Wilson-Herkunft (BEDINGT auf gleichmäßige Scheibe)
Hypothese U: b'(p) ≥ b > 0 und sup_p |∂_s² log Z^{(0)}_p|/ℓ_p⁴ < ∞, d. h. Analytizität der Stufe-0-Freien-
Energie-Dichte in β̄ im unendlichen Volumen.
Unter U gilt: χ_Θ := ∫d⁴x⟨Θ_1(x)Θ_1(0)⟩_c < ∞ für das auf Skala 1 verschmierte Θ_1, also im KL-Maß
∫ρ_Θ1(s)ds/s < ∞. Damit ist ausgeschlossen, dass Θ im IR mit Gewicht ≠ 0 auf ein Feld der Dimension
Δ ≤ 2 projiziert (∫d⁴x |x|^{−2Δ} divergiert bei großem |x| für Δ ≤ 2). Das schließt aus: masselose Skalare mit
Θ-Formfaktor ≠ 0 bei s→0 und IR-CFTs, in denen Θ auf einen Operator mit Δ ∈ [1,2] fließt.
Abstrakte Wightman-Theorien erfüllen das nicht automatisch: ein freies masseloses Skalarfeld mit Θ ∝ φ²
hat ∫|x|⁻⁴ = ∞. Es ist also eine echte Zusatzrestriktion der Wilson-Herkunft. **Sie ist keine Lücke:**
Maxwell besteht sie (F²-Suszeptibilität ∫|x|⁻⁸ < ∞), G₂ ebenso.
Status: Hypothese U ist für SU(2) plausibel (kein bekannter Volumenübergang); für G₂ nur bei β̄ oberhalb
des Volumen-Crossovers 7/g² ≈ 9.45 (EXTERN, T127). Nicht bewiesen.

## 6. PNP-Kontraktion und Rust — konkret geprüft
- Dobrushin/Birkhoff-Kontraktion (PNP T013) auf dem Stufe-0-Maß: Die Kopplung ist β̄ groß, die zertifizierte
  Dobrushin-Schranke versagt für β ≥ 0.13208 (T120, `ym_dobrushin_cert`). Nicht anwendbar.
  Birkhoff auf dem Schichttransferkern: der projektive Durchmesser wächst extensiv mit dem Raumvolumen (T013).
  Nicht anwendbar.
- Anwendbar wird Kontraktion erst auf einer Stufe −j mit β̂_{−j} unterhalb der Dobrushin-Schwelle. Dazwischen
  liegt das Intervall [0.132, β_♭] der Kopplung, das kein Dart-Transport und keine Kontraktion abdeckt.
- Rust: Die Reichweitenformel ist geschlossen. Ein informativer zertifizierter Lauf wäre die Bestimmung von
  β_♭ aus den expliziten Konstanten der Kleinfeld-/Großfeld-Bilanz (III.5, III.8). Die Konstanten sind im
  Outline nur „as stated“ übernommen (VII.2 §7 Punkt 1, III.13 §7). Nächste Probe: Konstanten aus
  YM/SharpGram/Assembly/Flowers.lean (`uv_log`, Instanziierung „Taylor order 6+i, power 2+i“) extrahieren.
  Wenn β_♭ explizit ist, sind R_*Λ und das unbedeckte Kopplungsintervall zertifiziert berechenbar.

## Ledger
| # | Hypothese | Urteil | Konfidenz | Beleg |
|---|---|---|---|---|
| H12 | Dart-Transport erreicht R ~ Λ⁻¹ | FALSIFIED | 0.9 | §3: R_*Λ ≍ e^{−β_♭/κ_G} |
| H13 | Kontinuierliche Antwort für R ≥ 1 = Stufe-0-Effektivkorrelation | CONFIRMED (Gitterebene) | 0.85 | §2, III.13 Steps 3–4 |
| H14 | Wilson-Herkunft gibt IR-Restriktion jenseits Wightman | CONFIRMED bedingt auf U (χ_Θ < ∞, Δ ≤ 2 ausgeschlossen) | 0.7 | §5 |
| H15 | U + Rest ⇒ Lücke | FALSIFIED | 0.9 | Maxwell erfüllt §5 |
| H16 | PNP-Kontraktion auf Stufe 0 | FALSIFIED | 0.95 | T120 zertifiziert |
Offen, Ziel Masselücke: exponentieller Abfall des Stufe-0-Maßes bei β̄ (§2). Die Kopplungsstrecke
[0.132, β_♭] ist durch nichts bedeckt. Nächste Probe: β_♭ explizit machen (§6).

## §7 Probe β_♭ ausgewertet (Lean YM/SharpGram/Assembly/Flowers.lean:75–130 gelesen)
`uv_log` instanziiert explizit nur die Ordnungen ⟨4, 6+i, 2+i, 100⟩. Die Kopplungs- und Wartekonstanten
kommen aus Existenzaussagen (`YM.Axial.viable`, `jointOffers`, `Bar.exists_above`, `Wait.engine`,
`Pert.Dense.slim_wait_for`) über `obtain`. β̄ bzw. β_♭ ist im formalen Beweis **nicht effektiv**.
Urteil: Ein zertifizierter Rust-Wert für β_♭ ist aus der Formalisierung nicht extrahierbar, ohne diese
Existenzbeweise konstruktiv nachzurechnen. Konfidenz 0.7 (Ketten nicht bis zum Ende verfolgt).
Folge für §3: R_*Λ ≍ e^{−β_♭/κ_G} bleibt qualitativ richtig, quantitativ unbestimmt.
Weiter zur Masselücke: Das Zielobjekt ist das Stufe-0-Effektivmaß (§2). Die einzige Restriktion über
Wightman hinaus ist bedingt (§5) und unzureichend (Maxwell). Nächster Hebel ist eine IR-RG-Fortsetzung
unter die Bandschwelle, die die Dart-Ward-Identität nichtperturbativ statt als Jet 4. Ordnung trägt.

## Korrekturen 2026-12-05 (Forschungsstandard YM-001; ersetzen die betroffenen Aussagen oben)
1. §2 „Lücke ⟺ exponentieller Abfall der Stufe-0-Korrelationen“: eine äquivalente Umformulierung, kein Fortschritt
   zur Lücke. Bleibt nur als Identität stehen.
2. §3 und H12: ~~„FALSIFIED: Dart-Transport erreicht R ~ Λ⁻¹ nicht“~~ → Der **bewiesene Geltungsbereich der vorhandenen
   Abschätzungen** endet bei Kopplungen β ≥ β_♭. Über die Theorie selbst ist damit nichts bewiesen. Die Formel R_*Λ ≍ e^{−β_♭/κ_G}
   beschreibt den Bereich der Abschätzung, keine Eigenschaft von Yang–Mills.
3. §6 und H16: ~~„PNP-Kontraktion auf Stufe 0 FALSIFIED“~~ → Nur die Dobrushin-Bedingung versagt (T120). Andere Kontraktionen sind
   nicht ausgeschlossen. Insbesondere **ist** der RG-Schritt selbst eine Banach-Kontraktion (Rate ½, III.13 Step 2) und damit eine
   PNP-Kontraktion im multiskaligen Sinn. Ob sie unterhalb der Bandschwelle fortbesteht, ist offen.
4. §7: ~~„β_♭ nicht effektiv“~~ → **falsch.** Die Existenzketten sind konstruktiv: `pullback_gain` → `row_division` →
   `real_difference_division` → `Stationary.layers` liefern geschlossene Formeln (T135 §2). Eine Barrierebedingung ist
   zertifiziert ausgewertet (T135 §1).
5. Alle Konfidenzzahlen in T131–T134 sind Einschätzungen, keine mathematische Evidenz. Sie werden in den Ledgern nicht als
   Begründung geführt.
