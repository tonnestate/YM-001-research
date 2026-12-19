# T1 Schritt 2: (R′) als Endlichgrößen-Korrektur der freien Energie (2026-12-18)

Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

Ziel (unverändert): (R′) Tr((T_k/λ₀)^ℓ) ≤ 4801/4800 für die vier Boxformen am Eintrittstorus, gleichmäßig in a
(⟹ T1, Lean `YM_TONN_T1ST_entry_of_traces`).

## 0. Reuse-Suchlog
- RESEARCH-LOG: D29 (Wickelgesetz, Z. 966ff.), D258-1 (F_L = O(z^L), Z. 8033), T145/T146/T147 (Z. 286–308),
  RESEARCH-LOG:9138/9156 (RP des Blockmaßes offen).
- theory/YM-T147-…md §12 Satz 52 (BEDINGT, KP), §13 Satz 53 (BEWIESEN, Kompression) mit offenen Teilaufgaben Z. 215–219.
- X1 `vanish`-Feld (nichtwickelnde Träger ⇒ affiner logHessian 0; Hypothesenfeld, kein Satz).
- Ergebnis: Die Freie-Energie-Form und die Kompressionsform stehen im Korpus (T147: „residual route … reformulation“).
  Neu ist hier nur die Verbindung zur Lean-Kette (`YM_TONN_T1SpectralTrace`) und die Prüfung, welche Prämisse jeweils fehlt.

## 1. Exakte Identität (aus `IsTransferSpectrum`, elementar)
Z(R) = ℓc + log Σμ_n^ℓ ⇒ log(1+A) = Z(R) − ℓ·f mit f := c + log μ₀ = lim_j Z(dbl^j R)/(2^jℓ) (Streifen-Dichte).
(R′) ⟺ Z(R_k) − ℓ f_k ≤ log(4801/4800) ≈ 2.083·10⁻⁴ für k = 1…4. Keine Lücke, kein Einzeleigenwert.

## 2. Weg A — Polymer/Wickelcluster
In jeder KP-konvergenten translationsinvarianten Polymerdarstellung des **vollen** Maßes tragen nichtwickelnde Cluster
exakt ℓ·f bei; Z(R) − ℓf ist die Summe der wickelnden Cluster minus Schwanz (D29, D258-1, T147 Satz 52).
Hinreichend: K·|Querschnitt|·e^{−κℓ} ≤ 2.083·10⁻⁴.
- Vorhanden: nur bei starker Kopplung (D265-Zertifikat ρ ≤ 1/2 ⇔ β ≤ 4.3·10⁻⁴; D258-1).
- Bei D248 (β̂ ≥ β_j^{(b)}) ist nur die Fluktuation entwickelt, das grobe Feld bleibt unentwickelt ⇒ keine Aussage über Z − ℓf.
- Prämisse fehlt am Eintrittstorus. Kein neuer Befund, Bestätigung des Treffpunkts.

## 3. Weg B — Kompression (T147 Satz 53, BEWIESEN): d(A) ≤ d(B) + 2log(1+R_B), B = ΠAΠ
- Π = bedingte Erwartung auf grobe Blockspin-Variablen ist automatisch orthogonale Projektion (keine RP nötig) —
  umgeht das offene RP-Problem des Blockmaßes.
- Aber: Das Vakuum Ω hängt von feinen Feldern ab; ‖(1−Π)Ω‖ ist nicht klein ⇒ R_B nicht klein
  (Vermutung, research 0.6; entspricht T147 „UV-Fluktuationen lassen R_B wachsen“, dort Heuristik).
- Erforderlich wäre eine *angezogene* Isometrie W (grobe Variablen ⊗ UV-Vakuumzustand), d. h. die UV-Struktur des
  Vakuums mit Leckage ≤ 10⁻⁴ — operatorwertige Form der D248-UV-Kontrolle. Danach bliebe d(B) auf einem festen
  groben Gitter (Linkzahl unabhängig von a) — wieder die Physik bei ℓ₀.

### 3a. Prüfung der UV-Hälfte (2026-12-18, nach dem Entwurf)
- R_B = ⟨1−Π_W⟩ im Torus-Zustand; 1/(1+R_B) = Gewicht des Referenz-UV-Zustands ψ_UV im reduzierten Zustand der feinen Moden einer Zeitscheibe.
- Für jede *genäherte* Referenz (Gauß/störungstheoretisch) mit Modenfidelität 1−ε_i über N ~ L₀³ UV-Moden gilt grob
  1/(1+R_B) ≲ Π(1−ε_i) (Orthogonalitätskatastrophe); mit ε_i ~ g² und N → ∞ für a → 0 wird R_B groß.
- Status: Vermutung, research 0.7 (heuristisch, Unabhängigkeit der Moden nicht bewiesen; konsistent mit T147 Satz 49/§10).
> Korrektur 2026-12-18 (Owner: „Die Klasse muss sich ebenfalls anpassen“): Die Orthogonalitätskatastrophe gilt nur für eine
> *feste* bzw. modenweise genäherte Klasse. T147 §13 lässt ausdrücklich korrelierte, skalenweise angepasste Klassen zu
> (RG/MERA-Isometrien, beliebiger Rang; T147 §10: korrelierte Gauß-Klassen nicht ausgeschlossen). Für die exakte,
> stufenweise angepasste Blockspin-Isometrie W = W_N⋯W_1 ist die Leckage eine Summe Σ_m (Leckage der Stufe m); deren
> natürliche Majorante hat die D248-Form Σ_m|Λ_m|d_m (Vermutung, research 0.5; offene Probe aus T147: Positivität/RP des
> Blockspin-Kerns in Zeitrichtung, III-8). Der DO-NOT-RE-ATTACK-Eintrag gilt nur für genäherte feste Isometrien.
- Folge: Weg B braucht ψ_UV *exakt* (exakte UV-Vakuumstruktur), nicht genähert. Die UV-Hälfte ist damit nicht
  billiger als die volle Kontrolle; als nächster Teilschritt verworfen (DO-NOT-RE-ATTACK: genäherte Blockspin-Isometrie für Satz 53).

## 4. Ergebnis von Schritt 2 (bisher)
- Beide Wege verschieben den Inhalt auf dieselbe Prämisse: kontrollierte Darstellung des vollen Maßes bei der Eintrittskopplung.
- Unbegründeter Schluss (unverändert, jetzt in Freie-Energie-Form): Z(R_k) − ℓ f_k ≤ 2.083·10⁻⁴ am Eintrittstorus.
- ~~Nächster ausführbarer Teilschritt mit echtem Zugriff: Weg B, UV-Hälfte — angezogene Blockspin-Isometrie aus der
  D248-Kovarianz (Γ = ½(P+P*), RESEARCH-LOG:4604) und Leckageschranke R_B^{UV} aus B_UV. Erledigt das die UV-Hälfte,
  ist die Gleichmäßigkeit in a auf ein festes grobes Gitter reduziert.~~ Korrektur 2026-12-18: verworfen, siehe §3a.

## 5. Momentenweg (Owner-Vorschlag 2026-12-18): Unterdrückung des Anregungsanteils A_k(ℓ) = Σ_{j≥1} r_j^ℓ
Ziel exakt: A_k(L₀) ≤ 1/4800 = 2.0833·10⁻⁴ (Lean `YM_TONN_T1ST_trace_bound_iff`). Korridor bis zur notwendigen
Schranke: 1/1279 = 7.82·10⁻⁴ für Box 1 (Lean `YM_TONN_entry_forces_spectral`).

**Lean (neu in `YM_TONN_T1SpectralTrace.lean`, nur Standardaxiome; Audit 357 Zeilen, 0 nichtstandard, 0 sorry):**
- `YM_TONN_T1ST_excit_mul_le`: A(m·s) ≤ A(s)^m (tsum-Form; endliche Form `YM_TONN_sq_sum_le` war vorhanden).
- `YM_TONN_T1ST_excit_gap_le`: alle r_j ≤ q ⇒ A(s+t) ≤ q^t A(s).
- `YM_TONN_T1ST_trace_of_entry_moment`: A(s)^m ≤ 1/4800 bei ℓ = m·s ⇒ Tr((T/λ₀)^ℓ) ≤ 4801/4800.
- `YM_TONN_T1ST_entry_not_weaker`: jede solche Einstiegsschranke impliziert (R′) direkt.

**Geometrie (an Quelle geprüft):** Für alle vier Boxformen ist die Zeitausdehnung in der eigenen Transferrichtung
L₀ (`dirDefect Z (k−1) (A_k n)`, `side (k−1) (A_k n) = n`; WeightedGrover/TransferGap). ~~Haiku: A2–A4 bei 2n~~
(Korrektur: Haiku las Richtung 0 statt k−1). Kürzere Zeiten s < L₀ sind Spektralfunktionen desselben T_k —
geometrieverträglich, aber keine T1-Boxen.

**Beste vorhandene Einstiegsschranke (Haiku-Auswertung, an Quelle geprüft):**
- D265-SC (BEDINGT, KP EXTERN): nur β ≤ 4.3·10⁻⁴, L ≥ 8 (RESEARCH-LOG:8984; ResidualCert.lean).
- D248: nur UV-Aktivitäten B_UV, keine Aussage über A(s) (RESEARCH-LOG:7080). D252 Pkt. 2 definiert ε_j^{(k)} = A_k
  (RESEARCH-LOG:7486) — Bedingung, keine Schranke. D303: keine RG-Stufe ist stark gekoppelt (RESEARCH-LOG:10282).
- Anomalie notiert: D248-Faktor 16 (Z. 7080) vs. 32 (eingefrorene Fassung Z. 7266) — Abgleich offen.

**Struktur des Weges:** A(s) ist in s nichtwachsend (r_j ≤ 1) und A(L₀) ≤ A(s)^{L₀/s}. Die Tabellenwerte
(z. B. 0.876 bei s = L₀/64) sind genau die ℓ^p-Skala von (R′); eine Einstiegsschranke bei kürzerer Zeit ist nie
schwächer als (R′), nur dann nützlich, wenn eine Methode A(s) bei kurzer Zeit erreicht. Physikalisch wächst A(s) bei
kleinem s (mehr Zustände unter 1/s) — Vermutung, nicht bewiesen als Untergrenze.

**Fehlende Implikation (präzise):** Prämissen: Wilson-Transferoperatoren T_k (RP, Spurklasse) der vier Boxformen bei
β(a), Seite L₀(a), aL₀ ≤ ℓ₀. Schluss: ∃ s ∣ L₀ (evtl. s = L₀) mit A_k(s)^{L₀/s} ≤ 1/4800 für k = 1…4, gleichmäßig in a.
Vorhanden ist eine solche Schranke nur bei β ≤ 4.3·10⁻⁴; keine vorhandene Abschätzung (D248, D252, Satz M, D256–D260)
liefert sie bei β(a).

## 6. Direkte Herleitung von D_k(ℓ) = 2 log Z_k(ℓ) − log Z_k(2ℓ) aus dem effektiven Maß (Owner-Auftrag 2026-12-18)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
Quellen (Haiku-Extraktion, an Primärstelle nachgeprüft): RESEARCH-LOG D178 (Z. 5003–5016), D248 (7058–7143), D252/D253
(7453–7600), D265/D304 (8940–9019, 10331–10419), D288/D299/D303 (9546–9633, 10050–10331), D16 (RECON:683–745).
Rohextrakte: Scratchpad ex_D16/ex_D248/ex_D252/ex_D265/ex_D288_D303.md (nicht im Repo).

**6.1 Exakte Zerlegung.** Mit den zwei RG-Historien zu Perioden p, q (D303 Befund 2, Lean `exact_entry_of_histories`):
D₄^W(ℓ₀) = 16 log J_{L_p} − log J_{2L_p} + Σ_m Δ_m,  Δ_m = 16 sc_m^p − sc_m^q (D252 R3-0, D248).
Für eine einzelne Box gilt dieselbe Zerlegung mit Zeitverdopplung: D_k = 2 log J_k(ℓ) − log J_k(2ℓ) + Σ_m Δ_m^{(k)}.

**6.2 Was sich exakt kürzt (Punkt 1).**
- (K1) Jeder zur Zeitausdehnung proportionale Term c·ℓ·|Λ_sp|: 2cℓ − c·2ℓ = 0 (isotrop: 16cn⁴ − c(2n)⁴ = 0, D90/Z. 2258).
- (K2) Haar-/Plakettennormierungen, skalare Konstanten bei gleicher Kopplung beider Tori (D141 §1, D178 Pkt. 6).
- (K3) Alle Polymere, die in Zeitrichtung nicht winden: ihre Aktivität hängt nicht von ℓ ab, ihre Translatenzahl ist ∝ ℓ ⇒ (K1).
- (K4) Die c₀-Bulk- und Endpunktterme im ψ=1-Quotienten (D265-PSI1).
- Achtung (Haiku-Extrakt D248 Pkt. 5 widerlegt): „fℓ⁴ ⇒ −14fℓ⁴“ ist falsch — in D_k wird nur die Zeit verdoppelt, in D₄
  alle vier Seiten mit Gewicht 16; beide Fälle kürzen exakt.

**6.3 Was überlebt (Punkt 2).**
- (S1) UV-Stufeninkremente Σ_m Δ_m (nur windende bzw. nicht-translationsinvariante Reste der Blockschritte).
- (S2) Stufe-0-Defekt D^{(0)} = 2 log J(ℓ) − log J(2ℓ). Darin:
  - (S2a) ℓ-unabhängiger Anteil c₀ von log J (Nullmoden/flache Zusammenhänge, Modulvolumen) — geht mit Koeffizient 1 ein;
  - (S2b) in Zeit windende Cluster der Stufe-0-Wirkung (Torelon-/Flusssektoren, Anregungssumme A_k).
- (S3) Kopplungsverschiebung, falls die nackten Kopplungen der beiden Historien verschieden sind (D204-DIVERGE). Bei
  `exact_entry_of_histories` per Voraussetzung null (Existenz der Historien EXTERN, D304-R).

**6.4 UV-Schranke auf (S1) (Punkt 3) und Faktor 16/32 (Punkt 4).**
- Faktor: 32 ist richtig. Herleitung RESEARCH-LOG Z. 7120: |Δ_m| ≤ 16|sc^p| + |sc^q|, verankerte Norm ⇒
  16|Λ_p| + |Λ_q| = 16|Λ_p| + 16|Λ_p| = 32|Λ_p| (|Λ_q| = (2L)⁴ = 16L⁴). Z. 7080 (Faktor 16) ließ |Λ_q| weg; dort selbst als
  „falls doppelt gezählt“ markiert. ~~Anomalie offen~~ (2026-12-18: aufgelöst, 32 gilt; Faktor 2 aus D224 steckt in C_m).
- Die 32 entsteht nur durch die Dreiecksungleichung, die die Kürzung (K3) in Δ_m verschenkt. Auf (S1) angewandt:
  B_UV ≤ 32c⁴(16/e)⁸Γ⁻⁴e^{−Γ/2}/(1 − e^{−Γ(√3−1)/2}), c = 20(2B₀+3), B₀ = ⌈(ln β̂₀)²⌉ (BEDINGT, D248-R).
- Zahlen (Rechnung 2026-12-18, Python stdlib, Bisektion): Γ, ab dem B_UV ≤ ε, und L_p = cΓ:

  | log₂β̂₀ | B₀ | Γ (ε = 1/320) | Γ (ε = 10⁻⁴) | L_p (ε = 10⁻⁴) |
  |---|---|---|---|---|
  | 224 | 24 108 | 118.8 | 125.3 | 1.21·10⁸ |
  | 358.4 | 61 715 | 125.9 | 132.4 | 3.27·10⁸ |
  | 513 | 126 441 | 131.3 | 137.8 | 6.97·10⁸ |
  | 5767 | 15 979 046 | 168.0 | 174.6 | 1.12·10¹¹ |

  ⇒ (S1) ist **kein** Engpass: für jedes zulässige β̂₀ wird B_UV ≤ 10⁻⁴ durch endliches Γ erreicht, gleichmäßig in N
  (also in a), für alle vier Boxformen (Δ_m ist geometrieunabhängig bis auf |Λ|, das in c⁴Γ⁻⁴x⁸ steckt).

**6.5 Explizite Größe von (S2) bei der tatsächlichen Stufe-0-Kopplung (Punkt 5).**
> Korrektur 2026-12-18: Der Koeffizient (45/2) ln β ist **bereits Satz 231** (theory/YM-T205-…md §4, 2026-12-10, BEDINGT,
> research 0.7) und D178 Pkt. 4. §6.5 ist insoweit eine Dublette. Neu ist nur die Einsetzung β̂₀ = 2^224 der D252-Historie.
Die Stufe-0-Kopplung der Historien ist β̂₀ ≥ 2^224 (D252), mit `Bar` β̄ ≳ 10⁶ (D303 Befund 1: jede Stufe β > 1/2).
Bei schwacher Kopplung gilt für log J (Laplace um die Menge F der flachen Zusammenhänge, Morse–Bott auf dem generischen
Stratum): log J = −½ codim(F)·ln β̂₀ + O(1), codim F = 3|Λ|·dim G − (dim M − dim Stab).
- Der volumenproportionale Teil −(3/2)|Λ|dim G·ln β̂₀ kürzt nach (K1).
- Überlebt: c₀ = ½(dim M − dim Stab)·ln β̂₀; für SU(2): dim M = 4, dim Stab = 1 ⇒ c₀ = (3/2) ln β̂₀; allgemein (3r/2) ln β̂₀.
- Also d_k^{(0)} = (3/2) ln β̂₀ + C_k(L_p, ℓ) und D₄^{(0)} = 15·(3/2) ln β̂₀ + C = (45/2) ln β̂₀ + C.
- Zwei unabhängige Herleitungen stimmen überein: (i) diese Kodimensionszählung pro Box; (ii) D178 Pkt. 4 (isotrop,
  Villain-Maxwell exakt BEWIESEN; SU(2) gleiche Zählung): 16·(−½)(3n⁴−3) + ½(48n⁴−3) = 45/2.
- Zahlen: β̂₀ = 2^224 ⇒ d_k^{(0)} ≈ 232.9 je Box, D₄^{(0)} ≈ 3493.5; 2^358.4 ⇒ 372.6 / 5589.5; 2^513 ⇒ 533.4 / 8000.7.
- Status: Maxwell BEWIESEN (D178); SU(2)-Koeffizient Vermutung mit starker Stütze (zwei Zählungen), BEDINGT auf
  Laplace-Asymptotik mit singulären Strata (triviale Holonomie, Stab = G) von niedrigerer Ordnung; C_k β̂₀-unabhängig.

**6.6 Vergleich mit dem Ziel (Punkt 6).**
Summe: D₄ = D₄^{(0)} + ΣΔ_m ≥ (45/2) ln β̂₀ − |C| − B_UV. Ziel: < 1/160, je Box log(4801/4800) = 2.083·10⁻⁴.
Bei β̂₀ = 2^224: 3493.5 − |C| gegen 6.25·10⁻³. **Die Schranke überschreitet das Ziel um den Faktor ≈ 5.6·10⁵**,
sofern |C| ≪ 3493 (C enthält log Modulvolumen und nicht-extensive log det-Reste, O(log L_p) ≈ O(10²) höchstens).

**6.7 Verantwortlicher Term und direkte Verbesserung (Punkt 7).**
- Verantwortlich ist allein (S2a), der Nullmoden-/Modulterm (3/2) ln β̂₀ je Box. (S1) ist beliebig klein, (S3) = 0.
- (S2a) ist **kein Schätzverlust**, sondern der asymptotisch exakte Wert: Keine schärfere Abschätzung kann ihn senken.
  Er ist eine *untere* Schranke für D₄^{(0)} im schwachen Stufe-0-Regime.
- Folgerung (Befund, Konfidenz 0.85, Residuum: Laplace bei singulären Strata): Jede RG-Historie, deren Stufe 0 im
  Laplace-Regime liegt (β̂₀ so groß, dass (45/2)ln β̂₀ > |C| + 1/160), liefert D₄^W ≥ 1/160. Für T1 muss die Stufe 0
  bei β̂₀ = O(1) liegen, d. h. die Historie muss von β̂ ≈ 2^224 bis β̂ = O(1) weitergeführt werden.
- Abstand: Einschleifen-β-Funktion SU(2), b₀ = 11·2/(48π²) = 0.0464; je Verdopplung sinkt β um 8b₀ ln 2 ≈ 0.257.
  Von 2^224 ≈ 2.7·10⁶⁷ bis O(1) sind ≈ 10⁶⁸ weitere Blockschritte nötig. Die Box der D252-Stufe 0 ist also eine
  Femto-Box (bestätigt D292 Weg A quantitativ: dort Faktor 15c, hier c = (3/2)ln β̂₀ explizit).
- Die Schwelle β̂ ≥ 2^224 (bzw. 2^358.4, 2^513) ist eine Konstantenschwelle des UV-Zertifikats (B₀ = ⌈(ln β̂)²⌉,
  Großfeldzählung), keine physikalische. Die direkte Verbesserung von (S2a) ist daher: das UV-Zertifikat bis zu
  β̂ = O(1) weiterführen, wo die Nichtabelschheit die Nullmoden hebt. Dort ist (S2a) nicht mehr (3/2)ln β̂, sondern der
  nichtperturbative Wert von c₀ = log J − (extensiver Teil) bei O(1)-Kopplung.

**Restdefizit (quantifiziert).** Mit der aktuellen Historie: D₄ − 1/160 ≥ 3493 − |C| (Faktor 5.6·10⁵). Der Defizitterm
ist der β̂₀-abhängige Nullmodenanteil; er verschwindet nur, wenn die Stufe-0-Kopplung von 2^224 auf O(1) gesenkt wird —
über ≈ 10⁶⁸ RG-Schritte jenseits der Gültigkeit der vorhandenen UV-Konstanten. Kein Schätzverlust in (S1)–(S3)
ist für das Defizit verantwortlich.

Weitere geprüfte Haiku-Befunde: Konstanten K₂ = 75 (LEDGER:35, Lean zertifiziert), 247.5 (f64-Lauf RECON:273),
256 (Satz 219 für Δ ≤ 1/512, RECON:67) sind kein Widerspruch, sondern drei Fassungen mit verschiedenem Gültigkeitsbereich.

**6.8 Refuter-Durchgang (inline, Rubrik scientific-method:refuter).**
- Einwand: Singuläre Strata (triviale Holonomie, nichtabelsche Konstantmoden quartisch) könnten einen anderen
  ln β̂-Koeffizienten haben. Antwort: Jedes Stratum s gibt log J ≈ extensiv + c_s ln β̂, mit c_s volumenunabhängig;
  dann d ≈ c_max ln β̂ mit c_max ≥ c_generic = 3/2 > 0. Die *untere* Schranke (3/2)ln β̂₀ + O(1) bleibt.
- Einwand: L_p = cΓ wächst mit β̂₀ (c ∝ (ln β̂₀)²). Antwort: C enthält nur log-Potenzen von L_p (Modulnormierung,
  log det-Reste), O(ln L_p) ≈ 20–30 bei L_p ≈ 10⁸, gegen 3493.
- Einwand: Nichtlineare Korrekturen ∝ |Λ|/β̂₀ ≈ 10³²/10⁶⁷ — vernachlässigbar und extensiv.
- Urteil: prototype → research-grade Befund, Konfidenz 0.85 (Residuum: rigorose Laplace-Asymptotik auf dem
  stratifizierten Modulraum; Probe: Kodimensionszählung je Stratum für SU(2) auf T⁴ ausschreiben).

## 7. Angriff (Owner „Mach das zuerst“, 2026-12-18): Satz 53 + exakter Spurtransport, ohne Kopplungsleiter
> Korrektur 2026-12-18 (Owner-Hinweis): §7 ist im Kern eine **Dublette von §3/§3a** (Satz 53, Blockspin-Projektion,
> angezogene Isometrie, Orthogonalitätskatastrophe, DO-NOT-RE-ATTACK). Neu sind nur 7.1 (Zeit-Spurtransport ist eine
> leere Identität) und der Verweis auf den Nullmodenterm aus §6. Kein neuer Befund; zählt nicht als Fortschritt.
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
Ziel: d_k(L₀) ≤ 1/2400 (äquivalent 15·d ≤ 1/160) über d(A) ≤ d(B) + 2log(1+R_B) mit einem B, dessen Reinheit und Rest
D248-kontrolliert sind. Vorhersage vor der Rechnung: Erfolg nur, wenn ein B existiert mit d(B) ≈ 0 und R_B ≤ 10⁻⁴; Prior 0.1.

**7.1 Zeitrichtung.** `YM_TONN_T1ST_rg_trace_transport`: μ_b = c·μ_f² ⇒ normTrace μ_b(k) = normTrace μ_f(2k). Mit
A = T_f^ℓ, B = T_b^{ℓ/2} ist B = c^{ℓ/2}A, also P(B) = P(A) und R_B = 0 im Sinn von Satz 53 (gleicher Operator bis auf
Skalar). Satz 53 liefert d(A) ≤ d(A): leer. Zeitdezimation transportiert d exakt und ohne Information. Verifiziert
(Lean-Satz + Skalarinvarianz von P).

**7.2 Raumrichtung (Blockspin-Kompression Π = WW*).**
- R_B = Tr((1−Π)T^ℓ)/Tr(ΠT^ℓ): Gewicht der zum Blockspinraum orthogonalen Zustände. D248 kontrolliert Aktivitäten der
  effektiven *Wirkung*, nicht diese Hilbertraum-Leckage. Die Vakuumleckage ist extensiv (§3a, Orthogonalitätskatastrophe;
  DO-NOT-RE-ATTACK bestätigt). R_B ist also nicht D248-kontrolliert.
- Selbst mit idealem R_B = 0 (exakte RG-Identität D303 Befund 2, B_UV = 0) ist d(B) der Stufe-0-Defekt d_k^{(0)}, der den
  Nullmodenterm (3/2)ln β̂₀ ≈ 232.9 (β̂₀ = 2^224) enthält (§6.5).
- Bilanz: d_k(L₀) ≤ d_k^{(0)} + 2log(1+R_B) ≥ 232.9 — Schranke um Faktor ≈ 5.6·10⁵ über Ziel.

> Korrektur 2026-12-18: 7.2 setzte eine feste Klasse voraus. Mit angepasster Klasse ist R_B nicht extensiv (siehe §3a-Korrektur).
> Dann endet die Kompression nicht auf der Femto-Historie, sondern auf dem Grobgitter L_p⁴ der *physikalischen* Box; dessen
> Kopplung ist durch die Physik festgelegt: für L₀√σ ≈ 3.2 und L_p ≈ 10⁸ grob β̂ ≈ 8 (Einschleifen, Δβ = 0.2575 je
> Verdopplung, Gitterwert β ≈ 2.5 bei a√σ ≈ 0.19 EXTERN/EMPIRISCH). Der Nullmodenterm (3/2)ln β̂₀ mit β̂₀ = 2^224 gehört
> zur Femto-Historie, nicht zu dieser Box. Die eigentliche Lücke ist die Gültigkeitsschwelle der UV-Konstanten
> (β̂ ≥ 2^224 statt ≈ 8) und die Reinheit des Grobsystems bei L₀.
**7.3 Verdikt.** FALSIFIED für diesen Weg (Konfidenz 0.9: 7.1 ist eine Identität; 7.2 trifft den in §6 quantifizierten
Term). Rückzug/Plan-Check: Der Weg zahlt keine Verpflichtung ab. Er bestätigt, dass jede Kompression auf eine
schwach gekoppelte Endskala den Nullmodenterm erbt. Einziger Hebel bleibt der Nullmodensektor selbst (§8, laufend).
DO-NOT-RE-ATTACK: Satz 53 mit Zeit-Spurtransport (leer); Satz 53 mit Blockspin auf schwach gekoppelte Endskala.

## 8. Nullmodensektor direkt (Owner-Auftrag 2026-12-18)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
Duplikatprüfung vorab (grep Notizen/LEDGER/RESEARCH-LOG/theory): Satz 231 (T205 §4), D178 Pkt. 4, T013 §25/§28,
D252-F, Fourier-Identität Z_e (RESEARCH-LOG:1720, 7580), D292 (Femto-Box WIDERLEGT), DO-NOT-RE-ATTACK D74, D75, D167,
D294 (Toronmasse als O-1-Mechanismus). Haiku-Rückgewinnung: Scratchpad rc_toron.md, rc_gauss.md, rc_effective.md.

**8.1 Exakte Beziehung Nullmodenintegral ↔ normierte Transferspur.**
- Z_k(ℓ) = Tr(P_𝒢 T_k^ℓ) (RESEARCH-LOG:7604, D253-R; nicht in Lean, dort nur `IsTransferSpectrum`). P_𝒢 ist der
  Haar-normierte Gauß-Projektor (Schur, RESEARCH-LOG:2961–2967): kein Eichbahnvolumen-Faktor.
- Z_k(ℓ) = λ₀^ℓ(1 + A_k(ℓ)); log λ₀ ist extensiv in ℓ und kürzt sich exakt in d_k (`YM_TONN_T1ST_trace_eq_one_add`).
- Also d_k = 2log(1+A_k(ℓ)) − log(1+A_k(2ℓ)) **exakt**; jedes ln β im Defekt steht in 1+A_k, d. h. in der Zahl
  physikalischer Zustände mit E − E₀ ≲ 1/ℓ. Keine Normierung kann es entfernen.

**8.2 Überlebt (3/2) ln β je Box die Projektion? Ja.** Zählung Satz 231 aufgeschlüsselt (SU(2), Box b):
- Eichbahn 3|b| − 1: extensiv bis auf −1 (Stabilisator U(1)).
- Moduli T⁴ (4 Cartan-Holonomien): 1 zeitliche + 3 räumliche.
- Zeitliche Holonomie ↔ Gauß-Projektion P_𝒢 (Polyakov-Integration); sie hebt sich gegen den Stabilisator (−1) auf.
- Übrig: ½·3 ln β = Zustandsturm der **3 räumlichen Holonomien** (Konstantmoden-Quantenmechanik).
- Einordnung: physikalische Niedrigenergieanregungen (Konstantmoden/elektrischer Fluss), nicht Eichredundanz;
  Normierungs- und Geometriefaktoren (Modulvolumen, 1/|W|, Haar) geben nur O(1).
- Vorzeichen direkt aus der Asymptotik: log Z(b) = −((9|b|−3)/2)ln β + O(1) ⇒ 16·(3/2) − 3/2 = +45/2 > 0;
  je Box 2·(3/2) − 3/2 = +3/2 > 0. Z wächst um β^{3/2} gegenüber der Gauß-Zählung: positiv. Maxwell-Kontrolle gleich (D178).

**8.3 IR-Dynamik des Nullmodensektors (vorhanden, T013 §28, BEWIESEN).**
- Reduziertes SU(2)-Konstantmodenmodell H_g = −½(Δ_X+Δ_Y) + (g²/2)|X×Y|².
- Exakte Skalierung: H_g ≅ g^{2/3}H_1 (x → g^{−1/3}x). Das ganze Spektrum ist g^{2/3}·(feste Folge e_n).
- Rigoros (nichtperturbativ, alle g): Δ_inv ≥ 0.1096 g^{2/3}. Numerisch: 0.3002 g^{2/3}.
- In der Box mit Volumen V_k und Zeit ℓ (Skala g^{2/3}/V^{1/3}, INFERENCE für anisotrope Boxen):
  A_k^{zm} = Σ_{n≥1} e^{−τ_k(e_n−e_0)}, τ_k = ℓ_k g^{2/3}/V_k^{1/3}.

**8.4 Explizite Schranke je Box und Vergleich mit T1.** Ziel A_k ≤ 1/4800 verlangt mindestens τ_k·Δ ≥ ln 4800 = 8.48.

| Box | räuml. Seiten | ℓ/V^{1/3} | nötiges g^{2/3} (rigoros 0.1096) | nötiges g^{2/3} (num. 0.300) |
|---|---|---|---|---|
| A1 | n,n,n | 1 | ≥ 77 | ≥ 28 |
| A2 | 2n,n,n | 0.794 | ≥ 98 | ≥ 36 |
| A3 | 2n,2n,n | 0.630 | ≥ 123 | ≥ 45 |
| A4 | 2n,2n,2n | 0.5 | ≥ 155 | ≥ 57 |

