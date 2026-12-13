# YM-T196 — YM-FINAL-COMPUTATION: zertifizierte Strong-Coupling-Lücke (alle kompakten G, volumengleichmäßig), Grenzen endlicher Zertifikate für a → 0, präzise nicht-rechnerische Obstruktion (UV-K)
Datum: 2026-12-10. Auftrag: Owner „YM-FINAL-COMPUTATION — Certified Exhaustive Spectral Reconstruction“ und „zertifizierte Brute Force auf dem mathematisch reduzierten System“.
Vorhersage: siehe RESEARCH-LOG vom 2026-12-10 (YM-FINAL-COMPUTATION VORHERSAGE).
Lean: `formal/YM001/FinalChain.lean` mit `tv_tanh_core`, `tanh_quarter` und `dobrushin_threshold` (Standardaxiome).
Rust: `solver/ym_strong_gap_cert/main.rs`; sha256 9ef51817…; rustc -O; Laufzeit < 1 s. Outward rounding, kein libm.
Status des Hauptsatzes: **NICHT ETABLIERT.**

## 0. Bestandsaufnahme und Anwendbarkeit (YM-001 und PNP-001, nur lesend)

| Werkzeug | was es zertifiziert | gleichmäßig in L? | gleichmäßig in a? |
|---|---|---|---|
| ym_feshbach_cert, ym_spinnet_cert | Feshbach–Schur-Einschluss, KS-SU(2), 2+1D, L=1 (eine Plaquette) | nein | nein |
| ym_kinetic_cert (T121) | a·m_K = −4 log(I₂/I₁), nur kinetischer Teil | ja | nein: a·m_K ~ 6/β → 0 |
| ym_dobrushin_cert (T120) | **Versagen** des Einzellink-Dobrushin im Crossover (untere Schranken) | — | — |
| ym_ci_cert, ym_remainder_c, ym_blocks, ym_cumulant4 | perturbative g⁴-Konstanten (UV-Seite) | teils | nur störungstheoretisch |
| ym_spectral_bound_solver | Krylov-**obere** Schranken; Momentenmaschinerie | nein | nein |
| T141-A (KP, KS) | Lücke bei g⁴ > 1.6·10⁵ | ja | nein |

PNP-Maschinerie:
- T198 ist nicht anwendbar.
- Die Separator-/Hypergraph-Kontraktion (T216) ist bereits in Satz 4.4 verwendet.
- Für Tensor-Gram-Kompression und Beobachtungsquotienten gilt: Exakte Informationserhaltung ist **nicht** Energieerhaltung. Der einzige exakte Quotient, der die Form q_W erhält, ist der Eichquotient. Er ist schon eingebaut, denn es wird nur der eichinvariante Sektor betrachtet.
- Die Darstellungselimination (Casimir, T191 Satz 180) ist eine Formvergleichsschranke. Sie ist kein a-gleichmäßiger Abschneider: Nach T191 gilt E_n^W/E_n^KS → 0.

Befund: Jede vorhandene Zertifikatsmaschine liefert Aussagen bei festem β oder auf festem endlichem Gitter. Keine ist gleichmäßig in a.

## 1. Satz 206 (TV–tanh-Lemma) — BEWIESEN (Lean-Kern `tv_tanh_core`, `tanh_quarter`)
Seien μ ein Wahrscheinlichkeitsmaß und μ′ := e^h μ / ∫e^h dμ mit messbarem h und osc h := sup h − inf h ≤ c. Dann gilt ‖μ′ − μ‖_TV ≤ tanh(c/4).

*Beweis.*
- O.B.d.A. ist h ∈ [0,c], denn eine additive Konstante kürzt sich.
- Sei A messbar mit p = μ(A). Setze a = ∫_A e^h dμ ≤ e^c p und b = ∫_{A^c} e^h dμ ≥ 1−p.
- μ′(A) = a/(a+b) ist wachsend in a und fallend in b. Also μ′(A) − μ(A) ≤ pe^c/(pe^c+1−p) − p.
- Mit x = e^{c/2} ist das ≤ (x−1)/(x+1) = tanh(c/4). Der Rest ist (px − (1−p))² ≥ 0 (Lean).
- Das Supremum über A ist die TV-Distanz. ∎

## 2. Satz 207 (Dobrushin-Koeffizient der Wilson-Spezifikation, alle kompakten G) — BEWIESEN
Sei G ⊂ U(N) kompakt (beliebige treue unitäre Darstellung), d = 4. Die Wirkung ist S = β Σ_p (1 − N⁻¹ Re tr U_p).

