# YM-T135 — Das Stufe-0-Effektivmodell: Struktur und konstruktiv rekonstruierte Konstanten (2026-12-05)

Quellen (gelesen): outline/units/III-2.md (III.2.1–2.9, Notation Z. 121), III-13.md, notes/VII-2.md; Lean:
YM/SharpGram/Assembly/Flowers.lean:75–130, YM/RG08/Flat/Pullback.lean:56–110, YM/RG08/Flat/Differences.lean:46–170,
YM/Next/STATIONARY/Shape/SoftTransfers.lean:151–200, YM/Next/STATIONARY/Lift/Koszul.lean:84.
Code: compute/ym_barrier (Rust; `cargo run --release`, `cargo test --release`).
Reproduktion: `cd compute/ym_barrier && ~/.cargo/bin/cargo test --release && ~/.cargo/bin/cargo run --release`.

## 1. Barrierebedingung III.2.1(5) — zertifiziert
**Satz 7.** Die Bedingung „x^{−1/2}e^{(log log x)²} ≤ 1 für alle x ≥ β̄“ gilt genau dann, wenn
β̄ ≥ e^{y*}, y* ∈ [13.706451207, 13.706451208], also β̄ ≥ 8.966772·10⁵.
*Beweis.* Mit y = log x lautet sie g(y) = y/2 − (log y)² ≥ 0. Es gilt g′(y) = ½ − 2 log y / y. Die Funktion 2 log y / y
fällt für y > e, und g′(9) > 0, also steigt g auf [9, ∞). Außerdem g(5) < 0, d. h. die Menge {g ≥ 0} ist nicht nach unten
abgeschlossen. Die Bisektion mit Vorzeichenentscheidungen bei Marge 10⁻¹² (dominiert die f64-Rundung von log auf [1,100])
liefert das Intervall. ∎
Das ist eine untere Schranke für β̄ aus *einer* Klausel. Weitere Klauseln (β̄ ≥ β^ent_{j₀}, Zahlungen III.2.8) können sie
erhöhen. Am Minimum gilt t₀ = 1 (Test `level0_at_barrier`).

## 2. Die analytischen Konstanten von III.2.9 sind explizit
Rekonstruiert aus den Lean-Beweisen (jede `obtain`-Stufe ist eine explizite Formel):
- `Stationary.layers` (Induktion über n): η_n(σ) = σ/4ⁿ, K_n(σ) = ∏_{k<n} P(σ/4ᵏ), K₀ = 1, mit
  `priceDivision` P(s) = (s/4)⁻¹·(2(1+s/4)/(s/4))^{|α|}.
- `real_difference_division`: w = σ/4ⁿ, η = w/4, K′ = K_n(σ)·(2(1+η)/η)^{|I|}.
- `row_division`: dieselben (η, K′) mit I = Axis.
- `pullback_gain`: K_out = 4^d·m²·e^{4τ}·K′·C², m = |Zeilenindex|.
**Zertifizierte Werte** (σ = τ = C = 1, Einform-Zeilen m = 4·dim 𝔤; log₁₀ K_out):
| G | d=3 | d=4 | d=5 |
|---|---|---|---|
| SU(2) | 38.7396 | 54.9969 | 74.2633 |
| SU(3) | 39.5916 | 55.8489 | 75.1152 |
| G₂ | 40.0776 | 56.3350 | 75.6013 |
Damit der Gewinn K·M·L^{2−d} höchstens M/2 beträgt, braucht man L^{d−2} ≥ 2K, also log₁₀ L ≥ 39.04 (SU(2), d=3) bzw.
24.85 (d=5). Das sind **Eigenschaften dieser ℓ¹-Abschätzungen**, nicht der Theorie: Die Konstanten entstehen aus
|α|-fachen Produkten von Cauchy-Schätzungen auf Streifen der Breite σ/4ⁿ.

## 3. Struktur des Stufe-0-Effektivmodells (III.2.3, Notation III.2)
Auf Stufe m besteht eine zulässige Darstellung aus: Kopplung β ∈ 𝔅_m = [β̂_m/2, 2β̂_m], Vakuumenergie v, und
Polymeraktivitäten auf festen Adressmengen, getrennt in
- **reguläre** Aktivitäten (Kleinfeld, „healthy domain“): analytisch, eichinvariant, Ableitungsschranken bis zur
  Budgetordnung, Größe ≤ β̂_m^{−11/10};
- **erzwungene** Aktivitäten (Großfeld): gleichmäßig ≤ e^{−M_m^{1/5}} auf allen Konfigurationen, Schleifenkappe 2M_m^{θ}.
Feldschwelle t_m = β̂_m^{−1/2}M_m, M_m = e^{(log log β̂_m)²}, Überdeckung B_m = ⌈(log β̂_m)²⌉. Oben steht die
Wilson-Wirkung mit v = 0. Pro Schritt gilt |β′ − β − κ log L_m| ≤ ω, also β_{N,p,0} = β̄ (Schuss).
**Stufe 0, zertifiziert (Rust `level0`):**
| β̄ | M₀ | t₀ | regulär ≤ | erzwungen ≤ | B₀ |
|---|---|---|---|---|---|
| 8.967·10⁵ (Minimum) | 946.93 | 1.0000 | 2.832·10⁻⁷ | 1.949·10⁻² | 188 |
| 10⁸ | 4857.75 | 0.4858 | 1.585·10⁻⁹ | 4.249·10⁻³ | 340 |
| 10¹² | 60800.7 | 0.0608 | 6.310·10⁻¹⁴ | 1.171·10⁻⁴ | 764 |
Das Stufe-0-Modell ist also: Gitterabstand 1, Wilson-artige Wirkung bei g² = 1/β̄ ≤ 1.115·10⁻⁶, Vakuumterm,
plus ein Polymergas mit den obigen Schranken. Nichtabelsche Beiträge stecken in
(a) der Kopplungsverschiebung κ_G log L pro Schritt (Dart-Auszahlung −12κ_G, VII.2.3);
(b) den regulären Aktivitäten: Fluktuationsdeterminanten des Eich-Hessians am stationären Hintergrund (enthält die
    f^{abc}-Kommutatorterme) und kubische/quartische Koeffizienten (`tanker`);
