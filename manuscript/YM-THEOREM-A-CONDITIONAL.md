# YM-001 — Theorem A unter O-1: der bedingte Hauptsatz in prüfbarer Form

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4
- Stand: 2026-12-17 (D294). Ausführliche Fassung mit Historie: `manuscript/YM-PROOF-COMPLETE.md`.

> **STATUS: THEOREM A (Clay) IST NICHT BEWIESEN.**
> - Bewiesen ist ein **bedingter Satz**: Aus der Einstiegsbedingung **O-1** und benannten Standard-Eingaben folgt eine gleichmäßige Massenlücke m_* > 0 im Kontinuumslimes.
> - Die Implikation ist in Lean 4 geprüft, ohne `sorry` und ohne eigene Axiome.
> - O-1 ist offen. Die übrigen Eingaben sind EXTERN (Standard) oder von Hand bewiesen.
> - Lean prüft, dass die Hypothesen genügen, **nicht**, dass sie wahr sind.

---

## 1. Hauptsatz (Lean: `YM001.theoremA_bounded`, `formal/YM001/TheoremAChain.lean`)

**Rahmen.**
- ~~4D-SU(2)-Wilson-Gittereichtheorie~~ [D297-R: Die Lean-Kette benutzt nur Z und (H1) und ist gruppenunabhängig; (H1) ist für jede kompakte G von Hand bewiesen (RECON-D20).] 4D-Wilson-Gittereichtheorie mit kompakter Eichgruppe G längs einer Cutoff-Folge a_N → 0.
- Die Torusseiten sind L₀(N,p) mit a_N·L₀ ≤ ℓ₀; p indiziert das Volumen.
- Z(N,p,R) ist der Logarithmus der Zustandssumme auf dem Rechteck-Torus R.
- Der Defekt ist `rectDefect Z R = 16·Z(R) − Z(2R)` („D₄“).

**Satz (bedingt).** Angenommen werden:
- die Transferdarstellung (H1),
- **O-1** (H2),
- die spektrale Form der periodischen Korrelatoren beschränkter Observabler (H4),
- die Existenz des iterierten Kontinuumslimes (H5),
- dessen Laplace-Darstellung (H6),
- die OS-Rekonstruktion (H7).

Dann gilt mit **m_* = log(32/15)/ℓ₀** für jede beschränkte Observable F:
1. Das Spektralmaß ν_F des Grenzkorrelators hat keine Masse in [0, m_*).
2. 0 ≤ S_F(t) ≤ e^{−m_* t}·S_F(0) für alle t ≥ 0.
3. Die Spektralprojektion P = E_H([0, m_*))·P_⊥ im rekonstruierten Hilbertraum ist **null**.

Das ist die Massenlücke ≥ m_* oberhalb des Vakuums.

**Größenordnung (EMPIRISCH, Modell D141/D294, kein Satz).** O-1 verlangt im Modell ℓ₀√σ ≳ 3.16, also ℓ₀ ≈ 1.4 fm. Dann ist m_* ≈ 0.24√σ, eine untere Schranke; die Glueball-Masse ist ≈ 3.8√σ (EXTERN).

## 1b. Zusammengesetzter Satz mit der OpenAI-Konstruktion (RECON-THMA-RED, BEDINGT; Stand 2026-12-11, aktualisiert D296)

Die RP-Route verbindet unsere Lücke mit der OpenAI-Konstruktion (`YM-FINAL-PROOF.md` §6 und Addendum D20–D22). Sie benutzt:
- D20: Transferdarstellung für jede kompakte G;
- D7/D16: gleichmäßige Lücke aus der Einstiegsbedingung;
- D17: Vakuumnorm und Clustering im iterierten Limes;
- D22: (E1-tok);
- D19 + (B-ch): Phasenkollaps;
- T188 Satz 166.

**Ergebnis:** Theorem A für jede kompakte einfache G, also eine nichttriviale Wightman-Theorie mit einer Phase, eindeutigem Vakuum und Massenlücke ≥ μ. Unter drei Voraussetzungen:
1. **H_start^it (= O-1, iterierte Form)** — OFFEN;
2. **Korrektheit der OpenAI-Quelle** — EXTERN. Seit dem Gutachten vom 2026-11-10 ist sie **unabhängig validiert** (Clean Rebuild, Axiom-Audit, Comparator gegen `YMReview.Acceptance.combined_acceptance`). Wir haben die Quelle selbst nicht neu gebaut;
3. **(Tok-YM)**: Tokens = renormierte Krümmungsfelder — BEDINGT/EXTERN auf `Sound.projects`/`Makes.calibrated` in der Quelle.