Für zwei verschiedene Links e, j sei C_ej := sup ‖μ_e(·|U) − μ_e(·|U′)‖_TV. Das Supremum läuft über Konfigurationen U, U′, die sich nur in j unterscheiden. Dann gilt:
- C_ej ≤ tanh β, falls e und j eine Plaquette teilen; sonst C_ej = 0;
- α := sup_e Σ_j C_ej ≤ 18·tanh β.

*Beweis.*
- Die bedingte Dichte von U_e bezüglich Haar ist ∝ exp(βN⁻¹ Σ_{p∋e} Re tr(U_e V_p)), mit Staples V_p.
- Ein Orientierungswechsel ersetzt tr durch das komplex Konjugierte; der Realteil bleibt gleich.
- Für L ≥ 3 bestimmen zwei verschiedene Kanten das Einheitsquadrat; ein Wechsel von U_j ändert genau einen Staple, V → V′. (Für L = 2 teilen parallele Links zwei Plaquetten: osc ≤ 8β und tanh 2β ≤ 2 tanh β, also bleibt α ≤ 18 tanh β; Korrektur Refuter.)
- Damit ist h = βN⁻¹ Re tr(U_e(V′−V)). Es gilt |Re tr(UM)| ≤ N‖M‖_op ≤ 2N, also osc h ≤ 4β.
- Satz 206 gibt C_ej ≤ tanh β.
- Jeder Link liegt in 2(d−1) = 6 Plaquetten mit je 3 weiteren Links. Das ergibt 18 Nachbarn. ∎

**Kontrollen.**
- Negativkontrolle (nichtkompakt, Maxwell): h ist unbeschränkt, osc h = ∞, und der Satz sagt nichts. Das ist konsistent mit der Masselosigkeit.
- Positivkontrolle: Kompaktes U(1) bei kleinem β hat eine Lücke (Confinement-Phase), und der Satz ist anwendbar.

## 3. Satz 208 (zertifizierte volumengleichmäßige Masselücke bei starker Kopplung, alle kompakten G) — BEWIESEN modulo EXTERN-Klassik
Voraussetzung: 0 ≤ β < β* := atanh(1/18) = ½ ln(19/17) ∈ [0.055612817555, 0.055612817555] (Rust). Lean zeigt 18·tanh β < 1 für β ≤ 0.0555.

Dann gilt für jede räumliche Größe L (auch L = ∞):
- (i) Das unendliche Gibbs-Maß ist eindeutig.
- (ii) |Cov(F,G)| ≤ ¼·|supp F|·osc F·osc G·α^{dist(F,G)}/(1−α).
- (iii) a·gap(H_{a,L}) ≥ −ln α ≥ ln(1/(18 tanh β)) auf dem eichinvarianten Ω^⊥.
- (iv) Die Konstanten der Kette gelten gemeinsam: (UV) mit K = a/(−ln α) und (IR) mit δ = 1 − α^{ℓ/a} (T046-Umkehrung).
  - (ρ_fib) und (BF) werden in diesem Regime nicht gebraucht, weil (UV) direkt aus der Lücke folgt.

Tabelle (Rust, untere Enden zertifiziert):

| β | a·m ≥ |
|---|---|
| 0.01 | 1.7147 |
| 0.02 | 1.0216 |
| 0.03 | 0.6161 |
| 0.04 | 0.3285 |
| 0.05 | 0.1053 |
| 0.055 | 0.0100 |

(Abgerundet; die frühere Fassung rundete vier Einträge auf, Korrektur Refuter.)

*Beweis.*
- (i), (ii): Dobrushins Eindeutigkeitssatz (1968) und die Kovarianzschranke Σ_n Cⁿ (Föllmer 1982; Georgii, Gibbs Measures, Kap. 8). EXTERN, klassisch, nicht neu gelesen.
- Distanz: (Cⁿ)_ij = 0 für n < dist(i,j) im Plaquetten-Nachbarschaftsgraphen. Ein Schritt ändert die Zeit um höchstens 1. Also haben räumliche Links bei Zeit 0 und bei Zeit t den Abstand ≥ t.
- (iii) Für lokales eichinvariantes F auf der Zeitscheibe 0 sei ψ = (F − ⟨F⟩)Ω.
  - Dann ist ⟨ψ, T̂^t ψ⟩ = Cov(F₀, F_t) im unendlichen Zeitlimes. Das ist das eindeutige Maß nach (i). Die Transfermatrix 0 < T̂ ≤ 1 stammt aus RP (Osterwalder–Seiler 1978, EXTERN; Korpus T190 Satz 171).
  - Es gilt |Cov(F₀, F_t)| ≤ C_F α^t für alle t.
  - Hätte das Spektralmaß von ψ Masse auf (α′, 1] für ein α′ > α, so wäre ⟨ψ, T̂^t ψ⟩ ≥ c·α′^t. Widerspruch.
  - Lokale F sind total in Ω^⊥: Für L < ∞ ist T̂ ein positiver Spurklassen-Kern, Ω ist stetig und strikt positiv, also ist {FΩ} dicht. Für L = ∞ gilt die Totalität per Konstruktion des OS-Hilbertraums (Abschluss der lokalen Vektoren).
