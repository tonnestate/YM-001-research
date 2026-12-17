# YM-001 — Vollständiger Beweisstand zu Theorem A

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4
- Stand: 2026-12-17 (D283). Lean: `formal/YM001/TheoremAChain.lean`.

> **STATUS: THEOREM A IST NICHT BEWIESEN.**
> Dieses Dokument enthält (1) alles, was in YM-001 tatsächlich bewiesen ist, mit Beweis,
> (2) eine in Lean geprüfte Bedingungskette von vier genau benannten offenen Aussagen zu Theorem A
> und (3) diese vier Aussagen im Wortlaut, mit dem Stand des Wissens zu jeder.
> Lean prüft: Diese vier Aussagen genügen für die quantitative Gitterkette, und keine weitere wird dort gebraucht.
> Lean prüft nicht, dass die vier Aussagen wahr sind.

Status-Labels (Projektstandard): **BEWIESEN** (Lean ohne `sorry`/Zusatzaxiome oder nachvollzogene Herleitung),
**BEDINGT** (bewiesen unter benannten Annahmen), **OFFEN**, **EXTERN** (fremde Aussage, nicht selbst geprüft),
**ZITAT** (Primärquelle gelesen), **WIDERLEGT**.

---

## 1. Ziel

**Theorem A (Ziel, nicht bewiesen).** Für jede kompakte einfache Lie-Gruppe G existiert eine nichttriviale
Quanten-Yang–Mills-Theorie auf ℝ⁴, die die Osterwalder–Schrader-Axiome und damit die Wightman-Axiome erfüllt
und deren Hamiltonoperator spec(H) ⊆ {0} ∪ [m, ∞) für ein m > 0 hat.

## 2. Gesamtstruktur

```
Theorem A
  ⇐ (O-4) Continuum:  gleichmäßige Gitterlücke ⇒ Theorem A
                      [B-COMPAT(ii), T1-α, (O1), (E1′); für G ≠ SU(2) zusätzlich (AVG_G)]
       ⇐ gleichmäßige Gitterlücke (in Gitterabstand a und Volumen L)
            Route II (D-Serie, in Lean formalisiert):
              ⇐ (O-3) GapCriterion: gewichteter Defekt < log(450/449) für alle (a,L) ⇒ gleichmäßige Lücke
                   ⇐ below_threshold                         [BEWIESEN, Lean]
                        ⇐ (O-2) GroverStep: Schrittungleichungen je Skala   [D263; ZITAT 2611.07400]
                        ⇐ (O-1) R3entry: D₀ + B_UV < 1/160 auf der physikalischen Trajektorie
                               ⇐ entry_M1   unter (M1′)(a)–(d)              [Implikation BEWIESEN, Lean]
                               ⇐ entry_D271 unter dem D271-Matching          [Implikation BEWIESEN, Lean]
            Route I (Manuskript §7, Theorem B): (IR_Q) ∧ (ρ_fib) ⇒ (M_W)     [Implikation BEWIESEN, T046/T188]
```

Route I und Route II sind zwei unabhängige Wege zur gleichmäßigen Gitterlücke. Beide enden an offenen Aussagen:
Route I an (IR_Q) und (ρ_fib), Route II an (O-1)–(O-3). Die Kontinuumsstufe (O-4) brauchen beide.
Dieses Dokument formalisiert Route II, weil sie die zuletzt bearbeitete und quantitativ schärfste ist.

## 3. Was bewiesen ist

### 3.1 Satz C — Massenlücke im Gitter bei starker Kopplung (BEDINGT auf Kotecký–Preiss, Jensen, Hoeffding; alle EXTERN)

**Aussage.** Für die Wilson-Gittertheorie mit G = SU(2), SU(3) oder G₂ in d = 4, 0 ≤ β ≤ 4.3·10⁻⁴ und
räumliche Torusseite L ≥ 8 gilt:
- Λ_k ≤ 216·L⁴·ρ^{4L} mit ρ = 424e(e^β − 1) ≤ 1/2;
- der gewichtete Doppeldefekt erfüllt 2Σ_k m_k Λ_k ≤ 1728·L⁴·ρ^{4L} < 1/320 (m = (8,4,2,1));
- die Transferlücke erfüllt m_lat ≥ 4 log(1/ρ) − (log 1728 + 4 log L)/L, insbesondere m_lat ≥ 4/5 bei L = 8.