(c) den erzwungenen Aktivitäten: Großfeldregionen mit nichttrivialer Holonomie.
Induzierte Operatoren: Nach lokaler Projektion (`unique_part`) haben reguläre Terme verschwindende lokale
Grad-d-Projektion. Der marginale F²-Anteil ist in β absorbiert, relevante Terme verbietet die Eichinvarianz. Was bleibt, ist
irrelevant mit Gewinn L^{2−d} (`pullback_gain`).

## 4. Grenzen der Abschätzungen gegenüber Grenzen der Theorie
| Größe | Ursprung | Art |
|---|---|---|
| β̄ ≥ 8.97·10⁵ | Wahl der Feldschwelle t = β^{−1/2}e^{(log log β)²} ≤ 1 | Abschätzung |
| L ≳ 10^{25…40} | Cauchy-Kaskade in `layers`/`pullback_gain` | Abschätzung |
| Band 𝔅_m, Allowances β̂^{−11/10}, e^{−M^{1/5}} | Wahl der Polymernormen | Abschätzung |
| Dobrushin-Versagen β ≥ 0.132 | Einzellink-Einflussmatrix (T120) | Kriterium, keine Theoriegrenze |
| κ_G = 11C_A/24π² | Einschleifenkoeffizient (bewiesen, VII.2.3) | Theorie |
Keine der Schranken der Konstruktion ist als Eigenschaft der Theorie bewiesen.

## 5. Nächste konstruktive Schritte (in Arbeit)
(i) β^ent_{j₀} aus den Pro-Schritt-Abschätzungen (III.4–III.12) auf dieselbe Weise rekonstruieren. Das liefert die echte
minimale Barriere. (ii) Prüfen, welche Klausel β̄ tatsächlich bindet; Hebel ist die Feldschwelle t: andere Wahl von
M_m ⇒ andere Barriere. Gesucht ist die kleinste Barriere, unter der der Kontraktionsbeweis der RG-Schritte noch trägt.
(iii) Kontraktionsrate des RG-Schritts als Funktion von β explizit machen (die PNP-Kontraktion im multiskaligen
Sinn) und testen, wie weit sie unter die Barriere fortsetzbar ist.

## §6 Korrektur und Ergänzung (2026-12-05, nach Prüfung an der Lean-Quelle)

**Korrektur zu §2 (sichtbar zurückgenommen):** ~~m = 4·dim𝔤 sowie die G-abhängige Tabelle und L^{d−2} ≥ 2K~~.
In `large_contraction` (YM/RG08/Flat/KStep.lean:130–146) wird `pullback_gain` mit α = β = TypeFace 1 aufgerufen,
also m = card(Blade Axis 1) = 4, unabhängig von G, und mit d = 3. Die Blockschwelle ist N = ⌈max(τ/η, K²)⌉,
die Rate ist A ↦ A/√L. Die Schwelle L^{d−2} ≥ 2K war meine eigene Heuristik und keine Aussage der Quelle.
Die Kette `real_difference_division` (Differences.lean) prüft I = Axis mit |I| = 4 und η = w/4. Das stimmt mit `pullback.rs` überein.

**Satz 8 (BEWIESEN modulo Lean-Quelle, Rechnung zertifiziert in f64 mit Reserve).** Für σ = τ = C = 1 gilt:
η = 3.906·10⁻³ und log₁₀ K = 37.7854. Es bindet K² (Rust-Test `large_contraction_threshold`).
Die K-Schritt-Kontraktion mit Rate L^{−1/2} gilt für alle ungeraden L mit log₁₀ L ≥ 75.5708.
Weitere Werte: σ = 0.5 ergibt 86.51, σ = 0.1 ergibt 112.63.

**Status-Trennung:**
- *Bewiesen (Quelle):* Die Kontraktionsrate der K-Komponente hängt nicht von β ab.
- *Einordnung:* Die β-Abhängigkeit der Konstruktion steckt allein in der Barriere III.2.1(5) und in den Schwellen III.9.7
  (W^entry ≤ β̂_m). Sie steckt nicht im Kontraktionsschritt selbst.
- *Abschätzungsgrenze, keine Theoriegrenze:* L ≥ 10^75.6 folgt aus der Kette der Preisdivision.
  Für eine Grenze der Theorie gibt es keinen Beleg.
- *OFFEN:* Erstens, die σ, τ, C, die im Ablauf tatsächlich gewählt werden; sie kommen aus III.9.7 und sind hier nur Platzhalter.
  Zweitens, ob β^ent über III.9.7 (8f_{ji} ≤ q_i ℓ_j^min, q_i = 1/(64(1+A_i))) konstruktiv unter 8.97·10⁵ gedrückt werden kann.

Reproduce: `cd compute/ym_barrier && ~/.cargo/bin/cargo test --release && ~/.cargo/bin/cargo run --release`.