- (iv): T046-Umkehrung (Manuskript §3, Bemerkung). ∎

**Provenienz.** Lehrbuchbekannt (Osterwalder–Seiler 1978; Seiler, LNP 159, 1982). Eine explizite Lücke bei kleinem β steht auch bei Shen–Zhu–Zhu (CMP 2023, arXiv 2204.12737, EXTERN, Konstante nicht verglichen). Lean prüft nur die skalaren Kerne (Satz 206, Schwelle), nicht Satz 207/208 als Ganzes.

**Was der Satz NICHT liefert.** Die physikalische Masse ist m ≥ ln(1/(18 tanh β))/a. Entlang einer Kontinuumstrajektorie β(a) → ∞ verlässt man den Bereich bei β = β*. Für a → 0 folgt nichts.

## 4. Bemerkung 209 (endliche Zertifikate und a → 0; Kostenschätzung) — Refuter: (a) ist methodische Tautologie, kein Satz; (b) ist Kostenschätzung EINES Verfahrens, keine untere Schranke → VERMUTUNG
**(a) Bemerkung (methodisch).**
- Jede endliche Rechnung prüft endlich viele Gitter und eine kompakte Kopplungsmenge β ≤ β_max.
- Ihre Aussage ist ein Satz über diese endliche Familie.
- Der Kontinuumslimes verlangt β → ∞, also Gitter mit a/ℓ★ → 0, deren Freiheitsgrade pro physikalischem Volumen (ℓ★/a)⁴ unbeschränkt sind.
- Ein a-gleichmäßiger Satz braucht daher eine analytische Abbildung, die die Familie {β ≥ β_max} auf die geprüfte Menge zurückführt. Das ist eine RG-Aussage.
- Ohne eine solche Abbildung ist „endliche Positivität ⇒ Kontinuumspositivität“ genau die verbotene Extrapolation.

**(b) Kostenschätzung des Box-Überdeckungsverfahrens, VERMUTUNG; zusätzlich BEDINGT auf AF-Skalierung (EXTERN). Keine Unmöglichkeitsaussage für beliebige Zertifikate.**
- Ein Dobrushin–Shlosman-Boxkriterium bei Boxseite n liefert Abfall mit Rate ≲ (ln 1/α_n)/n pro Gitterschritt.
- Eine physikalische Masse m₀ verlangt deshalb n ≳ ξ/a mit ξ/a ≍ (aΛ)⁻¹ = Θ(exp(3π²β/11)·β^{−51/121}). Für SU(2) gilt g² = 4/β und b₀ = 11/(24π²).
- Das Kriterium quantifiziert über alle Randbedingungen in G^{Θ(n³)}. Eine zertifizierte Überdeckung mit Auflösung η kostet exp(Θ(n³ log(1/η))).
- Gesamt: **exp(Θ((aΛ)⁻³ log(1/η))) = exp(exp(Θ(β)))**. Das divergiert für a → 0.
- Eichquotient (−3 Freiheitsgrade pro Platz), Casimir-Abschneidung und Separatorzerlegung ändern nur Konstanten bzw. den Faktor vor n³, nicht den Exponenten n³.
- Die Randentropie ist unter exakten lokalen Reduktionen invariant: VERMUTUNG. Gesucht wurden PNP T216/T220/T350 und YM T171/T194; keine Reduktion gefunden.

## 5. Satz 210 (bedingte Reduktion auf eine endliche, a-unabhängige Zertifikation) — OFFEN (Refuter: research 0.78). Fehlt: Lemma „Abfall des geblockten Maßes ⇒ (IR_Q) mit Q = E[·|𝔅_avg]“; exakte Blockung erhält nur Erwartungswerte von Blockvariablen, nicht die Transfermatrix-Formen; Wärmeleitungs-Blockung erzeugt unendliche Reichweite, DS-Norm und Kompaktheit von 𝔈 stecken in der Hypothese
(UV-K) Es gibt:
- N₀ ∈ ℕ, Reichweite r₀ und eine kompakte Klasse 𝔈 eichinvarianter Effektivwirkungen auf dem Gitter der Maschenweite ℓ★/N₀, mit Großfeldschranken;
- für jedes a ≤ ℓ★/N₀ eine exakte Blockung (Wärmeleitungskern, T171), die das Wilson-Maß bei β(a) in ein Maß mit Wirkung E_a + R_a überführt, wobei E_a ∈ 𝔈;
- dabei ‖R_a‖ ≤ ε₀ gleichmäßig in a, in einer Norm, in der das DS-Kriterium stetig ist.

