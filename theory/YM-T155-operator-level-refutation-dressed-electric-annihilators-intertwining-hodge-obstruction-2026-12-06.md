# YM-T155 — Widerlegung auf Operatorebene: angezogene elektrische Annihilatoren, Intertwining, Hodge-Obstruktion

Datum: 2026-12-06. Auftrag: „Operator-Level Refutation Beyond the Moment-Hiding Barrier“ (Owner). Baut auf T152 (Satz 62, 66), T154 (Satz 70–72) auf.

> **Korrektur 2026-12-06 (T156 Satz 76/76′):** Die koexakte Spektrallücken-Pflicht in §3/§7 ist gegenstandslos. Polarzerlegung von D = √κ d: σ(K|_ℋ)\{0} = σ(DD*|_{cl ran d}); harmonische/koexakte Formen liegen in ker D* und sind für die Skalarlücke irrelevant. Satz 75 bleibt als Aussage über den Zieloperator auf allen Formen gültig.

## 0. Korrektur T154 (Owner-Einwand akzeptiert)
T154 §4 hat aus Satz 72 geschlossen, nur Spur- bzw. Zähldaten könnten eine untere Schranke liefern. **Dieser Schluss ist zurückgenommen.** Satz 72 betrifft nur endlich viele Vakuumdaten, keine zustandsunabhängigen Operatorungleichungen. Gegenbeispiel (Owner): beim harmonischen Oszillator H = ωa†a, [H,a] = −ωa folgt die Lücke rein algebraisch.

## 1. Satz 73 (BEWIESEN, Owner-Lemma mit Zusätzen)
Sei K = H − E₀ ≥ 0 auf einem endlichen regulierten Gitter. Es gelte

  −½ Σ_j (A_j†[K,A_j] + h.c.) ≥ m Σ_j A_j†A_j   (Form-Sinn).   (★)

(a) Für jeden Eigenzustand Kψ = Eψ gilt (E − m) Σ‖A_jψ‖² ≥ Σ⟨A_jψ, K A_jψ⟩ ≥ 0. Also ist E ≥ m, falls ψ ∉ ∩ ker A_j.
(b) **Zusatz 1.** Setzt man ψ = Ω ein, folgt −m Σ‖A_jΩ‖² ≥ 0, also A_jΩ = 0 für alle j. (★) erzwingt exakte Vakuum-Annihilatoren.
(c) **Zusatz 2.** Jeder Eigenzustand mit E < m liegt nach (a) im gemeinsamen Kern. „ker = ℂΩ“ ist deshalb nur dann ein Fortschritt, wenn der Kern **algebraisch** bestimmt ist, unabhängig von Energien, so wie beim Oszillator.
(d) **Näherungsabschluss.** Sei [K,A] = −m₀A + R mit Re⟨Aψ,Rψ⟩ ≤ r‖Aψ‖² für alle ψ. Dann gilt für Eigenzustände ⟨Aψ,KAψ⟩ ≤ (E − m₀ + r)‖Aψ‖², also E ≥ m₀ − r, falls Aψ ≠ 0. Für r < m₀ folgt wieder AΩ = 0. Ein matrixwertiges M wird analog mit λ_min(M) behandelt.

## 2. Satz 74 (BEWIESEN): Die kanonischen dynamischen Annihilatoren sind angezogene elektrische Felder
KS: K = κ Σ_{e,a} (iE_a^{(e)})² + V − E₀. Das Vakuum Ω ist strikt positiv (Perron–Frobenius, T152). Definiere auf dem eichinvarianten Raum

  Q_{e,a} := Ω ∘ E_a^{(e)} ∘ Ω⁻¹ = E_a^{(e)} − (E_a^{(e)} ln Ω)   (Multiplikator).

