# YM-T197 — YM-FINAL-COMPUTATION, Teil 2: Massenmechanismus des O(3)-Beweises, exakter Transfer des Verdopplungskriteriums auf Wilson-YM, dimensionale Bilanzungleichung, Gegenprüfung der Konstruktionen, physikalische Visualisierung
Datum: 2026-12-10. Owner-Aufträge: „Non-Abelian Mass Generation and Constructive Reconstruction“, „Physical Visualisation“, „Adversarial Cross-Verification“ — in YM-FINAL-COMPUTATION integriert, keine separate Mission.
Status des Hauptsatzes: **NICHT ETABLIERT.**

Quellen, nur lesend (PNP-001 bleibt unverändert):
- [O3] OpenAI, „The canonical massive continuum limit of the two-dimensional O(3) model“ (2026-10-04). Lokal unter PNP-001/literature/sources/openai-math/repo/preprints/…O3-model…/build. Gelesen: introduction, preliminary §§1–3 und Kernidentitäten, trace.tex (Prop. trace-small-box, Lemma trace-concentration). **EXTERN:** nicht unabhängig referiert; gelesene Stellen ZITAT.
- [YM-OAI] OpenAI-YM-20261028 @3456e5e: statement.md des Informalisierungs-Repos (Armstrong/Hairer). Vorarbeit in T130, T131, T136, T188.

## 1. Der Massenmechanismus in [O3] (ZITAT, extrahiert)

**M1 — Steifigkeits-Iteration** (preliminary, Lemma prelim-iteration).
- Gepinnte Quadrate tragen Ströme s_e = q_x × q_y und Kontaktterme E_e. Die Steifigkeit H_Q ist definiert als Kontaktterm minus Var(Strom).
- Die Ward-Identität (prelim-ward) mit dem **nichtabelschen** Term ½X_Q(F × (u_x+u_y)) liefert die Ableitung ∂_iJ(F) ≈ J(u_iF′) mit F′ = −a×F (prelim-nonabelian).
- Daraus folgt ein Varianzgewinn Var J(A) ≥ (log ℓ)/(4π) − … (prelim-long-gain). Er stammt aus der 2D-Summe T = Σ|k|⁻² = (1/2π)log.
- Ergebnis: Die Steifigkeit sinkt pro e-Faltung der Länge um ≥ 1/(4π). Das ist **genau die Hälfte** der O(3)-Ein-Schleifen-Rate 1/(2π).
- Zusätzlich gibt es eine strikte Ersparnis η > 0 auf dem ersten Quadrat. Damit gilt X(β) = C·e^{(4π−η)β}, also X ≈ ξ^{2−η/2π} (ξ = Ein-Schleifen-Korrelationslänge).

**M2 — Kleine Steifigkeit ⇒ lokale Dekorrelation.**
- Profilverschiebung, dann Ausdehnung auf beliebige lokale Observable.
- Dafür werden zwei bedingte ferromagnetische Zerlegungen benutzt (Ginibre, FKG).

**M3 — Vergleich der effektiven Dichten bei fester physikalischer Box.**
- Exakte Blockung, Kontraktion nahe L⁻² pro Schritt (Inversion streicht den nächsten Kreuzterm).
- Fehler C_H·M²·L^{−(2−υ)K} in einer physikalischen Box der Seite M.

**M4 — Spektrales Kriterium über Zustandssummen** (trace.tex).
- Verdopplungsdefekt p(n,w) = 2 log Z(n,w) − log Z(2n,w).
- Lemma trace-concentration: s_n ≤ e^p − 1, und (λ₂/λ₁)ⁿ ≤ 2p für p ≤ ¼; außerdem p(2n) ≤ 4p².
- Prop. trace-small-box: Das Kriterium p ≤ 2⁻¹⁰ wird bei einer Referenztiefe K₀ erfüllt und überträgt sich auf **alle** feineren Cutoffs. Bedingung: 0 < υ/2 < χ < min{1, η/2π}, mit 2(1−χ) < 2−υ und 2−χ > (4π−η)/2π.