**Beweis.** (D265, `protocol/RESEARCH-LOG.md`.)
1. *Gram-Zertifikat (BEWIESEN, Lean `ResidualCert`).* A = P_G T^L ist positiv und spurklasse.
   Für B = |Aψ⟩⟨Aψ|/⟨ψ,Aψ⟩ gilt 0 ⪯ B ⪯ A (`cs_dominance`), q = ⟨ψ,A²ψ⟩/⟨ψ,Aψ⟩ ≤ λ₀ (`q_le_max`, `q_le_max_tsum`)
   und Z_exc ≤ Tr A/q − 1 (`zexc_le_cert`). Das Sandwich log(1+Z) ≤ D ≤ 2 log(1+Z) gilt auch für abzählbares
   Spektrum (`sandwich_tsum`).
2. *Testvektor ψ = 1 (BEWIESEN).* Eichinvariant, ‖ψ‖ = 1, ⟨Ω,1⟩ > 0 nach Perron–Frobenius.
   ⟨1,Tⁿ1⟩ = Z_open(n), Tr A = Z_tor(L), also Λ := log(1 + Tr R/q) = log Z_tor(L) − log Z_open(2L) + log Z_open(L).
   Die Volumenkonstanten heben sich exakt weg; es wird keine freie-Energie-Dichte gebraucht.
3. *Aktivität (BEWIESEN, Lean `eps_sup`).* e^{(β/N)Re tr U} = c₀(1 + f(U)) mit sup|f| ≤ e^β − 1 (benutzt Jensen 1 ≤ c₀
   und Hoeffding c₀ ≤ e^{β²/2}, EXTERN). E_Haar f = 0, also verschwindet jedes Polymer mit einem Link in genau einer Plakette.
4. *Kotecký–Preiss (EXTERN).* Höchstens 400^{n−1} zusammenhängende Plakettenmengen der Größe n enthalten eine feste Plakette;
   KP mit y = εe^{1+b} ≤ 1/424 gibt Σ_{C∋p,|C|≥m}|Φ(C)| ≤ ρ^m, ρ := 424eε.
5. *Matching-Lemma (BEWIESEN, kombinatorisch).* Im Ausdruck für Λ heben sich alle Cluster mit Zeitspanne ≤ L−1 zwischen
   Torus und den zwei Platten weg; übrig bleiben nur Cluster, die ≥ L Transferschritte überdecken.
6. *Kosten pro Schritt (BEWIESEN).* Ein nicht verschwindendes Polymer enthält pro überdecktem Schritt einen Zyklus aus
   ≥ κ = min(4,L) Zeitplaketten, also |C| ≥ κL. Damit |Λ_k| ≤ 27·V_k·ρ^{4L}, V_k = 2^{k−1}L⁴, also Λ_k ≤ 216 L⁴ρ^{4L}.
7. *Zahlen (BEWIESEN, Lean).* `rho_half`: β ≤ 43/100000 ⇒ ρ ≤ 1/2. `multiplicities` + `cert_small`:
   2Σ m_kΛ_k ≤ 1728·L⁴ρ^{4L} < 1/320 für L ≥ 8. `gap_from_cert`: aus e^{−mL} ≤ e^Y − 1, 0 < Y ≤ 1/2 folgt
   m ≥ −log(8Y)/L; mit Y = Λ ≤ 216 L⁴ρ^{4L} ist 8Y ≤ 1728 L⁴ρ^{4L}. `gap_value`: bei ρ = 1/2, L = 8 ist das ≥ 4/5.
   **Neu geprüft (D283):** `TheoremAChain.theoremC_gap` setzt Schritt 7 in Lean zusammen; die Konstanten 216·8 = 1728
   passen zwischen `gap_from_cert` und `gap_value`. ∎

**Tragweite.** Satz C ist **gruppenblind**: Er nutzt nur Kompaktheit und Haar-Mittelwert 0. Kompaktes U(1) besteht
dieselbe Prüfung, korrekt, weil es bei starker Kopplung konfiniert (Osterwalder–Seiler, EXTERN). Maxwell (nicht kompakt)
scheitert korrekt (`maxwell_excludes`: D ≥ 0.0222 > 1/160). Satz C gilt nur bei β ≤ 4.3·10⁻⁴. Der physikalische
Kontinuumslimes braucht β → ∞. Absolute Polymerkriterien versagen ab β ≈ 6.24 grundsätzlich (D40).
**Satz C ist deshalb kein Beleg für Theorem A.**

### 3.2 Gewichtete Grover-Kette (BEWIESEN unter den Schritthypothesen; Lean `WeightedGrover`)