- Das reduzierte Modell ist nur bei kleinem g(L) die Niedrigenergietheorie der Box (Lüscher-Regime, EXTERN). Dort gilt
  g^{2/3} ≲ 1 ⇒ τ_k·Δ ≲ 0.1–0.3 ⇒ A_k^{zm} = O(1), d_k = O(1) gegen 2.08·10⁻⁴.
- Defizit: Faktor ≈ 30–80 (A1) bis 57–155 (A4) in der Nullmodenenergie·Zeit.

**8.5 Kontrolle ohne 10⁶⁸ RG-Schritte?**
- Ja, der Nullmodensektor lässt sich exakt integrieren: Skalierung plus rigorose Lücke, Flusssektoren exakt über die
  Fourier-Identität Σ_{e≠0}Z_e/Z₀ = Σ(1−r_k)/Σr_k.
- Aber seine Beiträge fallen nur unter die T1-Schwelle, wenn die effektive Boxkopplung g^{2/3} ≥ 28–155 ist. In diesem
  Bereich ist er nicht mehr vom Rest getrennt (Toronmasse als O-1-Mechanismus: DO-NOT-RE-ATTACK D294).
- ~~Die Anforderung lautet dann: Konstantmoden- und Flussenergien ≥ 8.5/L₀ bei L₀. Das ist die endlichskalige Lücke
  (= O-1; vgl. Merksatz „Eintritt ist die Lücke selbst“, D252/D264). Kein neuer Mechanismus, kein neuer Zweig.~~
  Korrektur 2026-12-18 (Owner): Ein Memory-Merksatz ist kein Reuse-Ergebnis und kein Abbruchgrund. Der Merksatz verbietet
  nur gruppenblinde Rekombination; das reduzierte Modell (T013 §28) ist gerade nichtabelscher IR-Input. Offen bleibt die
  Mathematik: das angepasste Konstantmodenmodell auf der Skala der Box (§8.6).

**8.6 Status.** Exakte Beziehung 8.1 verifiziert (Identität). 8.2 BEDINGT auf Satz 231 (Laplace, EXTERN). 8.3 BEWIESEN (T013).
8.4 Rechnung (Anisotropie-Skalierung INFERENCE). Restdefizit wie in 8.4. T1 bleibt offen; Theorem A ist bedingt bewiesen:
T1 ⇒ Theorem A.

**8.6 Nächster mathematischer Schritt (angepasste Klasse, nichtabelsch).** Das reduzierte Modell ist für die feste Klasse
„räumlich konstante Moden“ gebaut. Mit angepasster Klasse (Konstantmoden der Blockvariablen auf Stufe m, Kopplung g_m)
skaliert die Nullmodenenergie mit g_m^{2/3}/L_m. Zu prüfen: ob die stufenweise Zerlegung
H_m ≥ H_m^{zm} ⊗ 1 + 1 ⊗ H_m^{⊥} − (Kopplungsrest) mit der rigorosen Schranke 0.1096 g_m^{2/3} und der D248-Kontrolle der
Restkopplung eine stufenweise Lückenrekursion für die Konstantmoden ergibt (Anschluss an T013 §28 „inter-block coupling
obstruction“ — dort zuerst nachlesen, bevor gerechnet wird).

## 9. Rekonstruktion aus den Originalbeweisen: Klassenhebung, Satz 53–58, T170/T171, Satz M, D178, D292 (2026-12-18)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
Quellen (Originale; T148, T150, Satz M §2–3 und RESEARCH-LOG 9170–9176 selbst gelesen, Rest Haiku-Extrakt mit Zeilen):
T147 §§9–13, T148 §§1–4, T150 §§1–5, T170, T171, neubewertung_kosten §2–3, D178, D292. Rohextrakte: Scratchpad rv_*.md.
Duplikat-Befund: `YM_TONN_T1SpectralTrace.lean` (Spur = 1+A, Faktor-2-Äquivalenz, Momentenmonotonie) formalisiert im Kern
T150 Satz 56–58 (2026-12-05) nach; kein neuer mathematischer Inhalt, nur Lean-Fassung.

**9.1 Konstruierte Klassen und Hebungen.**
- (H1) Rang-1-Versuch v (Satz 48); (H2) Kompression Π = WW†, beliebig korrelierte Klasse (Satz 53b), Existenz einer
  a-gleichmäßigen Klasse OFFEN (T147:214); (H3) Minorante 0 ≤ B ≤ A (Satz 53a), konkret B = λ₀ⁿP_Ω (T150 Satz 56);
  (H4) Rekursion A_{j+1} = W_j*A_jW_j (T148 §1); (H5) Raum-Zeit-Schritt T_{j+1} = W_j*T_j^L W_j (Satz 54);
  (H6) Flussprojektoren P_e (Satz 51); (H7) exakte Markov-Zelldezimation auf das (d−1)-Skelett, ν = Π_k W_k (Satz 108,
  T170); Wärmeleitungs-Blockung (T171 Satz 112–114); (H8) Turmfiltration F_j aller Zellgrößen (Satz M);
  (H9) RG-Historien mit exakter Identität D₄^W = 16 log∫R_p − log∫R_q (D303 Befund 2).
- Eine stufenweise *angepasste* Klasse W = W_N⋯W_1 mit Leckageschranke ist **nicht konstruiert** (§3a-Korrektur: Vermutung).

**9.2 Transformation des Nullmodenbeitrags.**
- Unter (H3)/(H9) exakt: er steckt vollständig in R_exc bzw. im Stufe-0-Term; der Defekt ist exakt transportiert.
- Unter (H5) (Satz 54): Zustände des Nullmodenturms, die nicht in ran W liegen, gehen positiv in R_j ein; liegen sie darin,
  bleiben sie im groben R^{exc} (Satz 55a: log(1+R_j) + log(1+R^{exc}_{j+1}) ≥ n_{j+1}δ_j). Er verschwindet in keinem Fall.
- Unter (H8) (Satz M): Die volumenproportionalen Bulk-Stufen kürzen exakt; die volumenunabhängige Modenzahl
  16·(−3) − (−3) liegt in T_top (nichtlokal, refuter-korrigiert NN:51). Kovarianz-Konsistenz: 16Var_L − Var_{2L} = −45/(2t²)
  im Gauß-Fall ↔ D178 Pkt. 4 (∂_βD₄ = 45/(2β)).
- Unter (H7): T170/T171 behandeln Konstantmoden nicht; T171 Satz 116 nur Maxwell-Nullmode (abgespalten).

**9.3 Was die Hebung übersteht.** Exakt: Satz 53, 54, 56, 57, 58 (Ungleichungen/Identitäten, keine Konstanten verloren);
Satz 108/112–114 (exakte Identitäten); Satz M (exakte Zerlegung). Bedingt: D248 B_UV auf UV-Stufen (Route (b) von Satz 55
= T146-Wrap-Lokalität). Nicht übertragbar: jede feste Klasse mit modenweiser Infidelität (Satz 55a, Schwelle a⁴/ℓ⁴);
Lemma C mit roher TV-Schranke (L⁴ log L·e^{−mℓ₀/2}, nicht a-gleichmäßig).

**9.4 Zusätzliche Kontrolle durch Kovarianz-/Varianz-Zerlegung?** Nur für die Bulk-Stufen: dort sind alle Beiträge
Einpunkt-Differenzen derselben lokalen Funktion (Satz M) und unter einer renormierten, a-gleichmäßigen
Randeinflussschranke I_j (Lemma C) kontrollierbar (OFFEN, nicht konstruiert). Der entscheidende Term T_top (Nullmoden,
Flusssektoren) bekommt keine zusätzliche Kontrolle.

**9.5 Anwendbare Rekombination auf gehobene Klassen.** Satz 53b/54 auf jedes isometrische W; T150 Satz 56–58 auf das
Stufe-0-Operator T₀ — Voraussetzung T₀ = T₀* ≥ 0, d. h. RP des Stufe-0-Maßes: OFFEN (RESEARCH-LOG:9174, (M1′)(c)).
Feshbach–Schur isospektral: äquivalent zur Reinheit (Satz 57), kein Umweg. Architektur T148 §3: UV über Route (b),
IR auf Stufe 0 über Route (a) mit endlichem, a-unabhängigem T₀.

**9.6 Schließt die Kombination T1? Nein.** Die fehlende quantitative Verbindung ist bereits als (M1′) formuliert
(RESEARCH-LOG 9170–9176, (a)–(e)); keine neue Formulierung. Quantifiziert:
- UV-Route (b) ist zertifiziert nur für Stufen mit β̂ ≥ 2^224 (D248, BEDINGT).
- Die Stufe-0-Route (a) ist zertifiziert nur bei β ≤ 4.3·10⁻⁴ (D265, KP; Zählartefakt-Schwelle ≈ 8.7·10⁻⁴).
- Übergabe: (M1′) verlangt Blockabbildungen von β̂₀ ≥ 2^224 zu einem effektiven Maß mit KP-Kleinheit (b), RP (c) und
  Torusverträglichkeit (d) ≤ 1/320 − B_UV. Bei der Übergabe im Laplace-Regime trägt T_top den Nullmodenterm (3/2)ln β̂ je
  Box (Satz 231), sodass (d) dort nicht erfüllbar ist; die Übergabe muss im Kopplungsfenster zwischen 4.3·10⁻⁴ und 2^224
  liegen, für das keine der vorhandenen Schranken gilt.
- Restdefizit = genau die Blockabbildungen (M1′)(a)–(d) über dieses Fenster. D303 Befund 1: jede Stufe hat β > 1/2.

**9.7 Unabhängige Prüfung (Haiku-Refuter, Scratchpad verify_synthesis.md; Kernstellen selbst nachgelesen).**
- C1 T150 Satz 56–58: confirmed 0.95. Lean: nur Satz 56 entspricht `purity_le_two_log`/`dirDefect_le_trace`; Satz 57/58 nicht
  formalisiert; `excit_mul_le` ist eine andere Ungleichung. ~~Duplikat-Befund: formalisiert T150 Satz 56–58 nach~~ → nur Satz 56.
- C2 Satz M „Konstante nur in T_top“: prototype 0.6 — Zerlegungsdefinition, nicht bewiesen; O(1) kann auch aus L⁴
  Finite-Size-Differenzen der Bulk-Stufen entstehen. 9.2 (H8) entsprechend herabgestuft.
- C3: Satz 54/55a confirmed 0.9. ~~„liegt der Turm in ran W, bleibt er im groben R^{exc}“~~ WIDERLEGT (T = diag(1,e⁻¹),
  ran W = span{ψ₁}: R^{exc} = 0, ln(1+R_j) ≈ 32). Es überlebt nur die Gesamtbilanz von Satz 55a.
- C4: (M1′) als Verbindung prototype 0.6 (D304 nennt äquivalente Alternative R3X). ~~UV ab β̂ ≥ 2^224~~ veraltet: gültige
  Untergrenze log₂β̂ ≥ 710 (D201, RESEARCH-LOG:5293), 2^5767 als gemeinsame Testschwelle mit unzertifiziertem C_j (D203).
  Zwischen D265 (β ≤ 4.3·10⁻⁴) und UV (log₂β̂ ≥ 710) kein zertifiziertes Ergebnis; einziger Kandidat KP-Scheibe |β| < 0.0163
  (BEDINGT, EXTERN). Offen: β̂ gegen nacktes β (RESEARCH-LOG:9114).

## §10 (M1′)(a)–(d): skalenabhängige Klassen W_j, Leckage, kumulativer Fehler (2026-12-18)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

### 10.0 Reuse-Protokoll (vor jeder Herleitung, 2026-12-18)
Quellen geprüft: `rg` über theory/, research_notes/, protocol/RESEARCH-LOG.md, LEDGER.md, REGISTER.md; zwei Haiku-Rekonstruktionen
(Scratchpad `m1_obligations.md`, `blockmaps.md`), Kernaussagen an der Quelle nachgelesen.

| Baustein | Fundstelle | Entscheidung |
|---|---|---|
| Pflichten (M1′)(a)–(e) wörtlich | RESEARCH-LOG:9171–9180 (D268) | ADOPT; (e) ist Kontrolle, keine Pflicht |
| Defekt W*T²W − (W*TW)² = (QTP)*(QTP) ≥ 0 | T148 §1 (BEWIESEN) | ADOPT, nicht neu |
| Teleskop W*TⁿW − (W*TW)ⁿ, Rekursion P(A₀) ≥ P(A_N)Π(1−ε_j)² | T148 §1–2 (BEWIESEN) | ADOPT |
| Raum-Zeit-Schritt, Tr T_eff^{L′} ≤ Tr W*T^ℓW | T148 Satz 54 (BEWIESEN) | ADOPT |
| T147 §4 „nested projectors“ | T147:51 | andere Schachtelung (Flusssektoren e ∈ Z₂³), keine Blockklassen; nicht verwendbar |
| Leckage ≤ Energie: ‖(I−Q_b)ψ‖² ≤ Cb⟨ψ,Hψ⟩ | T049 OBL-AVG, BEWIESEN nur linearisiertes Maxwell | ADAPT als Hypothese H-OBL |
| scharfe und T171-geglättete Holonomieklassen | T186 Satz 155/157 (BEWIESEN, DO-NOT-RE-ATTACK) | ausgeschlossen: verletzen H-OBL zwingend |
| bedingte Lücke, Satz 89–91, Satz 90 Nicht-Gleichmäßigkeit | T159 | Hinweis: Einzelblock ℓ★/a scheitert; daher dyadisch |
| D271 Restbudget, „uniform accumulated error identity“ fehlt | RESEARCH-LOG:9214, 9242 | Ziel dieses Abschnitts |
| RP der Blockmaße (T171, Bałaban/D248) | Satz 117; RESEARCH-LOG:9156 | nicht gezeigt; hier operatorseitig ersetzt |

### 10.1 Satz 10.1 (einstufige Gesamtleckage; Implikation BEWIESEN, Hypothese OFFEN)
Setting: T = e^{−aH} ≥ 0 Wilson-Transfermatrix, E₀ = 0 normiert (d_k ist verschiebungsinvariant), P_G Gauß-Projektor,
A(ℓ) = P_G T^{ℓ/a}. Isometrien W_1, …, W_J geschachtelt, W := W_1⋯W_J: K → H, Π := WW*, eichkovariant im Sinn der Verflechtung W P_K = P_G W
(Refuter 2026-12-18: [Π, P_G] = 0 allein reicht NICHT, Gegenbeispiel `s10c_counter.py`). b_J := Blockkante der letzten Stufe = L₀/L′.
**Hypothese H-OBL (OFFEN):** I − Π ≤ C·b_J·H auf Ran P_G, C unabhängig von a, b_J = Blockkante der letzten Stufe.
**Aussage.** ε_tot(ℓ) := 1 − Tr W*A(ℓ)W / Tr A(ℓ) = Tr((I−Π)A)/Tr A ≤ C b_J ⟨H⟩_ℓ, ⟨H⟩_ℓ := Tr(HA)/Tr A.
*Beweis.* Kongruenz erhält ≤: A^{1/2}(I−Π)A^{1/2} ≤ C b_J A^{1/2}HA^{1/2}; Spur; [A,H] = 0. ∎
**Folge.** Die kumulative Leckage über alle J Stufen ist eine Größe der *Endklasse*; die Stufenzahl (≈ 10⁶⁸ in der alten
Historie) geht nicht ein. Gleichmäßigkeit in a ⇔ C gleichmäßig. Es gibt keine Summe Σ_j ε_j, die zu kontrollieren wäre.
**Vakuum.** H-OBL erzwingt (I−Π)Ω = 0: das Vakuum liegt exakt in Ran Π, und T_eff := W*T^{s}W hat λ₀(T_eff) = 1 exakt
(‖T_eff‖ ≤ 1, T_eff ω = ω für Ω = Wω). Keine Vakuumleckage, keine Orthogonalitätskatastrophe (§3a) – sofern H-OBL gilt.

### 10.2 Lemma 10.2 (Energie durch Defekt bei halber Zeit; BEWIESEN, elementar)
f(t) := log Tr P_G e^{−tH} ist konvex, f(t) ≥ 0 (Vakuum mit Eigenwert 1). Dann
⟨H⟩_ℓ = −f′(ℓ) ≤ 2(f(ℓ/2) − f(ℓ))/ℓ = (2/ℓ)(d(ℓ/2) − f(ℓ/2)) ≤ (2/ℓ)·d(ℓ/2),  d(t) := 2f(t) − f(2t).
*Beweis.* Konvexität: f′(ℓ) ≥ (f(ℓ) − f(ℓ/2))/(ℓ/2); Identität f(ℓ/2) − f(ℓ) = d(ℓ/2) − f(ℓ/2). ∎
**Kombination (BEDINGT auf H-OBL).** Zeitausdehnung ℓ = L₀ = L′·b_J (alle vier Boxen haben Zeitkante L₀):
ε_tot,k(L₀) ≤ (2C/L′)·d_k(L₀/2),  ε_tot,k(2L₀) ≤ (C/L′)·d_k(L₀).

### 10.3 Pflicht (d), Teil (d1): exakte Identität (BEWIESEN)
Mit Z_cmp := Tr W*AW gilt log Z⁰(r) − log Z_cmp(r) = −log(1 − ε_tot(r)) =: E(r) ≥ 0 exakt. Also
d_k⁰ − d_k^{cmp} = 2E_k(L₀) − E_k(2L₀), |·| ≤ max{2E_k(L₀), E_k(2L₀)}, und |D₄⁰ − D₄^{cmp}| ≤ Σ_k w_k max{…}, w = (8,4,2,1).
Unter H-OBL hinreichend (streng, mit E ≤ ε/(1−ε)): Σ_k w_k max{2ε_k(L₀), ε_k(2L₀)}/(1−ε_max) ≤ 1/320 − B_UV; führende
Ordnung (4C/L′)·Σ_k w_k d_k(L₀/2) (Näherung, keine Schranke).
**Quantitativer Zielkonflikt (prototype 0.5; führende Ordnung, B_UV vernachlässigt, d_k(L₀/2) vermutet).** (d1) verlangt L′ groß (Fehler ∝ 1/L′);
(b) verlangt die Grobstufe stark gekoppelt, also L′ klein (Grobgitterkonstante L₀/L′ groß). Beispiel: d_k(L₀/2) ≈ 0.02
(Wurzel-Skalierung bei Lücke, Vermutung) gibt (4C/L′)·15·0.02 = 1.2·C/L′ ≤ 3.1·10⁻³ ⇒ C ≤ 2.6·10⁻³·L′. Bei L′ = 8: C ≤ 0.021.
Das ist ein Zahlenfenster, keine Unmöglichkeit; C ist für das wechselwirkende Problem unbekannt.

### 10.4 Pflicht (d), Teil (d2) und Pflicht (c)
- (c) operatorseitig BEWIESEN unter Verflechtung W P_K = P_G W: dann P_K T_eff = W*P_G T W = T_eff P_K, T_eff = W*T^{s}W ≥ 0,
  also A_eff = P_K T_eff^{L′} ⪰ 0. ~~für jede eichkovariante Isometrie mit [Π,P_G] = 0~~ (Refuter-Gegenbeispiel, 2026-12-18).
  A_eff ⪰ 0 ist NICHT RP von μ_eff in allen Richtungen.
  Das zugehörige euklidische Maß μ_eff(c₀,…,c_{L′}) = Π_k K(c_k, c_{k+1}) ist RP in Zeitrichtung (Vermutung 0.7: positiver
  selbstadjungierter Transferkern; Reflexion an Zeitschnitten ohne/mit Gitterpunkt nicht getrennt geprüft); räumlich OFFEN.
  Für das D265-Gram-Zertifikat reicht die Verdopplungsrichtung; Wortlaut „jede Gitterrichtung“ (9174) ist dafür nicht nötig
  (pro Box eine eigene Kompression in deren Verdopplungsrichtung). Status: research 0.3 – D265 (RESEARCH-LOG 8940–9018)
  enthält keine Richtungsaussage; nicht belegt.
- (d2) Z_eff := Tr T_eff^{L′} gegen Z_cmp: einseitig Z_eff ≤ Z_cmp (Satz 54, ADOPT). Gegenrichtung OFFEN; exakter Defekt =
  Teleskop T148:24. Mit λ₀ = 1 auf beiden Seiten ist |log Z_eff − log Z_cmp| ≤ Z_cmp − 1, also von der Größe des Ziels
  selbst – das schließt (d2) NICHT (zirkulär), wird daher nicht als Fortschritt gezählt.

### 10.5 Abbildung auf (M1′)
| Pflicht | Stand nach §10 |
|---|---|
| (a) Haar-Verschwinden der Polymerform | OFFEN. Hilbertkompression liefert keine Polymerdarstellung; K ist bei vakuumadaptierter Klasse räumlich nichtlokal |
| (b) KP ρ_eff ≤ 1/2 | OFFEN; jetzt mit Zielkonflikt zu (d1) in L′ quantifiziert |
| (c) RP / A_eff ⪰ 0 | A_eff ⪰ 0 BEWIESEN unter Verflechtung W P_K = P_G W; RP zeitlich Vermutung 0.7, räumlich OFFEN; Verträglichkeit mit (a)/(b) OFFEN |
| (d) | (d1) ⇐ H-OBL + Halbzeit-Defekt (Satz 10.1, Lemma 10.2); (d2) OFFEN |
| (e) Maxwell | H-OBL gilt für Maxwell (T049), aber d_k(L₀/2) skaleninvariant groß (Σw_k(−log P_k) ≥ 6.11, T147 §5): Schranke uninformativ, kein falsches Bestehen ✓ |

**Verbleibende Pflichten, minimal:** (i) H-OBL wechselwirkend für eine räumlich mittelnde, eichkovariante Klasse (APE/Gradientenfluss;
T186 §3 „What remains“), C gleichmäßig in a – eine lückenfreie, kinematische Aussage (gilt für Maxwell); (ii) Verträglichkeit
der Klasse mit (a)/(b); (iii) (d2). Kleine Leckage ist hier ausdrücklich NICHT als Lücke verwendet: die Infrarotinformation steht
allein in d_k(L₀/2) bzw. in (b).

**Konfidenz.** Satz 10.1/Lemma 10.2 als Implikationen 0.9 (Beweis zwei Zeilen, numerisch 0/300 Verletzungen); Zielkonflikt-Zahl
0.5 (d_k(L₀/2) ≈ 0.02 ist Vermutung); (c)-Reduktion auf Verdopplungsrichtung 0.3. Refuter (Haiku, frischer Kontext,
2026-12-18): 10.1/10.2 confirmed 0.9 als Implikation; 10.3 prototype 0.5; 10.4(c) in alter Fassung kill 0.9 → korrigiert.
Hinweis: P2 im Skript ist mit optimalem C tautologisch; Eichsektoren/Verflechtung/RP prüft es nicht.

**Reproduce.** `python3 code/m1prime/s10_check.py` (ins Repo kopiert, nicht committet) (sha256-Präfix d33a62f4ca81fb43; stdlib+numpy,
300 Zufallsmatrizen n = 8, seed 1): Ausgabe `violations [...]: [0, 0, 0, 0] of 300`. Commit-Basis 211880c (Arbeitsbaum).

## §11 Eine Blockkonstruktion für H-OBL, (a)/(b), (c), (d2) (2026-12-18)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

### 11.0 Reuse-Protokoll
Haiku-Rekonstruktionen `hobl_maxwell.md`, `hobl_nonabelian.md` (Scratchpad), Kernaussagen an der Quelle nachgelesen.
| Baustein | Quelle | Entscheidung |
|---|---|---|
| OBL-AVG Maxwell ‖(I−Q_b)ψ‖² ≤ Cb⟨ψ,Hψ⟩, C unabhängig von a, L, M (Wert nicht angegeben) | T049 §3, T046:70–77 | ADOPT als Maxwell-Fall; feste Gauß-Klasse, nicht aus wechselwirkendem Vakuum |
| Linearitäts-/Kommutativitätsschritte von T049 | Alias-Identität, Filter, Dispersion ω_a, Fock-Zweitquantisierung, Kovarianz/Coarse-curl | ohne nichtabelschen Ersatz im Korpus (Haiku-Bericht, T049:24–54) |
| Quaternion-Blockmittel, eichkovariant | T193 Def./Lemma 189 (BEWIESEN); BCH-Rest O(|X|²) bleibt (T193:127) | ADOPT als Klasse C |
| Gradientenfluss/APE | T046:58–61 (Fluss ohne Dezimierung: Q = I), T171:46, nur numerisch | nicht verwendbar ohne neue Pflicht |
| Spektral-Überlapp: ‖E_{[0,M)}Q‖² ≤ η ⇒ QTQ ⪯ [η+(1−η)e^{−τM}]Q | T109 §5 (BEWIESEN, Lean `overlap_gamma`) | ADOPT |
| T109 §5 „η < 1 ⇔ Lücke bis r Zustände“ | gilt für Rang Π = r endlich | hier nicht anwendbar: Ran Π = alle Funktionen der Grobvariablen (unendlicher Rang) |
| Defekt-Teleskop | T148:24 | ADOPT (11.2) |
| Klein-Feld-Fasern μ(S_p) ≤ (1−q)^{|S|} | T193 Satz 192 global; blocklokal OFFEN | Grenze der Wechselwirkungskorrektur |
Korrektur zu §10.5: T186 §3 betrifft die IR-Rekonstruktion (R), nicht H-OBL. Verbindung (BEWIESEN, eine Zeile): H-OBL ⇒ (R) mit
‖Πψ‖² ≥ 1 − Cb·m auf Ran 1_{[0,m)}(H); deshalb sind die T186-Klassen (scharf/T171) für H-OBL ausgeschlossen, solange keine Lücke vorliegt.

### 11.1 Die Klasse (vakuumadaptiert, eichkovariant)
Grundzustandsdarstellung L²(ν), ν = Ω² dU auf einer Zeitscheibe (Ω > 0 eindeutig, Perron–Frobenius wie D265 §2, endliches Gitter).
C := Quaternion-Blockmittel (T193 Lemma 189), coarse links c = C(U). W: L²(ν_c) → L²(ν), (Wg)(U) := g(C(U)), ν_c := C_*ν.
Π = WW* = E_ν[·|σ(C)] (in der Schrödinger-Darstellung: Ω·g∘C).
- **Lemma 11.1 (Verflechtung; BEWIESEN, elementar).** C(U^h) = C(U)^{h|grob} (T193 Kovarianz) und Ω eichinvariant ⇒
  W P_K = P_G W, P_K = Haar-Mittel über die Grobeichgruppe. *Beweis:* (P_G Wg)(U) = ∫g(C(U^h))dh = ∫g(C(U)^{h|grob})dh = (W P_K g)(U),
  weil h ↦ h|grob die Haar-Mittelung auf die Grobeichgruppe abbildet. ∎ Das ist die in §10.4 nachgetragene Verflechtungsbedingung (Refuter 2026-12-18: confirmed 0.9).
- **Lemma 11.2 (Vakuum exakt; BEWIESEN).** Mit T_b normiert auf Spitzeneigenwert 1 (E₀ = 0, d_k ist verschiebungsinvariant) ist in L²(ν) Ω ≅ 1 = W1, also (I−Π)Ω = 0 und B := W*T_bW hat B1 = 1, ‖B‖ ≤ 1:
  λ₀(B) = 1 exakt, ohne H-OBL. Das wechselwirkende Vakuum wird von der Klasse per Konstruktion erhalten.
- **Lemma 11.3 ((c) zeitlich; prototype 0.7 – braucht reflexionssymmetrische Pfadfamilien Γ_b, nicht gezeigt).** B ist selbstadjungiert, B ⪰ 0, positivitätserhaltend, B1 = 1
  (Markov). Das Pfadmaß μ_eff(c₀,…,c_m) = Π_k K(c_k,c_{k+1}) Π_k ν_c(dc_k) ist RP bezüglich Zeitreflexionen (Ort- und Bindungsreflexion,
  da B ⪰ 0). A_eff = P_K B^{m} ⪰ 0 nach Lemma 11.1. Räumliche RP: OFFEN. Bedarf: D265 §1–2 benutzt nur A = P_G T^L in einer Richtung,
  die Boxen k unterscheiden sich räumlich (V_k = 2^{k−1}L⁴); Konfidenz 0.7, dass die Zeitrichtung genügt.

### 11.2 Defekt-Identität (ADOPT, nicht neu)
W*T^mW − B^m = Σ_{j=1}^{m−1} W*T^{m−j}QTW B^{j−1}. Teleskop: W*T^{m−j+1}WB^{j−1} − W*T^{m−j}WB^{j} = W*T^{m−j}QTWB^{j−1};
der Term j = m verschwindet wegen W*Q = 0. Die Adjungierte ist T148:24 mit k = m−j+1. Kein neues Ergebnis.

### 11.3 Verworfener Teil: diskarter Sektor (BEDINGT auf H-OBL, gap-frei)
- **Lemma 11.4 (BEWIESEN unter H-OBL).** H-OBL ⇒ ‖QE_{[0,κ/b)}‖² ≤ Cκ (Kongruenz mit E_low). Mit T109 §5:
  QT_bQ ⪯ η(C)·Q, η(C) := min_κ(Cκ + e^{−κ}) = C(1 + ln(1/C)) für C ≤ 1; η < 1 ⇔ C < 1.
- Gilt für Maxwell (T049) ohne Lücke. Es ist eine UV-Kontraktion der Feinmoden, keine IR-Aussage.

### 11.4 (a) Haar-Polymerdarstellung derselben Klasse (research 0.75: Algebra geprüft, ν_c ≪ Haar mit ρ_c > 0 nicht gezeigt)
Annahme: ν_c ≪ Haar mit Dichte ρ_c > 0 (für das Quaternionmittel nicht gezeigt; Singularmenge Haar-null, T193:25) und Kern K > 0.
Dichte D = Π_k K(c_k,c_{k+1}) Π_k ρ_c(c_k) ist positiv, grob-eichinvariant (Lemma 11.1).
1. Hoeffding-Zerlegung von log D bzgl. Produkt-Haar: log D = Σ_S V_S, V_S hängt nur von Links in S ab, ∫V_S dU_ℓ = 0 für ℓ ∈ S.
   Die Projektionen kommutieren mit Eichtransformationen (linkweise maßerhaltend) ⇒ V_S eichinvariant. Wegen der Markovform liegen alle S
   in zwei benachbarten Scheiben.
2. e^{V_S} = c_S(1 + Σ_{∅≠S′⊆S} g_{S,S′}), g_{S,S′} Hoeffding-Komponenten, ∫g_{S,S′}dU_ℓ = 0 für ℓ ∈ S′.
3. Ausmultiplizieren: e^{−S_eff} = (Πc_S)·Σ_{Familien} Π g_{S,S′}. Liegt ein Link in genau einem S′ der Familie, verschwindet das Haar-Integral.
Das ist (a) im Wortlaut von RESEARCH-LOG:9172, mit Abhängigkeitsmengen S′ als Polymerformen. Die räumliche Reichweite der S ist nicht
beschränkt; deren Kleinheit ist genau (b).
- **Vereinfachung des Gram-Zertifikats:** In L²(ν_c) ist der D265-Testvektor 1 das Vakuum: q = λ₀ = 1, Λ_eff = log Z_eff exakt,
  das Matching-Lemma entfällt. Unter KP konvergiert log Z_eff(m) = m·φ + (umlaufende Cluster). ~~Z_eff(m) → 1 erzwingt φ = 0~~ (zirkulär, Refuter): φ = 0 folgt aus
  λ_max(B) = 1 nur, wenn B spurklasse ist; das ist auf dem unendlichdimensionalen Grobraum nicht gezeigt. OFFEN.
  Kosten je Zeitschritt κ_eff ≥ 1 (jede Scheibenkante braucht einen Faktor); D265 hatte κ = 4 aus der Plakettengeometrie.