Die Brückenschritte D17/D19/D22 sind von Hand bewiesen (Refuter 0.60–0.82), nicht in Lean. **Die einzige dynamische Lücke bleibt O-1.** O-1 ist aber nicht die einzige offene Voraussetzung: Die OpenAI-Kompatibilität und die von Hand bewiesenen Brückenschritte sind weiter abzusichern (D297, Owner).

## 2. Jede Hypothese einzeln

| Lean-Argument | Bedeutung | Status | Quelle |
|---|---|---|---|
| `a, ha, ha0, L0, hL0, ℓ0, hphys` | Cutoff-Folge, Boxseiten, a·L₀ ≤ ℓ₀ | Wahl, frei | — |
| (H1) `Z, TransferFamily, hfam, μ, cc` | log Z = ℓc + log Σ μ_n^ℓ mit positivem Transferoperator (Reflexionspositivität), in jeder Richtung | **von Hand BEWIESEN** für jede kompakte G und β ≥ 0 (D20: positive Charakterentwicklung + Peter–Weyl; Refuter 0.82); nicht in Lean | D20; früher EXTERN Lüscher 1977, OS 1978 |
| (H2) `BUV, hBUV, R3entry` | **O-1:** D₄(A1(L₀)) + B_UV < 1/160, für jedes p schließlich in N | **OFFEN — die einzige dynamische Eingabe** | §4 |
| `j, Λ, hΛ, hΛinf, hhalf` | Wahl der dyadischen Periode 2^{j+1}L₀ (j → ∞) | Buchhaltung, frei | — |
| (H4) `am, dg, Mo, ham, hams, hamM, hdg, hdiag, T, hT` | Periodischer Korrelator einer beschränkten Observablen (‖A‖ ≤ M) in Transfer-Spektralform | von Hand bewiesen, nicht in Lean | RECON D20 |
| (H5) `row, S, hconvN, hconvp` | Iterierter Limes: erst N → ∞ bei festem p, dann p → ∞ | **EXTERN (Konstruktion)** | s. §3.2 |
| (H6) `ν, hint, hOS` | Grenzkorrelator = Laplace-Transformierte eines endlichen positiven Maßes | EXTERN, Standard (OS-Positivität im Limes, Bernstein) | OS 1973/75 |
| (H7) `E, ψ, hD, P, hP` | OS-Rekonstruktion, Dichtheit, Spektralsatz | EXTERN, Standard | OS 1973/75 |

**Kein verstecktes Gap-Argument.**
- Die Lücke wird nur aus O-1 hergeleitet, über `chain_seq`, `uniform_physical_gap` und `half_period_thermal`.
- Keine Hypothese setzt Lücke, Clustering, Confinement oder Nullstellenfreiheit voraus. Das zeigt die blinde Rücklesung (`formal/READBACK-D288.md`, Urteil 0.85).
- Negativkontrolle in Lean: `marked_not_from_gap` (`Recombination.lean`). Gleichmäßige Lücke plus summierbare Thermik erzwingen keine Konvergenz; (H5) ist also eine echte, eigenständige Eingabe.

## 3. Was der Satz gegenüber dem Clay-Problem NICHT liefert