**Befund.** Die Masse entsteht aus dem Zusammenspiel von drei Dingen:
- (i) nichtabelsche Ward-Identität × logarithmische Fluktuationssumme in der kritischen Dimension, also ein **rigoroser einseitiger Ersatz der Ein-Schleifen-β-Funktion**;
- (ii) eine Bilanz zwischen grober Mischungslänge und Kontraktion irrelevanter Terme;
- (iii) ein spektrales Kriterium, das **nur Zustandssummen** verwendet.

## 2. Abgleich mit dem Korpus (YM-001, PNP-001)

| [O3]-Baustein | Korpus-Äquivalent | Status |
|---|---|---|
| exakte Blockung mit normiertem Mittelungskern | T171 (exakte Wärmeleitungskern-Blockung), T193 (kovariante Quaternionen-Mittelung) | vorhanden |
| augmentierter Strom J = j + Gauß-Rauschen, Varianzidentität H = v − Var J | T195 Datenaugmentation (Satz 199) — dieselbe Technik | vorhanden |
| Ward-Identitäten, nichtabelscher Kommutatorterm | T089/T172 (Kommutatorschranken), Lean `commutator_small_field` | teilweise |
| Ein-Schleifen-Rate | T121 (a·m_K ~ 6/β), T193 Kor 193 (β ≈ 0.371 log) | Kontrolle |
| FKG/Ginibre (über eingebettete Rotatoren) | — | OFFEN für SU(2)-LGT |
| Spur-Konzentration p(n,w) | T033 §2 (Abfall ⇔ Lücke), T190 Satz 171 (T̂ > 0) | **neu übertragen, §3** |
| Endlich-Box-Transfer über Kontraktion | T196 Satz 210 (Refuter: Q-Mismatch) | **durch §3 repariert** |

## 3. Satz 211 (Verdopplungskriterium für die Wilson-Transfermatrix) — BEDINGT auf 0 ≤ T̂ und Spurklasse (EXTERN: T190/Lüscher); sonst BEWIESEN (Lean-Kern `trace_concentration`, `exp_sub_one_le_two`). Voraussetzung n ∈ aℕ (in Satz 212 auch n ∈ a_Kℕ); unendlicher Fall termweise, ohne Grenzübergang (Refuter)
Sei G kompakt, d = 4, und der räumliche Torus Λ_w habe die physikalische Seite w. Sei T̂_a = e^{−aH_a} die Wilson-Transfermatrix auf dem eichinvarianten L². Es gilt 0 < T̂_a ≤ 1 (T190 Satz 171), und T̂_a ist Spurklasse. Setze Z_a(n,w) = Tr T̂_a^{n/a} und p_a(n,w) = 2 log Z_a(n,w) − log Z_a(2n,w) ≥ 0.

Aussagen:
- (a) Mit s = Σ_{i≥2}(λ_i/λ₁)^{n/a} gilt 1 + s ≤ e^{p_a(n,w)}.
- (b) Aus p_a(n,w) ≤ ¼ folgt Δ_a(w) := gap(H_a on Λ_w) ≥ −(1/n)·ln(2p_a(n,w)), **in physikalischen Einheiten, ohne Faktor a**.

*Beweis.*
- (a): x_i = λ_i^{n/a}. Dann gilt Z₂ = Σx_i² ≤ x₁Z₁, also e^{−p} = Z₂/Z₁² ≤ x₁/Z₁ = 1/(1+s). Lean für endlich viele Eigenwerte; der unendliche Fall folgt aus der Spurklasse durch monotone Konvergenz.
- (b): (λ₂/λ₁)^{n/a} ≤ s ≤ e^p − 1 ≤ 2p (Lean), und (λ₂/λ₁)^{n/a} = e^{−nΔ_a}. ∎

## 4. Satz 212 (Transfer auf alle feineren Cutoffs) — BEWIESEN als Implikation
Voraussetzung (E-cmp) für eine feste physikalische Box B = (n,w) und ihre Verdopplung, gleichmäßig in a ≤ a_K:
- |log Z_a(B) − log Z_{a_K}(B) − f_{a,K}·vol(B)| ≤ ε_K,
- dabei ist f_{a,K} ein volumenproportionaler Skalar, der nicht von B abhängt.