### 11.5 (d) gemeinsam (d1)+(d2): exakte Zerlegung (BEWIESEN) und Abbruchstelle
- **Lemma 11.5.** T_b = X + Y, X := T^{1/2}ΠT^{1/2} ≅ B (gleiches Spektrum ≠ 0), Y := T^{1/2}QT^{1/2} ≅ QT_bQ. XΩ = Ω, YΩ = 0.
  Teleskop (X+Y)^j − X^j = Σ_i (X+Y)^iYX^{j−1−i}, Vakuumanteile fallen weg (YΩ = 0). Hölder ‖·‖·‖·‖₁:
  R_eff(t) ≤ R⁰(t) ≤ R_eff(t) + ‖Y‖·Σ_{r=1}^{j−1} R_eff(rb) + Tr(QT_b^{j}),  t = jb, R := Z − 1 (untere Schranke: Satz 54).
  Mit Lemma 11.4: ‖Y‖ ≤ η(C); Tr(QT_b^j) = ε(t)Z⁰(t) ≤ Cb·Tr(P_G H e^{−tH}) (Satz 10.1).
- **Abbruchstelle (genau benannt).** Die Terme mit kleinem r enthalten R_eff(b), R_eff(2b), … Das sind thermische Gewichte des
  Grobsystems bei Zeit b; unter (b) gilt nur log Z_eff(rb) ≲ c·V·ρ^{κ_eff r}, für r = 1 also e^{O(L′³)}. Der Faktor η < 1 kompensiert das nicht:
  Lemma 11.4 gibt nur die Oberschranke ‖QT^nQ‖ ≤ Cκ + e^{−nκ}, deren Anteil Cκ in n nicht abfällt (Schranke, nicht Größe).
  Zweiter Defekt (Refuter): der Schwanz Tr(QT_b^j) ≤ Cb·Z⁰(t)⟨H⟩_t ≤ (2C/L′)·Z⁰(t)·d(t/2) (Lemma 10.2) ist nur über d_k(L₀/2) klein;
  bei festem b wächst er mit L′³. Ohne zertifizierte Schranke für d_k(L₀/2) ist er unkontrolliert. Im freien Feld ist der wahre Fehler ~e^{−πL′}:
  der Verlust entsteht, weil die Abschätzung Grob- und Feinanregungen trennt. Die fehlende Zutat ist die Faktorisierung
  Grob ⊗ Fein des Sektors Ran Q – genau der Fock-Schritt des Maxwell-Beweises (T049:53–54), für SU(2) ohne Ersatz (T194 Satz 195 braucht
  exakte bedingte Unabhängigkeit). (d2) bleibt OFFEN; keine neue Pflicht eingeführt, die Lücke ist dieser eine Schritt.

### 11.6 H-OBL wechselwirkend: Stand
Ersetzung der Maxwell-Schritte durch die Quaternionklasse: Kovarianz ✓ (T193); Linearisierung A ≈ exp(iaX) gibt BCH-Korrekturen O(g|X|²) relativ
nur im Klein-Feld-Gebiet; blocklokale Kontrolle des Groß-Feld-Gebiets OFFEN (T193 Refuter :130), kein e^{−p(g)}-Abschätzung im Korpus.
Alias/Dispersion/Fock: kein nichtabelscher Ersatz. **H-OBL wechselwirkend mit C gleichmäßig in a: nicht bewiesen.** Ich gebe keine
Konstante an, die nicht hergeleitet ist.

### 11.7 Parameterbedingungen (b)∩(c)∩(d)
| Bedingung | Form | zertifiziert? |
|---|---|---|
| (c) | keine Einschränkung (Lemma 11.1–11.3), räumliche RP offen | ja (zeitlich) |
| H-OBL / Sektor | C < 1 für η < 1 | C wechselwirkend unbekannt; Maxwell-C ohne Zahlenwert (T049:50) |
| (b) | ρ_eff(L′) ≤ 1/2 | nein; nach D289 confinement-schwer |
| D265-Analogon | A·L′⁴·ρ_eff^{κ_eff L′} < 1/320 − B_UV, κ_eff ≥ 1 | Arithmetik möglich, A für die neue Polymergeometrie nicht zertifiziert |
| (d) | Lemma 11.5-Rest ≤ 1/320 − B_UV | nein (11.5 Abbruchstelle) |
| B_UV | D248 | BEDINGT, nur log₂β̂ ≥ 710 (D201) |
**Nichtleerheit des Durchschnitts ist mit zertifizierten Konstanten nicht beweisbar:** ρ_eff, C (wechselwirkend) und der (d2)-Rest haben keinen
zertifizierten Wert. Keine Prototyp-Zahl wird als Ersatz eingesetzt.

**Konfidenzen (nach Refuter, Haiku, 2026-12-18).** Lemma 11.1 0.9, 11.2 0.85; 11.3 (zeitliche RP) 0.7; Zeitrichtung genügt für D265 0.7; 11.4 0.75 (Positivität/Absolutstetigkeit
von ν_c offen); Lemma 11.4/11.5 als Implikationen 0.9; Abbruchdiagnose 11.5 0.7.

## §12 Relative Spurkontrolle für (d2) (2026-12-18)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Reuse: T148:24 (Defekt), T148 Satz 54, T109 §5, T049 (Maxwell H-OBL), T193, T194 Satz 195, D265 §1–2 (Spurklasse über RECON-D32, A ⪰ 0 nur in
Transferrichtung), D248, D289, §10–§11. Keine Subagenten, keine Prototypkonstanten.

### 12.1 Schwächste hinreichende Ungleichung aus der T1-Annahme (BEWIESEN; Lean `YM_TONN_one_sided_d4`)
T1 verlangt nur eine Oberschranke für D₄⁰. Mit Δf_k(t) := log Z⁰_k(t) − log Z_eff,k(t) ≥ 0 (Satz 54 + Lemma 11.2) gilt
D₄⁰ − D₄^eff = Σ_k w_k(2Δf_k(L₀) − Δf_k(2L₀)) ≤ 2Σ_k w_k Δf_k(L₀).
**Folge.** (M1′)(d) darf durch die einseitige Form (d⁺) 2Σ_k w_k Δf_k(L₀) ≤ 1/320 − B_UV ersetzt werden. Die untere Hälfte von (d) und der
gesamte 2L₀-Vergleich entfallen (ELIMINATE), weil Δf(2L₀) ≥ 0 nur hilft.

### 12.2 Aufhebung der extensiven Anteile vor jeder Spurschätzung (BEWIESEN)
Lemma 11.2 gibt λ₀ = 1 exakt für T_b und für B. Damit ist Z = 1 + R auf beiden Seiten, und Δf(t) = log(1+R⁰) − log(1+R_eff) enthält keinen
zu Volumen × Zeit proportionalen Term. Die extensive Vakuumenergie hebt sich exakt weg, bevor irgendeine Spur abgeschätzt wird. Auf der effektiven
Seite übernimmt das die Rolle des D265-Matching-Lemmas: in L²(ν_c) ist der Testvektor 1 das Vakuum, q = 1, Λ_eff = log Z_eff.
**Spurklasse (Refuter-Einwand §11 erledigt):** T ist auf dem endlichen Gitter spurklasse (D265 §1, RECON-D32-LIDSKII), also B = W*TW ∈ S₁.
Mit λ_max(B) = 1 folgt (1/m)log Tr Bᵐ → 0; der durchgestrichene φ = 0-Schluss ist damit ohne Zirkel ersetzt (Einfachheit von λ₀ wie D265 §2
über Positivität des Kerns).

### 12.3 Relative Kette statt absoluter Spuren (BEWIESEN; Lean `YM_TONN_chain`, `YM_TONN_relative_remainder`)
t = jb, j = 2^K. Ebenen k = 0…K: Projektionen im Abstand s_k = t/2^k, R_k := Tr B_{s_k,⊥}^{2^k}; R_0 = R_cmp(t), R_K = R_eff(t).
- Defekt je Ebene: B_{2s} = B_s² + D_s, D_s = W*T_sQT_sW ⪰ 0 (T148). **Relative Bedingung (RTI_s):** D_s ⪯ δ_s·(B_s²)_⊥ auf 1^⊥.
  Dann B_{2s,⊥} ⪯ (1+δ_s)B_{s,⊥}², Weyl-Monotonie gibt R_k ≤ (1+δ_{s_{k+1}})^{2^k}·R_{k+1}, Kette: R_cmp ≤ Γ·R_eff, Γ := Π_k(1+δ_{s_{k+1}})^{2^k}.
- (d1) relativ: θ(t) := Tr(QT_⊥^t)/Tr(T_⊥^t), exakt R_cmp = (1−θ)R⁰ (Ω ∈ Ran Π).
- Ergebnis: **Δf(t) ≤ (Γ/(1−θ) − 1)·R_eff(t)** und damit
  **D₄⁰ ≤ 2Σ_k w_k·(Γ_k/(1−θ_k))·R_eff,k(L₀)** (mit D₄^eff ≤ 2Σ w_k R_eff,k).
  Der gesamte Rest ist proportional zur effektiven Anregungsmasse R_eff, die (b) über das Gram-Zertifikat kontrolliert. Keine extensive Spur,
  kein Volumenfaktor, keine exakte bedingte Unabhängigkeit.

### 12.4 Was die vorhandenen Abschätzungen für θ und δ_s leisten
- **θ unter H-OBL (BEWIESEN als Implikation):** θ(t) ≤ Cb·⟨E⟩_exc,t = (C/L′)·L₀⟨E⟩_exc,L₀, ⟨E⟩_exc,t := −(log R⁰)′(t).
  Log-Konvexität: ⟨E⟩_exc,t ≤ (2/t)·log(R⁰(t/2)/R⁰(t)).
- **δ_s:** H-OBL beschränkt den Zähler ‖QT_sWg‖² ≤ Cb⟨Wg,He^{−2sH}Wg⟩; der Nenner ‖ΠT_sWg‖² ≥ ⟨g,B_sg⟩²/‖g‖² (Cauchy–Schwarz).
  Für hohe Grobanregungen (⟨g,B_sg⟩ klein) ist der Quotient nicht gleichmäßig beschränkt. Im freien Feld ist δ_s für Grobimpulse k mit
  bk → 0 klein (Aliasgewichte), am Zonenrand nur durch das Energiespektrum der Alias-Anteile beschränkt; eine gleichmäßige Operatorkonstante δ_s
  folgt aus keinem vorhandenen Satz. Eine spektral gewichtete Form wäre nötig; keine SU(2)-Abschätzung im Korpus.

### 12.5 Maxwell-Schritte: Identität oder Ungleichung
| T049-Schritt | Linearität exakt nötig? | SU(2)-Stand |
|---|---|---|
| Mittelung Ā linear in A | ja (Definition) | T193 Quaternionmittel, BCH-Rest O(\|X\|²) (T193:127) |
| Alias Σ\|D_M\|² = 1 | nein, Gewicht ≤ 1 genügt (RESEARCH-LOG:122) | kein Analogon |
| Dispersion ω_a ≥ c\|k\| | nein, Ungleichung | wechselwirkend kein dΓ(ω) |
| Fock: I − Γ(p) ≤ dΓ(1−p) ≤ Cb·dΓ(ω) | Γ(p), dΓ brauchen Fockstruktur; die Schritte selbst sind Ungleichungen | Ersatz Π = E_ν[·\|σ(C)]: H-OBL ⇔ bedingte Poincaré-Ungleichung Var_ν(g\|C) ≤ Cb·𝓔(g) in L²(ν) |
| Coarse-curl / Kovarianz | ja (abelsch) | Kovarianz T193 ✓ |
Klein-Feld: braucht Hess(−log Ω²) der Feinvariablen bei festem C; Ω ist nicht explizit, OFFEN (T162). Groß-Feld: keine Unterdrückung im Korpus,
nicht angenommen.

### 12.6 Verträglichkeit, unabhängig geprüft
- (c) zeitlich: Die Grobvariablen sind räumliche Links einer Zeitscheibe; Zeitreflexion wirkt c ↦ c, eine Γ_b-Symmetrie wird nicht gebraucht
  (Refuter-Einwand §11 Punkt 3 trifft hier nicht). Ortsreflexion braucht nur K(c,c′) = K(c′,c) (Selbstadjungiertheit von B in L²(ν_c)),
  Bindungsreflexion B ⪰ 0. Räumliche RP wird von D265 nicht benutzt (A = P_G T^L in einer Richtung, Boxen unterscheiden sich räumlich, D265 §1–2).
- (a): Hoeffding je Faktor K(c_k,c_{k+1}) und ρ_c(c_k) statt von log D – braucht weder Positivität noch Logarithmus, nur K, ρ_c ∈ L²(Haar).
  Offen ist ν_c ≪ Haar: Das Quaternionmittel ist außerhalb der Haar-Nullmenge {q_b = 0} glatt; Submersion fast überall ist nicht bewiesen.
- (b): ρ_eff ≤ 1/2 nicht gezeigt (D289). §12 liefert dafür nichts; H-OBL geht nur in θ ein. Keine Äquivalenz behauptet.

### 12.7 Ergebnis und genau benannter unkontrollierter Beitrag
**Nicht geschlossen.** Die Abschätzung ist auf zwei relative Konstanten reduziert, die beide nicht zertifiziert sind:
1. **θ(L₀) = Tr(QT_⊥^{L₀})/Tr(T_⊥^{L₀})**: Gewicht der um die ganze Zeitperiode laufenden Anregungen mit Feinanteil. H-OBL macht daraus
   (C/L′)·L₀⟨E⟩_exc; die nötige Oberschranke für L₀⟨E⟩_exc ist eine Stufe-0-Größe. Ihre Übertragung auf die effektive Theorie braucht Γ, θ bei
   L₀/2, dann L₀/4, …; der Regress endet bei Zeiten ~b, wo θ → 1 (thermische Feinmoden-Entropie). Das ist der unkontrollierte zusammenhängende
   Beitrag; seine einzige Abhängigkeit von H-OBL ist der Faktor C/L′.
2. **δ_s** (RTI_s) für Grobzustände nahe dem Grob-Cutoff: kein Satz, auch nicht für Maxwell gleichmäßig formuliert.
Gemeinsame Verträglichkeit (a)∩(b)∩(c)∩(d⁺): (c) ✓ zeitlich; (a) bis auf ν_c ≪ Haar; (b), θ, δ_s, C ohne zertifizierten Wert ⇒ Nichtleerheit nicht
beweisbar.

**Lean.** `formal/YM001/YM_TONN_RelativeTrace.lean`: `YM_TONN_one_sided_d4`, `YM_TONN_log_rel`, `YM_TONN_chain`, `YM_TONN_relative_remainder`;
Build `cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean <Datei>`, kein sorry, Axiome propext, Classical.choice,
Quot.sound. Formalisiert ist nur die skalare Schicht; Weyl-Monotonie, Vakuumblock und Satz 54 sind Hypothesen.

## §13 Direkte Spektralrekonstruktion bei gleicher Zeit L₀ (2026-12-18)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Reuse-Suche (2026-12-18, zwei Haiku-Agenten, read-only): T151 Satz 59/61 (Split + Zählung über f(t0), BEWIESEN), T151 §4/§6 (a-gleichmäßiges
f(t0) OFFEN; „Niedrigsektor bis E* = IR-Problem Stufe 0“), T153 Satz 68 + Barriere B4 (extensiver Fehler), T049:42–54 (Maxwell H-OBL, kein
Zahlenwert für C), T051:73/104 (SU(2)-OBL-AVG OFFEN), T046:98 (OBL-UV OFFEN), T193 Satz 190/192, Kor. 193 (BEDINGT auf AF-Fahrplan), T194 Satz 195,
T159 Satz 90, T162 Satz 97, D248/D201 (BEDINGT), DO-NOT-RE-ATTACK T159/T161/T163/T164/T170/T179/T186, LEDGER H-RD (a)–(c).
Kein Korpus-Treffer für ein a-gleichmäßiges N_a(E) oder f(t0) bei Yang–Mills und keiner für wechselwirkendes H-OBL.

### 13.1 Satz (direkter Vergleich; BEWIESEN unter H-OBL; unabhängig geprüft, Haiku-Refuter confirmed, 0 Verletzungen in 200–4800 Tests je Teilaussage)
Voraussetzungen: H ≥ 0 auf Ran P_G, E₀ = 0 einfach, T = e^{−bH} spurklasse, Ω ∈ Ran Π, W P_K = P_G W (Lemma 11.1), H-OBL Q ⪯ CbH (Formsinn).
(i) T^{1/2}ΠT^{1/2} ⪰ e^{−bH}(I − CbH)  (Konjugation von Π ⪰ I − CbH mit T^{1/2}; T^{1/2} bildet in D(H^∞) ab).
(ii) T^{1/2}ΠT^{1/2} = XX*, B = X*X mit X = T^{1/2}W: gleiche Eigenwerte ≠ 0 mit Vielfachheit; B ⪰ 0, ν₀ = 1.
(iii) f(E) := e^{−bE}(1 − CbE) ist auf [0, 1/(Cb)) streng fallend (f′ = −e^{−bE}(b + Cb − Cb²E) < 0). Courant–Fischer (0-indiziert):
     ν_i(B) ≥ f(E_i) für alle i mit CbE_i < 1.
(iv) Für 0 < Λ < 1/(Cb), j = L₀/b ∈ ℕ:  **R⁰(L₀) ≤ (1 − CbΛ)^{−j} R_eff(L₀) + T_Λ**,  T_Λ := Σ_{E_i>Λ} e^{−L₀E_i};  R_eff ≤ R⁰ (Verschränkung).
(v) Zählform: N_a(E) ≤ #{i ≥ 1 : ν_i ≥ f(E)} für E < 1/(Cb).
Folgen: θ, δ_s, die dyadische Kette und B_UV/(d) entfallen (ELIMINATE). T1 folgt aus D₄⁰ ≤ 2Σ_k w_k log(1+R⁰_k(L₀)) < 2Σ_k w_k R⁰_k(L₀),
also hinreichend: Σ_k w_k[(1−CbΛ)^{−L′}R_eff,k + T_{Λ,k}] ≤ 1/320 (Einzelschwelle je Box 1/4800).

### 13.2 Erster Term mit (b) (BEDINGT auf (a)–(c), ρ_eff = 1/2, κ = 4; D265)
2Σ_k w_k R_eff,k mit R_eff,k = exp(27·2^{k−1}L′⁴2^{−4L′}) − 1; zulässiges u = CbΛ, wenn der erste Term die Hälfte von 1/160 verbraucht:
| L′ | 2Σ w R_eff | u_max |
|---|---|---|
| 8 | 1.65e−3 | 0.077 |
| 10 | 1.57e−5 | 0.411 |
| 12 | 1.27e−7 | 0.569 |
| 16 | 6.14e−12 | 0.714 |
Der erste Term ist kein Engpass.

### 13.3 Restterm T_Λ: zwei Sätze
**Satz 13.3a (Unabhängigkeit; BEWIESEN, Refuter confirmed).** Kein Bound für T_Λ folgt aus H-OBL zusammen mit irgendeiner Eigenschaft von B bzw. μ_eff
((a), (b), (c), Verflechtung). Beweis: Block E = 0, auf Ran Q ∩ Ran P_G ein M-fach entartetes Niveau E* ≥ 1/(Cb). H-OBL bleibt gültig, B und μ_eff
bleiben unverändert, T_Λ ≥ M e^{−L₀E*} → ∞. (Owner-Beobachtung Tr T^ℓ = Tr B^ℓ + Tr D^ℓ für E = 0, hier als Satz.)
**Satz 13.3b (Skalenbindung; BEWIESEN unter H-OBL, Refuter siehe Ledger).** Gilt R_eff(L₀) ≤ ε_b, so ist entweder CbE₁ ≥ 1 und damit Λ < E₁,
T_Λ = R⁰ (Vergleich leer), oder mit x = bE₁, φ(x) = x − ln(1 − Cx), β = ln(1/ε_b)/L′:  φ(x) ≥ β (aus ε_b ≥ R_eff ≥ ν₁^{L′} ≥ f(E₁)^{L′}),
also x ≥ x* = φ^{−1}(β), d. h. **die Decke selbst erfüllt 1/(Cb) ≤ κ*·E₁, κ* = 1/(C x*)** (Inhalt: Lückenuntergrenze bE₁ ≥ x*), mit κ* > 1, κ* ↓ 1 für ε_b → 0. Refuter (Haiku, 2026-12-18): confirmed; Formulierung „Λ < κ*E₁“ war nur Umschreibung, korrigiert. Werte für ε_b aus D265 (Box 4):
| L′ | C=0.1 | C=0.2 | C=0.5 | C=1 |
|---|---|---|---|---|
| 8 | 10.4 | 5.75 | 3.03 | 2.20 |
| 12 | 7.40 | 4.11 | 2.22 | 1.68 |
| 16 | 6.36 | 3.54 | 1.95 | 1.51 |
Folge: T_Λ enthält das ursprüngliche Spektrum ab einem festen Vielfachen κ*·E₁ der ersten Anregungsenergie. Es ist kein UV-Rest: je stärker (b),
desto näher rückt Λ an E₁.

### 13.4 Quantitativ: was T_Λ verlangt
T151 Satz 61: T_Λ ≤ e^{−(L₀−t₀)Λ}(e^{f(t₀)} − 1). Mit Λ < κ*E₁ verlangt T_Λ ≤ ε_T:  f(t₀) ≤ (1 − t₀/L₀)κ*E₁L₀ − ln(1/ε_T).
Jede a-gleichmäßige UV-Schranke (Bałaban-Typ, T151 §4, EXTERN) gilt nur bei t₀ im schwach gekoppelten Bereich, und dort ist f(t₀) mindestens
von Gasgröße (Kontrollmodell freies Gas, g* = 6: f ≈ 0.658(L₀/t₀)³; Kontrollmodell, kein Satz für YM). Mit κ*E₁L₀ im Bereich 20–90 folgt
t₀/L₀ ≈ 0.18–0.36 (Refuter-Tabelle: E₁L₀ ∈ {10,15,25}, κ* ∈ {1.5,3.5,6}; bei κ* = 1.5 und E₁L₀ ≤ 15 keine Lösung). Das Gasmodell ist keine Oberschranke für die
wechselwirkende Theorie und bei s = L₀/t₀ ≈ 3–5 nur führende Ordnung; E₁L₀ ist eine unabhängige Eingabe. Der wahre Bedarf ist eher strenger, weil Λ
unterhalb der Decke 1/(Cb) liegen muss. Das ist die Stufe-0-Freie-Energie bei Zeit ≈ (0.18–0.36)·L₀ – im vom Owner ausgeschlossenen
Bereich und identisch mit T151 §6 „Niedrigsektor = IR-Problem Stufe 0“ und Barriere B4.

### 13.5 Interagierendes H-OBL
Kein Beweis im Korpus, auch nicht bedingt (T049 nur Maxwell ohne Zahlenwert; T051:104 Reduktion unvollständig; T193 Satz 192 nur für festes a,
Kor. 193 BEDINGT auf AF-Fahrplan; Bakry–Émery/LSI der Feinskalen-Konditionale DO-NOT-RE-ATTACK, LEDGER H-RD). Ein Beweis würde nach 13.3a T1
nicht schließen. Notiert: H-OBL ist nicht dasselbe wie eine Lücke auf Ran Q (die Kreuzterme ⟨Πψ, HQψ⟩ gehen ein), deshalb genügt
‖QT_bQ‖ < 1 nicht.

### 13.6 Ergebnis
**Nicht geschlossen.** Der direkte Vergleich (13.1) ist bewiesen und ersetzt θ, δ_s, die dyadische Kette, B_UV und (d). Die gesamte
offene Last liegt in T_Λ. Nach 13.3a ist T_Λ von (b) unabhängig, nach 13.3b liegt es auf der Skala κ*E₁ der ersten Anregung, nach 13.4
braucht es Stufe-0-Information bei t₀ ≈ (0.18–0.36)·L₀. Die Owner-Vorgaben „IR nur aus (b)“ und „kein Stufe-0-IR, keine kürzeren Zeiten“ schließen
zusammen jede Schranke für T_Λ in diesem Weg aus. DO-NOT-RE-ATTACK: „T_Λ über UV-/Wärmeleitungs-/Mehrskalenschranken schließen“ (13.3b/13.4)
und „(b) auf feineren Skalen für die Bänder oberhalb 1/(Cb)“ (13.3b auf jeder Skala angewandt: jede KP-kleine Stufe hat Λ_m < κ*E₁).
Reproduce: `python3 code/m1prime/s13_direct_comparison_check.py` (Refuter-Numerik 13.1), `python3 code/m1prime/s13_tables.py` (Tabellen 13.2/13.3), Python 3 stdlib + numpy.

## §14 Reuse-first §23: Die Vergleichslast war selbst erzeugt (2026-12-18)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Methodenfehler (offen benannt): §10–§13 liefen ohne den Skill reuse-first, insbesondere ohne die Vakuitätsprüfung §23 und die Notwendigkeitsprüfung §11.
Externe Suche (2026-12-18, `gh api search/code`): „mass gap“/YangMills in Lean. Treffer: google-deepmind/formal-papers-2026 arXiv 2609.34248
(WZW-BKT) und 2604.24077 (Perron-Lücke auf Graphen). Beide fachfremd, Entscheidung REFERENCE_ONLY/keine Nutzung. Weitere Treffer sind Drittrepos
ohne Bezug zum Gitter-YM. Nichts wiederverwendbar.

**Befund (§23 „Vereinfachung löscht Information“).** Die Klasse aus §11 ist eine Transfermatrix-*Kompression* B = W*T_bW. Ihre Spur Tr B^{L′}
ist ≠ Z, und die Differenz ist genau der verworfene Sektor (d1/d2, θ, δ_s, T_Λ, H-OBL). Diese ganze Last entsteht nur durch die Kompression.
**Satz 14.1 (Haiku-Refuter: E1/E2 confirmed 0.9/0.8).** Wird als Blockabbildung der *exakte Pushforward* μ_eff := C_*(e^{−S_W}dU) verwendet
(blockweise, Blöcke kacheln Torus bzw. offene Platte, Normierungskonstanten pro Block), dann gilt:
- Z_eff = Z_W für alle in D265 §2 benutzten Boxen (Gesamtmasse eines Pushforward).
- Λ_k^{eff} = Λ_k^{orig} exakt, und (M1′)(d) gilt mit linker Seite 0.
- D265 §1–2 (A ⪰ 0, q > 0, Z_exc ≤ Tr R/q, Sandwich) wird auf die *ursprüngliche* Wilson-Transfermatrix angewandt (Positivität aus D263-RP).
  Nur §3 (Polymerschranke der Zahl Λ_k) braucht die effektive Darstellung. Damit entfällt (c) und mit Start bei a auch B_UV.
- Folge: **T1 ⇐ (a) + (b) für den exakten Pushforward.** ELIMINATE: (c), (d), B_UV, H-OBL, θ, δ_s, T_Λ. §10–§13 bleiben als korrekte Aussagen über
  die Kompression bestehen, sind für T1 aber nicht nötig (Korrektur 2026-12-18; nichts gelöscht).
**Nicht gewonnen (Refuter E3, kill als „Fortschritt in der Schwierigkeit“):** Die gesamte Schwierigkeit liegt in (b) (D289: so schwer wie Confinement),
jetzt einschließlich der UV-Gleichmäßigkeit in a. Weitere verdeckte Annahmen, die zu (a)/(b) gehören:
- Lokalität und Translationsinvarianz der Pushforward-Aktivitäten (für Matching-Lemma und Endklassen) ist eine Clustering-Aussage, also (b).
- Das Haar-Verschwinden braucht ein Produkt-Referenzmaß auf den Groblinks. Für überlappende Pfadfamilien (T193) ist es keines; bei Einzelpfad-Blockung ja.
- Die Schrittkosten κ = min(4, L′) brauchen Grob-Plakettenkombinatorik, ungeprüft.
**Stand:** Die vom Owner gestellte Übertragungsaufgabe (effektiv → original bei gleichem L₀) ist bei exakter Blockung eine Identität und entfällt.
Offen ist allein (a)+(b) für den exakten Pushforward, gleichmäßig in a.

## §15 Ausführung: exakter Pushforward, Strukturpflichten, KP (2026-12-18)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Reuse: D265 §1–3 (Primärtext RESEARCH-LOG 8940–9018), (M1′) 9168–9182, T186 Satz 155/157 + §3, T184 §2, T049, T046 §4, T193, D289, D291.

### 15.1 Schritt 1: Masse, Normierung, Anwendbarkeit von D265
- **Masse (BEWIESEN, trivial).** Für jede messbare blockweise Abbildung C gilt ∫ρ dν_ref = Z_box mit ρ := d C_*(e^{−S}dU)/dν_ref, ν_ref := C_*Haar.
  Das gilt für Torus L₀⁴, Torus (2L₀)⁴ und die offenen Platten Z_open(n) aus D265 §2 (Halbgewichtsenden), sofern die Blöcke die jeweilige Box kacheln
  und die Enden auf Blockgrenzen liegen.
- **Normierung (Korrektur zu Satz 14.1).** D265 braucht die Form Z = K·Σ_{Familien}Π z(γ) mit **exakt extensivem** log K (dort K = c₀^{N_p},
  Λ(K) = 0 durch 6V = (12V + 3V/L) − (6V + 3V/L)). Für den exakten Pushforward zerfällt log ρ (Möbius über Grobmengen X bezüglich ν_ref) in
  log ρ(c) = V_∅ + Σ_{X≠∅} V_X(c_X), mit V_∅ = E_{ν_ref}[log ρ]. Der Term V_∅ ist **nicht** pro Block: Er ist die freie Energie aller Feincluster,
  die kein Groblink-Integral berühren (die bedingte Feintheorie). Daher gilt
  **Λ_orig = Λ(V_∅) + Λ_coarse**,
  und Λ(V_∅) ≠ 0 im Allgemeinen. Die Behauptung in §14, (d) entfalle mit linker Seite 0, gilt nur unter der Zusatzannahme Λ(V_∅) = 0. Die ist falsch.
  ~~ELIMINATE H-OBL, θ, δ_s, T_Λ~~ (Korrektur 2026-12-18): Der verworfene Sektor kehrt als Λ(V_∅) zurück, als Polymere ohne Grobträger.
- **Anwendbarkeit von D265 §3 auf den Pushforward.** Matching-Lemma und Endklassen brauchen lokale, translationsinvariante Aktivitäten. Die Schrittkosten
  brauchen Haar-Verschwinden auf den integrierten Zeitlinks. Beides wird in 15.2 je Blockabbildung geprüft.

### 15.2 Schritt 2 für die Dezimationsabbildung (alle drei Strukturpflichten exakt BEWIESEN)
C_dec: Der Groblink ℓ (x → x+bμ̂) ist die Holonomie des geraden Feinpfades aus n = b/a Links. Die Pfade verschiedener Groblinks sind linkdisjunkt.
Jeder Feinpunkt mit genau einer nicht durch b teilbaren Koordinate liegt im Inneren genau eines Pfades.
- **Produkt-Haar:** Das Produkt von n unabhängigen Haar-Elementen ist Haar. Disjunkte Pfade geben ν_ref = ⊗_ℓ Haar exakt.
- **Exakte Aktivitäten:** Eichfixierung an den inneren Pfadpunkten (disjunkte Ketten, also ein Wald) setzt die Pfadlinks auf (1, …, 1, c_ℓ).
  Das ist exakt, weil S eichinvariant und Haar invariant ist. Dann gilt e^{−S} = c₀^{N_p}Σ_PΠ_{p∈P}f_p, und die Integration der freien Feinlinks
  faktorisiert über die Komponenten, die über freie Links zusammenhängen:
  ρ(c) = c₀^{N_p}Σ_{freilink-disjunkte Familien}Π_i w(P_i; c),  w(P; c) = ∫Π_{p∈P}f_p dU_frei(P).
  **Lokalität exakt** (w hängt nur von Links in P ab, translationsinvariant). **Haar-Verschwinden exakt** auf jedem integrierten Link, also auf den freien
  Links und auf den Groblinks c_ℓ (E_Haar f = 0). log K = N_p log c₀ ist extensiv, Λ(K) = 0. **Kombinatorik** = D265-Feinplakettenzählung (Δ = 20);
  festgelegte Pfadlinks verkleinern nur die Unverträglichkeit.