1. **O-1 selbst** (§4).
2. **Existenz des Limes (H5).**
   - Die Korrelatoren beschränkter Observabler sind gleichmäßig beschränkt. Für abzählbar viele (F, t) gibt es daher stets eine Diagonal-Teilfolge mit Konvergenz (Bolzano–Weierstraß). Das ist Standard und nicht formalisiert. Für alle t ≥ 0 fehlt die Gleichstetigkeit in t.
   - **OpenAI-Konstruktion (EXTERN, unabhängig validiert).** Das Gutachten der Yang–Mills-Gruppe vom 10.11.2026 (Clean Rebuild, Axiom-Audit, Comparator) bestätigt für renormierte lokale Felder an getrennten Punkten:
     - Konvergenz längs der *ganzen* Folge a_N bei festem Volumen (Thm 4.1);
     - unendliches Volumen nur längs Teilfolgen (Thm 5.1);
     - Phasenzerlegung S^mix = ∫ S^ξ dν;
     - Wightman-Axiome je Komponente.
   - Das Gutachten sagt ausdrücklich: „no mass gap is claimed“. Offene Frage 3 dort ist genau die gleichmäßige Massenlücke.
   - Unser (H5) betrifft Torus-Korrelatoren beschränkter Observabler, nicht dieselben Objekte. Die Brücke Lücke + Konstruktion ⇒ eine Phase, eindeutiges Vakuum, Wightman-Lücke ist `manuscript/YM-FINAL-PROOF.md` §6 (Theorem 6.1, BEDINGT auf (E1-tok), (B-ch), (Tok-YM)).
   - ~~D295: (E1-tok) ist in der Quelle lokalisiert; die Form ist noch nicht gegen unseren Bedarf abgeglichen.~~ [D296-R: Schon erledigt am 2026-12-11: (E1-tok) BEWIESEN nach Reparatur (D22); (B-ch) in der Quelle, 0.80; (Tok-YM-labels) BEWIESEN, (Tok-YM) BEDINGT/EXTERN. Siehe `YM-FINAL-PROOF.md`, Addendum RECON D20–D22, und §1b.]
3. **Nichttrivialität.**
   - Unser Satz liefert sie nicht; unsere Hypothesen sind bisher nur trivial instanziiert (Z ≡ 0, ν = 0).
   - Die OpenAI-Konstruktion beweist `Properties.nonfree` (EXTERN, validiert). Nichttrivialität kommt also über die §6-Brücke aus der Konstruktion, nicht aus unserer Kette.
4. **Alle kompakten einfachen Gruppen G.**
   - ~~Unsere Kette behandelt SU(2); für G ≠ SU(2) fehlt die Gruppenmittelung (AVG_G).~~ [D296-R: Die Lean-Kette ist gruppenunabhängig; sie benutzt nur Z und (H1), und (H1) gilt für jede kompakte G (D20). AVG_G betrifft nur die Mittelungsroute in YM-FINAL-PROOF §2.3.]
   - O-1 selbst ist für jede G einzeln zu zeigen. Die OpenAI-Konstruktion gilt für jede einfache kompakte G (EXTERN, validiert).
5. **Wightman-Axiome und Lorentz-Invarianz.** Der Schritt von OS zu Wightman ist EXTERN (T130 Schritt 4).
6. **Unbeschränkte Observable** (renormierte lokale Felder). In Lean ist nur die beschränkte Klasse ohne Lemma 5.3 von Hand geschlossen; die übrigen Fassungen benutzen Lemma 5.3 von Hand (`theoremA_allperiods`, 3.9 der ausführlichen Fassung).

## 4. Die offene Bedingung O-1 — was über sie feststeht

**Wortlaut.** Längs der physikalischen Trajektorie gilt für jedes p schließlich in N:
D₄(L₀) + B_UV < 1/160, also 16·log Z(L₀⁴) − log Z((2L₀)⁴) + B_UV < 1/160.
Dabei ist a·L₀ ≤ ℓ₀ fest; die Bedingung muss gleichmäßig für a → 0 gelten.