Aussage: Für alle a ≤ a_K gilt p_a(n,w) ≤ p_{a_K}(n,w) + 3ε_K. Ist p_{a_K}(n,w) + 3ε_K ≤ ¼, so folgt
**Δ_a(w) ≥ −(1/n)·ln(2(p_{a_K}(n,w) + 3ε_K))**, gleichmäßig in a.

*Beweis.*
- Wegen 2·vol(n,w) = vol(2n,w) kürzen sich die Volumenskalare in p exakt.
- Es bleiben drei Fehlerterme (zweimal B, einmal 2B). Dann Satz 211. ∎

Dies **ersetzt (IR_Q) durch (E-cmp)**; der Q-Mismatch von T196 Satz 210 ist damit nicht gelöst, sondern in die unbewiesene Bałaban-artige Hypothese (E-cmp) verschoben (Refuter):
- Das Kriterium verwendet **nur Zustandssummen**, und exakte Blockung erhält Zustandssummen **exakt**.
- Damit entfällt die Frage, ob geblockte Observable (IR_Q) überhaupt erhalten bleiben.

Volumengleichmäßigkeit (w → ∞) braucht das Rechteck-Verdopplungskriterium aus [O3]/[R] (prop:criterion, q-Richtung). Status: EXTERN, für d = 4 nicht nachgeprüft.

## 5. Satz 213 (dimensionale Bilanzungleichung der [O3]-Architektur) — BEWIESEN (Arithmetik der Architektur)
Angenommen werden:
- eine grobe Mischungslänge X ≤ ξ^{γ} entlang der Trajektorie (ξ = L^K in Gittereinheiten, physikalische Länge 1);
- ein Vergleichsfehler C·M^d·L^{−κK} in einer physikalischen Box der Seite M (d = Dimension, κ = Kontraktionsexponent der irrelevanten Terme).

Der **hinreichende Weg dieser Architektur** gelingt genau dann (nicht: Transfer überhaupt), wenn es ein χ gibt mit γ < 2 − χ (Box größer als X) und d(1−χ) < κ (Fehler → 0). Das ist äquivalent zu
**γ < 1 + κ/d.**

Mit γ = 1/φ, wobei φ der bewiesene Anteil der Ein-Schleifen-Rate ist, lautet die Bedingung **φ > d/(d+κ)**. (Refuter: in [O3] ist κ = 2−υ; γ = 1/φ ist Definition und setzt voraus, dass M2 in 4D überhaupt existiert — Satz 213 ist prototype 0.7.)

| Fall | κ | nötig | [O3]-Methode liefert | Ergebnis |
|---|---|---|---|---|
| d = 2, O(3) | 2 | φ > ½ | φ = ½ + strikte Ersparnis η | erfüllt |
| d = 4, YM | 2 (Dimension-6-Operatoren) | **φ > ⅔** | ½, FALLS sich der I_χT/2-Faktor überträgt (OFFEN) | scheitert unter dieser Annahme |
| d = 4, YM | 4 (alle Dimension-6-Operatoren explizit als laufende Kopplungen verfolgt) | φ > ½ | ½ + strikte Ersparnis | hielte, wenn die Ersparnis übertragbar ist |

*Beweis.*
- Wähle log_L m_K = (1−χ)K. Dann hat die Box die Gitterseite L^{(2−χ)K} und das Volumen M^d = L^{d(1−χ)K}.
- Beide Ungleichungen in χ sind genau dann gleichzeitig lösbar, wenn γ − 1 < κ/d.
- Für d = 2, κ = 2 erhält man exakt die Bedingungen aus trace.tex. ∎