- **Präzises Versagen von Schritt 3 für C_dec.** Das Gas ist wörtlich das D265-Feingas mit teilweise fixierter Eichung. Die Aktivitätsschranke ist
  ε = sup|f_p| ≤ e^{β}−1 bei der Gitterkopplung β(a) → ∞. KP (ρ = 424eε ≤ 1/2) verlangt β ≤ 4.3·10⁻⁴, also Starkkopplung **auf der Gitterskala**:
  falsch auf der Trajektorie. Zudem: Die fixierten Zeit-Pfadlinks erzwingen kein Haar-Verschwinden, die Schrittkosten sinken auf κ je Grobschritt.
- **Resummation für C_dec scheitert an T186.** Fasst man alle Feincluster ohne Grobträger in V_∅ zusammen, ist die bedingte Feintheorie (gegeben die
  scharfen Holonomien) nach T184 §2 / T186 Satz 155 bis auf δ_a → 0 die volle Theorie (dν(x_e|F)/dHaar → 1). Also gilt Λ(V_∅) → Λ_orig: zirkulär.
  Strukturell: Geraden haben in 4D Kodimension 3; das Festlegen auf ihnen schränkt glatte Felder nicht ein. C_dec ist die scharfe Klasse
  (DO-NOT-RE-ATTACK T186). Ergebnis: Für C_dec sind die Strukturpflichten frei, aber KP ist unerreichbar.

### 15.3 Schritt 2/3 für mittelnde Abbildungen (T193-Quaternionmittel): die genau offenen Implikationen
Für ein räumlich mittelndes C (Pfadfamilien Γ_b, überlappend) gilt:
- (S1) ν_ref ist kein Produktmaß; die Haar-Aufhebung muss bezüglich ν_ref formuliert werden (Hoeffding-Zerlegung, §11.4). Offen: ν_ref ≪ ⊗Haar mit
  beschränkter Dichte. Entscheidbar über die Fourier-Koeffizienten von q_b; nicht bewiesen.
- (S2) Λ(V_∅) klein ⇐ bedingte Feintheorie (gegeben die Blockmittel) hat Clusterzerfall mit Rate ≳ c/b, gleichmäßig in a. In der Gauß-/Maxwell-Kontrolle
  folgt das aus T049/T046 (Aliasdispersion ω ≥ 2/b): Λ_Gauss(V_∅) ≲ L′²e^{−cL′}, a-unabhängig. Wechselwirkend ist das die euklidische Form von H-OBL
  (Kleinfeld: Bałaban-Fluktuationspropagatoren, EXTERN; Großfeld: OFFEN). **Hier liegt die frühere T_Λ/(d2)-Last, jetzt als Clusterzerfall der
  bedingten Feintheorie statt als Zustandsdichte.** Der Vorteil: Matching hebt den extensiven Anteil exakt auf, übrig bleiben nur zeitumlaufende Cluster.
- (S3) Grob-KP: Die Ein-Plaketten-Aktivität der Grobtheorie ist bis auf Mehrplakettenkorrekturen f_eff(c_P) ≈ Σ_{r≠0} d_r·(Charakter-Koeffizient der
  geblockten b×b-Schleife). KP mit ρ ≤ 1/2 verlangt ε_eff ≤ 1/(424e·2) ≈ 4.3·10⁻⁴. Für eine mittelnde Klasse heißt das: Die gemittelten b×b-Schleifen haben
  normierte Charaktermittel ≤ ~4·10⁻⁴ **und** die Korrelationen verschiedener Grobplaketten zerfallen. Das ist der mathematische Inhalt der D289-Äquivalenz:
  Flächengesetz für gemittelte Schleifen auf der Skala b mit σb² ≳ 8, plus Clusterzerfall. Für U(1) schwach gekoppelt falsch (Coulomb; Negativkontrolle (e)).
**Offen, genau benannt:** (S1), (S2) wechselwirkend, (S3). (S3) ist nichtabelsch und nichtperturbativ (Crossover, Barriere B1); kein Werkzeug im Korpus
oder in der gelesenen Literatur (D289, D291).

## §16 Pflichtenreduktion der Kette Theorem A ← O-1 (2026-12-19)

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4

### 16.1 Notwendigkeitsklassen (gelesen: `manuscript/YM-THEOREM-A-CONDITIONAL.md` §2, `formal/YM001/YM_TONN_TransferGap.lean`, READBACK-D287/D288)
- **Ursprüngliche Pflicht:** Theorem A (gleichmäßige Lücke im Kontinuumslimes).
- **Notwendige Zwischenpflicht:** nur O-1 (H2), der Einstieg in endlicher Skala. ~~Notwendigkeit in der Sache: … O-1 ist damit die Endlichskalenform des Ziels, keine Architekturpflicht.~~ [2026-12-19, Refuter **kill 0.80** für „Äquivalenz“: Bewiesen ist nur O-1 ⇒ für jede 7-Menge von Nicht-Grundzuständen min (λ/λ₀)^ℓ ≤ 1/8953; die Umkehrung braucht Lücke gleichmäßig in a und Volumen für A1–A4, Endlichvolumen- und Zustandsdichteschranken und ist OFFEN. Korrekt: O-1 ist eine hinreichende Endlichskalenbedingung; Notwendigkeit ist nicht bewiesen.] Ursprünglicher Text: O-1 ⇒ Flusssektoren schwer (D23.2/`FluxNecessity.lean`);
  umgekehrt liefert eine gleichmäßige Lücke mit gleichmäßiger Endlichvolumenkontrolle D₄(L) → 0, also O-1 für großes ℓ₀ (Volumenterme heben sich in
  16·L⁴ − (2L)⁴ exakt auf). O-1 ist damit die Endlichskalenform des Ziels, keine Architekturpflicht.
- **Standard/EXTERN, keine Dynamik:** (H1) Transferdarstellung (von Hand, D20), (H4)–(H7).
- **Nur Architektur (keine Pflicht von Theorem A):** (M1′)(a)–(e), H-OBL, T_Λ, KP-Kleinheit (b), D271-Budget, R_eff, Satz 13.x, §14/§15. Das sind Pflichten
  einzelner Angriffswege auf O-1. Ihr Scheitern widerlegt weder O-1 noch Theorem A.
- ~~**ELIMINIERT: B_UV.**~~ [2026-12-19, Refuter research 0.70: physikalisch ohne Herleitung; Ersatz siehe §17.3.] In Lean ist BUV ≥ 0 nur Schlupf (READBACK-D287 Z. 76: „only weakened away“; Wahl BUV = 0). B_UV entsteht nur, wenn (H5) aus der
  OpenAI-Konstruktion statt aus dem Wilson-Maß selbst bezogen wird (deren Stufe 0 ist kein Wilson-Maß, D291). Für Grenzpunkte der Wilson-Theorie
  (Teilfolgen, §3.2 des Manuskripts) ist B_UV = 0. Damit entfällt die Halbierung 1/160 → 1/320 in allen Budgets (D265, (M1′)(d), §13.2).

### 16.2 Satz 16.1 (Einstiegsschwelle 1/160 → 1/47)
**Aussage.** Unter (H1) gilt: rectDefect Z (A1 L₀) ≤ 1/47 ⇒ rectDefect Z (A1(2^{j₀}L₀)) ≤ 1/160 für ein j₀ ≤ 9. Die Lean-Kette (`YM_TONN_chain_seq`,
`uniform_physical_gap`, `theoremA_bounded`) läuft dann ab L₀′ = 2^{j₀}L₀ mit ℓ₀′ = 2^{j₀}ℓ₀. **O-1 darf mit 1/47 statt 1/160 gestellt werden (Faktor 3.4).**

**Beweis.**
1. In `YM_TONN_spectral_defect` und `YM_TONN_rect_step_seq` gehen 3/50 und 1/160 nur ein, um den Definitionsbereich (e^s−1)² < 2 von
   F(s) = −log(1−(e^s−1)²/2) und die Monotonie von F zu sichern. Satz 25 (2(S₂²−S₄) ≤ (S₁²−S₂)²) und die Vergleichsbox-Geometrie u_i ≤ s_i
   (`rectDefect_path…`) gelten ohne Kleinheit.
2. Also ist der wahre Defektvektor (x₁,…,x₄) je dyadischem Schritt komponentenweise durch die Majorante a = F(8x₁+4x₂+2x₃+x₄), b = F(8x₂+4x₃+2x₄+a),
   c = F(8x₃+4x₄+2a+b), d = F(8x₄+4a+2b+c) beschränkt, solange alle Argumente im Definitionsbereich bleiben. Die Majorante ist in allen Eingaben monoton.
3. Zertifizierte Rechnung `code/m1prime/s16_entry_threshold_cover.rs` (sha256 c246de2211727b2e…): Überdeckung des Gewichtssimplex {w ≥ 0, Σw ≤ δ}
   (w = (8x₁,4x₂,2x₃,x₄)) durch abgeschlossene Zellen der Kante δ/n; Iteration der Majorante ab der Maximalecke jeder Zelle, F nach außen aufgebläht
   (relativ 1e−9). Ergebnis: δ = 1/47, n = 300, alle 344 291 325 Zellen erreichen gewichtete Summe ≤ 1/160 nach höchstens 9 Schritten
   (δ = 1/50: höchstens 5 Schritte, δ = 1/75: höchstens 2).
4. Ab dort gilt die bestehende Kette unverändert. ∎

**Schärfe und Negativkontrolle.**
- Die Rastersuche über den Simplex (Startpunkte statt Zellen) findet die Schwelle der Majorante bei 1/46.84; jenseits davon gibt es divergierende Startvektoren.
- ~~Maxwell (lückenlos, mit Transferdarstellung) hat D ≥ 0.02192 = 1/45.6 (R13). … mit 3 % Abstand.~~ [2026-12-19, Korrektur: 0.02192 ist die
  Schranke für 1 − P einer Richtung (R13), nicht für D. Mit dirDefect = −log P ≥ 1 − P und Gewicht 8 der Würfelrichtung gilt für Maxwell
  D ≥ 8·0.02192 = 0.175 > 1/47.] Die Negativkontrolle besteht mit großem Abstand. Eine Aussage über die Optimalität der Schwelle 1/47 folgt daraus nicht.
  R12 (Gruppenblindheits-No-go) bleibt gültig.
- Empirisches Spektralmodell D141 (`solver/ym_d294_torelon/threshold.rs` mit Schwelle 1/47 statt 1/160): ℓ₀√σ sinkt von ≈ 3.16 auf ≈ 2.95 (EMPIRISCH).

~~**Status.** BEWIESEN von Hand plus zertifizierte Gleitkommarechnung … Refuter: ausstehend.~~ [2026-12-19: Haiku-Refuter **prototype, 0.55** (Cover reproduziert, 344 291 325 Zellen, Monotonie und Rundung geprüft, 400k Zufallsspektren ohne Verletzung). Nicht in Lean (`step_exact` fest auf 1/160), Gleitkomma außerhalb des Kernels. **Verbindliche Schwelle bleibt 1/160** (Owner 2026-12-19: keine weitere Schwellenoptimierung).]
Nicht in Lean (`YM_TONN_step_exact` ist auf 1/160 festgelegt; eine Lean-Fassung bräuchte F-Schranken auf [0, 0.88)).

**Reproduce.** `rustc -O code/m1prime/s16_entry_threshold_cover.rs -o /tmp/cover && /tmp/cover` (Toolchain ~/.cargo/bin/rustc; Laufzeit ≈ 3.5 min für n = 300).

### 16.3 Folge für das Per-Box-Ziel
Mit B_UV = 0 und δ = 1/47: D₄ ≤ 2Σw_k log(1+R⁰_k) < 2·15·max R⁰_k, also genügt **R⁰_k ≤ 1/1410 je Box** (vorher 1/4800). (M1′)(d) wird
|D₄^{Stufe 0} − D₄^{eff}| ≤ 1/47 − D₄^{eff}. O-1 selbst bleibt OFFEN: Die Reduktion ändert die Konstante, nicht die Art der Aussage (Endlichskalen-Confinement,
Flusssektoren mit ℓ₀E ≥ log(1/δ)-Ordnung).

## §17 Externe Lean-Zertifizierung (OpenAI-Konstruktion) gegen (H5): Abgleich und Brücke (2026-12-19)

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4

### 17.1 Die externe Aussage (Quelle gelesen, gebaut)
- Quelle: OpenAI-Einreichung vom 27.10.2026, im Prüfpaket der Yang–Mills-Gruppe, yang-mills-group/YM @319ecd5, `submissions/openai-20261028/`
  (Apache-2.0; Urheberschaft und Lizenzen dort in NOTICE/LICENSE/THIRD_PARTY). Nicht von YM-001.
- Gebaut auf diesem Rechner (2026-12-19): Lean v4.32.0 (elan), gepinnte Mathlib 81a5d257 aus dem Cache, `lake build WilsonPublic` erfolgreich.
- Definition (wörtlich, `submission/PublicWilson.lean:85`):
  `def Converges (volumeOrder : ℕ → ℕ) (unselected …) : Prop := ∀ n v (t : SeparatedTest n), (∀ᶠ k in atTop, C.suitable (volumeOrder k) t) ∧ ∃ row : ℕ → ℂ, (∀ p, C.suitable p t → Tendsto (fun N => C.smear N p v t) atTop (𝓝 (row p))) ∧ Tendsto (fun k => row (volumeOrder k)) atTop (𝓝 (∫ x, t x * unselected v x))`.
- Bewiesener Satz: `YMReview.Acceptance.combined_acceptance (g) (hg : g.IsSimple) (b) (hb : 0 < b) : CombinedAcceptance g hg b`; das Feld
  `Accepted.lattice.public_limit : (YangMills.wilsonFamily C).Converges o.per (fun v x => S.read x v)` und `finite_law`: das Gesetz bei (N,p) ist
  `wilsonLaw g (side N p) (beta N p)` (Wilson-Maß). Axiome laut Prüfpaket: nur propext, Classical.choice, Quot.sound.

### 17.2 Unsere Hypothese (H5) (wörtlich, `YM_TONN_TheoremAChain.lean`, `theoremA_allperiods`)
`(hconvN : ∀ F t p, Tendsto (fun N => T F t N p) atTop (𝓝 (row F t p))) (hconvp : ∀ F t, Tendsto (row F t) atTop (𝓝 (S F t)))`,
dazu in `hL53` eine in N und p gleichmäßige Konstante `B F t`.

**Genaue Unterschiede.** (i) extern: geglättete Momente (Testfunktion t mit Träger abseits der Diagonalen), unser T: Gitterkorrelator bei Zeit ⌊t/a⌋;
(ii) extern: Volumen nur längs `volumeOrder` (Teilfolge) und nur für geeignete (suitable) Volumina; unser hconvN: für alle p; (iii) extern: keine
gleichmäßige Momentschranke; unser hL53 verlangt sie.

### 17.3 Brücke (Lean, kompiliert in beiden Umgebungen, nur Standardaxiome)
Dateien `formal/YM001/YM_TONN_OpenAIBridge.lean`, `YM_TONN_OpenAIComposed.lean`, `YM_TONN_ExtLink.lean`, `YM_TONN_AcceptanceLink.lean`.
- `YM_TONN_ext_of_Converges`: `Converges` ⇒ `ExtConverges` je Wort und Testfunktion (gegen die echte externe Definition kompiliert).
- `YM_TONN_H5_of_ext`: Neuindizierung der Volumina über `volumeOrder` liefert hconvN (schließlich in k) und hconvp. **Behebt (ii).**
- `YM_TONN_iterated_bound(_re)`: Aus der iterierten Konvergenz folgt ∃B, ∀ᶠ k, ∀ᶠ N, |m N (vo k)| ≤ B. **Behebt (iii)**: die gleichmäßige
  Konstante B(F,t) in hL53 ist jetzt ein Satz, angewandt auf die Momentwörter von Lemma 5.3 (Zeiten t, ε, t, L−2t−ε; getrennte Punkte).
- `YM_TONN_H5_of_ext_shift`: verschwindet T_ex − smear in N, übernimmt T_ex die iterierte Grenze. **Reduziert (i)** auf `herr`.
- `YM_TONN_theoremA_ext`: Theorem A (alle Perioden, Rate log(32/15)/(2ℓ₀)) **ohne** hconvN, hconvp, die Konstante B und ohne B_UV. Mit
  `YM_TONN_ext_from_acceptance` wird `ExtConverges` aus dem bewiesenen `combined_acceptance` gewonnen (Build: siehe 17.5).
- **B_UV:** In `theoremA_ext` steht R3entry für das Wilson-Z bei der Kopplung der Konstruktion ohne B_UV; Konvergenz kommt aus der Konstruktion selbst,
  deren endliches Gesetz laut `finite_law` das Wilson-Maß ist. Existenz/Konvergenz brauchen also kein B_UV. (H6)/(H7) berühren B_UV nicht.

### 17.4 Was die Brücke nicht liefert (Hypothesen von `theoremA_ext`, je mit Status)
| Hypothese | Inhalt | Status |
|---|---|---|
| R3entry | O-1 für das Wilson-Z bei β = C.beta N p | OFFEN |
| TransferFamily, hfam | Transferdarstellung (H1) | von Hand (D20) |
| herr | T_ex − smear → 0 in N je Volumen | von Hand: Banach–Steinhaus auf D_K (Fréchet); nicht in Lean (Mathlib ohne Tonnelliertheit von D_K) |
| hc, hV, hL53fin | Spektralform von T_ex und Lemma 5.3 auf dem endlichen Gitter | von Hand (RECON D17/D20). Bei festem N sind Token Polynome in kompakten Variablen, also beschränkt; der Codex-Einwand (unbeschränktes F) betrifft den Kontinuums-, nicht den Gitterfall |
| hOS, hint, hD, hP | Laplace-Form, OS-Rekonstruktion, Spektralsatz | EXTERN Standard; `PhaseAndOS` liefert OS nur für die ausgewählte Spurfamilie |

### 17.5 O-1 (Haiku, Originalgrößen, `scratchpad/deps/o1_twist_derivation.md`)
- BEWIESEN: r_S = Z_S/Z = ⟨∏_{p∈S} e^{−β tr U_p}⟩; mit der Transferdarstellung 1 − r_k = 2·Tr(P_odd T^L)/Tr T^L. Also r_k → 1 ⇔ Gewicht des ungeraden
  Zentrumssektors → 0.
- Gescheitert: Jensen (r ≥ e^{−2βL²}, Verlust exponentiell in β·Fläche), Charakterpositivität/GKS (Koeffizienten von e^{−β tr U} alternieren),
  Satz 25 (verdrehte Gewichte nicht ≥ 0), Verdopplung (Twist faktorisiert nicht über Teilboxen). Jedes dieser Argumente gilt auch für U(1).
- **Erster gescheiterter Schritt:** obere Schranke für w_odd(L) bei festem ℓ, gleichmäßig in a. Grund: Alle unbedingten Ungleichungen zum
  Wilson-Maß geben die falsche Richtung oder sind gruppenblind (R12). O-1 bleibt OFFEN.

### 17.6 Refuter zur Brücke (Haiku, 2026-12-19): prototype, 0.55
- Bestätigt: `ExtConverges` gibt `Converges` je Wort/Testfunktion treu wieder (Quantoren, Grenzreihenfolge, Teilfolge); die `if`-Abschaltung
  ungeeigneter Volumina und `.re` sind korrekt; nichts Stärkeres als in `allperiods` wird verdeckt angenommen.
- Einwand 1 (~~behoben in 17.7~~ Korrektur 2026-12-19: nicht behoben; der gemeinsame Build wurde auf Owner-Anweisung abgebrochen, externe Ergebnisse werden referenziert, nicht nachgebaut): Die externe Konvergenz geht nur als Hypothese ein, nicht in einem gemeinsamen Build.
- **Einwand 2 (offen): Nichttrivialität.** Die Schlussfolgerung ν_F([0,m_*)) = 0 ist wahr, wenn ν_F = 0, also wenn die Grenzkorrelatoren der benutzten
  Wörter verschwinden. Der Satz schließt das nicht aus. Nötig ist ν_F ≠ 0 für mindestens ein F, d. h. ein nichtverschwindender zusammenhängender
  Zweipunktkorrelator der Tabelle S. Extern beweist die Konstruktion `Properties.nonfree` und einen positiven Gittertest (`TwoPointScale.MassLimit`);
  ob das für die hier benutzten Wörter s_F(0) > 0 liefert, ist nicht geprüft. Status: OFFEN, Prüfpunkt benannt.

### 17.8 Reuse-first-Suchprotokoll zu O-1 in Lean (2026-12-19, nur lesend, keine Klone/Builds)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
- Eigene Lean-Dateien (`formal/YM001`, 72): kein Satz mit Schluss rectDefect(Z_W) < 1/160 ohne gleichwertige Hypothese (`entry_of_spectral`, `T1ST_entry_of_traces`, `entry_M1/D271`, `rect_iterate` [Δ 0 ≤ 1/512], `exact_entry_of_histories`). Umkehrungen `entry_forces_spectral/interface`, `D265_inapplicable`.
- Externe OpenAI-Einreichung (vorhandene Kopie, 9487 Dateien): `partition` (`YM/Wilson/Law.lean:74`), `partition_eq` (`YM/RG/History.lean:242`), `FullVolume/Scalar.lean` (nur skalare Normierung → 0). Kein Satz zu 16 log Z(L) − log Z(2L), Purity, Lücke, Confinement.
- GitHub-Codesuche (gh api, Queries `YangMills`, `Wilson partition`, `massGap`, `mass_gap`, language:Lean): DeepMind `formal-papers-2026/arxiv/2609.34248` = 1+1D BKT/Thirring (nicht 4D YM); `formal-conjectures` ohne YangMills-Treffer; `scottnarmstrong/Frohlich-Spencer` FS82 Wilson-Flächengesetz nur kleines β; `zariuq/MeTTapedia` nur Spektraldefinitionen; `lluiseriksson/THE-ERIKSSON-PROGRAMME` Nat-Arithmetik mit 2 `sorry`. Übrige Treffer ohne Bezug.
- Reuse-Entscheidung: kein ADOPT/COMPOSE für O-1 möglich. O-1 bleibt die einzige offene Pflicht; (H5) extern geschlossen (§17.3).
- Nachtrag 2026-12-19, externe Masse-Sätze gelesen (review/TwoPointPhysicalObservable.lean, yang-mills-group/YM @319ecd5, EXTERN, nicht neu gebaut): `nonzero_unselected_two_point` (∃ Test t, Zweipunktlimes ≠ 0) und `MassLimit`/`constructed` (positiver Limes von |Korrelator|^{1/8}). Docstring wörtlich: „no intrinsic scale or spectral gap is asserted“. Reuse-Entscheidung: ADOPT als Referenz für die Nichttrivialität (§17.6 Einwand 2: ν_F ≠ 0 für das zentrierte Spurwort `center F`); Abgleich dieses Worts mit unseren Wörtern cw/mw noch nicht geprüft. Für O-1 kein Beitrag (keine Lücke, keine Spur-/Zustandssummenaussage).

### 17.7 Endsatz `YM_TONN_TheoremA` (2026-12-19): Kompilation und Axiom-Audit
- Umbenennung nur des Hauptsatzes `YM_TONN_theoremA_ext` → `YM_TONN_TheoremA` (Owner); Aussage, Hypothesen, Beweis unverändert; externe Attribution im Dateikopf erhalten.
- Frische Kompilation der gesamten Abhängigkeitskette aus den Quellen (Lean 4.35.0, Mathlib v4.35.0, /opt/lean-mathlib): WeightedGrover, ResidualCert, D271Budget, TransferGap, Continuum, TheoremAChain, OpenAIBridge, OpenAIComposed — alle rc=0, 0 sorry, 0 axiom-Deklarationen.
- `#print axioms YM_TONN_TheoremA`: [propext, Classical.choice, Quot.sound]; ebenso theoremA_allperiods, uniform_gap_spectral, chain_seq, H5_of_ext_shift, iterated_bound_re.
- Reproduce: `cd /opt/lean-mathlib; PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH; LEAN_PATH=$(lake env printenv LEAN_PATH):<out> lean --root=<repo>/formal -o <out>/YM001/<M>.olean <repo>/formal/YM001/<M>.lean` in obiger Reihenfolge; sha256 OpenAIComposed: 714db6a139635b5d.
- Echte Restprämissen des Endsatzes: R3entry (OFFEN); TransferFamily (von Hand, RECON-D20); hm0/hmom (extern bewiesen, Verknüpfung nur abstrakt über ExtConverges); herr, hL53fin (von Hand); hint/hOS/hD/hP (EXTERN Standard: Laplace, OS, Spektralsatz).

### 17.9 Formalisierung `TransferFamily` / `herr` in Lean: Bestandsaufnahme (2026-12-19, nur lesend)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
- Suchprotokoll (lokales Mathlib v4.35.0, `/opt/lean-mathlib/.lake/packages/mathlib/Mathlib`, grep):
  - vorhanden: Spektralsatz kompakt-selbstadjungiert (`Analysis/InnerProductSpace/Spectrum.lean`: `orthogonalComplement_iSup_eigenspaces_eq_bot`, `finite_dimensional_eigenspace`); Haar-Maß (`MeasureTheory/Measure/Haar/*`);
  - nicht vorhanden: Spurklasse/Spurnorm, Hilbert–Schmidt-Operatoren, Integraloperatoren auf L², Mercer-Satz (0 Treffer).
- Gebrauch in der Kette: `IsTransferFamily` braucht für alle ℓ ∈ ℕ, ℓ > 0 (auch ℓ = 1) Z(setSide i R ℓ) = ℓc + log Σ μ_n^ℓ mit μ unabhängig von ℓ. Z ist in allen Sätzen eine abstrakte Funktion Rect → ℝ.
- Was eine Entlastung inhaltlich braucht: (a) konkrete Definition des Wilson-Z auf periodischen Gitterboxen (Eichfelder, Produkt-Haar-Maß, Wirkung); (b) Transferfaktorisierung Z_ℓ = ∫ zyklische ℓ-fache Kernkette (Fubini, in Mathlib machbar); (c) Spuridentität ∫ K^{(ℓ)}(x,x) dx = Σ λ_n^ℓ. Für ℓ ≥ 2 genügt eine Hilbert–Schmidt/Parseval-Entwicklung; für ℓ = 1 wird Mercer gebraucht. Beides fehlt in Mathlib. Dazu (d) Eichprojektion (Gauß-Gesetz) auf den eichinvarianten Teilraum.
- Urteil (SPARI): TransferFamily = BLOCKED für eine vollständige Lean-Entlastung in einer Sitzung. Der fehlende Teil ist Mathlib-Infrastruktur, kein offenes mathematisches Problem; die Beweise von Hand (RECON-D20 / T143 Satz 24; Osterwalder–Seiler) bleiben gültig. Umfang: mehrwöchige Formalisierung.
- `herr`: m und Tex sind im Endsatz abstrakte Parameter. Eine Entlastung braucht die konkreten externen Glättungsdefinitionen, also den gemeinsamen Build mit dem externen Projekt. Dieser ist nicht freigegeben, daher BLOCKED.
- Keine Dateien in `formal/` geändert, keine Builds, keine Downloads.

### 17.10 Reuse-first für die Formalisierungslücken TransferFamily / herr (2026-12-19, nur lesend)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
Korrektur zu 17.9: Das Urteil „fehlt in Mathlib ⇒ BLOCKED“ war voreilig (Mathlib ist nicht die einzige Quelle). Neuer Befund:
- Durchsuchte lokale Lean-Korpora (grep, nur lesend): `/root/fruits/research/*` (RH-Mirror, PNP openai-math), `/opt/oai-subexp`, Scratchpad (`extbuild`, `sussman`), `/root/.graphify`, `/var/backups`. Suchbegriffe: mercer, traceclass, hilbertschmidt, transferMatrix, TransferOperator, integralOperator, partitionFunction/tracePW, BanachSteinhaus, massGap/spectralGap.
- **Treffer: Sussman et al., „YM4 Lean“** (`scratchpad/sussman/repo/YM4 Lean`, Remote github.com/ethanwsussman/Yang--Mills-LLM-experiment, Commit 3932084, 2026-11-20; Lean 4.33.1, Mathlib 0df444a; 12591 Dateien; 0 `axiom`; einziges `sorry` = absichtlicher Challenge-Platzhalter `Challenge.lean:262`; **keine Lizenzdatei ⇒ vorerst REFERENCE_ONLY**). Nur SU(2).
  1. `ChessboardTori.CyclicTraceFormula.Statement` (bewiesen: `TheStatementsProvedTogether/FromEquivalentFormsOfTheGibbsPropertyProof.lean:251`, `chessboard_cyclic_trace`). Gilt für den Torus mit fester Querschnittsfläche und m Schichten, **jedes m**: Schichtenintegral = zyklische Spur der Schichtkerne. Der Kern ist Hilbert–Schmidt mit ‖K‖_HS ≤ sup|Φ|, und adjoint K = K(reflectConj Φ); bei Φ ≡ 1 ist K selbstadjungiert. Für gerades m gilt zusätzlich Z = Spur (KK*)^{m/2} ≥ 0 (Gram, positiv). Das ist genau der Inhalt von TransferFamily (feste Querschnittsfläche, alle Längen). Importabschluss von `TraceFormulaProof`: 28 Dateien / 3865 Zeilen (ohne die als Statements übergebenen Hilfssätze).
  2. `TransferOperators.cubic_torus_partition_function_eq_trace` (`FromMultiplicationByAPolynomialOnPowersOfGProof.lean:120`): Z(Würfeltorus L) = tracePW(T^L), mit T = √K e^{-E} √K positiv. Gilt nur für Würfel, daher allein nicht ausreichend für TransferFamily.
- Minimale formale Integration für TransferFamily (SU(2)): (G1) Adapter: unser Z(R) := log der externen Rechteck-Torus-Zustandssumme, die Normierung geht in c ein; (G2) ein Lemma „Spur K^ℓ = Σ λ_n^ℓ für selbstadjungiertes HS-/Spurklasse-K“ (Mathlib-Spektralsatz für kompakte selbstadjungierte Operatoren + Tonelli-Vertauschung); (G3) μ ≥ 0, d. h. Positivität des Ein-Schicht-Kerns. Extern nur für gerade Längen (Gram) belegt; für ungerade ℓ bleibt Lüscher (EXTERN, von Hand). Voraussetzung für G1–G3 in Lean: Build des externen Projekts (eigene Toolchain 4.33.1). **Nicht freigegeben ⇒ ADOPT vorbereitet, Ausführung wartet auf Owner-Freigabe; Lizenzfrage offen.**
- herr: Banach–Steinhaus liegt extern nur für normierte Räume vor (`NormedSpaces/BanachSteinhausLinearAndMultilinear*`), Mathlib hat `banach_steinhaus` (Banachräume). Die Tonneliertheit von D_K (Fréchet) wurde nicht gefunden. m und Tex sind die externen OpenAI-Definitionen. Weiterhin BLOCKED durch den nicht freigegebenen gemeinsamen Build.
- R3entry, Reuse-Prüfung im selben Korpus, negativ: `ChessboardTori.TorusStretchBound` (Z gestreckt ≤ Z^j) liefert nur Defekt ≥ 0 (Vorzeichen, bekannt), keine obere Schranke < 1/160. `Lattice.BoxLaplacianSpectralGap` ist die skalare Laplace-Lücke (abelsch, versagt im Maxwell-Test). Kein Gap- oder Einstiegssatz. R3entry bleibt OFFEN.

### 17.11 TransferFamily und herr: Herleitung, Verträglichkeit, Lean-4.35-Integration (2026-12-19)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
Wiedergewonnene Handbeweise: TransferFamily = RECON-001 **D20** (`theory/YM-RECON-001-…md:906–936`, Refuter confirmed 0.82; T143 Satz 24); herr = LEDGER 2026-12-18 **K2** (Banach–Steinhaus, prototype 0.88) + **K1′** (Gittermoment = smear_N(g_N), prototype 0.82), beide zweitgeprüft. Nichts davon wieder geöffnet.