(DS_𝔈) Endliche Rechnung: Das DS-Boxkriterium bei Boxseite n₀ gilt mit Rand ε₀ auf ganz 𝔈. Das ist Branch-and-Bound über ein η-Netz von 𝔈 mit Lipschitz-Schranken.

Aussage: (UV-K) ∧ (DS_𝔈) ⇒ (IR_Q) gleichmäßig in a und L. Mit (UV) aus Kor 4.2 folgt nach Satz 3.1 die gleichmäßige Lücke. Der Rest der Kette (O1, E1′) bleibt wie in Theorem B.

Kosten von (DS_𝔈): N(𝔈, η)·exp(O((n₀r₀)³ log(1/η))). Das ist endlich und **unabhängig von a und L**.

*Beweis.*
- Die exakte Blockung erhält die Beobachtbaren auf Skala ℓ★.
- Das DS-Kriterium auf 𝔈 + ε₀ liefert volumengleichmäßigen Abfall für das geblockte Maß. Das ist (IR_Q) für Q = bedingter Erwartungswert auf die geblockten Variablen.
- Die Gleichmäßigkeit in a folgt, weil die Rechnung von a nicht abhängt. ∎

## 6. Präzise verbleibende nicht-rechnerische Obstruktion
**(UV-K): a-gleichmäßige Kompaktheit der Effektivwirkungen auf einer Skala, auf der die effektive Kopplung O(1) ist, einschließlich der Großfeldregion, mit einem in a gleichmäßig kleinen Rest in einer DS-stabilen Norm.**

- Bałabans Programm (EXTERN, CMP 1983–89) kontrolliert die UV-Stabilität nur, solange die laufende Kopplung klein ist. Es erreicht den Crossover zu g = O(1) nicht, und dort gibt es keinen kleinen Parameter.
- (UV-K) quantifiziert über unendlich viele a. Es ist daher nicht rechnerisch. Rechnerisch ist nur der Rest (DS_𝔈), und der ist endlich, aber ungeprüft.
- Zusätzlich offen bleiben (UV) bzw. (ρ_fib) außerhalb der Maxwell-Kontrolle sowie O1, E1′ und AVG_G, wie in YM-FINAL-DEPENDENCIES.
- (UV-K) ist der bekannte Kern des Clay-Problems. Es ist keine neue Reduktion.

## 7. Abnahmekriterien des Auftrags

| Kriterium | erfüllt? |
|---|---|
| explizite zertifizierte positive Schranke für das wechselwirkende Wilson-System | **ja, nur bei β < 0.0556** (Satz 208), volumengleichmäßig, alle G |
| gleichmäßiger Rekonstruktionssatz (a → 0) | **nein**; Satz 210 ist nach Refuter selbst als Implikation OFFEN |
| Kontinuums- und Volumenübergang | Volumen ja (Satz 208); Kontinuum nein |
| keine Zirkularität | ja: Satz 208 benutzt keine Lückenannahme |
| reproduzierbare Zertifikate | ja (Lean, Rust, Befehle unten) |
| unabhängige Prüfung | Refuter, siehe Nachtrag |

## Reproduce
- Lean: `cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean /root/fruits/research/YM-001/formal/YM001/FinalChain.lean`
- Rust: `export PATH=$HOME/.cargo/bin:$PATH; cd /root/fruits/research/YM-001/solver/ym_strong_gap_cert && rustc -O -o sg main.rs && ./sg`

## Nachtrag Refuter 2026-12-10 (frischer Kontext)
Gesamturteil: research.

| Satz | Urteil |
|---|---|
| 206 | confirmed 0.93 |
| 207 | confirmed 0.88 (L = 2 ergänzt) |
| 208 | confirmed modulo EXTERN 0.80 (Tabelle abgerundet, Totalität für L = ∞ präzisiert, Provenienz korrigiert) |
| 209 | (a) zur Bemerkung herabgestuft; (b) „Θ/Unmöglichkeit“ gekillt → Kostenschätzung VERMUTUNG |
| 210 | research 0.78 → OFFEN |
| §6 | confirmed als ehrlich 0.80 |

Alle Korrekturen sind oben eingearbeitet. Nichts gilt gleichmäßig in a.

Offene Sonden:
- (i) Lemma „Abfall des geblockten Maßes ⇒ IR_Q (𝔅_avg)“ oder ein Gegenbeispiel.
- (ii) Konstante gegen arXiv 2204.12737 vergleichen.
- (iii) Die T046-Umkehrkonstanten in Satz 208(iv) sind nicht vom Refuter geprüft (discovery).