**Konsequenz.** Die [O3]-Architektur überträgt sich auf d = 4 nur, wenn eine der folgenden Bedingungen erfüllt ist:
- (A) eine Steifigkeits-Iteration für YM mit **φ > ⅔** der Ein-Schleifen-Rate. Für SU(2) mit β = 4/g² ist die Ein-Schleifen-Rate dβ/d ln ℓ = −11/(3π²) = −0.3715; nötig wäre also eine bewiesene Rate > 0.2477 pro e-Faltung.
- (B) oder Kontraktion κ = 4 durch explizites Mitführen aller eichinvarianten Dimension-6-Operatoren **und** φ = ½ + strikte Ersparnis.

Beides ist OFFEN. Für SU(2) ist die Korrelationslänge ξ/a ∝ exp(3π²β/11). Eine grobe Mischungslänge ξ^{3/2} reicht für κ = 2 noch nicht; nötig ist ein Exponent < 3/2.

## 6. Eichtheoretische Gegenstücke der [O3]-Operatoren (konstruiert; nur algebraische Identitäten BEWIESEN)
Linksinvariante Variation eines Links: U_l ↦ e^{εX_a}U_l (X_a Basis von 𝔤).

- **Strom:** J^a_l = β Σ_{p∋l} ½tr(X_a U_p^{(l)}), wobei U_p^{(l)} die Plaquette ist, die bei l beginnt.
- **Kontaktterm:** ∂_a∂_b S = −β Σ_p ½tr(X_{(a}X_{b)}U_p^{(l)}).
- **Nichtabelscher Term:** Für U ↦ e^{εX_a}U sind die Felder rechtsinvariant, [∂_a, ∂_b] = −f_{abc}∂_c (Vorzeichen korrigiert, Refuter); der Kommutator liefert in der Ableitung des Stroms den Term f_{abc}J^c. Er ist das exakte Gegenstück zu ½(u_x+u_y) × s_e. Für U(1) ist f = 0; das ist die Maxwell-Kontrolle.
- **Ward-Identität:** Haar-Linksinvarianz gibt E[∂_a^l G] = E[G·∂_a^l S] für glattes G.
- **Lokale Eichtransformationen** sind exakte Symmetrien. Der Strom in reinen Eichrichtungen u = λ_x − Ad(U_l)λ_{x+μ} verschwindet konfigurationsweise (Gauß-Gesetz). Heuristisch (nicht gefolgert, Refuter): die Steifigkeit trägt nur auf krümmungstragenden Hintergründen. Möglicher **struktureller Unterschied** zum σ-Modell, wo konstante Rotationen Symmetrien und langsam variierende es nicht sind.
- **Fluktuationssumme:** Im σ-Modell ist T = Σ|k|⁻² ≍ log in d = 2. Für YM in d = 4 gibt Potenzzählung Σ|k|⁻⁴ über die transversalen Moden, also ebenfalls log, weil 4 die kritische Dimension ist. Der Koeffizient (Anteil φ) ist OFFEN.
- Vergleich mit der Ein-Schleifen-Zerlegung 11/3 = 4 − 1/3: paramagnetischer Spin-Anteil +4 (antiscreening) gegen diamagnetisch −1/3. Ob die Varianzschranke den Spin-Anteil erfasst, ist die Kernfrage für (A). OFFEN.
- **M2 und FKG:** [O3] ist selbst nichtabelsch und erhält Ginibre über bedingte Ebenen-Rotator/Ising-Einbettungen (preliminary.tex:846–858). Ob eine eingebettete-U(1)-Analogie für SU(2)-LGT trägt, ist OFFEN (frühere Formulierung „nicht verfügbar“ zurückgenommen, Refuter). Ersatz bei kleiner effektiver Kopplung: der Dobrushin-Satz T196 Satz 207/208 (keine Korrelationsungleichung nötig). Er verlangt aber kleine **Einzellink-Einflüsse** der effektiven Wirkung, nicht nur kleine Steifigkeit. Die Lücke zwischen beiden ist OFFEN.