**TransferFamily, die drei Schritte (aus D20):**
- G1 (Transferidentität): Temporale Eichung in Richtung i auf allen Schichten bis auf eine; das Integral über die verbleibenden i-Links ist die Eichprojektion P. Ergebnis: Z_W(setSide i R ℓ) = Tr (P T₀)^ℓ = Tr T^ℓ mit T₀ = M^{1/2}(⊗K_w)M^{1/2} und T = P T₀ P. Das gilt für jedes ℓ ∈ ℕ, ℓ ≥ 1, also auch für ungerade ℓ. Die Normierung (Haar-Normierung pro Link, e^{−β} pro Plakette) ist extensiv pro Schicht und geht in c ein; mit normierter Haar-Wahrscheinlichkeit und Z = log Z_W ist c = 0.
- G2 (Spur = Eigenwertsumme): T ≥ 0 und Spurklasse ⇒ kompakt und selbstadjungiert ⇒ Hilbertbasis aus Eigenvektoren mit μ_n ≥ 0, Σμ_n = Tr T < ∞, und Tr T^ℓ = Σ μ_n^ℓ in jeder Hilbertbasis (Parseval zweimal + Tonelli, nur μ ≥ 0 nötig, keine Wurzel). **Lean: bewiesen.**
- G3 (Positivität, Ordnung, Summierbarkeit): μ ≥ 0 nach D20.1/D20.2 (Charakterkoeffizienten c_ρ ≥ 0, Peter–Weyl, β ≥ 0). μ_0 > 0, weil Tr T = e^{−c}Z_W > 0. Das Maximum wird angenommen und an Stelle 0 umindiziert. Σμ^ℓ < ∞ folgt aus Σμ < ∞. **Lean: bewiesen.**

**Verträglichkeit mit der externen Spurformel** (Sussman „YM4 Lean“, Commit 3932084; nur gelesen, nichts kopiert):

| Punkt | extern | D20 / unsere Definition | Urteil |
|---|---|---|---|
| Gruppe, Wirkung | SU(2), `plaquetteCost = 1 − ½ Re tr U_p`, Gewicht `exp(−β·Σ)`, β > 0 (`WilsonGibbsMeasure.lean:17–22`) | w = e^{−β(1−Re χ/(n+1))}, n+1 = 2, β ≥ 0 | identisch für SU(2) |
| Maß, Normierung | Produkt-Haar-Maß, `partitionFunction` = ∫ Gewicht | Haar normiert, Konstanten extensiv | über c verträglich |
| Längen | m Schichten zu je r = `ratioNat` ≥ 2 Gitterlagen, m ≥ 2 (`TransferPicture.lean`) | jedes ℓ ≥ 1 | extern nur ℓ ∈ r·ℕ_{≥2}; dort K_Schicht = T^r, also Tr K^m = Tr T^{rm}, kein Widerspruch. Ungerade ℓ und ℓ ∉ rℕ: nur D20 (von Hand) |
| Positivität | Spur ≥ 0 nur für gerades m (Gram KK*); K selbstadjungiert (`adjointKernel K = K(reflectConj Φ)`, Φ ≡ 1) | T ≥ 0 für jedes ℓ (D20.2) | D20 liefert mehr; extern bestätigt den Fall ℓ ∈ 2rℕ |
| Eichinvarianz | Axialfelder (Site-Variablen) werden mitintegriert = Eichmittel | P = Integral über die verbleibenden i-Links | dieselbe Projektion |
| Querschnitt | jede Querseite ≥ 2 Zellen ≥ 4 Gitterlagen | jede `PosNatRect` | extern Teilfamilie, D20 vollständig |

Fazit: Die externe Formel ist ein formales Zertifikat der Transferidentität G1 für SU(2) auf der Teilfamilie ℓ ∈ rℕ_{≥2} mit Querseiten ≥ 2r. Den vollen Umfang (alle ℓ, jedes kompakte G, ungerade Längen) deckt der Handbeweis D20 ab. Keine Unverträglichkeit gefunden.

**herr (K2/K1′):** Tex = smear_N(g_N) mit g_N = θf ⊗ τ_{t_N} f, t_N = a_N⌊t/a_N⌋ (definitorisch, `smear` multilinear); m = smear_N(g); smear_N konvergiert punktweise auf D_K (extern `Converges`), ist also punktweise beschränkt; Banach–Steinhaus auf D_K ⇒ gleichstetig; g_N → g in D_K (δ_N < a_N → 0, gemeinsames kompaktes K ⊂ `separated`) ⇒ Tex − m → 0.

**Lean 4.35 (eigener Code, keine externen Builds, nichts Fremdes kopiert):**
- `formal/YM001/YM_TONN_TransferTrace.lean` (142 Zeilen, sha256 747cf23f…): `YM_TONN_trace_pow_eq` (G2), `YM_TONN_summable_pow`, `YM_TONN_exists_max`, `YM_TONN_isTransferFamily_of_trace` (Transferidentität ⇒ `IsTransferFamily`). `#print axioms`: [propext, Classical.choice, Quot.sound].
- `formal/YM001/YM_TONN_HerrCore.lean`: `YM_TONN_tendsto_sub_of_barrelled` (aus Mathlibs `WithSeminorms.banach_steinhaus` für tonnelierte Räume) und `YM_TONN_herr_of_smear` (herr genau in der Form von `YM_TONN_TheoremA`). Axiome wie oben.
- Kompiliert gegen die vorhandenen olean-Dateien (Scratchpad `final/olean`, Ausgabe `scratchpad/tt/olean`). `YM_TONN_TheoremA` ist unverändert.
- Verbleibende formale Eingaben, jede ein einzelner, benannter Satz: (i) G1 für ein konkret definiertes Wilson-Z, Handbeweis D20; die konkrete Gitterdefinition wäre neue Infrastruktur, deshalb nicht begonnen. (ii) Existenz der Eigenhilbertbasis zu T, Spektralsatz für kompakte selbstadjungierte Operatoren; Mathlib hat `orthogonalComplement_iSup_eigenspaces_eq_bot`, die Zusammensetzung zur `HilbertBasis` fehlt. (iii) Für herr die Instanz `BarrelledSpace ℝ 𝓓_K`: Mathlib hat `𝓓^{n}_{K}` mit Topologie und `BaireSpace.instBarrelledSpace`, es fehlt die Vollständigkeit von 𝓓_K. (iv) Die Gleichsetzungen Tex/m = smear: definitorisch, brauchen aber die externen Definitionen.

**R3entry (dieselbe Runde):** In Transferform gilt rectDefect = log((Σμ^ℓ)²/Σμ^{2ℓ}) = −log P_ℓ (Reinheit). Mit Satz 25 (Quadrierungslemma) ist ε < 1/2 der Fixpunkt der Verdopplung: Reinheit > 1/2 auf einer Skala genügt für den Einstieg. Das ist das bekannte R3-Kriterium, also eine Umformulierung und kein neuer Mechanismus. Die externen Chessboard-Schranken (`TorusStretchBound`) begrenzen Z(gestreckt) nur nach oben, d. h. sie liefern Defekt ≥ 0 und damit die falsche Richtung. R3entry bleibt OFFEN; kein neuer, von den DO-NOT-RE-ATTACK-Einträgen verschiedener Ansatz gefunden.

**Nachtrag 17.11 (2026-12-19):** Die Eingabe (ii) ist jetzt in Lean bewiesen. In `YM_TONN_TransferTrace.lean` (306 Zeilen, sha256 fd1e4f6b02a9b36b…; ersetzt den Stand 747cf23f…) stehen zusätzlich:
- `YM_TONN_exists_eigenbasis`: Hilbertbasis aus Eigenvektoren mit reellen Eigenwerten für kompaktes symmetrisches T. Aufgebaut aus Mathlibs `orthogonalComplement_iSup_eigenspaces_eq_bot`, `orthonormal_sigma_orthonormal` und `HilbertBasis.mkOfOrthogonalEqBot`.
- `YM_TONN_summable_of_trace`: endliche Diagonalsumme in einer Basis ⇒ Σμ < ∞.
- `YM_TONN_reindex_nat`: Umindizierung auf ℕ über den abzählbaren Träger.
- `YM_TONN_isTransferFamily_of_spectrum`.
- **`YM_TONN_isTransferFamily_of_D20`**: T kompakt, symmetrisch, ≥ 0, Σ_j⟨e_j,Te_j⟩ < ∞ und > 0, und Z(setSide i R ℓ) = ℓc + log Σ_j⟨e_j,T^ℓe_j⟩ für alle ℓ ≥ 1 ⇒ ∃ μ, `IsTransferFamily Z i R μ c`.
Axiome: [propext, Classical.choice, Quot.sound]. `HerrCore` sha256 9086c241bf305d53….
Damit ist an `TransferFamily` formal nur noch G1 offen: die Transferidentität für ein konkret definiertes Wilson-Z mit der Operatorkonstruktion T = P M^{1/2}(⊗K_w)M^{1/2} P aus D20. Ihre Eigenschaften (Spurklasse ⇒ kompakt, ≥ 0) sind in D20 von Hand bewiesen.

### 17.12 Formale Integration, Stand 2026-12-19 (Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4)

**Neu bewiesen (Lean 4.35 / Mathlib v4.35.0, kein sorry, Axiome nur propext, Classical.choice, Quot.sound):**
- `formal/YM001/YM_TONN_DKBarrelled.lean`: 𝓓_K(E,F) ist vollständig (Bild der Strukturabbildung ist abgeschlossen; gleichmäßige Grenzwerte iterierter Ableitungen über `hasFDerivAt_of_tendstoUniformly`), die Uniformität ist abzählbar erzeugt, also vollständig pseudometrisierbar, Baire und **tonneliert** (`YM_TONN_barrelledSpace`). Damit ist K2-Eingabe (Banach–Steinhaus auf 𝓓_K) formal erledigt.
- `formal/YM001/YM_TONN_HerrDK.lean`: `YM_TONN_herr_DK` = `YM_TONN_herr_of_smear` auf 𝓓_K(V,ℝ) spezialisiert.
- Frische Gesamtkompilierung der Kette WeightedGrover → ResidualCert → D271Budget → TransferGap → Continuum → TheoremAChain → OpenAIBridge → OpenAIComposed sowie TransferTrace, HerrCore, DKBarrelled, HerrDK: alle rc=0, 0 Fehler, kein sorry/admit/axiom im Quelltext. `#print axioms YM001.YM_TONN_OpenAIComposed.YM_TONN_TheoremA` = [propext, Classical.choice, Quot.sound].

**`YM_TONN_TheoremA` unverändert (Aussage und Prämissen).** Begründung: Die neuen Sätze würden die Prämissen TransferFamily und herr nur durch andere Prämissen ersetzen (D20-Operatorhypothesen + hZ bzw. hTex/hm/hb/hg). Das wäre eine Verschiebung, keine Entlastung, und ist ausdrücklich untersagt.

**Weiterhin offene Prämissen von TheoremA (genau benannt):**
1. TransferFamily: G1 = Identifikation der konkreten Wilson-Zustandssumme Z mit Σ_j⟨e_j,T^ℓ e_j⟩ (bis auf ℓ·c). In TheoremA ist Z ein abstrakter Parameter. Es fehlen in Lean: Gitter-Eichfelder auf periodischen 4D-Boxen mit Haar-Produktmaß, L²-Integraloperator mit stetigem Kern, Kompaktheit/Positivität/Spurklasse dieses Operators, Transferfaktorisierung des Wilson-Integrals. Operatorseite (alles nach G1) ist mit `YM_TONN_isTransferFamily_of_D20` + `YM_TONN_exists_eigenbasis` bewiesen.
2. herr: hTex/hm (definitorische Identifikation mit dem externen Smearing) und hb (punktweise Beschränktheit = externes `Converges`). In TheoremA sind Tex, m abstrakt; die Identifikation braucht die externen Definitionen (gemeinsamer Build nicht autorisiert). Banach–Steinhaus-Teil inkl. Tonneliertheit: bewiesen.
3. R3entry (O-1): offen, kein neuer, von den DO-NOT-RE-ATTACK-Listen verschiedener Mechanismus gefunden.
4. Übrige formale Eingaben unverändert: hm0/hmom-Verknüpfung, hL53fin, hint/hOS/hD/hP.

Status: **Theorem A ist bedingt bewiesen** (R3entry ∧ TransferFamily ∧ herr ∧ 4. ⇒ Theorem A), nicht unbedingt.

Reproduce: `cd /opt/lean-mathlib; PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH; LEAN_PATH=$(lake env printenv LEAN_PATH):<out>`; pro Modul `lean --root=formal -o <out>/YM001/<M>.olean formal/YM001/<M>.lean` in obiger Reihenfolge; danach `#print axioms YM001.YM_TONN_OpenAIComposed.YM_TONN_TheoremA`.

### 17.13 TransferFamily: konkrete D20-Formalisierung, Zwischenstand 2026-12-19 (Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4)

Route (neu, ohne Mercer und Peter–Weyl): Wilson-Gewicht exp(β Re tr(X Y⁻¹)) = exp(β⟨ι X, ι Y⟩_ℝ) hat die explizite Merkmalsentwicklung Σ_α φ_α(ιX) φ_α(ιY) (Exponentialreihe des reellen Skalarprodukts). Nach Eichmittelung über die zeitartigen Links: Transferkern K(u,u') = Σ_α ψ_α(u) ψ_α(u'). Transferoperator T = Σ_α ⟪ψ_α,·⟫ψ_α auf L²(ν).

In Lean 4.35 bewiesen (kein sorry, Axiome nur propext/Classical.choice/Quot.sound), `formal/YM001/`:
- `YM_TONN_GramTransfer.lean`: T kompakt, symmetrisch, positiv; Spur von T^(k+1) in jeder Hilbertbasis = Σ_α ⟪v_α, T^k v_α⟫; Gram-Rekursion.
- `YM_TONN_CyclicKernel.lean`: ∫ Π_{t:Fin ℓ} K(x_t,x_{t+1}) dν^ℓ = Σ_a Π_t G(a_t,a_{t+1}) (Fubini über ℓ Zeitschichten).
- `YM_TONN_GramChain.lean`: Gram-Zyklensumme = Σ_α ⟪v_α, T^k v_α⟫.
- `YM_TONN_D20Kernel.lean`: `YM_TONN_isTransferFamily_of_kernel`: aus Z(setSide i R ℓ) = ℓc + log ∫ Π K(x_t,x_{t+1}) für alle ℓ ≥ 1 folgt IsTransferFamily (alle Längen, auch ungerade).
- `YM_TONN_ExpFeature.lean`: exp(β Σ p_j q_j) = Σ_α φ_α(p) φ_α(q), absolut konvergent, mit Schranken.

Noch offen für TransferFamily: (C2) Eichmittelung (Haar-Invarianz) → symmetrische Merkmale ψ_α; (C3) Gitterdefinition der Wilson-Zustandssumme und Schichtzerlegung in Richtung i: Z = ∫ Π_t K(u_t,u_{t+1}); dann Instanz von TheoremA mit konkretem Z ohne Prämisse TransferFamily.

### 17.14 Nachtrag (2026-12-19): Wilson-Gitter und Transferfaktorisierung
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
Bewiesen (kein sorry, nur Standardaxiome):
- `YM_TONN_GaugeAverage.lean`: Eichmittelung, K(u,u') = ∫ k₀(u, w•u') dη = Σ_α ψ_α(u)ψ_α(u').
- `YM_TONN_SliceFubini.lean`: Currying maßerhaltend für Produktmaße; zeitartige Links schichtweise ausintegriert.
- `YM_TONN_WilsonLattice.lean`: periodisches 4D-Gitter, Wilson-Wirkung S = ½Σ_x Σ_{μ≠ν} rt(U_p); S = Σ_t F(y_t,y_{t+1}) in jeder Richtung i; F = A + B.
- `YM_TONN_WilsonSlice.lean`: `YM_TONN_wilson_transfer`: ∫ exp(βS) = ∫ Π_t [exp(βA'(u_t)) ∫ exp(βB'(u_t,w,u_{t+1})) dw].
Offen für TransferFamily (konkretes Z): (i) rt = Re tr ρ, ρ unitär ⇒ B' = ⟨ι(w•u'), ι u⟩ und Eichinvarianz; (ii) ℓ-unabhängiger Schichtraum (Fin.cast); (iii) Wilson-Z auf Rect, Positivität, Anwendung `YM_TONN_isTransferFamily_of_kernel`.