**Bewiesen über O-1.**
- **Reinheitszerlegung, Gitter.** D₄ = 8d₁ + 4d₂ + 2d₃ + d₄ mit d_k ≥ 0 (`doubling_purity_factorisation`, `purity_log_nonneg`, Lean). D₄ hängt nur von den normierten Spektren der vier Boxformen ab (D141, von Hand).
- **Notwendigkeit** (zuerst D14 (L4)/D16.5; D23.2 BEWIESEN am 2026-12-11, von Hand; D24 Zwist-Form in Lean `TwistAverage.lean`; D294 Lean-Fassung `FluxNecessity.lean`). O-1 ⇒ jede Familie von 7 Zuständen hat Gewicht ≤ 1/8953. Für SU(2) heißt das: Mindestens einer der 7 nichttrivialen elektrischen Flusssektoren hat ℓ₀·E ≥ log 8953 ≈ 9.1. **O-1 verlangt also Confinement auf der Skala ℓ₀.**
- **Ausschluss des Toron-Mechanismus.** Das effektive Toron-Potential ist zentrumsinvariant; die Flusssektoren spalten nur durch Tunneln auf (D294, van Baal–Koller EXTERN). Kleine Boxen verletzen O-1 (D141 §3, D292).
- **U(1)-Kontrolle.** Maxwell: D₄ = (45/2)·log β + C → ∞ (D178-4, von Hand). Leichte Flusssektoren ⇒ D₄ > 1/160 (`light_flux_violates_entry`, Lean). ~~Jeder Beweis von O-1 muss deshalb nichtabelsche Zentrumsstruktur benutzen.~~ [D297-R (Owner): zu stark. Die U(1)-Kontrolle zeigt nur: Ein Beweis von O-1 muss mindestens einen Schritt enthalten, der für kompaktes U(1) in der Coulomb-Phase falsch ist. Für G mit nichttrivialem Zentrum verlangt O-1 zusätzlich Lücken in den elektrischen Flusssektoren (RECON-D23.2). Für G mit trivialem Zentrum, etwa G₂, ist diese Bedingung leer; dort bindet nur die Lücke im trivialen Sektor. Dass jeder O-1-Beweis nichtabelsche Zentrumsstruktur benutzen muss, folgt daraus **nicht**.]

**Evidenz (EMPIRISCH, kein Beweis).**
- Torelon-Energien SU(2) β = 2.3/2.4 folgen σL − π/(3L) auf ≈ 5 % (YM-NATURE-SCAN-001, D294).
- Mit Glueball-Daten (Athenodorou–Teper, EXTERN) gibt das Spektralmodell D₄ < 1/160 ab ℓ₀√σ ≈ 3.16 (`solver/ym_d294_torelon/threshold.rs`).
- Konfidenz, dass O-1 wahr ist: Tendenz 0.7.

**Literatur (D289, bis 2026).** Kein Verfahren liefert eine endlichskalige Kleinheitsbedingung im Crossover gleichmäßig in a. Das ist das Kernproblem des Clay-Problems. Ausgeschlossene Wege stehen in §5 der ausführlichen Fassung und als DO-NOT-RE-ATTACK im Forschungslog.

## 5. Beweisgang (Lean, in dieser Reihenfolge)

1. `WeightedGrover`: gewichtete Teleskopkette, `rectDefect`.
2. `TransferGap.chain_seq`: 75·D_j ≤ (75·D₀)^{2^j} auf den dyadischen Würfeln.
3. `TransferGap.purity_readout`: D klein ⇒ (μ_k/μ₀)^{2L₀} ≤ 15/32.
4. `uniform_physical_gap`: μ_k ≤ μ₀·e^{−a·m_*} für k ≠ 0, gleichmäßig in a.
5. `Continuum.half_period_thermal`: Σ_{k≥1}(μ_k/μ₀)^{2^j L₀} ≤ exp((1/75)(15/32)^{2^j}) − 1.
6. `Continuum.bounded_connected_close`: |C_per − C_vac| ≤ 6M²·Σ.
7. `Continuum.continuum_core`: iterierter Limes, Laplace-/OS-Spektralaussage, P = 0.
8. `theoremA_bounded`: Zusammensetzung (§1).

## 6. Reproduzieren

```
F=/root/fruits/research/YM-001/formal; R=<leeres Verzeichnis>; mkdir -p $R/YM001
cd /opt/lean-mathlib; export PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH
export LEAN_PATH=$R:$(lake env printenv LEAN_PATH)
for M in WeightedGrover D271Budget ResidualCert TransferGap Continuum TheoremAChain Recombination FluxNecessity; do
  lean --root=$F -o $R/YM001/$M.olean $F/YM001/$M.lean; done
# erwartet: nur "depends on axioms: [propext, Classical.choice, Quot.sound]", keine Fehler
```
Toolchain: Lean 4.35.0 mit Mathlib unter `/opt/lean-mathlib`.

Neubau 2026-12-18 aus leerem Verzeichnis, 8 Dateien:
- Axiomzeilen je Datei: WeightedGrover 6, D271Budget 4, ResidualCert 12, TransferGap 13, Continuum 22, TheoremAChain 9, Recombination 4, FluxNecessity 4.
- Zusammen 74 Zeilen, alle `[propext, Classical.choice, Quot.sound]`; 0 Fehler, kein `sorry`, kein `axiom`.