**Zertifizierte IR-Kontraktion δ_G.**
- Rigoros vorhanden ist nur δ = 1 − α^{ℓ/a} mit α ≤ 18 tanh β bei β < 0.0556 (T196 Satz 208). Das gilt nicht gleichmäßig in a.
- Eine gleichmäßige Schranke δ_G > 0 ist **nicht** etabliert: Sie braucht (A) oder (B) zusammen mit (E-cmp) für 4D-YM. (E-cmp) ist das Bałaban-artige UV-Vergleichsresultat (T196 §6, UV-K, nun in Zustandssummenform).

## 7. Gegenprüfung (Adversarial Cross-Verification)

**7.1 OpenAI-YM (Lean, @3456e5e) gegen Jaffe–Witten.** Jaffe–Witten verlangt für jedes kompakte einfache G: eine QFT auf ℝ⁴, die die Wightman- bzw. OS-Axiome erfüllt, nichttrivial ist und eine **Masselücke Δ > 0** hat.

| JW-Anforderung | Lean `JointExistence` | Befund |
|---|---|---|
| alle kompakten einfachen G | ∀ g, g.IsSimple (kompakte unitäre Gruppe, einfache nichtabelsche Lie-Algebra) | deckt ab |
| Existenz | ∃ Wilson-Familie, und für jede Volumenfolge eine Teilfolge | **schwächer:** nur Teilfolgen, nur separierte Punkte; Eindeutigkeit nicht behauptet |
| OS-Axiome | in der öffentlichen Aussage **nicht enthalten** | T188 §3a: (E1) allein reicht nicht für die Lückenübertragung, Gegenbeispiel dort; nötig ist (E1′) |
| Wightman-Axiome | eigene Form, nur in einer ausgewählten Phase (mixture/root/boundary) | schwächer; Clustering durch Phasenzerlegung ersetzt |
| Vakuum/Phase | Phasenmaß mit voller Stütze, eine ausgewählte Phase | Phasenauswahl ist Teil der Aussage. Ob die Phasen trivial sind (\|X\| = 1), ist OFFEN (T033 §4) |
| Nichttrivialität | TraceTest: r⁸log²(1/r)G_Θ → 3 dim𝔤/π⁴, keine Wick-Form | stark; aber nach T131 Satz 1 und der Banks–Zaks-Kontrolle mit Gaplosigkeit verträglich |
| Masselücke | **nicht behauptet** (faq.md, ZITAT T130) | **fehlt** |

Urteil:
- Es gibt **keine** Evidenz für einen ungültigen Beweis.
- Die Konstruktion ist, sofern der Lean-Kern korrekt ist, ein **gültiger Beweis einer schwächeren Aussage**: Existenz längs Teilfolgen, nicht eindeutig, ohne Lücke, ohne öffentliche OS-Aussage.
- Lokal nicht gebaut (Toolchain v4.32, Mathlib-Pin 81a5d257, kein Netz). Die Axiomfreiheit bleibt EXTERN.
- Explizites Argument: Die Aussage erzwingt keine Lücke. Gegenbeispielklasse: Jede Phasenmischung mit gaplosem Spektrum und Spurgesetz ist mit TraceTest und OPE verträglich (T131 §3, Banks–Zaks als perturbativer Zeuge, EXTERN). ~~Damit ist „Spurgesetz/OPE + Positivität ⇒ Lücke“ WIDERLEGT.~~ Gekillt (Refuter): Banks–Zaks ist perturbativ, EXTERN, mit Fermionen, kein konstruiertes Modell — kein Gegenbeispiel. Status OFFEN.

**7.2 „Anthropic“-Konstruktion.**
- Im Korpus gibt es **keine** eigenständige Anthropic-Yang–Mills-Konstruktion.
- Das Informalisierungs-Repo (Armstrong/Hairer) nutzt Claude als Leser und Editor der **OpenAI**-Konstruktion (method.md, PROCESS.md). Es enthält keine eigene Konstruktion.
- Öffentlich gemeldet wird eine KI-gestützte Existenzarbeit von Sussman (Northwestern) und Alpöge (Anthropic), mit Claude erstellt. Sie ist lokal nicht vorhanden und per Websuche nicht auffindbar.
- **Nicht auditiert.** Kein Urteil (keine spekulative Kritik).