Sei F(s) = −log(1 − (e^s − 1)²/2) und wD_j = 8x₁(j) + 4x₂(j) + 2x₃(j) + x₄(j) mit x_i ≥ 0.
Unter den vier Schrittungleichungen (O-2) und wD₀ ≤ 1/160 gilt für alle j
wD_j ≤ 1/160 und 75·wD_j ≤ (75·wD₀)^{2^j} (`chain`, mit `f_le`, `recursion`, `step_exact`, `iterate`).
Nach zwei Schritten ist wD₂ ≤ 75³·wD₀⁴ ≤ 75·(75·(1/160)²)² < log(450/449) (`two_steps`).
**Lean (D283):** `TheoremAChain.below_threshold`.

### 3.3 Einstieg R3 — die beiden hinreichenden Routen (Implikationen BEWIESEN, Lean)

- `entry_M1`: Liefert die effektive Theorie die D265-Ausgaben (Clusterschranken Λ_k ≤ 27·2^k·L′⁴ρ^{4L′} mit
  L′ ≥ 8, ρ ≤ 1/2, und D_eff ≤ 2Σ m_kΛ_k) und gilt |D₀ − D_eff| ≤ 1/320 − B_UV, dann ist D₀ + B_UV < 1/160.
- `entry_D271`: Sind D265-Anteil ≤ 27/16384, B_UV ≤ 1/320 (D248) und Matching-Transfer D₀ − D_IR ≤ 16/12000 + 1/11999,
  dann ist D₀ + B_UV < 1/160 (Arithmetik `D271_strict_entry_budget`, Rand 4451117/73721856000).

### 3.4 Kontrollen

- **Negativkontrolle `entry_is_needed` (Lean):** Mit wD₀ = 1/100 liegt 75³·wD₀⁴ nicht unter log(450/449).
  Die Zweischrittschranke schließt also nicht ohne einen Einstieg dieser Größenordnung; die Schwelle 1/160 trägt Last. (Kein Notwendigkeitsbeweis, siehe Abschnitt 6.)
- **Maxwell** (`maxwell_excludes`) scheitert korrekt; **U(1) bei starker Kopplung** besteht korrekt (siehe 3.1).

### 3.5 Die Bedingungskette (BEWIESEN, Lean `theoremA_conditional`)

Sei Θ eine beliebige Indexmenge (Gitterabstand, Volumen, ggf. Gruppendaten). Gelten **für alle θ ∈ Θ**
(O-1) und (O-2), und gelten (O-3) und (O-4), dann gilt Theorem A.
Gleichmäßigkeit steckt im Allquantor über θ.

**Was dieser Satz leistet und was nicht.** `TheoremA` und `UniformLatticeGap` sind in Lean undurchsichtige Aussagen,
weil Mathlib weder Wilson-Maß noch Transferoperator noch OS-Rekonstruktion kennt (`formal/OBLIGATIONS.md` F1–F3).
Lean prüft deshalb die *Logik* und die *Zahlen* der Kette: (O-1) ∧ (O-2) liefern für jedes θ genau die Prämisse
von (O-3). Lean prüft nicht, dass (O-3) und (O-4) die physikalischen Aussagen sind, die ihre Namen behaupten.
Die blinde Rücklesung in Abschnitt 6 hält fest, was der Code wörtlich sagt.

## 4. Die vier offenen Aussagen

### (O-1) R3entry — Einstieg auf der physikalischen Trajektorie — OFFEN

**Aussage.** Für alle Gitterabstände a und Volumina L entlang der physikalischen Trajektorie gilt
wD₀ + B_UV < 1/160, wobei wD₀ der gewichtete Doppeldefekt der Stufe-0-Wilson-Theorie und B_UV das D248-UV-Budget ist.

**Hinreichend (eine von zwei):**
- **(M1′)** (D268): Eine endliche Folge exakter Blockabbildungen 𝓡₁,…,𝓡_J von der Stufe-0-Theorie (β̂₀ ≥ 2^224, mit
  D248-UV-Kontrolle) auf ein effektives Maß μ_eff auf Tori L′ ≥ 8 mit
  (a) Eichinvarianz und Haar-Verschwinden der effektiven Aktivitäten, (b) KP-Kleinheit ρ_eff ≤ 1/2 für die tatsächlichen
  Polymerformen, (c) Reflexionspositivität von μ_eff in jeder Richtung, (d) |D₄^{Stufe 0}(L_p) − D₄^{eff}(L′)| ≤ 1/320 − B_UV,
  (e) Negativkontrolle: für kompaktes U(1) bei schwacher Kopplung scheitert eine von (a)–(d).
