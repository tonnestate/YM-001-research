# YM-T153 — Triage der neuen Quellen: Stabilitätsschranken pro Gitterplatz reichen nicht, Kontraktion wirkt in der falschen Richtung

Datum: 2026-12-05. Auftrag: „Consolidated Research Intelligence“ (inverses Problem und UV-Parallelstrang). Baut auf T143 (Purity-Bootstrap), T151 (f(t0)-Reduktion) und T152 (Poincaré für μ_Ω) auf.

## 1. Quellenstatus
| Quelle | Gelesen | Label | Ergebnis für YM-001 |
|---|---|---|---|
| Faria da Veiga–O'Carroll, arXiv:2205.07376 v2 | Abstract und erste ~40k Zeichen HTML wörtlich, Rest nur Zusammenfassung | ZITAT (Abstract; „|Λ| ≡ total number of sites L^d, instead of the volume (aL)^d“), sonst EXTERN | Konstanten unabhängig von L, a, g, aber **pro Gitterbindung** → §2 |
| Chatterjee, arXiv:1602.01222 v6, Thm 2.1 | Abstract und Thm 2.1 wörtlich | ZITAT | Führender Term pro Gitterplatz bei g₀ → 0; Fehler o(1) pro Platz → §2 |
| Milman, arXiv:1508.00606 v4, Thm 1.7 | wörtlich über Fetch-Agent (HTML, teilweise); im Refuter-Lauf nur Abstract | ZITAT (Thm 1.7), Hypothesen nur teilweise geprüft | λ_k(μ₂) ≥ λ_k(μ₁)/L² für T_*μ₁ = cμ₂ → §3 |
| Lu, arXiv:2611.11049 v1 | Haupttext und SI.A–SI.F gelesen (pdftotext) | ZITAT | identisch mit dem Mechanismus von T143 Satz 24–27 (Gl. (4) = Satz 26; Gl. (5) = Satz 25). Nichts Neues; Label [L26] in T143 jetzt ZITAT statt nur Blueprint |
| Mihajlović, arXiv:2611.11534 | nur Abstract (HTML: nur Inhaltsverzeichnis) | EXTERN | behauptet selbst: kein 4D-Konstrukt, keine Kontinuumsmasse. Kein verwertbarer Satz |
| Meurice, arXiv:2612.06189 | nur Abstract | EXTERN | Roadmap, kein Beweis. Kriterium „Nullstellen von Z kneifen die reelle Achse nicht ab“ ist ein Lee–Yang-Analogon und nicht a-gleichmäßig formuliert |
| Buchholz hep-th/9505130, Grover 2611.07400, Ono–Zhang–Po 2603.17856, Jarzynski PRD 98 054513, mgubi.org, Anaxia 4Y-M | nicht gelesen | — | OFFEN (Triage ausstehend) |

## 2. Satz 68 (BEWIESEN): Zweiseitige Extensivschranken pro Gitterplatz zertifizieren keinen Purity-Defekt gleichmäßig in a
Sei Z_a(x) die Zustandssumme auf einem periodischen Gitterkasten. Die Seitenlängen x seien in Gittereinheiten gegeben, N(x) sei eine Anzahl von Gittergrößen, additiv bei Verdopplung (N(D_i x) = 2N(x)). Es gelte
  e^{c_l N(x) + s_a N(x)} ≤ Z_a(x) ≤ e^{c_u N(x) + s_a N(x)}.