**7.3 [O3] σ-Modell-Beweis.**
- Interne Konsistenz geprüft:
  - Die Bedingungen in trace.tex sind gleichzeitig erfüllbar (Satz 213 mit d = κ = 2).
  - Das Spur-Konzentrationslemma ist korrekt (Lean).
  - φ = ½ (4π gegen 2π) ist im Quelltext belegt; der ½ stammt aus dem Faktor I_χT/2 (l.556–566). Die Zuordnung zum ½-Ward-Term ist Interpretation (Refuter).
- Nicht re-verifiziert: die Strom-Momentschranken, der integrierte Großgradienten-Vergleich und die exakte Blockung. Sie sind EXTERN; das Preprint ist nicht referiert.
- **Abhängigkeiten, die in d = 4 scheitern oder offen sind:**
  - (i) Bilanz φ > ⅔ statt ½: Satz 213, rigoros als Architekturaussage;
  - (ii) FKG/Ginibre in M2: in [O3] über bedingte Einbettungen; für SU(2)-LGT OFFEN;
  - (iii) Gauß-Gesetz: Steifigkeit nur auf Krümmung;
  - (iv) Felder sind Wilson-Schleifen bzw. Krümmungspolynome statt Punktfelder. Die Quellen-Normierung B_N hat kein direktes Analogon; [YM-OAI] löst das über Tokens.
- (i) ist kein Fehler von [O3], sondern eine Grenze seiner Übertragbarkeit.

**7.4 Abgleich mit YM-001-Gegenbeispielen.**
- Maxwell: Satz 207 ist leer (osc = ∞). Die nichtabelschen Terme in §6 verschwinden (f = 0), also gibt es keinen Varianzgewinn. Das ist konsistent mit der Masselosigkeit.
- G₂ (zentrumslos): §6 hängt nicht vom Zentrum ab.
- T191 (kein globaler Formvergleich), T192 Satz 187 (Holonomie-Blockung ⇔ Lücke) und T179 (Einzellink-Dobrushin bei großem β leer) sind konsistent mit der Notwendigkeit von M3/M4.

## 8. Physikalische Visualisierung (EMPIRISCH, Monte Carlo; keine Schranken)
- Rust: `solver/ym_final_viz/main.rs`. Exaktes Wärmebad für SU(2) und kompaktes U(1) (eingebettet, ½tr = cos θ), Überrelaxation für SU(2), keine Massenterme.
- Ausgaben: results/ym_final_viz/ (data.txt, maxwell_control.txt, 9 SVG-Dateien aus den tatsächlichen Konfigurationen).
- Hauptlauf: 8000 Sweeps pro Lauf, 300 Thermalisierung, Jackknife mit 20 Blöcken, 6.5 min.
- Kontrolllauf: 4000 Sweeps, 5.9 min.
- Die Hauptdaten stammen aus der Quellrevision vor dem additiven Kontrollmodus. Die Messpfade sind unverändert; der aktuelle Hash steht in results/ym_final_viz/SOURCE.sha256.

**Wirkungs- bzw. Energiedichte (L = 8), magnetisch = elektrisch innerhalb der Fehler:**

| β | SU(2) ⟨1−½trP⟩ | U(1) ⟨1−cos θ_P⟩ |
|---|---|---|
| 0.05 | 0.98750(5) | 0.97489(7) |
| 1.0 | 0.75684(5) | — |
| 2.4 | 0.36967(7) | — |
| 2.5 | 0.34760(6) | — |
| 0.8 | — | 0.59793(8) |
| 1.5 | — | 0.18732(4) |

- Kontrollen: β/4 = 0.0125 bei starker Kopplung und Literaturwert 0.630 bei β = 2.4 stimmen.

**Nichtabelsche Selbstwechselwirkung ⟨|[P_μν, P_ρσ]|⟩** (eichinvariant, gleicher Basispunkt):

| β | SU(2) |
|---|---|
| 0.05 | 0.5658 |
| 1.8 | 0.4748 |
| 2.4 | 0.3733 |
| 2.5 | 0.3581 |