### 17.15 Nachtrag (2026-12-19): TransferFamily für die konkrete Wilson-Zustandssumme BEWIESEN (Lean 4)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
Neu (formal/YM001, kein sorry, Axiome nur propext/Classical.choice/Quot.sound):
- `YM_TONN_WilsonGauge.lean`: Eichwirkung der zeitartigen Links; A' eichinvariant; B'(u,w,u') = ⟨Ι(w•u'), Ι u⟩.
- `YM_TONN_WilsonKernel.lean`: `YM_TONN_wilson_cyclic`: ∫ exp(βS) = ∫ Π_t K(u_t,u_{t+1}), K = Σ_α ψ_α ψ_α (Eichmittel der Merkmale e^{βA'/2}·feat_α).
- `YM_TONN_WilsonTransport.lean`: Kern unabhängig von der Zeitausdehnung (`YM_TONN_wilson_cyclic_transport`).
- `YM_TONN_WilsonZ.lean`: `WilsonZ η rt β : Rect → ℝ` (log der Wilson-Zustandssumme), **`YM_TONN_transferFamily_wilson`: TransferFamily (WilsonZ η rt β)** für β ≥ 0, jede Gruppe mit IsRep; `YM_TONN_TheoremA_Wilson` = TheoremA (unverändert, sha 714db6a1…) bei Z := WilsonZ, Prämissen TransferFamily und hfam entfallen (Zusatz nur hnpos: Gitterseiten n N k > 0).
- `YM_TONN_WilsonRep.lean`: rt = Re tr ρ jeder unitären Darstellung erfüllt IsRep.
- `YM_TONN_WilsonSUN.lean`: SU(N) kompakt, normiertes Haar-Maß; **`YM_TONN_transferFamily_SU`**.
Status: Prämisse TransferFamily (D20) = BEWIESEN für Wilson-SU(N). Weiter offen in TheoremA_Wilson: R3entry (Defekt < 1/160, eigentliche Lücke), herr, hm0/hmom (extern OpenAI), hL53fin, hint/hOS/hD/hP.

### 17.16 Nachtrag (2026-12-19): herr formal reduziert, TheoremA-Instanz ohne TransferFamily/hfam/herr
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
- `YM_TONN_DKShift.lean`: `YM_TONN_tendsto_shiftD` — Translate f(·−δ_N) → f in 𝓓_K für δ_N → 0 (Mittelwertsatz auf allen Ableitungen) = Eingabe hg.
- `YM_TONN_HerrShift.lean`: Gitter-Zeitrest rem = t − a⌊t/a⌋ ∈ [0,a] → 0; `YM_TONN_herr_shift`: herr für Tex := φ_N(g(·−rem·v₀)), m := φ_N(g) aus punktweiser Konvergenz hconv der Schmierfunktionale auf 𝓓_K (hb daraus; hTex/hm definitorisch).
- `YM_TONN_WilsonHerr.lean`: `YM_TONN_TheoremA_WilsonHerr` = TheoremA (unverändert) mit Z := WilsonZ, Tex/m wie oben. Prämissen TransferFamily, hfam, herr entfallen; neue Eingabe hconv (Erweiterung der externen OpenAI-Konvergenzklausel von separierten auf alle Testfunktionen in 𝓓_K; EXTERN, nicht selbst bewiesen).
Ehrlicher Stand der Prämissen von TheoremA_WilsonHerr: R3entry OFFEN (eigentliche Lücke: Defekt < 1/160 der Wilson-Zustandssumme); hconv, hm0, hmom EXTERN (OpenAI-Konvergenz); hL53fin BEDINGT (Handbeweis RECON D17, formal nicht, da φ abstrakt); hint/hOS/hD/hP EXTERN (OS-Rekonstruktion/Spektralsatz, T130/T188). Kein unbedingter Theorem-A-Beweis.

### 17.17 Nachtrag (2026-12-19): hconv korrigiert, mit hm0 zu einer externen Klausel vereinigt
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
- Korrektur: hconv auf beliebigem 𝓓_K ist für die echte Theorie i. A. FALSCH (Divergenz an zusammenfallenden Punkten). Richtig: K im separierten Bereich wählen.
- `YM_TONN_WilsonExt.lean`: `YM_TONN_TheoremA_WilsonExt`: eine Prämisse hext (OpenAI-Klausel für jede Testfunktion in 𝓓_K, Grenzwert S F t x) ersetzt hconv und hm0; feste, volumenunabhängige Testfunktion g. Standardaxiome, kein sorry.
- R3entry: unverändert OFFEN. Formal bekannt (`YM_TONN_entry_forces_spectral`): R3entry ⇒ A₁ ≤ 1/1279, d. h. Massenlücke des Wilson-Transferoperators auf fester physikalischer Skala; hinreichend (`YM_TONN_entry_of_spectral`): A_k ≤ 1e-4, B_UV ≤ 1/320. Keine Herleitung für die wechselwirkende Theorie vorhanden.

### 17.18 hL53fin: Wiederverwendung statt Neubau (2026-12-19)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Suchprotokoll (reuse-first, 2026-12-19): `grep -n "lemma53\|L53\|hL53"` über `formal/YM001`.
Treffer und Entscheidung:
- `YM_TONN_FinalChain.YM_TONN_lemma53b` (abstrakte Ungleichung |C−V| ≤ zC+√(zZM)): nicht nötig, s. u.
- `YM_TONN_TheoremAChain.YM_TONN_theoremA_bounded` (Teil VII, D288): leitet `hL53` für beschränkte
  Observablen bereits in Lean her (`half_period_thermal`, `bounded_connected_close`). **ADOPT.**
- `YM_TONN_WilsonZ` (D20 formal, `specMu`/`specC`): **COMPOSE.**
Ergebnis: `YM_TONN_WilsonBounded.YM_TONN_TheoremA_WilsonBounded` — Z := WilsonZ; TransferFamily, hfam
und hL53 entlastet; BUV = 0; Axiome [propext, Classical.choice, Quot.sound], kein sorry.
Offen bleiben (ehrlich): R3entry (endliche-Skala-Lücke), hT (Spektralform des Wilson-Korrelators,
D20 für Korrelatoren; in Lean sind T, am, dg frei — die Identifikation mit ⟨O(U_0)O(U_τ)⟩ ist
nicht formalisiert), hhalf, hconvN/hconvp, hint/hOS/hD/hP. Kein unbedingter Theorem A.

### 17.19 Finale Komposition: Abhängigkeiten jeder Restprämisse (2026-12-19)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Suchprotokoll (2026-12-19, `formal/YM001`, 96 Dateien): Inhaltssuche `laplace|bernstein|completely monoton|helly|prokhorov`
(Treffer Continuum `laplace_gap` = Verbraucher von hOS, kein Erzeuger; Reconstruction = T084/T087, nicht OS),
`correlat|insert|matrix element|two-point` (nur Verbraucher von hT, keine Herleitung), Transferdateien
(CyclicKernel, GramTransfer, GramChain, D20Kernel, TransferTrace: Spuren nur ohne Einsetzung),
`entry_of_spectral|entry_forces_spectral|maxwell_excludes|T1ST_*` (Eintrittsbeziehungen).

| Prämisse | Status | Abhängigkeit / Beleg |
|---|---|---|
| TransferFamily, hfam | ENTLASTET (Lean) | `WilsonZ.YM_TONN_transferFamily_wilson`, `spec_isTransferFamily` |
| hL53 | ENTLASTET (Lean) | ADOPT `theoremA_bounded` (beschränkte Observablen) |
| BUV | ENTLASTET | = 0: Z ist das konkrete Wilson-log Z, kein UV-Ersatz |
| j, Λ, hΛ, hΛinf, hhalf | ENTLASTET (Lean) | konkrete Wahl j = clog₂⌈p/(a·L0)⌉, `hhalf_jSc`, `hΛ_jSc` |
| hT | OFFEN, formalisierbar | D20 für Korrelatoren; Bausteine vorhanden, Spur mit Einsetzung fehlt |
| hconvN, hconvp | EXTERN | Kontinuums-/Volumenlimes (OpenAI X1 `Converges`) |
| hint, hOS, hD, hP | EXTERN | OS-Rekonstruktion; Korpus enthält nur die Verbraucher |
| R3entry | OFFEN (Kern) | = O-1 = T1; R′ ⇒ T1 ⇒ A₁ ≤ 1/1279; `maxwell_excludes` |

Ehrlichkeitsprüfung (Vakuität): T, am, dg sind im Satz frei; ohne hT-Instanz ist der Satz inhaltlich
„R3entry ⇒ Lücke im Wilson-Transferspektrum `specMu`, übertragen auf jede beschränkte Spektraldatenfamilie“.
Kein unbedingter Theorem A.

### 17.20 hT entlastet; Konvergenz/OS eingeordnet (2026-12-19) (Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4)

**hT (BEWIESEN, Lean).** `YM_TONN_WilsonHT.YM_TONN_TheoremA_WilsonHT`: T, am, dg, μ sind durch den echten verbundenen Wilson-Korrelator `Wcorr`, die Einsetzungsmatrixelemente ⟨e_m, O e_n⟩² und das reindizierte Transferspektrum MU ersetzt. Kette: `wilson_cyclic_transport_ins` (Gitter → Kern mit Einsetzungen) → `two_point`/`one_point` (Spur mit Einsetzung über `exists_eigenbasis`) → `tsum_MU_AM` (Reindex, Top-Eigenwert auf Index 0) → `theoremA_bounded_half`. Spektralidentifikation: `MU_eq_specMu` (bis auf Skala e^{ℓc} und Permutation; mehr ist nicht möglich, weil `specMu` per Classical.choose definiert ist). Korrektur: hT in der Form von `theoremA_bounded` (alle τ) ist für den periodischen Korrelator falsch, sobald τ die halbe Periode übersteigt; benutzt wird es dort nur unter hhalf → `theoremA_bounded_half`.

**Suchlog Konvergenz/OS (2026-12-19).** Mathlib v4.35: Prokhorov (`isCompact_closure_of_isTightMeasureSet`, `isCompact_setOfPred_finiteMeasure_le_of_compactSpace`), Portmanteau, Lévy–Prokhorov vorhanden; *nicht* vorhanden: CompletelyMonotone, Bernstein–Widder, Laplace-Transformation (nur Bernstein-Polynome, `Analysis/SpecialFunctions/Bernstein.lean`). Eigenes Korpus `formal/YM001`: keine Treffer außer Kopfzeilen-Zitaten. Extern yang-mills-group/YM @319ecd5 (Lean 4.32): `TraceExtension/LaplaceLimit.laplace_compact` (Laplace-Stetigkeitssatz, setzt das Grenzmaß ν voraus: REFERENCE_ONLY, entlastet hOS nicht); `ChallengeSpec.Reconstructed` (OS-Zielstruktur, kein Beweis).

| Prämisse | Einordnung | Begründung |
|---|---|---|
| hconvN, hconvp | OFFEN (Clay-Kern) | Existenz des Limes entlang der gegebenen Folge; Teilfolge oder limsup würde den Zielsatz umdefinieren |
| hint, hOS | ~~Formalisierungslücke~~ + Straffheitsbedingung | ~~Bernstein–Widder/Helly etabliert, nicht in Mathlib;~~ (korrigiert §17.21: Helly ist Mathlib-Prokhorov, Bernstein–Widder unnötig); bei t = 0 zusätzlich Straffheit (S rechtsstetig in 0) nötig, aus vorhandenen Sätzen nicht ableitbar; setzt hconv voraus |
| hD, hP | EXTERN (OS-Rekonstruktion) | etabliert unter den OS-Axiomen des Limes, die selbst den Limes voraussetzen; in keiner Lean-Bibliothek |
| R3entry | OFFEN (= O-1 = T1) | unverändert |

Ergebnis: keine weitere Prämisse ist ohne neue Annahmen intern entlastbar. Der Gitterkorrelator ist für τ ≤ halbe Periode wegen der wachsenden Faktoren r_k^{L−τ} keine Mischung abklingender Exponentiale; Vollmonotonie entsteht erst nach dem Limes p → ∞. Damit hängt hOS an hconvp.

### 17.21 Kontinuumslimes, Straffheit, Rekonstruktion, R3entry-Audit (2026-12-19) (Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4)

**Suchlog (reuse-first, 2026-12-19).** Eigenes Korpus: T130 (externe Konstruktion: Teilfolge der Volumina, keine Eindeutigkeit, keine Lücke), T188 (Satz 166 BEDINGT(E1′); O1/O2 offen; Korrektur t ≤ L_p/2), RECON-001:839 („Infinite-volume limit BEWIESEN subsequentially; uniqueness absent“), E1′-Audit (∀p ∃q, keine Eindeutigkeit); Lean `formal/YM001`: Deklarationsnamen mit moment/tight/cauchy/unique/consisten/compat/equicont/subseq/limit → nur `torus_vacuum_compat`, `iterated_limit_le/nonneg`, `moment_square_ineq` (keine Moment-, Straffheits- oder Eindeutigkeitssätze). `YM_TONN_TheoremA` benutzt bereits eine Volumen-Teilfolge `vo` (`ExtConverges`, volle Konvergenz in N je Volumen). Extern yang-mills-group/YM @319ecd5: `LaplaceLimit.laplace_compact` (setzt ν voraus), `ChallengeSpec.Reconstructed` (Spezifikation). Mathlib: Prokhorov auf kompaktem Raum vorhanden; kein Bernstein–Widder.

**1. Volle Folge.** Kompaktheit: |Wcorr| ≤ 2Mo² ⇒ Bolzano–Weierstraß je (F,t,p); für t ≥ t₀ > 0 gleichgradige Stetigkeit aus der Spektraldarstellung (|S_N(t) − S_N(s)| ≤ |t−s|·Masse/(e t₀) + O(a)); bei t → 0 nicht. Eindeutigkeit der Häufungspunkte: im Korpus nirgends bewiesen; externe Konstruktion behauptet sie ausdrücklich nicht. Volumenrichtung: Teilfolgen werden durch Umindizieren von p in `YM_TONN_TheoremA_WilsonHT` absorbiert (L0, β, O beliebig in p), bis auf Anpassung der dyadischen Box 2^{j+1}L0 an die externen Perioden (T188). Irreduzibel: **Eindeutigkeit des Kontinuumslimes N → ∞ bei festem physikalischem Volumen** für die gegebene Familie.

**2. Momentenschranke.** sup_N ∫E dν_N < ∞ folgt nicht: D17/D20 (und R3entry ⇒ Lücke) begrenzen r_k = μ_k/μ_0 nach oben, d. h. sie kontrollieren niedrige Energien; ∫E dν kontrolliert hohe Energien. Gegenbeispiel-Skizze (Hand, nicht Lean): β fest, O eine Funktion einer Plakette in Gittereinheiten ⇒ ∫E dν_N = a_N⁻¹ Σ_l AM_{0l}(−log r_l) und Σ_l AM_{0l}(−log r_l) = −∂_τ(Korrelator)|_{τ=0} in Gittereinheiten bleibt positiv ⇒ → ∞. Daher keine C/R-Schranke; nicht als Annahme eingeführt.

**3. Lücke unter Konvergenz.** Direkter Weg ohne Bernstein–Widder: Gitter-Spektralmaße aus `wilson_spec` (AM, MU; zweiseitig, negativer Träger mit Gewichten ≤ r_k^{L/2} → 0 durch die Lücke, vgl. hzζ in der Kette) ⇒ Helly auf [0,∞] (Mathlib) ⇒ S(t) = ∫ e^{−tx} dν̄ für t > 0 (e^{−tx} → 0 bei x → ∞; Boden a⌊t/a⌋ gleichmäßig in x beherrscht). t = 0: **Lean** `YM_TONN_LaplaceZero`: hint ∧ hOS ⇒ S rechtsstetig in 0 (notwendig), und t > 0 + Rechtsstetigkeit ⇒ hOS(0). Bei Massenverlust (Beispiel aus 2: S(t) = 0 für t > 0, S(0) = Var > 0) ist hOS unerfüllbar. Normierung ν(ℝ) = S(0) = lim Var; verbundener Korrelator: AM 0 0 = DG 0² entfernt das Vakuum.

**4. Rekonstruktion.** hint/hOS: aus (B) + Rechtsstetigkeit + Helly (etabliert). hD: per Konstruktion des OS-Raums als Vervollständigung von span{OΩ} (Dichtheit trivial). hP: Spektralsatz für die selbstadjungierte Kontraktion e^{−H} plus Laplace-Eindeutigkeit (ν = Spektralmaß von OΩ); Reflexionspositivität des Limes aus Gitter-RP (Osterwalder–Seiler 1978) unter Limesbildung. Keine dieser Aussagen ist offene Mathematik; formal fehlen Spektralmaße in Mathlib.

**5. R3entry / O-1 / T1.** R3entry: ∀p ∀ᶠN: 16 Z(L0⁴) − Z((2L0)⁴) < 1/160 mit gegebenen L0(N,p), a N·L0 ≤ ℓ0, β(N,p) beliebig. T1: ∃ℓ₀ ∃L₀(a), Trajektorie β(a) → ∞, für alle kleinen a. T1 ⇒ R3entry (L0 N p := L₀(a_N)); R3entry ⇒ T1 nur entlang {a_N}. O-1 ↔ R3entry nur bis auf Konstanten: `entry_of_spectral` (A_k ≤ 1e-4, B_UV ≤ 1/320 ⇒ Eintritt), `entry_forces_spectral` (Eintritt ⇒ A₁ ≤ 1/1279). Keine vorhandene Schätzung liefert R3entry (Suchlog §17.8) oder (B).

~~**Irreduzibler Rest:** (A) R3entry, (B) Eindeutigkeit des Kontinuumslimes, (C) Rechtsstetigkeit von S in 0 (kein Massenverlust). (D) Rekonstruktion ist etablierte Mathematik, formal EXTERN.~~ **Korrigiert 2026-12-19 (§17.22):** (B) ist für das Existenzziel nicht nötig, (C) ist ein Artefakt der Formulierung über unverschmiertes S(0); siehe §17.22.

### 17.22 Künstliche Kontinuumshindernisse entfernt (2026-12-19) (Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4)

**Neu BEWIESEN (Lean, Standardaxiome, kein sorry):**
- `YM_TONN_SpectralLimit`: `YM_TONN_tail` ((1 − e^{−tR}) ν([R,∞)) ≤ S(0) − S(t)), `YM_TONN_tail_inv` (ν([R,∞)) ≤ (S(0) − S(1/R))/(1 − e^{−1})), `YM_TONN_tail_compact` (dieselbe Ungleichung auf der Achse u = e^{−E} für die konkreten Gitter-Spektralmaße), `YM_TONN_posTime_limit` (beschränkte Massen + Schranke ∫u^t ≤ q^t ⇒ Teilfolge, Grenzmaß P̄ auf [0,1], Masse w̄; Konvergenz für jede Zeitfolge s_n → t > 0; Lücke ∫u^t dP̄ ≤ q^t bleibt), `YM_TONN_atom_zero_invisible` (Masse bei E = ∞ ⇔ u = 0 trägt für t > 0 nichts bei), `YM_TONN_discrete_rep` (diskrete Spektralgewichte als Wahrscheinlichkeitsmaß).
- `YM_TONN_PosTimeGap.YM_TONN_posTime_gap` (Kettenebene) und `YM_TONN_WilsonPosTime.YM_TONN_wilson_posTime_gap` (echter Wilson-Korrelator `Wcorr` aus WilsonHT): **aus R3entry allein** (plus Gitterdaten) gibt es Volumen-Teilfolge ψ, Gitter-Teilfolgen φ k, P̄ und 0 ≤ w̄ ≤ Mo² mit Wcorr(0) → w̄, Wcorr(t) → w̄ ∫ u^t dP̄ (iteriert, jedes t > 0) und ∫ u^t dP̄ ≤ e^{−mt}, m = log(32/15)/ℓ0. Also S(t) ≤ e^{−mt} S(0) für den Teilfolgen-Limes, **ohne hconvN, hconvp, ν, hint, hOS, hD, hP, ohne Bernstein–Widder, ohne Momentenschranke, ohne Straffheit bei 0.**

**1. Existenzziel vs. Eindeutigkeit (Audit).** Clay verlangt die Existenz einer Quantenfeldtheorie (Wightman/OS) mit Massenlücke Δ > 0, nicht Eindeutigkeit oder Universalität des Limes. Die externe Konstruktion (T130, T188 §1, RECON-001:839) liefert ebenfalls nur Teilfolgen; `YM_TONN_TheoremA` akzeptiert bereits eine Volumen-Teilfolge `vo`. Die Vollfolgen-Forderung in hconvN/hconvp ist eine Eigenschaft der Beweisarchitektur, keine Forderung des Ziels. Mit `wilson_posTime_gap` ist sie für die Lückenaussage entfallen. ~~(B) Eindeutigkeit irreduzibel~~ → für das Existenzziel ELIMINIERT (bleibt Universalitätsfrage).

**2. Schwanzkontrolle.** Direkt bewiesen (s. o.); kein erstes Moment. Für die konkreten Maße ist S_n(0) = w_n = Σ_{l≥1} AM_{0l} (verbundene Masse), S_n(t) = w_n ∫u^t dP_n.

**3. Lücke ohne Straffheit bei 0.** Kompaktifizierung [m,∞] ↔ u ∈ [0, e^{−m}] ⊂ [0,1]; P̄ = (Anteil u > 0) + c·δ_{u=0} ↔ ν + c δ_∞. Für t > 0: S(t) = w̄ ∫_{u>0} u^t dP̄ = ∫_{[m,∞)} e^{−tE} dν(E) ≤ w̄ e^{−mt} (Lean für die u-Form; Rücktransport E = −log u ist eine Umbenennung). Die Lücke für t > 0 ist von der Stetigkeit bei 0 getrennt; S(0) = w̄ enthält die Masse c bei E = ∞.

**4. Physikalischer Observablenraum.** WilsonHT lässt beliebige beschränkte messbare Zeitschicht-Observablen zu; verschmierte Observablen aus Gitterfeldern sind darunter (beschränkt, messbar). Der Gegenbeispiel-Mechanismus aus §17.21 (Gitterskalen-Observable) betrifft nur unverschmierte Observablen. Für verschmierte Observablen mit separierten Trägern (Klasse der externen `Converges`/`suit`, T188 §1) ist die Zeitstetigkeit des Limes eine Folge von `DKShift.YM_TONN_tendsto_shiftD` (Translation stetig in 𝓓_K) und der Distributionsstetigkeit des Limesfunktionals (EXTERN, ChallengeSpec `smooth`). Für die OS-Rekonstruktion zählen nur Positivzeit-Daten; das Maß von OΩ ist ν (Anteil u > 0), der Kontaktanteil c bei E = ∞ erscheint nicht. ~~(C) irreduzibel~~ → Artefakt der Formulierung über unverschmiertes S(0).

**5. Was die skalare Teilfolgenaussage NICHT liefert (ehrlich):**
- Gemeinsame Konvergenz aller Schwinger-Funktionen: Diagonalargument über abzählbar viele Observablen und n-Punkt-Funktionen ist Standard, in Lean nicht ausgeführt (nur 2-Punkt, je Observable eigene Teilfolge).
- Reflexionspositivität: für 2-Punkt-Funktionen in Lean enthalten (AM = ⟨e_m, O e_n⟩² ≥ 0, P̄ positiv); allgemeine n-Punkt-RP des Limes nicht in Lean (Gitter-RP: Osterwalder–Seiler 1978, EXTERN; bleibt unter Limiten erhalten).
- Euklidische Invarianz O(4) des Limes: nicht behandelt (extern über Ward-Identitäten beansprucht).
- **Nichttrivialität: offen.** w̄ ≥ 0 nur; ist der Anteil von P̄ bei u > 0 null, ist die Lückenaussage leer. Benötigt: lim S(t) > 0 für ein t > 0 (verschmierte Observablen; extern TraceTest beansprucht Nichttrivialität für die eigene Familie).
- Spektrallücke für alle Vektoren (H ≥ m auf Ω^⊥) folgt aus der Lücke für eine dichte Menge von OΩ, sobald der OS-Raum gebaut ist (etabliert, EXTERN-formal).

**Neubewertung B, C.** B: für das Existenzziel eliminiert. C: für die Rekonstruktion eliminiert (Positivzeit-Daten); für die Formel mit unverschmiertem S(0) bleibt Rechtsstetigkeit äquivalent (`LaplaceZero`). Neu sichtbar: **Nichttrivialität** des Limes (w̄ > 0 auf u > 0) als echte Restpflicht neben R3entry, zusammen mit gemeinsamer Konvergenz/Invarianz für die volle QFT.

**R3entry (Rückkehr).** Der neue Satz zeigt: R3entry ist die einzige analytische Prämisse der Positivzeit-Lückenaussage für Teilfolgen-Limiten des echten Wilson-Korrelators. Die konsolidierten vorhandenen Abschätzungen (`entry_of_spectral`, `entry_forces_spectral`, `entry_M1`, `entry_D271`, `rect_iterate`, Suchlog §17.8) liefern R3entry nicht; keine neue Abschätzung in dieser Sitzung.

### 17.23 Nichttrivialität, gemeinsame Konvergenz, Rekonstruktionsschnittstelle, R3entry (2026-12-19) (Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4)

**Reuse-first-Suche (2026-12-19).** Korpus `formal/YM001` (108 Dateien) nach Untergrenzen (lower, nontriv, ≥ c, 0 < Wcorr): keine Untergrenze verbundener Wilson-Korrelatoren. Notizen/Theorie (grep nontrivial/Nichttrivialität/scale setting): T188 TraceTest (Nichttrivialität der OpenAI-Felder, EXTERN), GAP-3 in `consolidation-2026-12-18/YM-ACTUAL-REMAINING-GAPS.md` (Nichttrivialität OFFEN), RESEARCH-LOG Z. 2268 („Trajektorie muss nichtperturbativ definiert werden (scale setting)“), RECON D51.3 (Trajektorie per Definition). Entscheidung: ADOPT Skalensetzung aus RESEARCH-LOG; Mathlib: Prokhorov, Tychonoff (`isCompact_univ_pi`), abzählbares Produkt metrisierbar, `integral_pos_iff_support_of_nonneg`.

**Neu BEWIESEN (Lean, `formal/YM001/YM_TONN_JointLimit.lean`, Standardaxiome, kein sorry):**
- `YM_TONN_joint_posTime_limit`: gemeinsame Teilfolge für eine abzählbare Familie von Spektraldaten. Kein Diagonalargument von Hand: Kompaktheit und Metrisierbarkeit von (ι → ProbabilityMeasure [0,1]) × Π[0, C_i].
- `YM_TONN_posTime_gap_joint`, `YM_TONN_wilson_posTime_gap_joint`: Positivzeit-Lücke mit EINER Volumen- und EINER Gitter-Teilfolge für alle Observablen F einer abzählbaren Familie Ob, für den echten Wilson-Korrelator `Wcorr`, aus R3entry allein.
- `YM_TONN_mass_of_lower`: c ≤ w̄∫u^t dP̄, 0 ≤ w̄ ≤ M ⇒ P̄{u > 0} ≥ c/M. `YM_TONN_pos_iff`: P̄{u > 0} > 0 ⇔ ∫u^t dP̄ > 0 für alle t > 0 (Nichttrivialität ist zeitunabhängig). `YM_TONN_cs`: (∫u^t)² ≤ ∫u^{2t}, also S(2t) ≥ S(t)²/S(0).
- `YM_TONN_limit_RP`: Σ c_i c_j S(t_i + t_j) ≥ 0 für den Grenzwert S(t) = w̄∫u^t dP̄ (Reflexionspositivität in der Zeit, beliebige endliche Kombinationen von Zeittranslaten).
- `YM_TONN_R3entry_beta_zero`: rectDefect(WilsonZ η rt 0) R = 0 für jede Box.
- `YM_TONN_wilson_nontrivial_of_scale`: Gilt längs der Trajektorie die Skalensetzung (Scale): ∀ᶠp ∀ᶠN, c ≤ Wcorr(⌊t*/a⌋) für eine Observable F0, dann hat der Limes w̄∫u^{t*}dP̄ ≥ c, P̄{u > 0} ≥ c/Mo(F0)², ∫u^t dP̄ > 0 für alle t > 0 und die Lücke e^{−mt}.

**1. Nichttrivialität.**
- **Vakuitätsbefund (§23 reuse-first, Lean):** Bei β ≡ 0 ist R3entry für jede Box erfüllt (`YM_TONN_R3entry_beta_zero`). Die Wilson-Messung ist dann Produkt-Haar, Zeitschichten sind unabhängig, und der verbundene Korrelator verschwindet für τ ≥ 1 (von Hand; nicht in Lean). Die Prämissen der Theorem-A-Kette sind also mit einem trivialen Limes erfüllbar. **R3entry allein kann Nichttrivialität nicht liefern.** Die T1-Zeile verlangt „Trajektorie β(a) → ∞“; die Lean-Formulierung von R3entry tut das nicht (Abweichung, hiermit dokumentiert).
- **Folge:** Die geforderte Untergrenze liminf S_n(t*) ≥ c* ist **keine** Folge der bestehenden Konstruktion, sondern eine Eigenschaft der Wahl der Trajektorie β(N,p). Im Korpus ist diese Wahl als nichtperturbative Skalensetzung vorgesehen (RESEARCH-LOG Z. 2268). Damit ist (Scale) die Definition der Trajektorie, nicht eine Aussage über den Limes.
- **Reduktion (Lean):** (Scale) ∧ R3entry auf derselben Trajektorie ⇒ nichttrivialer Positivzeit-Limes mit Lücke m = log(32/15)/ℓ0 und P̄{u > 0} ≥ c/Mo². Der Vektor ist eine Nichtvakuum-Anregung: der Korrelator ist verbunden (Vakuumbeitrag abgezogen), und die Masse liegt bei u ∈ (0, e^{−m}].
- **Hinreichendes Gitterkriterium (von Hand, Jensen):** S_n(τ) ≥ S_n(0)(S_n(1)/S_n(0))^τ. Also genügt Var ≥ σ0 > 0 und 1 − S_n(1)/S_n(0) ≤ κ·a_n (zeitliche Glattheit einer räumlich verschmierten Observablen). Für Gitterskalen-Observablen ist das falsch (S(t*) ~ a⁸ für tr F²); die Observable muss auf physikalischer Skala verschmiert sein.
- **Status:** Existenz einer Trajektorie mit (Scale) ∧ R3entry: OFFEN. Das ist eine einzige konsolidierte Pflicht und ersetzt die bisher getrennt geführten Punkte R3entry und Nichttrivialität. Sie ist keine neue Pflicht.

**2. Gemeinsame Konvergenz.** Für jede abzählbare Familie beschränkter messbarer Zeitschicht-Observablen BEWIESEN (Lean, s. o.). Ist Ob unter endlichen ℚ-Linearkombinationen abgeschlossen (abzählbar), folgen die Kreuzkorrelatoren ⟨ψ_F, e^{−tH}ψ_G⟩ per Polarisation ¼(S_{F+G} − S_{F−G}) aus denselben Teilfolgen (Algebra, nicht gesondert in Lean). Fortsetzung auf den vollen Testfunktionsraum: Für beschränkte Observablen genügt die gleichmäßige Lipschitz-Schranke |S_F − S_G| ≤ 2(Mo_F + Mo_G)·sup|F − G| (Zwei-Punkt- und Mittelwertterm je ≤ (Mo_F + Mo_G)·sup|F − G|, gitter-gleichmäßig), sodass Konvergenz auf einer sup-dichten abzählbaren Teilfamilie auf deren Abschluss übergeht. Das ist von Hand, nicht in Lean. n-Punkt-Funktionen mit mehreren Zeiten: Die Zeitschicht-Klasse von WilsonHT enthält sie nicht; dafür wären zeitlich ausgedehnte Observablen nötig (OFFEN, Formalisierung).

**3. Rekonstruktionsschnittstelle.**
- RP des Limes für endliche Kombinationen von Zeittranslaten einer Observablen: BEWIESEN (Lean, `YM_TONN_limit_RP`). Für Kombinationen verschiedener Observablen zu gleicher Zeit folgt S_{Σc_iF_i}(t) ≥ 0 aus derselben Darstellung, falls Ob unter Kombinationen abgeschlossen ist. Mehrzeitige Kombinationen verschiedener Observablen: OFFEN (Formalisierung, s. 2).
- Erhalt im gemeinsamen Limes: Positivität ist abgeschlossen, also erhalten (in der Darstellung automatisch).
- **O(4):** nicht hergeleitet. Gittersymmetrie gibt nur die hyperkubische Gruppe; kontinuierliche Rotationsinvarianz des Limes ist nicht bewiesen (EXTERN beansprucht über Ward-Identitäten). Die Zeitschicht-Klasse kann O(4) prinzipiell nicht sehen, weil sie eine Zeitrichtung auszeichnet.

**4. R3entry.** Rückgriff auf die konsolidierten Abschätzungen (§16: Schwelle 1/47 ⇒ 1/160 in ≤ 9 Verdopplungen, nicht in Lean; §17.5: O-1 scheitert an einer oberen Schranke für w_odd(L) bei festem ℓ, alle bekannten unbedingten Ungleichungen gruppenblind (R12)). Neu ist nur die Einordnung: R3entry ist bei Starkkopplung (formal schon bei β = 0) trivial erfüllt. Der Inhalt liegt ausschließlich in R3entry **auf einer skalengesetzten Trajektorie** mit a·L0 ≤ ℓ0. Kein neuer Mechanismus gefunden; kein neuer Angriff unter neuem Namen (reuse-first §9). Status: OFFEN.

**Ehrliche Bilanz.** Eliminiert/bewiesen: gemeinsame Konvergenz (abzählbar, Zeitschicht-Klasse), RP in der Zeit, Nichttrivialität ⇔ (Scale) auf der Trajektorie. Offen: (Scale) ∧ R3entry auf einer Trajektorie (eine Pflicht), mehrzeitige n-Punkt-Funktionen (Formalisierung), O(4) (EXTERN). Theorem A ist nicht unbedingt bewiesen.

### 17.24 Fortsetzung auf den gleichmäßigen Abschluss (2026-12-19) (Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4)

**Neu BEWIESEN (Lean, `formal/YM001/YM_TONN_DenseExtension.lean`, Standardaxiome, kein sorry):**
- `YM_TONN_iter_extend`: iterierte Konvergenz (∀ᶠk ∀ᶠn) überträgt sich von Approximanten T_j mit |T − T_j| ≤ δ_j → 0 auf T; die Grenzwerte L_j bilden eine Cauchy-Folge.
- `YM_TONN_Wcorr_lipschitz`: |Wcorr(O) − Wcorr(O')| ≤ 2(Mo + Mo')·sup|O − O'|, gleichmäßig in β ≥ 0, Box L und τ. Beweis direkt am Wilson-Integral: positives normiertes Gewicht e^{β·action} (messbar, beschränkt), Produktformen `prod_G1`/`prod_G2`.
- `YM_TONN_wilson_dense_extend`: Für jede Observable Os, die gleichmäßig in (N, p, Konfiguration) durch Observablen F_j einer abzählbaren Familie mit beschränkten Mo(F_j) approximiert wird, konvergiert Wcorr(Os) für jedes t ≥ 0 iteriert längs **derselben** Teilfolgen wie die ganze Familie.

**Damit erledigt (§17.23, Punkt 2):** Die Fortsetzung von einer abzählbaren dichten Familie auf ihren gleichmäßigen Abschluss ist jetzt formal, nicht mehr von Hand. Für eine separable Testfunktionsklasse (z. B. verschmierte Observablen, die Lipschitz in der Testfunktion sind) genügt eine abzählbare dichte Teilmenge.

**Weiterhin OFFEN:** (Scale) ∧ R3entry auf einer Trajektorie; mehrzeitige n-Punkt-Funktionen (Formalisierung über `YM_TONN_wilson_cyclic_transport_ins` mit allgemeinen Einsetzungen wäre der Weg); O(4) (EXTERN).

### 17.25 Gemeinsame Trajektorie: Zwei-Seiten-Eintrittsbedingung (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)

**Wiederverwendungssuche (§3.4):** intern `rg dirDefect|IsTransferSpectrum|IsTransferFamily formal/YM001`. Treffer: `YM_TONN_T1ST_dirDefect_le_trace`, `YM_TONN_T1ST_entry_of_traces` (T1SpectralTrace), `YM_TONN_rectDefect_path1234` (WeightedGrover), `YM_TONN_purity_le_two_log` (EntrySpectral), `YM_TONN_transferFamily_wilson` (WilsonZ). Entscheidung: COMPOSE. Neu ist nur die Umkehrrichtung von `entry_of_traces` und der Adapter `IsTransferFamily ⇒ IsTransferSpectrum`. Extern nicht neu gesucht (rein algebraische Verknüpfung eigener Sätze).

**Bewiesen (Lean, `formal/YM001/YM_TONN_EntryScale.lean`, nur Standardaxiome):**
- `YM_TONN_excited_of_lower`: δ ≤ rectDefect Z (A1 n) ⇒ in einer der vier Richtungen (Boxen A1..A4) gilt Σ_{j≥1}(μ_j/μ_0)^ℓ ≥ e^{δ/30} − 1. Beweis: rectDefect = 8d₁+4d₂+2d₃+d₄, d_k ≤ 2 log(1+A_k); alle A_k < e^{δ/30}−1 ergäbe rectDefect < 30·δ/30.
- `YM_TONN_excited_of_lower_family`: dasselbe für jedes Z mit `TransferFamily`, alle vier Längen = L0.
- `YM_TONN_TheoremA_WilsonHT_entryScale`: dieselben Prämissen wie `YM_TONN_TheoremA_WilsonHT`, dazu `hlow : ∀ p, ∀ᶠ N, δ ≤ rectDefect(WilsonZ(β N p))(A1 L0)`. Schluss: die Lückenaussage von Theorem A **und**, auf derselben Trajektorie, ein gleichmäßiges angeregtes Spektralgewicht ≥ e^{δ/30} − 1 auf der Einstiegsskala L0. Damit ist β ≡ 0 ausgeschlossen (dort rectDefect = 0, §17.23).

~~**Bedeutung:** Gleichmäßige Nichttrivialität des Spektrums auf der Einstiegsskala ist jetzt keine getrennte Pflicht mehr;~~ *(Korrektur 2026-12-19, §17.26: die Schranke ist ein Spurgewicht in Gittereinheiten bei Länge L0; physikalische Nichttrivialität folgt erst zusammen mit ℓ_a = aL0 ≥ ℓ₋ und Spurkontrolle (Z) bei kürzerer physikalischer Zeit.)* sie folgt aus der unteren Hälfte der Renormierungsbedingung δ ≤ rectDefect(β(L0), A1 L0) < 1/160, die zugleich R3entry ist.

**Weiter OFFEN (ehrlich, keine neue Pflicht, sondern die genaue Form der alten):**
- (E1) Existenz der Trajektorie: für alle großen L0 ein β mit δ ≤ rectDefect(β, A1 L0) < 1/160, δ gleichmäßig in L0. Für festes L0 und β > 0 ist rectDefect > 0 (A > 0, d ≥ log(1+A), `YM_TONN_purity_two_sided`); mit Stetigkeit in β (nicht formalisiert) und IVT reicht sup_β rectDefect(β, L0) ≥ δ gleichmäßig in L0. Das ist nicht bewiesen; Laplace-Asymptotik bei großem β legt Wachstum ~ log β nahe (Vermutung).
- Übertrag von Einstiegsbox-Nichttrivialität auf die Vakuumkorrelatoren im unendlichen Volumen: offen.
- Ungerader Zentrumssektor (obere Schranke): nicht geschlossen. Mehrzeitige n-Punkt-Formalisierung: offen. O(4): EXTERN.
- Theorem A ist **nicht** unbedingt bewiesen.

### 17.26 Skalierungsfenster: Konzentration vs. Nichttrivialität (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)

**Quelle:** vom Owner eingebrachte Analyse „Spektrale Konzentration vs. nichttriviale Skalierung“ (Lemma 1, Sätze 1–4). Von Hand nachgerechnet:
- Lemma 1 korrekt: A(2L) ≤ A(L)² ergibt die g-Schranke; die untere Schranke log(1+A) nutzt A(2L) ≤ A(L).
- Satz 1 korrekt. A ≥ 1 ⇒ D ≥ log 2 folgt über log(1+A), nicht über g, das auf [1,∞) fällt. x_ε = s/(1+√(1−s²)) wurde geprüft.
- Satz 2 korrekt: Jensen sowie A(kN) ≤ A(N)^k.
- Satz 4 (Mehler) korrekt: D = log((1+y)/(1−y)).

Status:
- Satz 3 und Satz 4: EXTERN/geprüft, nicht formalisiert.
- Satz 4 ist ein Gegenbeispiel innerhalb der Strukturklasse: Positivität, Sektoren und Komposition entscheiden die Trajektorienfrage nicht.

**Bewiesen (Lean, `formal/YM001/YM_TONN_ScalingWindow.lean`, nur Standardaxiome):**
- `YM_TONN_corr_le_rpow` (Kern von Satz 1): Σ w_j r_j^n ≤ A(L)^{n/L}.
- `YM_TONN_sq_sum_le`: A(2L) ≤ A(L)².
- `YM_TONN_window_lower` (Satz 2, 2⇒3, Kontinuumsform): ∫(1−u^h)dP ≤ Mh ⇒ ∫u^t dP ≥ exp(−tM/(1−hM)).
- `YM_TONN_low_level_of_traces` (neue Brücke): A(L) ≥ c > 0 und A(N) < η mit N ≤ L ⇒ ∃ j, r_j^{L−N} ≥ c/η.

**Korrektur zu §17.25 (sichtbar):** `YM_TONN_TheoremA_WilsonHT_entryScale` liefert ein Spurgewicht A(L0) ≥ e^{δ/30}−1 in Gittereinheiten. Bei ℓ_a = aL0 → 0 ist das mit E₁ → ∞ verträglich, also mit einem trivialen Limes (Satz 1, Korollar). Es ist allein **keine** physikalische Nichttrivialität.

**Kette zur Nichttrivialität (Komposition, jeder Pfeil bewiesen außer den markierten):**
1. EntryScale liefert A(L0) ≥ c.
2. (Z), OFFEN: A(⌈τ/a⌉) < η.
3. ℓ_a ≥ ℓ₋ > τ, OFFEN als Eigenschaft der Trajektorie.
4. `low_level_of_traces` liefert ein Niveau mit E_j ≤ log(η/c)/(ℓ_a − τ) =: m₊, also (E) für v = e_j.
5. `window_lower` liefert eine Korrelation ≥ exp(−t m₊ (1+o(1))).

**Genau verbleibende Pflicht (Satz 2):**
- (Z)+(E) entlang einer Trajektorie mit ℓ_a ∈ [ℓ₋, ℓ₊], also ein Lückenfenster E₁ ∈ [m₋, m₊] (Linie konstanter Physik).
- Zusätzlich der Übertrag von v = e_j (Eigenvektor im Box-Querschnitt) auf lokale eichinvariante Observablen; DenseExtension deckt nur gleichmäßige Approximation ab.
- Das ist dieselbe Pflicht wie (E1) in §17.25 in schärferer Form, keine neue Pflicht. Theorem A ist nicht unbedingt bewiesen.

### 17.27 Gemeinsame Trajektorie über exakte RG-Komposition: Prüfung am Wilson-Operator (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)

**Wiederverwendungssuche (§3.4), 2026-12-19:**
- Abfragen: `rg -il "migdal|decimation|dezimation|blocking|R_k" theory LEDGER.md`; `rg -i "center sector|zentrumssektor|torelon|Polyakov"`.
- Gelesen: T171 Satz 112–117, T119 §3–4, T201 §3 (Satz 221), T147, LEDGER Z. 479, EntrySpectral (`entry_forces_spectral`), T1SpectralTrace (`rg_trace_transport`).

**1. Scharfe Kompatibilität (BEWIESEN, Lean `YM_TONN_entry_compat` in `YM_TONN_ScalingWindow.lean`, Standardaxiome).**
- Wiederverwendung statt ε = 1/160: R3entry gibt in Richtung 0 (Gewicht 8) bereits A(L0) ≤ 1/1279 (`entry_forces_spectral`). Das ist schärfer als x_{1/160} = 0.0031348 ≈ 1/319.
- Für den echten Wilson-Transferoperator (jede `TransferFamily`, also auch `WilsonZ`) folgt: Jede Korrelation eines zum Vakuum orthogonalen Vektors zur Zeit n ist ≤ (1/1279)^{n/L0}.
- Zulässige Skala: c* < 1279^{−(t*−a)/ℓ_a}, also ℓ_a > (t*−a)·log 1279 / log(1/c*), wobei log 1279 = 7.154 (mit x_{1/160}: 5.765).
- Mit `hphys` (ℓ_a ≤ ℓ0) ist jedes c* < 1279^{−t*/ℓ0} verträglich. Eine feste Schwelle erzwingt **keine** divergente Skala, und der Defekt muss nicht gegen 0 gehen.
- Nebenbefund: Auf der Einstiegsbox gilt E₁ ≥ log(1279)/ℓ_a ≈ 7.15/ℓ_a. Das ist eine Endlichvolumen-Aussage über den Box-Querschnitt; die Kontinuumslücke log(32/15)/ℓ0 der Kette bleibt unberührt.

**2. Inverser RG-Orbit (Satz 3 der Owner-Analyse) für den 4D-Wilson-Operator: NICHT ANWENDBAR (Befund mit Korpusbeleg; DO-NOT-RE-ATTACK).**
- (a) T^k ist die Transfermatrix über k Zeitschichten derselben Theorie. Die Identität T^k = T_{ka, R_k(β)} verlangt, dass T^k wieder ein Wilson-Transferoperator ist. Das ist Abgeschlossenheit der Familie, nicht Operatorkomposition.
- (b) Exakte Abgeschlossenheit gibt es nur in 2D (Charakterkoeffizienten c_j → c_j^{b²}, Rest ≡ 0; T119 §4). Migdal–Kadanoff ist in 4D eine Näherung.
- (c) Exakte Wärmekern-Komposition (T171 Satz 115, Migdal 1975) gilt nur für Einzelpfad-Dezimation, mit Perimeterfaktor e^{4t_nC₂}. Sie entartet bei fester Schrittzeit und erzeugt kein Flächengesetz.
- (d) Exakte Kompression des Schnitts hat Rang ≥ 2^{L³/4} (T201 Satz 221). Eine Parametrisierung durch ein endlichdimensionales β ist ausgeschlossen.
- (e) `rg_trace_transport` (Lean) transportiert die normierte Spur nur als dieselbe Zahl (μ_b = cμ_f²). Es liefert keine Schranke.
- Folge: (R⁻) ist für die konkrete Theorie nicht verfügbar. Exakte Abgeschlossenheit wird nicht angenommen.

**3. Nicht-exakter Ersatz (Struktur, aus vorhandenen Sätzen):** Die Trajektorie wird durch die Renormierungsbedingung selbst definiert.
- a(L0) := ℓ0/L0, also ℓ_a = ℓ0 exakt beschränkt.
- β(L0) so gewählt, dass δ ≤ rectDefect(β, A1 L0) ≤ 1/160.
- Darauf gelten: R3entry (per Definition), die Theorem-A-Lücke (`TheoremA_WilsonHT_entryScale`), die Einstiegs-Spuruntergrenze A ≥ e^{δ/30}−1 bei physikalischer Zeit ℓ0 und die scharfe Obergrenze (1/1279)^{n/L0}. Das ist ein beidseitiges Fenster auf der Einstiegsskala.
- Für die Existenz fehlen:
  - (E1): sup_β rectDefect(β, A1 L0) ≥ δ gleichmäßig in L0, dazu Stetigkeit in β (Zwischenwertsatz);
  - (E2): rectDefect(β fest, L0) → 0, was β → ∞ liefert.
- Beide sind OFFEN und nicht neu, sondern die in §17.25 benannte Form.

**4. (Z)+(E) für Wilson:**
- (Z) folgt aus R3entry mit τ = ℓ_a = ℓ0: A(L0) ≤ 1/1279 < 1.
- (E), also eine eichinvariante lokale Observable mit ⟨v,(1−T)v⟩ ≤ Ma, d. h. E₁ ≤ m₊, ist **OFFEN**. Die Brücke `low_level_of_traces` braucht eine Spurobergrenze bei einer **kürzeren** Zeit als die Untergrenze. Auf der Einstiegsskala liegen beide bei L0, in verschiedenen Richtungen bzw. Querschnitten (Boxen A1..A4). Die Querschnitte ändern sich mit der Box, die Spektren sind verschieden.
- Untergrenzen für A(2L0) aus D allein sind unmöglich: Viele kleine Eigenwerte erlauben A(2L) ≈ 0 bei A(L) ≥ c.
- Die Schranken für den ungeraden Zentrums- bzw. Flusssektor sind im Korpus eine Eingabe vom Confinement-Typ und OFFEN (T147; LEDGER Z. 479). Sie lassen sich nicht aus vorhandenen Sätzen zusammensetzen.

**5. Mehrzeit-n-Punkt, O(4), Rekonstruktion:** unverändert OFFEN bzw. EXTERN.

**Urteil:** Theorem A (`YM_TONN_TheoremA`) ist **nicht** unbedingt bewiesen.
- Bewiesen ist die gemeinsame Kompatibilität auf einer Trajektorie bei fester Schwelle.
- Widerlegt ist der exakte inverse RG-Orbit als Mechanismus für 4D Wilson (Korpusbelege a–e).
- Offen bleiben genau (E1)/(E2) (Existenz der Trajektorie) und (E) (Linie konstanter Physik). Diese sind physikalisch die Dimensionstransmutation bzw. das Confinement; weiter offen sind die Kontinuumspunkte aus 5.

### 17.28 Zwischenwert-Trajektorie: Ausführung und Endpunkte (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)

**Wiederverwendung:**
- `IsRep.abs_le` (|rt| ≤ m), die Messbarkeit der Wirkung (DenseExtension), `YM_TONN_R3entry_beta_zero`, `YM_TONN_excited_of_lower_family`, `YM_TONN_wilson_posTime_gap_joint`.
- T098 Lemma 2.1 (SU(2)-Laplace-Untergrenze an Z), T096 / Lean `YM_TONN_twist_eater`.

**Bewiesen (Lean, `formal/YM001/YM_TONN_IVTTrajectory.lean`, nur Standardaxiome):**
1. `YM_TONN_logZ_continuous`, `YM_TONN_wilsonZ_continuous`, `YM_TONN_rectDefect_continuous`: β ↦ rectDefect(WilsonZ η rt β)(R) ist für jede Box stetig. Das folgt direkt aus dem konkreten Wilson-Integral (dominierte Konvergenz, |Wirkung| ≤ B).
2. β = 0: rectDefect = 0 (vorhanden).
3. `YM_TONN_ivt_beta` / `YM_TONN_ivt_trajectory` (Zwischenwertsatz): Gibt es für jedes L **einzeln** ein βt mit rectDefect(βt, A1 L) ≥ δ, dann existiert β(L) ∈ [0, βt] mit rectDefect = δ **exakt**. Gleichmäßigkeit in L wird nicht gebraucht, denn die Kreuzung eines festen δ ist eine Aussage pro L.
4. `YM_TONN_ivt_beta_unbounded`: Aus fester-β-Großvolumenabfall (gleichmäßig auf [0,B]) folgt β(L) → ∞.
5. `YM_TONN_wilson_ivt_joint`: Auf dieser Trajektorie mit a = ℓ0/(L+1), L0 = L+1 (a·L0 = ℓ0 exakt) gelten R3entry (δ < 1/160), das angeregte Gewicht ≥ e^{δ/30}−1 und die **unbedingten** Teilfolgen-Kontinuumslimiten aller Korrelatoren mit Lücke log(32/15)/ℓ0 (aus `wilson_posTime_gap_joint`, ohne Konvergenzprämissen).

**Endpunkt β → ∞ bei festem L (E1, pro L):**
- Exakte Darstellung (Konvexität von log Z): rectDefect(β) = 16·P_R·∫₀^β (e_R(b) − e_{2R}(b)) db. Dabei ist e die mittlere Plakette und P_R die Plakettenzahl; es gilt P_{2R} = 16 P_R, die linearen Terme heben sich auf.
- Laplace-Heuristik: e_R(b) ≈ m − k(R)/(2bP_R), k = Kodimension der flachen Menge. Daraus e_R − e_{2R} ≈ 15·mod/(32 b P_R) und rectDefect ≈ (15·mod/2)·log β → ∞. Hier ist mod = Dimension des Moduli-Raums kommutierender Holonomien (SU(2): 4).
- Zweiter Weg über Zentrumssektoren (SU(N)): A(L) ≥ (1−ρ)/ρ, wobei ρ der Mittelwert der Verhältnisse Z_z/Z der zeitlich verdrillten Zustandssummen ist.
  - Twist-Eater (iσ₁, iσ₂) haben Wirkung 0 und diskrete Moduli. Die adjungierte Darstellung zerfällt in drei nichttriviale Charaktere von Z₂×Z₂, also H¹ = 0, Morse–Bott-nichtentartet.
  - Daraus Z_z/Z ~ C β^{−3/2} → 0, ρ → 1/N³ und A ≥ N³ − 1 (SU(2): 7), also rectDefect ≥ 8 log 8.
- **Status: OFFEN, präzisiert.** Es fehlt eine endlichdimensionale Laplace-Abschätzung bei festem L. Die Untergrenze an Z liegt im Korpus vor (T098 L. 2.1, ohne Eichbahn-Volumen). Es fehlt die **Obergrenze** an Z_{2R} bzw. Z_z, also eine quadratische Untergrenze des Wirkungsdefizits um die flache Menge (Łojasiewicz/Morse–Bott). Diese ist für die verdrillte Menge nichtentartet (H¹ = 0), für die unverdrillte an reduziblen Punkten singulär.
- Das ist eine Aussage über ein Integral auf G^{Links} bei festem L, kein Kontinuumsproblem. Für G₂ (ohne Zentrum) bleibt nur der Moduli-Weg.

**Endpunkt fester β, L → ∞ (E2):**
- Für β < β_sc (Starkkopplung; T118 Dobrushin β < 0.0556; Clusterentwicklung ZITAT) sind die Endlichvolumen-Korrekturen exponentiell klein. Daher gilt β(L) > β_sc schließlich. Das ist ein Teilergebnis, nicht formalisiert.
- Für β ≥ β_sc wäre der Abfall eine Folge exponentiellen Clusterns bei diesem β. Das ist für 4D-SU(N) bei schwacher Kopplung nicht bewiesen, kein Korpusresultat. Keine Äquivalenzbehauptung zum Clay-Problem.
- Ohne E2 kann β(L) beschränkt bleiben. Dann ist der Limes längs der Trajektorie der Gittertheorie bei einem festen β* zugeordnet, nicht YM.

**Schritt 6 (low_level_of_traces):**
- Die Hypothesen sind auf der Trajektorie **nicht** einlösbar. In Richtung 0 (Querschnitt L³) gilt die Obergrenze A(L) ≤ 1/1279 (`entry_compat`). Gebraucht wird eine Untergrenze bei längerer Zeit 2L im **selben** Querschnitt (Box A2 L in Richtung 0).
- EntryScale liefert Untergrenzen nur in einer Richtung i auf Box A_i mit **anderem** Querschnitt.
- Aus dem Defekt allein folgt A(2L) > 0 nicht, denn dirDefect ≤ 2log(1+A) ist mit A(2L) = 0 verträglich.
- Fehlendes Stück: ein Vergleich der Transferspektren zwischen Querschnitten L³ und 2L·L² bei physikalisch gleicher Größe.

**Urteil:**
- Die Trajektorie ist konstruiert und Lean-zertifiziert, bedingt auf **genau** E1 (pro L, endlichdimensional) und E2 (für β(L) → ∞).
- Darauf gelten R3entry, Spurgewicht-Untergrenze und Teilfolgenlimiten mit Lücke unbedingt.
- Nichttrivialität lokaler Observablen, n-Punkt, O(4) und Rekonstruktion bleiben offen. Theorem A ist nicht unbedingt bewiesen.

### 17.29 E1 über den Zentrums-Twist: Handbeweis (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)

**Wiederverwendung:**
- T096 / Lean `YM_TONN_twist_eater` (i·j·i⁻¹·j⁻¹ = −1).
- T098 Lemma 2.1 (Laplace-Untergrenze, Ballmethode).
- EntrySpectral `purity_two_sided`; IVTTrajectory.

**Lean (neu, Standardaxiome):**
- `YM_TONN_rectDefect_ge_of_excited`: angeregtes Gewicht ≥ κ in Richtung 0 auf der Einstiegsbox ⇒ rectDefect ≥ 8 log(1+κ).
- `YM_TONN_eight_log_ge`: 8 log(16/15) ≥ 1/2 (Wert 0.516).
- `YM_TONN_ivt_trajectory_of_excited`: Ist pro L für ein β das angeregte Gewicht ≥ 1/15, dann existiert die ZWS-Trajektorie für jedes δ ∈ [0, 1/2].

**Satz E1 (Handbeweis; Status UNVERIFIED, keine unabhängige Prüfung).**
Voraussetzungen:
- G = SU(N), N ≥ 2, rt = Re tr der Fundamentaldarstellung;
- L ≥ 1 fest; T = Richtung-0-Transfer auf dem Querschnitt L³ (eichinvarianter Raum).

Dann gibt es β_L mit angeregtem Gewicht A(L) ≥ 1/15 (für SU(2); allgemein ≥ 1/(2N³−1)). Damit ist die Hypothese von `ivt_trajectory_of_excited` erfüllt.

*Schritt 1 (Sektoren).*
- C = Z(G)³ wirkt auf Schichtkonfigurationen: Die Links in Richtung i auf der Hyperebene x_i = 0 werden mit z multipliziert. Die Wilson-Wirkung ist invariant, also [U_c, T] = 0.
- U_c ist maßerhaltend und damit unitär. Daher gilt Tr(U_c T^L) = Z_c(β): Zustandssumme mit 't-Hooft-Twist n_{0i} (L² Plaketten (0,i) bei t = L−1, x_i = 0, mit Faktor z).
- Es gilt 0 < Z_c ≤ Z, denn |Tr(U T^L)| ≤ Tr T^L für unitäres U und T^L ≥ 0.
- Der Eigenvektor zu λ₀ liegt in einem Sektor e. Also λ₀^L ≤ Tr(P_e T^L) = |C|⁻¹ Σ_c χ_e(c) Z_c ≤ |C|⁻¹ Σ_c Z_c.
- Gilt für ein c* ≠ 1 die Schranke Z_{c*} ≤ Z/2, dann folgt λ₀^L ≤ (1 − 1/(2|C|)) Z = (1 − 1/(2|C|)) Tr T^L, also 1 + A ≥ 2|C|/(2|C|−1).
- Für SU(2), |C| = 8, ergibt das A ≥ 1/15. Perron–Frobenius wird nicht gebraucht.

*Schritt 2 (Reduktion auf Laplace bei festem L).*
- Z_c/Z = I_tw(β)/I(β) mit I = ∫ e^{−βΔ} dHaar und Δ = S_max − S ≥ 0. Das gilt, weil der Twist das Maximum nicht senkt: Twist-Eater haben Δ_tw = 0.
- Baumeichung (maximaler Baum, Baumlinks = 1) ist exakt (Haar- und Eichinvarianz). Es bleiben M = 3V+1 Nichtbaum-Links, Dimension d·M mit d = dim G.

*Schritt 3 (unverdrillte Untergrenze, nur reguläres Stratum).*
- Flache Verbindungen in Baumeichung entsprechen Hom(Z⁴, G), also kommutierenden 4-Tupeln. Für SU(2) ist das reguläre Stück SU(2)/T × T⁴_reg eine glatte eingebettete Untermannigfaltigkeit der Dimension 6.
- Auf einem kompakten Stück K davon gilt Δ ≤ C·dist(·,K)² (Taylor; Δ ≥ 0 und dΔ = 0 auf der Nullmenge). Das Röhrenvolumen ist ≥ c·r^{3M−6}.
- Mit r = β^{−1/2} folgt I(β) ≥ c_L β^{−(3M−6)/2}.
- Singuläre Strata (reduzible Punkte mit größerem Stabilisator) werden **nicht** gebraucht: Eine Untergrenze darf sich auf ein reguläres Stück beschränken.

*Schritt 4 (verdrillte Obergrenze, nichtentartet).*
- Die verdrillt-flache Menge besteht aus Paaren (P₀, P₁) mit P₀P₁P₀⁻¹P₁⁻¹ = −1; P₂, P₃ kommutieren mit beiden, also P₂, P₃ ∈ {±1}.
- Antikommutierende SU(2)-Paare sind orthogonale imaginäre Einheitsquaternionen. Sie bilden eine SO(3)-Bahn der Dimension 3 mit endlichem Stabilisator. F_tw ist also eine Vereinigung von 4 kompakten glatten Komponenten der Dimension 3.
- Hesse-Form: Δ_tw(e^X U*) = c·‖d_{U*}X‖² + O(|X|³). Ihr Kern ist ker d¹ = im d⁰ ⊕ H¹(T⁴; ad).
- Ad(P₀) = diag(1,−1,−1) und Ad(P₁) = diag(−1,1,−1): ad zerfällt in drei Geraden mit nichttrivialen ±1-Charakteren von π₁ = Z⁴.
- Künneth: Ein Kreisfaktor mit nichttrivialem Charakter hat H^* = 0, also H¹ = 0.
- In Baumeichung (X = 0 auf Baumlinks) bleibt als Kern nur d⁰ξ mit ξ konstant, die Tangente an F_tw. Die normale Hesse-Form ist damit nichtentartet (Morse–Bott).
- Daher Δ_tw ≥ c·dist(·,F_tw)² auf einer Röhre und Δ_tw ≥ c₀ > 0 außerhalb (Kompaktheit). Das Röhrenvolumen ist ≤ C·s^{3M−3}.
- Schichtkuchenformel: I_tw(β) ≤ e^{−βc₀} + C_L β^{−(3M−3)/2}.

*Schritt 5.*
- Z_c/Z ≤ (C_L/c_L) β^{−3/2} + o(1) → 0. Wähle β_L mit Z_c/Z ≤ 1/2.
- Schritt 1 liefert A(L) ≥ 1/15. Dann rectDefect(β_L, A1 L) ≥ 8 log(16/15) ≈ 0.516 > 1/160.

Für SU(N):
- Uhr- und Schiebematrizen sind Twist-Eater mit Zentralisator Z_N.
- ad zerfällt in N²−1 nichttriviale Charaktere von Z_N×Z_N, also H¹ = 0.
- Das reguläre unverdrillte Stratum hat in Baumeichung die Dimension dim(G/T) + dim T⁴ = (N²−1) − (N−1) + 4(N−1) = N²−1 + 3(N−1). Die verdrillt-flache Menge hat die Dimension dim(G/Z_N) = N²−1. Die Differenz ist 3(N−1) ≥ 3, also Z_c/Z ≤ C_L β^{−3(N−1)/2}.

**Externe Standardlemmata (EXTERN, Lehrbuch, nicht formalisiert):**
- Morse–Bott-Lemma;
- Röhrenvolumen-Schranken (Weyl);
- zelluläre Kohomologie mit lokalen Koeffizienten = singuläre (für die Gitterkokette des Torus);
- Künneth mit lokalen Systemen.

**Grenzen:**
- G₂ (kein Zentrum): Dieser Weg entfällt. Dort braucht man den Moduli-Weg mit Laplace-Obergrenze an singulären Strata; nicht durchgeführt.
- Andere rt: Der Beweis braucht eine Klassenfunktion mit eindeutigem, nichtentartetem Maximum bei 1.

**Nächste Pflicht für BEWIESEN:** unabhängige Prüfung von Schritt 1–5 (§7b) bzw. Lean. Lean-Lücke: Zentrums-Transformation und verdrillte WilsonZ sind im Rahmen nicht definiert; Laplace auf G^M fehlt in Mathlib.

**E2 und Querschnittsvergleich:** nicht bearbeitet. E1 ist noch nicht unabhängig geprüft (Reihenfolge laut Auftrag). Stand wie §17.28.

*Abgrenzung (2026-12-19):* D172-TWIST / Tomboulis–Yaffe (LEDGER Z. 315, R3-EXCLUSIONS) nutzte die Twist-Mittelung, um die **obere** Eintrittsschranke T1 (rectDefect < 1/160) über den Verdopplungsvergleich zu zeigen. Dieser Angriff ist ausgeschlossen. §17.29 nutzt Zentrumssektoren für die **untere** Kreuzung bei festem L und β → ∞, in einer einzigen Box ohne Verdopplung des Twists. Der Einwand aus LEDGER Z. 327 (Twist n ↦ 4n mod N unter Verdopplung) trifft daher nicht zu. Es ist kein Wiederaufgreifen.

### 17.30 E1: Prüfung, Hesse-Zertifikat, Sektorvergleich in Lean; Übergang zu E2 (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)

**Reuse-Protokoll.** Wiederverwendet wurden:
- `YM_TONN_rectDefect_path1234` (WeightedGrover) und `YM_TONN_rectDefect_ge_of_excited` / `YM_TONN_ivt_trajectory_of_excited` (IVTTrajectory);
- `wilson_spec` / TransferFamily (μ ≥ 0);
- D172 / Tomboulis–Yaffe (LEDGER Z. 315) zur Abgrenzung.

Neuer Code ist nur die Verbindung: `YM_TONN_CenterSector.lean` und `solver/ym_twist_hessian.rs`.

**1. Unabhängige Prüfung (Haiku-Refuter, vom Owner freigegeben).** Urteil: *prototype*, Konfidenz 0.6, keine Widerlegung. Schritte 1–6 wurden als korrekt bewertet, mit drei Lücken. Alle drei sind geschlossen:
- (a) T ≥ 0 braucht einen Beleg. Er ist in Lean zertifiziert: μ_j ≥ 0 in `wilson_spec`/TransferFamily.
- (b) Eindeutigkeit des Twist-Eaters für SU(N). Aus P₀P₁ = ζP₁P₀ mit primitivem ζ folgt: Das Spektrum von P₀ ist abgeschlossen unter ·ζ. Es gibt also N verschiedene eindimensionale Eigenräume, die P₁ zyklisch permutiert. Damit ist das Paar bis auf Skalare zu Uhr/Schiebe konjugiert, und der Zentralisator besteht aus Skalaren, also Z_N. P₂ und P₃ kommutieren mit beiden und sind daher zentral. Folge: Die verdrillt-flache Menge ist ein G/Z_N-Orbit mal endlich viele Zentrumsmarken.
- (c) Verbindung zum rectDefect. Sie ist in Lean bewiesen (`YM_TONN_rectDefect_ge_of_excited`).

**2. Hesse-Nichtentartung, exaktes Zertifikat** (Rust, `solver/ym_twist_hessian.rs`). Die Vorhersage stand vor dem Lauf fest: ker d¹ = 3V − dim H⁰ + dim H¹, mit (H⁰, H¹) = (0, 0) verdrillt und (3, 12) trivial. H⁰ = 0 verdrillt, weil Ad(P₀) und Ad(P₁) keinen gemeinsamen Fixvektor haben.
- Methode: Ränge exakt modulo p = 10⁹+7 und p = 998244353.
- Es gilt rank_p ≤ rank_Q, also ker_p ≥ ker_Q ≥ rank_Q d⁰ = 3V (verdrillt). Aus ker_p = 3V folgt daher H¹(T⁴;ad) = 0 über Q.

| L | Verbindung | ker d¹ | Vorhersage | Ergebnis |
|---|---|---|---|---|
| 2 | trivial | 57 | (48−3)+12 = 57 | MATCH |
| 2 | Twist | 48 | 3V = 48 | MATCH |
| 3 | trivial | 252 | (243−3)+12 = 252 | MATCH |
| 3 | Twist | 243 | 3V = 243 | MATCH |

Die triviale Verbindung ist die Positivkontrolle. Status: für L = 2, 3 als zertifizierte Rechnung BEWIESEN. Für allgemeines L gilt der Künneth-Handbeweis aus §17.29, Schritt 4 (EXTERN-Lehrbuchlemmata).

Reproduce:

    ~/.cargo/bin/rustc -O solver/ym_twist_hessian.rs -o $S/twh/ym_twist_hessian && $S/twh/ym_twist_hessian

Toolchain: rustc stable (lokal), 2026-12-19.

**3. Vakuumsektor-Vergleich in Lean** (`YM_TONN_CenterSector`, nur Standardaxiome, cert10):
- `YM_TONN_sector_lower`: Angenommen, Z_c = Σ_e χ_e(c) S_e mit |χ| ≤ 1, ein Sektor hat Z_c ≤ Z/2, und das Vakuumgewicht ist λ ≤ S_vac. Dann gilt λ ≤ (1 − 1/(2|C|)) Z. Das ist Schritt 1 von §17.29.
- `YM_TONN_sector_converse`: |Z_c − χ_vac(c) Z| ≤ 2(Z − λ). Das ist die Umkehrung für E2.
- `YM_TONN_largest_crossing`: Sei f stetig mit f(0) ≤ δ und f > δ ab β_L. Dann gibt es einen größten Kreuzungspunkt β⁺ ∈ [0, β_L] mit f(β⁺) = δ, und es gilt f > δ für alle β > β⁺.
- `YM_TONN_largest_crossing_unbounded`: ~~β⁺(L) → ∞, sobald für jedes B und alle großen L ein β ≥ B mit f_L(β) ≤ δ existiert. Es genügt dafür punktweise in L, nicht gleichmäßig in β.~~ *KORREKTUR 2026-12-19 (§17.31):* Der Lean-Satz setzt punktweisen Abfall bei **festem** β voraus (`hE2 : ∀ β, ∀ᶠ L, D L β < δ`). Die schwächere Form „∃ β ≥ B“ ist erst `YM_TONN_crossing_iff` (CrossingE2), als exakte Äquivalenz.

**4. Status E1.**
- Lean: Kette (Sektor ⇒ A ≥ 1/(2|C|−1) ⇒ rectDefect ≥ 8 log(16/15) > 1/2 ⇒ Kreuzung).
- Handbeweis, unabhängig geprüft (prototype 0.6, Lücken geschlossen), aber nicht in Lean: Z_c/Z ≤ C_L β^{−3/2} → 0 (Laplace-Obergrenze, verdrillt, und Untergrenze auf dem regulären Stratum).
- Die singulären Strata werden nicht gebraucht, denn die Untergrenze nutzt nur eine Röhre um einen regulären Punkt.
- Es bleiben drei Lean-Lücken. Keine davon ist in Mathlib oder im Rahmen vorhanden:
  - (i) verdrillte WilsonZ und die Zentrumstransformation, die mit T kommutiert;
  - (ii) die Laplace-/Morse–Bott-Asymptotik auf G^M;
  - (iii) H¹ mit lokalen Koeffizienten für allgemeines L.
- Gesamtstatus: BEDINGT (Lean) + Handbeweis geprüft. Nicht "BEWIESEN (Lean)".

**5. Querschnittsvergleich: für E1 ELIMINIERT.**
- Die untere Schranke braucht nur den Term 8·dirDefect(0, A1 L) des Pfads 1234. Dabei ist A1 L = ⟨L,L,L,L⟩ der kubische Kasten (`WeightedGrover` Z. 241). Die übrigen Terme sind ≥ 0.
- Ein Vergleich verschiedener Querschnitte (2L,L,L,L) usw. ist daher für E1 überflüssig.
- Für die obere Seite (rectDefect ≤ δ) müssen alle vier Terme klein sein. Damit gehört der Querschnittsvergleich vollständig zu E2.

**6. E2: was es tatsächlich verlangt (Rückwärtsprüfung, §13 reuse-first).**
- Vakuum-Neutralität: Der Grundzustand ist zentrumsneutral, χ_vac ≡ 1. Begründung (Handargument, nicht Lean): T hat einen strikt positiven Kern, also nach Perron–Frobenius einen einfachen positiven Grundzustand, und die Zentrumswirkung kommutiert mit T und erhält Positivität.
- Am Kreuzungspunkt gilt rectDefect ≤ δ = 1/160. Daraus folgt A ≤ e^{δ/8} − 1 < 1/1279 (`entry_forces_spectral`), also 1 − λ/Z = A/(1+A) < 1/1280.
- Mit `sector_converse` folgt |Z_c/Z − 1| < 1/640 für alle c. Nach Fourier über C ist das Gewicht jedes nichttrivialen elektrischen Flusssektors < 1/640.
- **Befund:** E2, auch in der minimalen Form aus Abschnitt 3, ist äquivalent dazu, dass in Kästen bei beliebig schwacher Kopplung der elektrische Fluss unterdrückt ist (Kasten ≫ Korrelationslänge). Das ist die endliche Skalenlücke selbst (O-1, D252/D264; DO-NOT-RE-ATTACK der gruppenblinden Rekombination).
- E2 ist also **keine neue Pflicht und keine Vereinfachung**. Es ist die bekannte Restpflicht in Sektorform. Eine Äquivalenz mit dem Clay-Problem wird **nicht** behauptet.
- Eine echte Rückwärtsrichtung von dieser Form aus wurde nicht gefunden. Insbesondere würde der Tomboulis-Ansatz (Vortex-Freie-Energie) genau diese Unterdrückung liefern, aber er ist im Korpus als unbewiesen markiert (EXTERN, umstritten).

**Was bleibt offen:**
- E2, also die Flussunterdrückung bei schwacher Kopplung auf festem physikalischem Kasten;
- die Lean-Lücken (i)–(iii) von E1;
- n-Punkt bei mehreren Zeiten, O(4) und Rekonstruktion.

Theorem A ist **nicht** unbedingt bewiesen.

### 17.31 E1-Formalisierung: Laplace-Spezialisierung, H¹ für alle L; E2: exakte Kreuzungslogik (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)

**Reuse-Protokoll.**
- Korpussuche durch einen Haiku-Agenten (read-only, Bericht `$S/e2/haiku_corpus.md`):
  - Kein Korpusergebnis liefert CP.
  - Die Teleskop-Identität ist im Korpus nicht zu finden.
  - Monotonie von f_L in β ist nicht bewiesen (`monotonie_vorzeichen.md`, E5/R26 Vermutung).
  - Berührte Ausschlüsse: D172 (Tomboulis–Yaffe), Migdal–Kadanoff, Jensen/GKS, β-Verschiebung, Lüscher-Toron, X04.
- Mathlib-Wiederverwendung: `mul_meas_ge_le_lintegral₀` (Markov), `lintegral_tsum`, `Real.summable_pow_mul_exp_neg_nat_mul`, `Finset.sum_range_sub`.

**1. Lean, neu (nur Standardaxiome, ohne `sorry`).**

`YM_TONN_CrossingE2`:
- `crossing_iff`: β⁺ → ∞ ⟺ ∀ B, schließlich in L ∃ β ≥ B mit D_L(β) ≤ δ. Das ist die schwächste hinreichende Bedingung, und sie ist zugleich notwendig.
- `crossing_iff_monotone`: Ist D_L monoton in β, ist diese Bedingung genau „∀ B, schließlich D_L(B) ≤ δ“. Gemeint ist die Schwelle δ, nicht der Abfall gegen 0.
- `laplace_upper` und `laplace_upper_real`, mit `shell_summable`: Aus g ≤ 0 und μ{g > −t} ≤ K t^p folgt ∫⁻ e^{βg} ≤ C_p K β^{−p} mit C_p = Σ_j e^{−j}(j+1)^p < ∞.
- `laplace_lower`: ∫⁻ e^{βg} ≥ e^{−1} μ{g > −1/β}.
- `laplace_ratio`: Aus Z_c ≤ Aβ^{−p}, Z ≥ bβ^{−q} und q < p folgt schließlich Z_c ≤ Z/2.
- `E1_of_laplace`: verbindet das Ergebnis mit `YM_TONN_sector_lower`. Für alle großen β gilt dann λ ≤ (1 − 1/(2|C|)) Z. Über `rectDefect_ge_of_excited` und `ivt_trajectory_of_excited` folgt die Kreuzung.

`YM_TONN_TwistCohomology`:
- `twisted_H1_zero` und `twisted_H0_zero`: Auf dem Gitter-de-Rham-Komplex des 4-Torus der Seitenlänge L (beliebiges L, beliebiger Körper) mit einer Koeffizientenlinie mit Charakteren ε gilt: Ist ε_{μ₀} ≠ 1, dann ist H¹ = 0 und H⁰ = 0.
- Beweis: kontrahierende Homotopie ξ = (ε_{μ₀} − 1)⁻¹ Σ_{k<L} ω_{μ₀}(x + k e_{μ₀}). Mit der Geschlossenheit teleskopiert dξ_ν zu (ε_{μ₀} − 1)⁻¹(ω_ν(x + L e_{μ₀}) − ω_ν(x)) = ω_ν(x).
- Damit sind Künneth und lokale Systeme (EXTERN in §17.29) für diesen Schritt **eliminiert**.
- Anwendung: Am Twist-Eater zerfällt ad für SU(2) in drei Linien mit (ε₀, ε₁) = (+,−), (−,+), (−,−). Für SU(N) sind es N²−1 nichttriviale Charaktere von Z_N × Z_N. Jede Linie hat ein ε ≠ 1.
- Der Rust-Lauf (L = 2, 3) stimmt damit überein. Er ist Konsistenzprüfung, nicht Beweis.
- Die Übertragung des Überlagerungsmodells (quasi-periodisch) auf den Torus mit Randtwist ist Eichäquivalenz (Standard, Hand).

**2. Was für E1 in Lean noch fehlt.** Es gibt genau drei benannte Bausteine. Keiner davon ist in Mathlib oder im Rahmen vorhanden. In `E1_of_laplace` sind sie als explizite Hypothesen sichtbar, nicht versteckt.
- (G) Geometrie: Volumenschranken der Unterniveaumengen der Wilson-Wirkung unter dem Haar-Maß auf G^M.
  - verdrillt: μ{S_c > S_max − t} ≤ K t^p;
  - unverdrillt: μ{S > S_max − t} ≥ c t^q;
  - mit p − q = 3(N−1)/2 > 0.
  - Hand: Linearisierung der Wirkung = Σ_p |d¹X|² (jetzt mit H¹ = 0 aus Lean), Morse–Bott und Röhrenvolumen. Es fehlen Haar-Volumenschranken auf SU(N) in Exponentialkoordinaten. Mathlib hat keine Riemannsche Volumentheorie auf Matrix-Lie-Gruppen, und G ist im Rahmen abstrakt.
- (S) Spurformel für den Wilson-Kern mit eingefügter Zentrumswirkung Ω: Z_c = Tr(Ω T^L) = Σ_n μ_n^L ⟨φ_n, Ω φ_n⟩ mit Ωφ₀ = φ₀.
  - Diese Form braucht keine simultane Diagonalisierung, die Diagonalelemente in der T-Eigenbasis genügen. Es gilt Z − Z_c ≤ 2 Σ_{n≥1} μ_n^L.
  - Ansatzpunkt: GramTransfer/D20Kernel (T = Σ ⟨ψ_α, ·⟩ ψ_α).
- (P) Ωφ₀ = φ₀: Perron–Frobenius für den positiven Kern. Hand.

Status E1: BEDINGT in Lean, mit genau (G), (S), (P) als Hypothesen. H¹ und die Laplace-Analytik sind jetzt in Lean. Die singulären Strata werden weiterhin nicht gebraucht.

**3. E2: exakte Logik und Ergebnis der Abstraktion.** Die Abstraktion stammt von einem Haiku-Agenten (Bericht `$S/e2/haiku_mechanism.md`). Ich habe sie an der Primärquelle geprüft.
- Die exakte Zielbedingung ist CP = `crossing_iff`, schwächer als fester β-Abfall. Bei Monotonie in β fällt CP mit der Schwelle bei festem β zusammen (Lean).
- **Gegenmodell (bewiesen auf f-Ebene, nachgerechnet):** f_L ≡ 8 log(4/3)·min(β, 1) erfüllt Stetigkeit, f(0) = 0, den E1-Endpunkt, die Sektor-Unterschranke und die Teleskop-Identität (F_L = g/15 ⇒ 16F_L − F_{2L} = g). Trotzdem gilt β⁺ ≡ δ/M, also scheitert CP.
- ⇒ Die vorhandenen Identitäten **erzwingen CP nicht**. Es ist neue quantitative Information nötig. Ob sich das Modell zu einer echten Transferfamilie heben lässt, ist offen. Das ändert aber nichts an dem Schluss, dass die abstrakten Daten nicht ausreichen.
- Die einzige nicht ausgeschlossene Kandidatenform ist das Lückenfenster (M2): für jedes B Kopplungen β_L ∈ [B, β_L^{E1}] mit L·Δ_L(β_L) → ∞ und summierbarem angeregtem Spektrum.
  - U(1)-Kontrolle: Photonlücke ~2π/L ⇒ L·Δ = O(1), der Mechanismus schweigt, korrekt (Schätzung).
  - G₂: braucht kein Zentrum.
  - Status: VERMUTUNG (Agent 0.3).
  - Eigene Bewertung: Da Δ_L(β) → Δ_∞(β), verlangt M2 eine Massenlücke bei beliebig schwacher Kopplung. Strikt schwächer als „an jedem β“ ist das nur durch die Wahl der Kopplungsfolge. Mit realistischem Skalierungsverhalten f_L ≈ F(L/ξ(β)) ist das kein Gewinn.
- Teleskop-Identität (Hand): Σ_k 16^{−k} f_{2^k L} = 16(Z(L⁴) − L⁴φ). Daraus folgt f_L ≤ 16 F_L. Das ist keine neue Kleinheit, F_L ist dieselbe endliche Größe (Agent: WIDERLEGT als eigener Mechanismus, 0.85; eigene Prüfung bestätigt).
- **Ergebnis:** CP ist die richtige, schwächste Zielform (Lean). Ihr Beweis verlangt eine Lückenschranke im endlichen Volumen bei schwacher Kopplung. Das ist die bekannte Restpflicht O-1. Es gibt keine neue Pflicht und keine Clay-Äquivalenzbehauptung. Ein Rust-Lückentest ist nicht durchführbar: Der Hilbertraum L²(SU(2)^{3L³}) ist schon für L = 2 nicht exakt diagonalisierbar. Ich habe ihn deshalb nicht gebaut.

**Theorem A:** nicht unbedingt bewiesen. Offen sind: E1-Bausteine (G), (S), (P); E2 (CP); die n-Punkt-Funktionen bei mehreren Zeiten; O(4); die Rekonstruktion; die Nichttrivialität.

### 17.32 E1 im Wilson-Rahmen: (S) und (P) geschlossen, E1 auf (G) reduziert; E2 neu bewertet (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)

**Reuse-Protokoll (2026-12-19).** Wiederverwendet: `hasSum_wilson_kernel`, `psi`, `ehalf`, `K0`, `YM_TONN_wilson_cyclic(_transport)`, `cyc_cast`, `YM_TONN_transferFamily_wilson` (Wilson-Kern), `Top`, `isCompactOperator_Top`, `Top_isSymmetric`, `Top_nonneg` (GramTransfer), `YM_TONN_exists_eigenbasis` (TransferTrace), `YM_TONN_rectDefect_ge_of_excited`, `YM_TONN_ivt_trajectory_of_excited` (IVTTrajectory). Aus Mathlib: `measurePreserving_pi`, `measurePreserving_mul_left`, `integral_exp_pos`, `StronglyMeasurable.integral_prod_right`, `Lp.compMeasurePreserving`. Eine Haar-Volumenbibliothek für SU(N) existiert weder in Mathlib noch im Korpus. Deshalb wurde (G) nicht gebaut, wie vom Owner verlangt.

**1. (S) Spurformel, Lean (Standardaxiome).**
- `YM_TONN_TwistTrace`:
  - `YM_TONN_twisted_trace`: Σ_n μ_n^{k+1} ⟨VΩ φ_n, φ_n⟩ = ∫ Π_s K(x_s, nxt Ω x s). Das gilt für jedes maßerhaltende Ω und jede Eigenbasis von T = Top(vec ψ).
  - `YM_TONN_inner_Top_kernel`, `YM_TONN_quad_V`.
- `YM_TONN_CenterTwist`, die konkrete Zentrumstransformation `twc z μ₀`. Sie multipliziert jede räumliche Kante (x, μ₀) mit x_{μ₀} = n_{μ₀} − 1 mit dem zentralen z.
  - `A'_twc`, `B'_twc`: Die Wirkung ist invariant, weil z in jeder Plakette kürzt.
  - `measurePreserving_twc`: folgt aus der Linksinvarianz von η.
  - `YM_TONN_kern_twc`: K(Ωu, Ωu′) = K(u, u′).
  - `YM_TONN_twisted_pos`: Z_c > 0.
  - Die geschlossene Kette nxt Ω ist die Zeitrand-Identifikation x_ℓ = Ω x_0, also die 't-Hooft-verdrillte Zustandssumme in der (0, μ₀)-Ebene.

**2. (P) eliminiert, Lean.** Ωφ₀ = φ₀ wird nicht gebraucht.
- `YM_TONN_top_rigid`: Bei einfachem Top-Eigenwert gilt ⟨φ₀, Vφ₀⟩ = ±1.
- `YM_TONN_sector_kernel` deckt alle drei Fälle ab (entartet; w₀ = +1; w₀ = −1 mit Z_c > 0). Aus Z_c ≤ Z/2 folgt μ_top^ℓ ≤ 3 Σ_{n≠top} μ_n^ℓ.
- Die Hand-Annahme „Vakuum-Neutralität“ aus §17.30 ist damit überflüssig. Status: ELIMINIERT.

**3. Brücke Eigenbasis ↔ IsTransferFamily, Lean (`YM_TONN_E1Wilson`).**
- `exists_top`: Ein summierbares, nichtnegatives Spektrum mit positivem Eintrag hat einen Top-Index.
- `excited_unique`: Das angeregte Gewicht hängt nur von Z ab. Haben zwei Spektren für alle ℓ ≥ 1 dasselbe exp Z(ℓ), dann stimmen die normierten angeregten Gewichte überein (Wachstumsvergleich (b/a)^ℓ ≤ C).
- `YM_TONN_E1_kernel` (abstrakt) und `YM_TONN_E1_wilson`: Jede Transferdarstellung μ, c der Wilson-Würfelbox L⁴ (Richtung 0) hat excited μ (k+1) ≥ 1/3, **einzige Hypothese (G): Z_c ≤ Z/2** bei ℓ = k+1.
- `YM_TONN_ivt_trajectory_of_G`, Endsignatur geprüft (`#check`):
  - Hypothesen: IsRep rt ι, z zentral, μ₀, δ ∈ [0, 1/2], und hG: ∀ L ∃ βt ≥ 0 mit Z_c(βt; (L+1)³, ℓ = L+1) ≤ Z(…)/2.
  - Schluss: ∃ β(·) ≥ 0 mit rectDefect(WilsonZ(β L), A1(L+1)) = δ für alle L.
  - E1 ist damit aus den Annahmen des Trajektoriensatzes auf (G) reduziert. Sonst gibt es keine Hypothesen.

**4. Kette ohne versteckte Annahmen.** Status je Glied:
- getwistete Kohomologie H¹ = 0: Lean, §17.31;
- Hesse/Laplace: Lean (Analytik `laplace_*`, `E1_of_laplace`);
- Haar-Volumina: OFFEN, das ist (G);
- verdrillte Spur: Lean, (S);
- Sektorvergleich: Lean, ohne (P);
- Defektkreuzung und Trajektorie: Lean.

Die Laplace-Bausteine (`E1_of_laplace`) und die verdrillte Integraldarstellung sind noch nicht in Lean verbunden. Für (G) fehlen:
- die Identifikation des verdrillten Zyklusintegrals mit dem Wirkungsintegral über G^M mit verdrillter Wirkung S_c (Umkehrung von `wilson_transfer` mit Twist);
- die Volumenschranken μ{S_c > S_max − t} ≤ K t^p und μ{S > S_max − t} ≥ c t^q mit p − q = 3(N−1)/2;
- die Klassifikation der verdrillten flachen Konfigurationen.

**Vakuitätsprüfung (reuse-first §23).**
- z = 1 oder eine Gruppe mit trivialem Zentrum (G₂): Dann ist Ω = id, und hG würde Z ≤ Z/2 bei Z > 0 verlangen, also ist hG **unerfüllbar**. Dieser E1-Weg gilt nur für Gruppen mit nichttrivialem Zentrum (SU(N), z ≠ 1). G₂ braucht einen anderen Mechanismus. Das ist bekannt und keine neue Pflicht.
- μ₀ = 0 (Zeitrichtung): twc wirkt auf keine räumliche Kante, also ebenfalls Ω = id und hG unerfüllbar. μ₀ muss räumlich sein.

**5. E2 neu bewertet (konkrete Wilson-Struktur).**
- **Lean, neu:** `YM_TONN_E2_necessary`. Aus rectDefect(A1 L) ≤ δ folgt excited μ L ≤ e^{δ/8} − 1 für jede Transferdarstellung. Der Beweis ist ein direktes Korollar von `rectDefect_ge_of_excited`.
- Die Umkehrung (Hand, aus `purity_two_sided`, obere Schranke d ≤ 2 log(1+A) je Richtung): Kleine angeregte Gewichte auf den beteiligten Boxen ergeben einen kleinen Defekt.
- ⇒ **CP ist äquivalent zu einer Dominanz des Top-Eigenwerts im endlichen Volumen.** Für alle B gibt es L_B, sodass für alle L ≥ L_B ein β ≥ B existiert mit Σ_{j≥1}(μ_j/μ₀)^L klein auf dem Würfel L³ bei Zeitausdehnung L. Die Äquivalenz in der Rückrichtung ist Hand, nicht Lean.
- Das ist schwächer als eine Massenlücke im unendlichen Volumen. Gebraucht wird nur ein β pro L, mit beliebigem Wachstum von L_B, und nur endliche Boxen.
- Es ist aber eine quantitative Spektralaussage im endlichen Volumen. Kern > 0 ist Lean (`kern_pos`). Daraus folgt nach Jentzsch/Perron–Frobenius (EXTERN, nicht formalisiert) für jedes L eine Lücke m_L(β) > 0. Was fehlt, ist m_L·L → ∞ entlang L ≥ L_B(β).
- **Kontrollmodelle:**
  - U(1)/Maxwell: Photonlücke ~2π/L, also bleibt m_L·L = O(1), und der Mechanismus muss dort scheitern (korrekt).
  - G₂: Der Zentrums-Twist ist nicht verfügbar. Die Dominanzaussage selbst braucht aber kein Zentrum.
- **Kein Schluss**, dass eine Massenlückenschranke der einzige Mechanismus ist. Es gibt mögliche Wege zur Dominanz im endlichen Volumen ohne Lücke im unendlichen Volumen. Ein Beispiel ist eine Sektorzerlegung über Zentrums-/Flusssektoren (für SU(N)), die die angeregten Gewichte durch verdrillte Zustandssummen nach **oben** beschränkt, also das Gegenstück zu E1. Status: HYPOTHESE, ungeprüft, mit Nullhypothese: Die Flusssektoren tragen bei schwacher Kopplung nicht den Hauptteil des angeregten Gewichts (Glueball-Zustände im trivialen Sektor). Dann trägt dieser Weg nicht.

**Theorem A:** nicht unbedingt bewiesen. Offen sind:
- (G) als einzige E1-Hypothese, nur für Gruppen mit nichttrivialem Zentrum;
- E2 (CP ⇔ Dominanz im endlichen Volumen);
- Kontinuum, Nichttrivialität, Mehrzeit-Korrelationen, O(4), Rekonstruktion.

**Zweitprüfung (Haiku-Refuter, Owner-Freigabe, 2026-12-19).** Urteil: *prototype*, Konfidenz 0.65. Ich habe jeden Befund an der Primärquelle nachgeprüft.
- **Bestätigt:**
  - Die Reduktion ist ein treuer bedingter Satz. Einzige Zusatzhypothese ist hG.
  - Die Buchführung stimmt: Box (L+1)³, ℓ = L+1, Richtung 0. Aus 1/3 folgt 1/15.
  - `excited_unique` ist eine echte Verbindung, keine Umbenennung.
  - Für z = 1, μ₀ = 0 und G₂ ist hG unerfüllbar. Das deckt sich mit der Vakuitätsprüfung oben.
- **Präzisiert:** Dass das verdrillte Zyklusintegral die 't-Hooft-Zustandssumme der (0, μ₀)-Ebene ist, steht nur im Docstring und ist kein Lean-Satz. In Lean bewiesen ist Tr(VΩ T^ℓ) für die räumliche Zentrumstransformation Ω. Das genügt für E1. Die Identifikation mit dem Wirkungsintegral gehört zu (G).
- **Abweichung, offen:** Der Refuter erwartet Z_c/Z ~ exp(−cβL²). Die eigene Laplace-Analyse (§17.30/31) erwartet ein Potenzgesetz β^{−3(N−1)/2}, weil verdrillte flache Konfigurationen existieren. Diese Faktenfrage wird zur Hypothese mit Probe und nicht abgestimmt. Für E1 genügt jede der beiden Formen (→ 0).
- **Nächste Probe (Vorschlag):** numerisches Verhältnis Z_c/Z für SU(2), L = 2, auf einem β-Gitter mit Fehlerbalken, in Rust. Das ist Evidenz, kein Beweis.

### 17.33 (G): konkrete SU(2)-Instanz in Lean, numerische Prüfung von hG, ehrlicher Stand der Haar-Geometrie (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)

**Reuse-Protokoll (2026-12-19).** Mathlib-Stand: `Matrix.specialUnitaryGroup` ist rein algebraisch. Es gibt keine Topologie, keine Kompaktheit und kein Haar-Maß für SU(N), und keine Lie-Karten. Vorhanden sind:
- `Quaternion` mit Skalarprodukt;
- `Metric.unitSphere.instGroup` und `instIsTopologicalGroup` für die Einheitssphäre einer normierten Divisionsalgebra;
- `Measure.toSphere` mit `toSphere_apply'`;
- `toSphereBallBound`, eine untere Kugelschranke ~ε^4. Sie ist **nicht scharf**, scharf wäre ε^3. Sie taugt nicht für die Exponenten.
Entscheidung: SU(2) ≅ S³ ⊂ ℍ als konkrete Gruppe (ADAPT). Für SU(N), N ≥ 3, fehlt jede Maßinfrastruktur.

**1. Lean (Standardaxiome), `YM_TONN_SU2`:**
- `SU2 = sphere (0:ℍ) 1` mit `haarSU2 = (σ univ)⁻¹ • σ`, wobei σ = volume.toSphere.
- `toSphere_map_mul`: Die Linksmultiplikation ist eine lineare Isometrie von ℍ, also bleiben volume und toSphere erhalten. Daraus folgen `IsProbabilityMeasure` und `IsMulLeftInvariant`.
- `isRep_SU2`: rt = Re (= tr/2), ι = (Re, I, J, K).
- `neg_one_central`.
- `YM_TONN_ivt_trajectory_SU2`: der Trajektoriensatz für SU(2). **Einzige Hypothese: hG**, mit z = −1 und μ₀ = 1.
- Das ist die erste konkrete nichtabelsche Instanz des Rahmens. Alle Strukturannahmen sind nicht leer.

**2. Numerische Evidenz für hG (Rust, `solver/ym_zc_probe/`).**
- Methode: Metropolis plus thermodynamische Integration log R = −β∫⟨Σ_tw rt⟩_s ds; n = 3 Seeds; Quellen-sha256 zc.rs 2073aecb…, zcl.rs 87f2efec….
- **L = 0** (1⁴, ℓ = 1), R = Z_c/Z: β = 1: 0.412 ± 0.001; β = 2: 0.130; 4: 2.2e-2; 8: 4.8e-3; 16: 1.3e-3; 32: 5.2e-4; 64: 3.9e-4.
- **L = 1** (2⁴, ℓ = 2): β = 1: 0.967; β = 2: 0.280 ± 0.005; 4: 1.5e-2; 8: 6e-4. Bei β = 16 ist die Streuung ±1.6 in log R, also nicht belastbar.
- ⇒ hG gilt für L = 0, 1 numerisch schon bei β = 1–2 (EVIDENZ, kein Beweis).
- Die Refuter-Erwartung exp(−cβL²) ist bei L = 0 nicht bestätigt: Die Abnahme ist subexponentiell.
- **Anomalie (Ledger):** Die lokale Steigung bei L = 0 und 32 → 64 beträgt −0.39 ± ~0.1. Die Laplace-Oberschranke verlangt asymptotisch ≤ −3/2. Mögliche Erklärungen:
  - Metropolis-Artefakt (Tunneln im s-Integral);
  - Vorfaktor-Übergang;
  - Fehler in der Exponentenrechnung für das 1⁴-Gitter, wo der Kommutator bei U = 1 quartisch degeneriert. Das betrifft nur die untere Schranke von Z und würde dort helfen; eine langsamere Abnahme erklärt es nicht.
  - Status: OFFEN.
  - Nächste Probe: Parallel Tempering in s, 10⁶ Sweeps, β ∈ {32, 64, 128}.

**3. Was für ein unbedingtes E1 (SU(2)) noch fehlt (Lean).** Keiner dieser Punkte ist in diesem Lauf erledigt:
- G2: verdrilltes Zyklusintegral = ∫ exp(β S_c) über die Kantenkonfigurationen (Umkehrung von `wilson_transfer` mit nxt Ω), mit Baum-Eichfixierung als exakte Haar-Identität.
- G3: scharfe Kugelvolumina auf S³: c r³ ≤ η(B(1, r)) ≤ C r³. Die Mathlib-Schranke ist nur r⁴.
- G4: untere Schranke von Z über das reguläre flache Stratum. Gebraucht werden die Torus-Familie (Randkanten-Holonomien in einem gemeinsamen U(1)), Koordinaten, die Röhrenabschätzung und S − S_max ≥ −C·dist².
- G5: verdrillte Seite. Gebraucht werden:
  - die Gitterklassifikation der verdrillt-flachen Konfigurationen (iσ₁/iσ₂-Paar bis auf Eichung);
  - die Hesse-Nichtentartung aus `twisted_H1_zero` (die Ad-Zerlegung in drei ℤ/2-verdrillte abelsche Komplexe, alle nichttrivial);
  - Taylor mit Rest in Exponentialkoordinaten;
  - Kompaktheit für das Komplement;
  - die Überdeckungszahl der Eichbahn.
- G6: Einsetzen in `laplace_upper/lower`, `E1_of_laplace` (vorhanden).
- Aufwand: G2 und G3 sind mittelgroß. G4 und G5 sind groß (lokale Lie-Geometrie auf (S³)^M ohne Bibliothek). Für SU(N), N ≥ 3, kommt die gesamte Maß- und Topologie-Infrastruktur hinzu.
- **E1 ist damit NICHT unbedingt zertifiziert.** Status: BEDINGT auf hG. hG ist für SU(2) bei L = 0, 1 numerisch gestützt.

**4. E2 (β⁺(L) → ∞).**
- Nicht angegriffen, weil E1 nicht unbedingt ist.
- Stand aus §17.32: Lean `YM_TONN_E2_necessary`. CP verlangt Dominanz im endlichen Volumen.
- Kein neuer Mechanismus, keine Wiederaufnahme ausgeschlossener Wege.

### 17.34 SU(2): G3 zertifiziert; G2 + G4/G5 für die Einplatzbox (L = 0) zertifiziert, hG(0) unbedingt (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)

**Reuse-Protokoll (2026-12-19).**
- Eigene Module wiederverwendet: `YM_TONN_SU2` (haarSU2, toSphere_map_mul), `CrossingE2` (laplace_upper_real, laplace_lower, laplace_ratio), `CenterTwist` (kern_eq, A'_twc), `WilsonSlice` (A', B').
- Mathlib: `Measure.toSphere_apply'`, `Quaternion.linearIsometryEquivTuple`, `PiLp.volume_preserving_ofLp`, `volume_pi_pi`, `Submodule.reflection_sub` (Householder), `measurePreserving_piCongrLeft/piFinSuccAbove/finTwoArrow/funUnique`.
- Nicht verwendbar: Mathlibs `toSphereBallBound` (ε⁴, nicht scharf). Es gibt keine Lie-Geometrie; alles ist Quaternionen-Algebra plus Koordinatenboxen.

**1. G3 (Lean, `YM_TONN_SU2Volume`, Standardaxiome).**
- Streifen S_J(r) = {x ∈ S³ : |x_j| < r, j ∈ J}.
- `toSphere_strip_le`: σ(S_J(r)) ≤ 4 ∏ (2r bzw. 2), über Kegel ⊂ Box.
- `toSphere_hstrip_ge`: σ(S_J(r) ∩ {x_{j0} > 0}) ≥ 4 ∏ (r/2, 1/8, 1/16), über Box ⊂ Kegel, wobei |v| ∈ (1/2, 1).
- `YM_TONN_haar_ball_cube`: ∃ 0 < c, C mit c r³ ≤ haarSU2(B(g, r)) ≤ C r³ für alle g und 0 < r ≤ 1.
  - Kugeln: B(1, r) ⊂ S_{123}(r) und S_{123}(r/3) ∩ {Re > 0} ⊂ B(1, r).
  - Andere Zentren folgen aus der Linksinvarianz.

**2. G4/G5 für L = 0 (Lean, `YM_TONN_SU2Single`, Standardaxiome).** Modell: SU(2)⁴ ∋ (a, b, c, d), a temporal, Twist in der Ebene (a, b).
- Defizite: D_tw = ½‖ab+ba‖² + ½Σ‖xy−yx‖² (5 Paare); D_un = ½Σ‖xy−yx‖² (6 Paare).
- Algebraische Bausteine:
  - `twisted_point`: ‖ab+ba‖, ‖ac−ca‖, ‖bc−cb‖ < ε ≤ 1/10 erzwingt |Re a|, |Re b| < ε/2. Im Spiegelungsrahmen von a (R a = a₀ + α i) gilt |(Rb)₁| < 2ε und |(Rc)_{1,2,3}| < 2ε.
  - Beweisweg: Lagrange-Form ‖xy−yx‖² = 4((1−x₀²)(1−y₀²) − (⟨x,y⟩−x₀y₀)²), die nur Skalarprodukte enthält und daher rahmeninvariant ist; dazu Re(x⁻¹yx) = Re y.
- Volumen:
  - `vol_tw`: μ⁴{D_tw < t} ≤ K t^{9/2} für alle t > 0. Fubini in drei Stufen: ε¹ für a, ε² für b, ε³·ε³ für c, d. Die Isometrie-Invarianz von σ (`toSphere_isom`) überträgt die gedrehten Streifen auf Koordinatenstreifen.
  - `vol_un`: μ⁴{D_un < 1/β} ≥ c β⁻³ für β ≥ 1, über die Box B(1, δ)⁴ mit ‖xy−yx‖ ≤ 2‖x−1‖‖y−1‖ und δ = (13β)^{-1/4}.
- Laplace: `Ztw_upper` ergibt Z_tw e^{−6β} ≤ A β^{−9/2}; `Zun_lower` ergibt ≥ b β⁻³ für β ≥ 1. `YM_TONN_single_site_ratio` gilt für schließlich alle β (p − q = 3/2).

**3. G2 für L = 0 (Lean, `YM_TONN_SU2SingleBridge`, Standardaxiome).**
- `A'_eq`, `B'_tw`, `B'_un`: Die Slice-Wirkungen der Box n ≡ 1 sind exakt 6 − D_tw bzw. 6 − D_un. Der Twist z = −1 sitzt auf dem Randlink μ₀ = 1, und bd 1 gilt überall.
- `e3`/`mp_e3`: maßerhaltende Identifikation der Linkvariablen mit SU(2)³.
- `YM_TONN_twisted_integral_L0` und `YM_TONN_untwisted_integral_L0`: Die Kernintegrale aus hG bei L = 0 sind gleich e^{6β} Z_tw bzw. e^{6β} Z_un.
- **`YM_TONN_hG_L0`: Hypothese (G) von `YM_TONN_ivt_trajectory_SU2` gilt bei L = 0 unbedingt.**

**4. Status (ehrlich).**
- BEWIESEN (Lean, Standardaxiome, cert13): G3; hG(L = 0).
- OFFEN: hG(L) für L ≥ 1, also G2 für allgemeines L und G4/G5 auf dem 4D-Gitter (L+1)⁴.
  - Die L = 0-Beweisstruktur ist die Vorlage: Zeit-Fubini (dreieckige Plakettenbedingungen, je Link ein Faktor t^{3/2}) reduziert auf Holonomien, und die Holonomiestufe ist genau das hier bewiesene Einplatzproblem.
  - Formal fehlt die Gitterkombinatorik dieser Reduktion (axiale Eichung bzw. Dreiecksordnung der Links und der Plaketten).
- `YM_TONN_ivt_trajectory_SU2` hat daher weiterhin hG ∀L als Hypothese. **E1 für SU(2) ist NICHT unbedingt zertifiziert**; zertifiziert ist der Fall L = 0.
- E2: nicht angegriffen (Voraussetzung E1 ∀L fehlt).

**5. MC-Anomalie (aktualisiert).**
- Der Satz liefert R(β) = Z_c/Z ≤ (A/b) β^{−3/2} für β ≥ 1 bei L = 0, mit unbekannter, möglicherweise großer Konstante.
- Asymptotisch muss die lokale Steigung also ≤ −3/2 werden. Die gemessene Steigung −0.39 (β 32 → 64) liegt außerhalb des asymptotischen Bereichs oder ist ein Sampling-Artefakt. Die frühere Hypothese „Exponentenfehler“ ist für L = 0 widerlegt.
- Status: INCONCLUSIVE.
- Nächste Probe: Parallel Tempering in s oder direkte Quadratur der auf Konjugationsklassen reduzierten 1⁴-Integrale bei β ∈ {32, 64, 128}.

**6. Nachtrag (Build und Korollar).**
- `YM_TONN_ivt_trajectory_SU2_from1`: Der SU(2)-Trajektoriensatz setzt hG nur noch für L ≥ 1 voraus; L = 0 wird durch `YM_TONN_hG_L0` geliefert.
- cert13: 61 Module, rc 0, 0 Fehler. Die Korrespondenz des hG(0)-Statements mit dem Trajektoriensatz ist typgeprüft.

### 17.35 hG(L) für alle L: Beweisplan (axiale Eichung + Einplatz-Reduktion) und Lean-Fortschritt (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)

**Wiederverwendungsprotokoll (2026-12-19).** Eigenes Repo `formal/` nach axial/holonomy/tree/Stokes durchsucht: keine Eich-Baum-Infrastruktur (UVHolonomy, CoupledSurface behandeln anderes). GitHub-Code-Suche „plaquette language:Lean“ sowie „lattice gauge lean4“: physlib `OpenSquareLattice/SpanningTree.lean` (abelsch, offenes 2D-Gitter, Kammbaum) → PATTERN_ONLY; weitere Treffer (lluiseriksson, yukeins, itakura) nicht passend zu Definitionen/Maß → REFERENCE_ONLY. Entscheidung: COMPOSE (G3 `haar_ball_cube`, `vol_tw`, `vol_un`, `laplace_*`, `kern_eq`, `wilson_transfer`) + RESEARCH nur für die Gitterkombinatorik.

**Satz (Plan, Status OFFEN bis Lean).** Für jedes L und SU(2) gilt hG(L): ∃ β mit Z_tw ≤ Z/2.

Beweisidee (n = L+1, V = n⁴, Twist Π = (0,1)-Plaketten mit x₀ = x₁ = n−1):
1. *Brücke:* Kern-Integrale = ∫ exp(β S_σ(U)) dU mit S_σ = Σ σ_p Re P_p (σ = −1 genau auf Π); D_σ = N − S_σ = Σ_p ‖P_p − σ_p‖²/2 ≥ 0.
2. *Axiale Eichung:* Baum T = {(x,μ): x_μ ≠ n−1, x_ν = 0 ∀ ν<μ} (V−1 Kanten), Pfadprodukt P(x) entlang 3→2→1→0; V_e = P(x) U_e P(x+μ)⁻¹ ist 1 auf T; Plaketten werden konjugiert (D invariant). U ↦ (U|_T, V|_{¬T}) maßtreu (Rechts-/Links-Translation je Koordinate, P hängt nur von T ab).
3. *Freie Holonomien:* H = {((n−1)μ̂, μ)}; Ziel c_e(h) = h_μ falls x_μ = n−1, sonst 1. P(c) = 1 außer an Ecken x_μ = x_ν = n−1, dort [h_μ,h_ν].
4. *Fortpflanzung (oben):* jede übrige Kante e hat eine Nicht-Kommutator-Plakette, deren andere Kanten Baum oder kleineren Rang haben (Fall A: kleinste ν<μ mit x_ν ≠ 0, Plakette (x−ν̂; ν,μ); Fall B: x_μ = n−1, kleinste ν>μ mit x_ν ≠ 0, Plakette (x−ν̂; μ,ν)); Rang (3−μ)M + Σx. Daraus ‖V_e − c_e‖ ≤ 3^{rang} √(2t), wenn D_σ < t, und an den Ecken ‖[h_μ,h_ν] − σ_{μν}‖ ≤ C√t ⇒ Dtw₄(h) ≤ C t.
5. *Volumen:* oben μ{D_σ < t} ≤ vol_tw(Ct)·(C t^{3/2})^{|R|} ~ t^{9/2 + 3|R|/2}; unten μ{D < 1/β} ≥ vol_un·(c β^{-3/2})^{|R|} ~ β^{-(3 + 3|R|/2)} (Produkt von Kugeln um c_e(h), keine Bianchi-Identität nötig). |R| = 3V − 3 kürzt sich; Exponentendifferenz 3/2 wie bei L = 0.
6. `laplace_ratio` ⇒ ∀ᶠ β, Z_tw ≤ Z/2.
Kein Gitter-Stokes, keine Rechteck-Lemmata: die Fortpflanzung ersetzt sie.

**Stand §17.35 (2026-12-19, abends): Plan vollständig in Lean umgesetzt.** Die Schritte 1–6 sind BEWIESEN (Standardaxiome, kein sorry), dazu die verdrehte Transfer-Faktorisierung (G2 für jedes L, Modul `YM_TONN_TwistBridge`). Damit gilt `YM_TONN_hG_all`, und `YM_TONN_ivt_trajectory_SU2_uncond` ist hypothesenfrei.
- cert14: 67 Module, alle fehlerfrei.
- Haiku-Refuter: confirmed, 0.88.
- Reproduce: `python3 $S/cert14/build.py`, danach `lean esaudit/S.lean` mit `LEAN_PATH=…:$S/cert14`.
- Grenzen wie im LEDGER: kein Theorem A, keine Massenlücke, β_L nicht gleichmäßig, nur SU(2). E2 bleibt OFFEN.

### 17.36 E1 strikt (β_L > 0) und Einordnung von E2 (2026-12-19) (Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)
- **`YM_TONN_hG_all_pos`: BEWIESEN** (Standardaxiome).
- **E2, Form `hE2`:** gleichmäßig für b ∈ [0, B] fällt der Defekt bei L → ∞ unter δ. Das betrifft die umgekehrte Limesreihenfolge zu E1. Die E1-Konstanten wachsen mit L, also liefert E1 keinen Beitrag zu E2 (verified am Lean-Text).
- Nach crossing_iff, D252 und D264 ist E2 = O-1. Das bleibt OFFEN und braucht einen nichtabelschen IR-Input, der nicht gruppenblind ist (Maxwell-Ausschluss).
- **Hypothese (OFFEN, nicht geprüft):** Der E1-Mechanismus hat ein U(1)-Analogon. Wenn ja, wäre das ein weiterer Beleg dafür, dass E1-Eingaben E2 nicht erzwingen. Billigste Probe: die Volumenexponenten für U(1) (1-dim Gruppe) nachrechnen.