Dabei sind c_l ≤ c_u unabhängig von a, und s_a ist ein beliebiger a-abhängiger Skalierungsterm pro Platz (bei FdV–O'C der Vorfaktor (a^{d−4}/g²)^{δΛ_r/2}).

Dann gilt für jeden Purity-Defekt aus T143/T151:
- f = 2 ln Z(x) − ln Z(D x) ≤ 2(c_u − c_l)·N(x).
- Analog |ln Q| = |ln Z(2x) − 16 ln Z(x)| ≤ 16(c_u − c_l)·N(x), mit N(2x) = 16N(x) (vier Verdopplungen D_i).
- Annahme: Dasselbe s_a und derselbe Exponent δΛ_r/2 stehen in oberer und unterer Schranke. Bei FdV–O'C ist das am Quelltext noch nicht geprüft, EXTERN.

*Beweis.* Einsetzen. Der Term s_a fällt exakt heraus, weil 2N(x) = N(Dx). ∎

**Folgerung.** Bei festem physikalischem Kasten gilt N ∝ a^{−4} (N zählt alle 4D-Plätze). Die **Sandwich-Subtraktion** ist daher nur dann a-gleichmäßig, wenn c_u − c_l = O(a⁴). Das ist eine Bedingung an diese Methode, keine notwendige Bedingung für endliches f(t0). d. h. wenn die Freie-Energie-Dichte pro Platz bis auf O(a⁴) **exakt** bekannt ist. Das ist genau die nichttriviale UV-Stabilität pro physikalischem Volumen (Bałaban, T151 §4). Stabilitätsschranken mit Konstanten pro Gitterplatz (FdV–O'C) oder ein führender Term mit o(1)-Fehler pro Platz (Chatterjee Thm 2.1) liefern sie nicht.
- Kontrolle Maxwell (T151 §3, vorhandene Tabelle): Der exakte Defekt ln(1+R_exc) bei t = 1 bleibt ≈ 0.026, während N ∝ M³·(t/a) → ∞. Das tatsächliche f ist O(1); der Quotient f/N → 0 wie M⁻⁴. Jede Schranke mit festem c_u − c_l > 0 ist also um den Faktor N zu grob.
- Status: Die Quellen FdV–O'C und Chatterjee sind für die f(t0)-Endlichkeit (T151) und den Seed-Defekt u (T143 §C.3) **nicht ausreichend**. Das ist ein negativer Befund. DO-NOT-RE-ATTACK gilt nur für die Sandwich-Subtraktion aus zweiseitigen Platzschranken. Die Cluster-Entwicklungs-Technik von FdV–O'C ist damit nicht ausgeschlossen. Wiederverwendbar bleibt: FdV–O'C liefert subsequenzielle UV-Limiten der **skalierten** freien Energie (EXTERN). Das ist Existenz, keine Kontrolle O(1) pro physikalischem Volumen.

## 3. Satz 69 (BEDINGT auf die drei betrachteten Abbildungsklassen; Richtung aus Milman Thm 1.7, ZITAT, auch direkt per Min-Max mit f∘T): Kontraktion transportiert Lücken nur von fein nach grob
Sei T: (M₁, μ₁) → (M₂, μ₂) L-Lipschitz mit T_*μ₁ = cμ₂. Nach Milman gilt λ_k(μ₂) ≥ λ_k(μ₁)/L² für alle k. Für das inverse Problem gibt es drei natürliche Abbildungen:
1. **Eichquotient** (Riemannsche Submersion, L = 1): liefert nur die triviale Einschränkung auf eichinvariante Funktionen (schon in T152 Satz 62).
2. **Einschränkung** des euklidischen Maßes auf die Zeit-0-Schicht (L = 1). R_*μ_E = μ_Ω gilt nur im Limes N_t → ∞; bei endlichem N_t ist die Randverteilung diag e^{−N_t H}/Z. Außerdem gilt sie nur für den Transfermatrix-Grundzustand bei diesem a_t (RP und Gauss-Projektion), nicht direkt für den KS-Grundzustand. Damit: C_P(μ_Ω) ≤ C_P(μ_E). Das folgt direkt, ohne Milman. Im KS-Limes a_t → 0 haben die zeitartigen Plaketten die Kopplung 1/(g²a_t). Ihre Hesse-Matrix ist auf der Gruppe indefinit und hat die Größe O(1/a_t). Eine Bakry–Émery-Schranke für μ_E ist daher nicht gleichmäßig in a_t. Heuristik, OFFEN; ein Gegenbeispiel wurde nicht konstruiert.
3. **Block-Spin** fein → grob (Vorbehalt: Auf SU(2) gibt es keine global Lipschitz-stetige Mittelung, weil die Projektion Singularitäten hat): λ(grob) ≥ λ(fein)/L². Das ist die falsche Richtung. Eine Lücke auf der groben Skala sagt nichts über die feine, und ein lückenloses feines Maß sagt nichts über das grobe.

**Folgerung.** Mit diesen drei Abbildungen schließt das Kontraktionsprinzip keine Lücke im inversen Problem. **Offen und in der richtigen Richtung** bleibt die Standardanwendung, die Milman selbst über Caffarelli nennt: eine Lipschitz-Transportabbildung von einem Referenzmaß mit bekannter Lücke (Produkt-Haar oder Wärmeleitungskern; Caffarelli, Kim–Milman, Brownscher Transport) **auf** μ_Ω. Benötigt wird eine Lipschitz-Konstante gleichmäßig in Volumen und a. Ob das schwächer ist als die Poincaré-Ungleichung selbst, ist OFFEN. Nächste Probe: Literatur zu Transport-Poincaré auf Produkten kompakter Lie-Gruppen. Der einzige offene Weg aus T152 bleibt die Multiskalen-Poincaré-Ungleichung (Zerlegung der Varianz über bedingte Blockmaße plus Mischung). Sie braucht die Richtung grob → fein, und Milman liefert genau diese Richtung nicht. Status: für die drei Abbildungen nicht anwendbar in der benötigten Richtung (negativer Befund, kein WIDERLEGT). Ein Nebenprodukt ist nutzbar: Der Vergleich gilt für alle λ_k und damit für Zählfunktionen. Zählungen auf dem groben Maß sind also durch das feine Maß nach oben beschränkt: N_grob(E) ≤ N_fein(L²E). Das zählt Eigenwerte der Dirichlet-Form, nicht die physikalischen ΔE_i aus T151. Der Nutzen für T151 ist daher fraglich, OFFEN.

## 4. Seed-Zertifikat und inverses Argument (Antwort auf die Teilfrage des Auftrags)
Kann das inverse Argument das thermodynamische Seed-Zertifikat ersetzen? Lu und T143 zeigen: Bei festem a schließt ein **endlicher** Seed (Defekte ≤ 1/450 in allen vier Richtungen) die gesamte Volumenfrage mit gleichmäßiger Lücke in Gittereinheiten. Das inverse Argument (T152) liefert dagegen eine Poincaré-Ungleichung für μ_Ω. Ihre Multiskalen-Version bräuchte selbst eine gleichmäßige Mischungsannahme auf einer Startskala, also wieder einen Seed. Ein Weg ohne Seed ist nicht gefunden. Status OFFEN, mit genauer Lücke: eine eichinvariante Mischungsschranke für μ_Ω auf einer physikalischen Skala, unabhängig von a.

## 5. Status
| Punkt | Status |
|---|---|
| Satz 68: Schranken pro Gitterplatz unzureichend (FdV–O'C, Chatterjee) | BEWIESEN; negativer Befund |
| Satz 69: Quotient/Einschränkung/Block-Spin transportieren nur fein → grob | BEDINGT (Abbildungsklasse); Transport-Route OFFEN |
| Lu 2611.11049 = T143-Mechanismus | ZITAT; kein neuer Beitrag |
| a-gleichmäßiges f(t0) / Seed-Defekt u | OFFEN; benötigt c_u − c_l = O(a⁴), also Bałaban-artige UV-Stabilität pro physikalischem Volumen |
| Seed-freies inverses Argument | OFFEN |

Reproduce: keine neue Rechnung. Die Maxwell-Zahlen stammen aus T151 (`cargo build --release --bin heat_trace_maxwell && ./target/release/heat_trace_maxwell` in `compute/ym_barrier`). Quellentexte: Lu-PDF via pdftotext, Scratchpad `lu/lu.txt`, Zeilen 60–240 und 640–940.

REFUTE 2026-12-05 (frischer Kontext): Algebra von Satz 68 bestätigt (0.8). Satz 69 von BEWIESEN auf BEDINGT herabgestuft, WIDERLEGT korrigiert, Transport-Route als OFFEN ergänzt, Randbedingungen für R_*μ_E und Block-Spin nachgetragen. Urteil: prototype.

## 6. Abgleich mit dem PNP-Korpus (2026-12-05, nach Owner-Frage)
Gezielt geprüft in `/root/fruits/research/PNP-001/theory`: Suche nach Poincaré, Lipschitz, Transport, Spektrallücke, Purity, freier Energie und Cluster-Entwicklung; gelesen wurden T6, T304, T305, T306 und T345.
- **Wiederverwendbar (nur bei festem a):**
  - exakte PSD-Dualzertifikate mit unabhängigem Checker (T304 `lcheck.rs`);
  - aufwärts gerundete rationale Schranken (wie Lu SI.E);
  - Fehlerfortpflanzung über Min-Plus-Kontraktionen (T345 `minplus_lipschitz`, `decide_zero`, Lean).
  Damit lässt sich ein T143-Seed bei festem a rigoros machen. Der Engpass ist aber die Physik (Kastengröße ℓ√σ ≈ 6 bei schwacher Kopplung), nicht die Zertifikatstechnik.
- **T6 (Lee–Yang/Barvinok, Nullstellenfreiheit):** Analog zu Meuriceś Kriterium. Für endliche Reichweite liefert Dobrushin–Shlosman „complete analyticity ⇔ strong mixing“ eine **Alternative zum Seed** bei festem a (EXTERN, aus Erinnerung, nicht gelesen). Auch das ist eine Bedingung auf endlichem Kasten und nicht gleichmäßig in a.
- **Nicht gefunden:** kein PNP-Werkzeug für die beiden eigentlichen Lücken, also UV-Stabilität pro physikalischem Volumen (c_u − c_l = O(a⁴)) und die Lipschitz-Transportkonstante auf μ_Ω.
- Status: Die PNP-Maschinerie schließt keine der offenen YM-Lücken. Sie liefert nur Rigorositätswerkzeuge für Seeds bei festem a. Nächste Probe: Dobrushin–Shlosman, finite-size condition, Primärtext lesen.

## 7. Neu gestellte Frage an PNP: Ω_d als Widerlegungshierarchie (Owner-Hinweis, 2026-12-05)
§6 hat PNP nach Analysewerkzeugen gefragt (Poincaré, Transport); das war die falsche Frage. Die richtige Frage lautet: Ist das inverse YM-Problem ein **Unerfüllbarkeitsproblem**, das sich mit PNPs Operator Ω_d := r_d^{A_mod ∨ A_psd ∨ AC} widerlegen lässt (PNP T363 §2: Lemma M, Lemma L, Theorem S; Kullmann r_k^U, ZITAT dort)?

Übersetzung (Hypothese, OFFEN):
| PNP | YM |
|---|---|
| Zustand D (Domänen) | Intervalle für Erwartungswerte lokaler eichinvarianter Observablen (Plaketten, Wilson-Schleifen, Korrelatoren) auf einem endlichen Torus |
| A_psd (Lasserre/PSD) | Loop-/Schwinger–Dyson-Gleichungen + RP-Positivität (Bootstrap-SDP), Hankel-PSD der Transfermatrix-Momente |
| A_mod | Zentrums-/N-alitäts-Auswahlregeln (Z_N-Ladungserhaltung, Flusssektoren) |
| AC | Gauss-Gesetz und lokale Konsistenz der Marginalen |
| Verzweigung r_k | Fallunterscheidung über lokale Erwartungswerte bzw. Spektralfenster |
| Theorem S (Strahler-Komposition) | Komposition endlicher Zertifikate; das Analogon ist die Verdopplung aus T143 (Lu) |

**Wichtigste Einschränkung (BEWIESEN, T143 Satz 23 plus Dichteargument).** Die Lückenlosigkeit selbst ist **nicht lokal**. Die Anregung ψ_k hat Energiedichte O(1/V), ihre lokalen Marginalen konvergieren gegen die des Vakuums. Die Lokalitätsbedingung (A3) kann ψ_k daher nicht direkt widerlegen. Lokal formulierbar ist dagegen der **Seed**: die Purity-Defekte u(x) eines endlichen Torus (T143). Die Verdopplung (T143 Satz 27) übernimmt dann die Rolle von Theorem S.

**Damit lautet die korrekt gestellte Frage:**
1. (fest a) Widerlegt Ω_d die Verzweigung „u(x) > 1/450“ auf einem endlichen Torus, mit A_psd = Bootstrap-SDP (zertifiziert wie PNP T304, exakter Dual)?
2. (a-Gleichmäßigkeit) Bleibt die benötigte Stufe d bzw. die Strahler-Härte **gleichmäßig in a beschränkt**? Nach K99 gilt 2^h ≤ Zertifikatsgröße ≤ (n+1)^h. Eine beschränkte Härte hieße polynomiale Zertifikatsgröße in der Platzzahl.

Frage 2 ist die PNP-Form der UV-Lücke (c_u − c_l = O(a⁴)). Sie ist neu gestellt, aber nicht gelöst.

Nächste Probe: Kleinster Fall SU(2), 2⁴-Torus, β fest. Bootstrap-SDP (Loop-Gleichungen bis Länge L plus RP-Hankel) für eine untere Schranke an P_i(x) in Rust; danach prüfen, wie d mit β wächst. Maxwell und G₂ laufen als Kontrollen mit: Für Maxwell muss die Widerlegung bei schwacher Kopplung scheitern.

## 8. Gauß-Befunde aus PNP und das Gauß-Gesetz (Owner-Hinweis, 2026-12-05)
PNP-Quellen: PROOF-SYSTEM-PLACEMENT §Ü1 („Gauß ist Grad 1“, Zeile 231: „Reines Gauß FALSIFIED“, weil die Härte in Grad-2-Schlüssen sitzt); T302 (die rationale Relaxation ist für jeden Graphen lösbar; Ganzzahligkeit ⇔ 3-COL); T346 (Gauß-Summen: Betrag 2^{2d−rank}; ein nichttrivialer Charakter auf dem Radikal löscht die ganze Summe; Lean `phase_filter`, `kernel_diag`); T341/T342 (affin bzw. Stabilisator ist simulierbar, Toffoli bricht das).

**Übersetzung, strukturell (BEWIESEN als Identifikation, nicht als Lückenaussage):**
1. **Gauß-Projektor = Phasenfilter.** P_G = ∫dg U(g) summiert über die Radikalrichtungen (Eichorbits). Ein geladener Zustand trägt einen nichttrivialen Charakter und wird gelöscht. Das ist exakt T346 `phase_filter` mit kompakter Gruppe statt F₂^d.
2. **U(1)/Maxwell: Gauß-Gesetz rein affin.** Im Flussbasis-Bild gilt div E = 0 über ℤ, die Konfigurationen bilden das ℤ-Gitter des Zyklenraums. Mit quadratischem H ist die Theorie gaußsch und damit „simulierbar“. Das Spektrum ist die Hesse-Matrix ohne ihr Radikal; der kleinste Eigenwert ~(2π/L)² → 0, also lückenlos. Das entspricht PNP: Gauß allein widerlegt nichts.
3. **SU(2): Gauß-Gesetz = affiner Teil ⊕ nicht-affiner Teil.** An jedem Vertex gelten die Fusionsregeln: Parität j₁+j₂+j₃ ∈ ℤ ist F₂-affin (Zentrum Z₂, N-alität), die Dreiecksungleichung |j₁−j₂| ≤ j₃ ≤ j₁+j₂ ist eine ganzzahlige **Ungleichung**, also polyedrisch und nicht affin. Strukturell ist das dieselbe Trennung wie bei PNP T302 zwischen rationaler Relaxation und ganzzahligem System.
4. **G₂-Kontrolle passt.** G₂ hat triviales Zentrum, der affine Teil ist leer. Eine Lücke dort muss vollständig aus dem nicht-affinen Teil kommen. Zentrums- bzw. Flusssektor-Mechanismen (affin, Gauß-eliminierbar) können **nicht** die universelle Ursache sein.

**Hypothese H-G (OFFEN, falsifizierbar):** Eine Obstruktion gegen Lückenlosigkeit muss die nicht-affinen Fusionsbedingungen benutzen (PNP-Sprache: Grad ≥ 2 bzw. ganzzahlige Ungleichungen). Jede Konstruktion, die nur affine Gauß-Information verwendet (Parität, Zentrum, Abelisierung auf den Cartan-Torus), lässt Maxwell-artige lückenlose Lösungen zu.
- H0: Die Lücke ist bereits im affinen Teil sichtbar.
- Probe (Vorhersage vorab): KS-Würfel, N = 5, g² ∈ {4, 3, 2.5}. Drei Varianten: (a) volles SU(2); (b) „affin-abelisiert“, d. h. nur Paritätsbedingung, Dreiecksungleichung entfernt, Magnetterm diagonal im Cartan-Torus; (c) U(1).
  - Vorhersage: (b) folgt in der g²-Abhängigkeit (c), nicht (a).
  - Kill-Kriterium für H-G: (b) folgt (a) innerhalb der Zertifikatsintervalle.
  - n = 1 deterministische Rechnung pro Punkt mit zertifizierten Intervallen. Es ist ein Würfel, also nur diagnostisch, kein Kontinuumsbeleg.