- U(1): identisch 0.
- Der Kommutator fällt langsam mit β; die Gitter-Nichtkommutativität bleibt im gesamten Crossover groß.

**Verbundene Korrelatoren 0⁺⁺ (L = 8), a·m_eff(t):**

| β | t = 0 | t = 1 | t = 2 |
|---|---|---|---|
| 2.2 | 2.055(29) | 1.59(14) | 0.97(39) |
| 2.4 | 2.39(5) | 1.47(19) | 1.08(45) |

- Bei β = 2.4: räumlich 2.22(4) und 1.44(12); temporal und räumlich stimmen überein (Euklidische Symmetrie).
- Volumen β = 2.4, t = 1: L = 6 → 1.23(13), L = 8 → 1.47(19), L = 10 → 1.39(11). Innerhalb der Fehler gibt es keinen Trend gegen 0.
- Gitterabstände in Einheiten von χ(2,2) (Creutz, ≈ σa² plus Kurzdistanzanteil): 0.404 (β = 2.2), 0.252 (β = 2.4), 0.212 (β = 2.5).
- Damit ist m_eff(t=1)/√χ ≈ 2.5 (β = 2.2) bzw. 2.9 (β = 2.4). Das sind grobe obere Schätzungen der 0⁺⁺-Lücke; angeregte Zustände sind nicht abgetrennt.

**Maxwell-Negativkontrolle** (niedrigster transversaler Impuls p = 2π/L; U(1) β = 1.5 Coulomb-Phase gegen SU(2) β = 2.4):

| L | U(1) a·E_eff(0) | frei exakt 2 asinh(sin(π/L)) | SU(2) a·E_eff(1) |
|---|---|---|---|
| 6 | 1.011(18) | 0.962 | — |
| 8 | 0.801(14) | 0.743 | 1.70(40) |
| 10 | 0.639(17) | 0.601 | 1.74(32) |
| 12 | 0.576(20) | 0.512 | 1.75(30) |

U(1) E_eff(1): 0.889(48), 0.736(32), 0.536(29), 0.466(27). Der Wert t = 0 liegt bei L = 12 etwa 3σ hoch (Kontamination durch angeregte Zustände). **Asymmetrie (Refuter):** SU(2) verwendet den Skalar ½trP₁₂, der nicht an ein masseloses Vektorteilchen koppelt. „Kein 1/L-Abfall“ zeigt deshalb nur, dass dieser Kanal schwer ist. Faire Kontrolle mit derselben Operatorklasse: siehe Nachtrag (U(1) mit cos θ₁₂).

- U(1) folgt der freien Photonendispersion und geht mit 1/L gegen 0 (masselos).
- SU(2) zeigt keinen 1/L-Abfall.

**Zertifiziert gegen empirisch.** Im einzigen zertifizierten Bereich β < 0.0556 gilt a·m ≥ ln(1/(18β)), z. B. ≥ 0.105 bei β = 0.05. Der MC-Korrelator ist dort bereits ab t = 1 im Rauschen. Das passt zur Strong-Coupling-Erwartung a·m ≈ −4 ln(β/4) ≈ 17.5 (nur führende Ordnung, keine Schranke). Die Schranke ist also gültig, aber stark nicht scharf.

**Welcher Mechanismus trägt die positive Schwelle?**
- (a) **Rigoros, im zertifizierten Bereich:** Kompaktheit der Gruppe (beschränkte Oszillation, Satz 207), nicht Nichtkommutativität. Der Satz gilt identisch für U(1); dort ist die Lücke die Confinement-Phase.
- (b) ~~Empirisch, im Crossover: Unterschied zur Maxwell-Kontrolle korreliert mit dem nichtabelschen Kommutatoranteil.~~ **Zurückgenommen** nach dem fairen Nachlauf (siehe Nachtrag): In derselben skalaren Operatorklasse ist auch der U(1)-Kanal schwer. Die MC-Daten **diskriminieren den Mechanismus nicht**. Sie zeigen nur, dass das U(1)-Photon im Vektorkanal masselos ist.
- (c) **Strukturell, aus [O3] (nicht durch MC gestützt):** In der kritischen Dimension erzeugt erst der nichtabelsche Ward-Term (f_abc ≠ 0) eine gleichmäßige Abnahme der Steifigkeit. Bei U(1) fehlt er (§6), und die kompakte U(1)-Theorie bleibt bei großem β masselos. Das ist mit (b) konsistent.
- Kausal bewiesen ist (c) für YM **nicht** (§5, φ-Bilanz).