- **D271-Matching** (§13.5 des Hauptmanuskripts): Für dieselben physikalischen Wilson-Trajektorien und ein gemeinsames
  positives Referenzmaß sup_N max_{r∈{L,2L}} ‖F_{N,r} − e^{cr⁴}W_{N,r}‖₁ / (e^{cr⁴}‖W_{N,r}‖₁) ≤ 1/12000, mit exakten
  massenerhaltenden Blockkernen und gemeinsamer absoluter Normierung.

**Stand.** Keine der Bedingungen (M1′)(a)–(d) ist für die erzeugte Wirkung etabliert (D268). Für das D271-Matching fehlen
die exakten Blockkerne und Referenzdichten im lokalen Korpus, und lokale Aktivitätskontrolle liefert nachweislich keine
globale Dichteschranke (Refuter-Gegenbeispiel D271, Produktmaß). D266 (Röhrenaktivität, Entropiebarriere) und
D267 (kein kleiner Parameter bei ḡ² = O(1)) schließen die naheliegenden Wege aus.

### (O-2) GroverStep — Schrittungleichungen je Skala — BEDINGT/ZITAT

**Aussage.** Für jedes θ und jedes j gelten x_i(j+1) ≤ F(…) in der gewichteten Reihenfolge von §3.2.
**Stand.** D263 leitet sie aus der Grover-Quadrierung ab (ZITAT arXiv 2611.07400). Ihre Anwendbarkeit auf die
physikalische Trajektorie gleichmäßig in a und L ist nicht separat bewiesen.

### (O-3) GapCriterion — vom kleinen Defekt zur gleichmäßigen Lücke — OFFEN in d = 4

**Aussage.** Ist der gewichtete Defekt für alle (a,L) unter log(450/449), dann hat der Transfer-Hamiltonian eine
Lücke ≥ c/n, gleichmäßig in a und im Volumen.
**Stand.** Über D₄ ≤ log(450/449) ⇒ Q₄ ≥ 449/450 (`log_threshold`) und die Grover-Quadrierung (ZITAT).
Das Volumen-Kriterium ist das 4D-Gegenstück von [O3] prop:criterion (Manuskript §12, (R3)); in d = 2 EXTERN bewiesen,
in d = 4 unbewiesen. Es muss Reflexionspositivität und Schachbrettstruktur nutzen: Das Zwei-Niveau-Gegenbeispiel
`cex_R1`/`cex_R2` zeigt, dass Vergleichsschranken allein bei wachsendem Volumen nicht genügen.

### (O-4) Continuum — von der gleichmäßigen Gitterlücke zu Theorem A — OFFEN

**Aussage.** Aus der in a und L gleichmäßigen Gitterlücke folgt Theorem A.
**Bestandteile.**
- **B-COMPAT(ii)**: Übertragung der Lücke von der Q₄-Folge auf die unendlich-Volumen-Theorie von Satz 6.1
  (teilfolgenabhängiges S) — OFFEN.
- **T1-α** (D155): Die Kette D80 benutzt feste nackte Kopplung auf allen Volumina, R2 hält aber nur Volumen p unverschoben;
  größere Volumina tragen den verschobenen Ast (|s| ≤ 0.0074, verschwindet nicht für p′ → ∞) — OFFEN.
- **(O1)** Spur- und Vakuumnormklausel bzw. externe Konstruktion für unendliche Zeiten — OFFEN (iterierte Form BEDINGT).
- **(E1′)** externe Konstruktion — EXTERN, Lean-Repository nicht neu gebaut.
- **(AVG_G)** nur für G ≠ SU(2); Maßklausel BEWIESEN (T202), Rest OFFEN.
§5–§6 des Hauptmanuskripts (T188) beweisen die Implikationen modulo dieser Bestandteile.

## 5. Ausgeschlossene Wege (DO-NOT-RE-ATTACK)

Vollständige Liste: Hauptmanuskript `manuscript/YM-FINAL-PROOF.md` §8 und Ledger. Für die offenen Aussagen hier zentral:
- (R1) ∧ (R2) ⇒ gleichmäßige Lücke: WIDERLEGT (Zwei-Niveau-Gegenbeispiel, Lean `cex_R1`, `cex_R2`).
- Absolute Polymerkriterien jenseits β ≈ 6.24: ausgeschlossen (D40).
- Nichtabelsche Resummation der Röhrencluster: kein konstruktiver Weg (D266).
- Direkte Schwachkopplungs-Residualschranke: kein kleiner Parameter (D267).
- „R3-X ≡ O-cross ≡ OBL-1ab": WIDERLEGT als Äquivalenz; R3-X und OBL-1ab sind unvergleichbar (D268).
- FruitStack-Missionen D270: kein Beleg in beide Richtungen (Pipeline-Defekt, behoben in Aurora b5bd884).