(a) K = κ Σ Q_{e,a}† Q_{e,a}. Das ist exakt eine Summe von Quadraten (Oszillatorform H = ωa†a). *Beweis:* Grundzustandstransformation, T152 Satz 62. ∎
(b) ∩ ker Q = ℂΩ, **algebraisch**. Qψ = 0 bedeutet ∇(ψ/Ω) = 0, und der Konfigurationsraum G^E ist zusammenhängend. ∎ Der Kern ist ohne Energiewissen bestimmt.
(c) **Korrigiert (Selbstfund + REFUTE): Komponentenweise ist (★) mit A_j = Q_j unmöglich (BEWIESEN).** Im transformierten Bild (f = ψ/Ω, L = Δ − ∇V_Ω·∇, linksinvarianter Rahmen) vertauscht Δ mit E_j, und die Strukturkonstanten-Terme sind antisymmetrisch. Daher gilt
  −½ Σ_j (Q_j†[K,Q_j] + h.c.) = κ Hess V_Ω(∇·,∇·)   (Formsinn, **ohne Ricci-Term**).
(★) ist also gleichbedeutend mit κ Hess V_Ω ⪰ m auf horizontalen Richtungen. V_Ω ist glatt auf dem kompakten G^E und hat ein Maximum mit Hess ⪯ 0. Lokalisiert man ∇f dort, folgt **m ≤ 0 für jede kompakte Gruppe, jede Kopplung und jedes Volumen.** Kontrolle (Refuter): Für V = 0 ist Ω = 1 und [K,E_j] = 0, die linke Seite also 0. Die frühere Fassung „[K,Q] = −κ(Ric + Hess V)Q + nichtnegativer Rest“ ist zurückgenommen; der Transportteil hebt die Krümmung komponentenweise genau auf.
(c′) **Satz 74′ (BEWIESEN): Intertwining mit eigenem Zieloperator.** Verallgemeinerung von (★): A bildet in einen anderen Raum ab, auf dem ein Operator K^{(1)} ≥ 0 wirkt, und es gilt
  −Re⟨Af, (K^{(1)}A − AK)f⟩ ≥ m‖Af‖²   (★′).
Für einen Eigenzustand Kψ = Eψ folgt ⟨Aψ,K^{(1)}Aψ⟩ − E‖Aψ‖² ≤ −m‖Aψ‖², also E ≥ m + ⟨K^{(1)}⟩/‖Aψ‖² ≥ m, falls Aψ ≠ 0. Mit A = ∇ (Werte in 1-Formen) und K^{(1)} = Hodge/Witten-1-Form-Operator liefert Bochner K^{(1)}∇ − ∇K = κ(Ric + Hess V_Ω)∇. **Erst hier tritt Ric auf**, und (★′) mit m = κ inf λ_min(Ric + Hess V_Ω) ist genau Bakry–Émery (T152 Satz 66). In Owner-Form: m₀ = κ·Ric, R = −κ(Hess V_Ω)·∇ relativ zum Zieloperator, r = κ sup‖(Hess V_Ω)₋‖, also m ≥ κ(Ric − r).
**Lehre:** Das Owner-Schema braucht auf der Zielseite einen **eigenen** nichtnegativen Operator K^{(1)}, nicht K selbst. Die nichtabelsche Krümmung kommt nur über diesen Zieloperator herein.
(d) **Lattice-Reeh–Schlieder (BEDINGT; das Lemma ist elementar, aber im eichinvarianten Raum ist „in R lokalisiert“ wegen des Gauß-Gesetzes und fehlender Tensorfaktorisierung erst noch zu definieren).** Ist ρ_R(Ω) auf einem Gebiet R injektiv (volle Schmidt-Rang), so annihiliert kein von 0 verschiedener, in R lokalisierter Operator Ω. Jedes zulässige A_j trägt daher Vakuuminformation wie den Term E ln Ω in Q. Ob ρ_R für KS injektiv ist, ist OFFEN; strikte Positivität von Ω allein genügt nicht.

## 3. Satz 75 (U(1)-Teil BEDINGT auf L_W ≥ 0 und W beschränkt und invertierbar; H¹_bas = 0 BEWIESEN; ko-exakter Teil Vermutung): Hodge-Obstruktion für Intertwining-Zertifikate (★′)
Die Witten-Supersymmetrie Q ↔ Q† liefert dK^{(0)} = K̃^{(1)}d. Dabei ist K̃^{(1)} = κ(dd* + d*d)_{μ_Ω} auf **basischen** (eichinvarianten, horizontalen) 1-Formen. Jedes Zertifikat der Klasse A = W·Q (beliebiges Matrixgewicht W, punktweise M_W ⪰ m; Bonnefont–Joulin) gibt höchstens

  m ≤ λ₀(K̃^{(1)}) = min( Lücke von K,  Boden auf ko-exakten 1-Formen,  0 falls H¹_bas ≠ 0 ).