## 9. Abnahme

| Kriterium | erfüllt? |
|---|---|
| konstruktive, rigoros zertifizierte positive physikalische Lückenschranke | **nein** (nur Strong Coupling, T196) |
| Beweis des Transfers | teilweise: Satz 211/212 (Verdopplungskriterium, exakt übertragen, Lean-Kern) |
| Gleichmäßigkeit in a | nur bedingt auf (E-cmp) und die präzise Bilanzbedingung (A) oder (B) aus Satz 213 |
| Visualisierung mit echten Daten, Maxwell-Kontrolle | ja (§8) |
| Gegenprüfung | ja (§7); Anthropic-Arbeit nicht verfügbar |

**Exakte verbleibende Obstruktion, präziser als T196 §6:**
- (A) bzw. (B): eine Steifigkeits-Iteration für 4D-YM mit dem in Satz 213 quantifizierten Anteil der Ein-Schleifen-Rate;
- (E-cmp): Zustandssummenvergleich bei fester physikalischer Box mit Fehler M⁴L^{−κK};
- w-Gleichmäßigkeit über das Rechteckkriterium.

## Reproduce
- Lean: `cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean /root/fruits/research/YM-001/formal/YM001/FinalChain.lean` (22 Sätze).
- MC: `export PATH=$HOME/.cargo/bin:$PATH; cd /root/fruits/research/YM-001 && rustc -O -C target-cpu=native -o solver/ym_final_viz/viz solver/ym_final_viz/main.rs && solver/ym_final_viz/viz results/ym_final_viz 8000 && solver/ym_final_viz/viz results/ym_final_viz 4000 control`
- Seeds sind fest im Code, jeder Lauf hat einen eigenen RNG, und das Zusammenführen erfolgt in Spawn-Reihenfolge. Die Ausgabe ist daher auf derselben Maschine deterministisch. `target-cpu=native` kann Fließkommaergebnisse auf anderer Hardware leicht ändern. Es wurde nicht wiederholt ausgeführt; data.txt stammt aus einer früheren Quellrevision.

## Nachtrag 2026-12-10: faire Maxwell-Kontrolle mit gleicher Operatorklasse (Refuter-Sonde)
- Lauf: `YM_U1_COS=1 solver/ym_final_viz/viz results/ym_final_viz 4000 control`, Ausgabe in results/ym_final_viz/maxwell_control_cos.txt.
- U(1), β = 1.5, O = Σ cos θ₁₂ e^{ipx₁}, a·E_eff(0): 3.48(14) bei L = 6, 3.75(21) bei L = 8, 3.53(8) bei L = 10, 3.61(11) bei L = 12. Ab t = 1 nur Rauschen.
- SU(2) bei β = 2.4 mit demselben Operatortyp (seed-identisch zum Kontrolllauf): 3.09 / 3.01 / 2.86 / 2.89 bei t = 0; 1.70 / 1.74 / 1.75 bei t = 1.
- Schluss: Der skalare Kanal ist in beiden Theorien schwer, auch in der masselosen U(1)-Coulomb-Phase (Zwei-Photonen-Zustände bei kleinem Impuls koppeln schwach). Der Kontrast „U(1) 1/L, SU(2) nicht“ beruhte auf verschiedenen Operatoren und ist **kein** Beleg für einen nichtabelschen Massenmechanismus.
- Belastbar bleiben:
  - das masselose U(1)-Photon im Vektorkanal (Negativkontrolle für das Verfahren);
  - die Energie- und Kommutatordichten;
  - die Euklidische Konsistenz zwischen temporalem und räumlichem Kanal.