## 6. Blinde Rücklesung der Lean-Kette

Nach Prove2Me-Auditorregel: Ein frischer Agent hat nur den kommentarfreien Lean-Code gelesen und wörtlich zurückübersetzt.
Volltext der Rücklesung: `formal/READBACK-TheoremAChain.md`. Abgleich mit der Absicht:

| Satz | Rücklesung (wörtlich) | Abgleich |
|---|---|---|
| `theoremC_gap` | reine Implikation über reelle Zahlen; m ist an keinen Operator gebunden; die Annahmen erzwingen sogar m ≳ 1.06 | stimmt; 4/5 ist absichtlich die schwächere Folgerung über `gap_from_cert` (Faktor 8 aus log(1+Z)). Die Bindung von m an die Transferlücke liegt in den Lean-Sätzen von `ResidualCert` und den EXTERN-Schritten 3.1(3)–(4), nicht hier. |
| `entry_M1`, `entry_D271` | nur einseitige obere Schranken, keine Vorzeichenannahmen | stimmt; mehr wird für „D₀ + B_UV < 1/160“ nicht gebraucht. |
| `below_threshold` | Aussage nur bei Index j = 2; F nutzt Mathlibs totales log (Unsinnswerte für s ≥ ln(1+√2)); mit x ≡ 0 erfüllbar, also nicht leer | stimmt; im benutzten Bereich wD ≤ 1/160 ist F wohldefiniert (`f_le`). |
| `entry_is_needed` | geschlossene Zahlenaussage log(450/449) ≤ 75³/10⁸; „needed“ steht nur im Namen | **Korrektur der Formulierung in 3.4:** Der Satz zeigt nur, dass die *Zweischrittschranke* ab wD₀ = 1/100 nicht unter die Schwelle kommt. Er beweist keine Notwendigkeit von (O-1) im mathematischen Sinn. |
| `theoremA_conditional` | TheoremA, UniformLatticeGap beliebige Aussagen; mit x ≡ 0 ist (O-3) gleichwertig mit „UniformLatticeGap gilt“; bei leerem Θ folgen TheoremA schon aus (O-3) und (O-4) allein | stimmt mit 3.5 überein. **Folge:** Der gesamte physikalische Inhalt von Theorem A steckt in (O-1)–(O-4) und in der korrekten Wahl der Folgen x^θ als echte Defekte der Wilson-Theorie. Die Lean-Kette leistet die Buchhaltung, nicht die Physik. |

Ergebnis: keine Abweichung zwischen Absicht und Code; zwei Formulierungen dieses Dokuments wurden geschärft (3.4 und diese Tabelle).

## 7. Reproduzieren

```bash
cd /root/fruits/research/YM-001/formal
B=$PWD/.build; mkdir -p $B/YM001
cd /opt/lean-mathlib; export PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH
for m in WeightedGrover ResidualCert D271Budget; do
  lake env lean --root=/root/fruits/research/YM-001/formal -o $B/YM001/$m.olean /root/fruits/research/YM-001/formal/YM001/$m.lean
done
LEAN_PATH=$B:$(lake env printenv LEAN_PATH) lean /root/fruits/research/YM-001/formal/YM001/TheoremAChain.lean
# erwartet: sechs Zeilen "depends on axioms: [propext, Classical.choice, Quot.sound]", keine Fehler
```
Toolchain: Lean 4.35.0, Mathlib v4.35.0 (`/opt/lean-mathlib`). Datum: 2026-12-17.

## 8. Zusammenfassung

- **Bewiesen:** Satz C (Gitter, starke Kopplung, BEDINGT auf KP/Jensen/Hoeffding), die gewichtete Grover-Kette, beide
  Einstiegsimplikationen und die vollständige Bedingungskette in Lean.
- **Offen:** (O-1) Einstieg auf der physikalischen Trajektorie, (O-2) Schrittungleichungen (ZITAT), (O-3) 4D-Volumenkriterium,
  (O-4) Kontinuumsübertragung.
- **Theorem A: NICHT BEWIESEN.**