Vorbehalt (REFUTE): Bei singulären Orbits erhält d* basische Formen nicht. Kanonisch ist der 1-Form-Operator nur auf exakten Formen; der ko-exakte Boden hängt von der Fortsetzung ab. Diese Zerlegung ist daher Vermutung bzw. BEDINGT; „Lücke von K“ meint die eichinvariante Lücke.

- **Halbeinfaches G** (SU(N), SO(3), G₂): H¹_bas(G^E) = 0. *Beweis:* Eine geschlossene basische 1-Form α ist exakt, α = df, weil H¹(G^E; ℝ) = 0. Mittelt man f über die zusammenhängende Eichgruppe, erhält man eine invariante Stammfunktion. ∎ Es gibt keine topologische Nullmode.
- **Kompaktes U(1)** (Maxwell-Gitter): Die basischen geschlossenen 1-Formen sind Σc_e dθ_e mit divergenzfreiem c. Also ist dim H¹_bas = b₁(Gittergraph) ≥ 1, und die Hodge-Theorie liefert harmonische Nullmoden. Folge: **Jedes Intertwining-Zertifikat liefert für kompaktes U(1) die Schranke 0, bei jeder Kopplung und jedem Volumen**, auch in der eingeschlossenen Phase mit Lücke. Das Versagen ist topologisch, nicht infrarot.
- **Nichtkompaktes Maxwell** (gaußsch): Hier ist V_Ω quadratisch und M die Photonendispersionsmatrix. Wegen der Holonomie-Nullmoden ist λ_min = 0 exakt; ohne sie wäre λ_min = ω_min ~ 2π/L → 0. Das Versagen ist infrarot. Bakry–Émery ist für gaußsche Maße scharf (Bonnefont–Joulin: Gaußfall optimal, ZITAT).
- **G₂-Kontrolle:** H¹(G₂) = 0, triviales Zentrum. Die Unterscheidung ist **Halbeinfachheit (b₁ = 0), nicht das Zentrum**.

**Numerik** (Rust `hodge_plaquette`, Einzelplakette, Gitter m = 2000/4000, Zellmittelpunkte):

| g² | U(1)-Lücke (ungerades Niveau) | U(1) Partnerboden | SU(2)-Lücke | SU(2) Partnerboden |
|---|---|---|---|---|
| 4 | 8.01299 | −1.9e−9 | 6.01456 | 6.01456 |
| 2 | 4.10095 | −2.0e−8 | 3.11386 | 3.11386 |
| 1 | 2.59309 | −2.1e−7 | 2.19649 | 2.19649 |
| 0.5 | 2.55434 | −2.3e−6 | 2.47874 | 2.47874 |

Der U(1)-Partnerboden ist O(h²) → 0; die Nullmode ist 1/Ω. Bei SU(2) ist 1/u₀ nicht normierbar (H¹(S³) = 0), und der Partnerboden ist gleich der Lücke. Asserts bestehen; der U(1)-Rest fällt um etwa Faktor 4 pro Halbierung von h, ist also O(h²). Grenzen: Auf einem eindimensionalen Orbitraum ist jede basische 1-Form exakt, „SU(2)-Partner = Lücke“ gilt dort also konstruktionsbedingt. Die Rechnung prüft weder den ko-exakten Boden noch Aussagen über mehrere Plaketten, und sie sagt nichts über das Kontinuum.

## 4. Regulatorentfernung: wo die Schwierigkeit jetzt sitzt
- In Gittereinheiten gilt Lücke = a·m_phys → 0. Asymptotische Freiheit (EXTERN) bedeutet a·m ~ e^{−1/(2b₀g²)}, während κ·Ric ~ g² nur polynomial fällt. Ohne Gewicht muss deshalb inf_x λ_min(Ric + Hess V_Ω) bis auf O(a·m/κ) gegen 0 gehen. Die Konkavität von −ln Ω muss die Krümmung fast exakt aufheben.
- **Lokalisierung (Heuristik).** Am Maximum von V_Ω gilt Hess V_Ω ⪯ 0, also ist das Infimum dort ≤ Ric. Wo das Infimum tatsächlich liegt, zeigt das nicht. Die Identifikation mit der Großfeldregion (Bałaban) ist heuristisch.
- **Möglicher Vorteil gegenüber der Spurroute (OFFEN).** (★′) ist punktweise, ohne expliziten Volumenfaktor wie c_u − c_l = O(a⁴) pro Platz (T153 Satz 68). Das Infimum läuft aber über einen Konfigurationsraum, dessen Dimension mit dem Volumen wächst. Ob die Bedingung gleichmäßig ist, ist offen.
- **Neue Pflicht (OFFEN).** Auch mit optimalem Gewicht W ist das Beste λ₀(K̃^{(1)}). Damit braucht man zusätzlich eine **1-Form-Lücke**: Der Boden des ko-exakten Spektrums muss ≥ c·a sein. Ob sie mit der 0-Form-Lücke zusammenhängt, ist für YM unbekannt. (Ob sie wegen der Fortsetzungsabhängigkeit überhaupt wohldefiniert ist, ist ebenfalls offen; siehe §3.)
- **Angenäherte Anziehung.** Mit einem Versuchsvakuum Ω_t (statt Ω) gilt A_tΩ ≠ 0. Dann kann (★) nur auf Ω^⊥ gelten; der Korrekturterm skaliert mit 1 − |⟨Ω_t,Ω⟩|², und diese Größe geht in großem Volumen gegen 1 (Orthogonalitätskatastrophe). Nötig ist deshalb quasi-lokales Anziehen mit Residuum pro Region. OFFEN; das ist die konkrete Form des Owner-Residuums R.

## 5. Anschluss an PNP Ω_d
Das Zertifikat „M_W(x) ⪰ m auf dem kompakten semialgebraischen SU(2)^E“ ist eine Matrix-Positivität und hat die Form eines A_psd-Orakels (Putinar/SOS). Zwei Probleme bleiben: Es enthält Hess ln Ω (unbekannt), und punktweise Schranken sind in der Großfeldregion zu streng. Der natürliche Verzweigungsschritt r_k des Ω_d-Operators ist die Bałaban-Zerlegung in Klein- und Großfeld. Kleinfeld: Hess V ≈ gaußsch positiv. Großfeld: maßgewichtete Lyapunov–Poincaré-Bedingung statt punktweiser. OFFEN.

## 6. Literatur
- Bonnefont–Joulin, arXiv:1710.08106, Setting ℝ^d. ZITAT Gl. (2.6): A∇Lf = ℒ_A^{M_A}(A∇f) mit M_A = A∇²VA⁻¹ − AℒA⁻¹. ZITAT Gl. (3.3): λ₁ ≥ inf ρ(∇²V − ℒA⁻¹A). Eine Dualität „sup_A = λ₁“ steht nicht im gelesenen Text, ebenso wenig Mannigfaltigkeiten oder Topologie. Unsere Hodge-Aussage ist eigene Ableitung.
- Rao, arXiv:2510.08427 v2. ZITAT: NPA-Schranke A ≤ λ₀+λ₁ über die ∧²-Darstellung, kombiniert mit einer oberen Schranke B ≥ λ₀; Lücke ≥ A − 2B. Für XY auf d-regulären Graphen „2h − dJ“, ohne n. Das unbekannte E₀ wird über λ₀+λ₁ umgangen, aber B muss λ₀ bis auf O(Lücke) treffen; für extensives E₀ ist das wieder die Volumenfrage, außer die Hierarchie ist auf fester Stufe exakt (wie im XY-Beispiel). Teilweise gelesen, §6–8 EXTERN.

## 7. Status
| Punkt | Status |
|---|---|
| T154 §4 „nur Spurdaten“ | zurückgenommen |
| Satz 73 (Owner-Lemma + Zusätze: AΩ = 0 erzwungen, E < m im Kern, Näherungsabschluss) | BEWIESEN |
| Satz 74(a)(b): K = κΣQ†Q, ker = ℂΩ algebraisch | BEWIESEN |
| Satz 74(c): komponentenweises (★) mit Q_j nur Hess V_Ω ⇒ m ≤ 0 für jede kompakte Gruppe | BEWIESEN (frühere Fassung zurückgenommen) |
| Satz 74′: (★′) mit Zieloperator K^{(1)} ≥ 0; mit Hodge-Ziel = Bakry–Émery inkl. Ric | BEWIESEN |
| Satz 75: U(1) blind (b₁ > 0) / H¹_bas = 0 für halbeinfaches G / ko-exakter Teil | BEDINGT / BEWIESEN / Vermutung; Numerik nur 1D |
| 1-Form-Lücke (ko-exakter Boden) für YM | OFFEN, neue Pflicht |
| gleichmäßiges m bei a → 0 (Großfeld, quasi-lokale Anziehung) | OFFEN |

Reproduce: `cd compute/ym_barrier && cargo build --release --bin hodge_plaquette && ./target/release/hodge_plaquette` (2026-12-06).

REFUTE 2026-12-06 (frischer Kontext; Urteil research, 0.85): Satz 73 bestätigt (0.93). Satz 74(c) in der Ricci-Fassung KILL; das deckt sich mit dem Selbstfund vor dem Refuter-Bericht. Ersetzt durch 74(c) (Hess-only ⇒ m ≤ 0) und 74′ (Intertwining mit Zieloperator). Satz 75 herabgestuft, Lokalisierung und „kein Volumenfaktor“ auf Heuristik bzw. OFFEN, Maxwell-λ_min korrigiert, Grenzen der 1D-Numerik ergänzt.

## 8. Wo (★′) bei schwacher Kopplung scheitern muss (BEDINGT, Fortsetzung 2026-12-06)
- **Kleinfeld, gaußsche Näherung (Heuristik).** V_Ω ≈ (1/g²)·A·W·A mit W = (curl†curl)^{1/2} ⪰ 0 auf transversalen Moden. Mit κ = g²/2 folgt κ(Ric + Hess V_Ω) ≈ W + κ·Ric. Die Krümmung wirkt dort wie ein Massenterm der Ordnung g² in Gittereinheiten, und zwar gleichmäßig im Volumen.
- **Widerspruch zur Skalierung (BEDINGT auf asymptotische Freiheit, EXTERN).** Gälte (★′) mit m ~ c·g² überall, so wäre die physikalische Masse ≥ c·g²/a → ∞. Die erwartete Gitterlücke ist dagegen a·m_phys ~ e^{−1/(2b₀g²)} ≪ g². Also muss inf_x λ_min(Ric + Hess V_Ω) bei kleinem g bis auf ≲ a·m_phys/κ gegen 0 gehen, und das Infimum muss außerhalb der gaußschen Kleinfeldregion liegen.
- **Folgerung.** Die g²·Ric-„Masse“ ist eine UV-Scheinmasse. Die physikalische Lücke ist das Residuum ihrer Aufhebung durch die Konkavität von −ln Ω in nicht-gaußschen Feldregionen. Damit wird §4 „Lokalisierung“ von Heuristik zu BEDINGT gehoben (Annahmen: asymptotische Freiheit, gaußsche Kleinfeldnäherung).
- **Konsequenz für die Konstruktion.** Ein gleichmäßiges m* > 0 in physikalischen Einheiten verlangt Gewichte bzw. Zieloperatoren (★′), die Nicht-Gauß-Regionen anders behandeln als das punktweise Infimum. Kandidaten sind die maßgewichtete Brascamp–Lieb-Form (Bonnefont–Joulin (3.2)) oder eine Ω_d-Verzweigung in Klein- und Großfeld. Bei starker Kopplung dominiert Ric (ln Ω ≈ −2aΣF_p klein), und (★′) liefert dort eine volumengleichmäßige Lücke. Das ist bekannt (Shen–Zhu–Zhu-Typ, EXTERN) und wird gemäß Auftrag nicht weiter optimiert.
- Nächste Probe (spezifisch für (★′)): SU(2), zwei Plaketten mit gemeinsamer Kante. Orbitraum in den Variablen (α, β, γ), dreidimensional. KS-Grundzustand lösen, inf λ_min(Ric + Hess V_Ω) auf dem horizontalen Unterraum bei g² ∈ {4, 2, 1} bestimmen und mit der Lücke vergleichen. Vorhersage: Der Quotient BE-Konstante/Lücke fällt mit g², und das Infimum liegt bei großen Feldern (α, β ≈ π).
