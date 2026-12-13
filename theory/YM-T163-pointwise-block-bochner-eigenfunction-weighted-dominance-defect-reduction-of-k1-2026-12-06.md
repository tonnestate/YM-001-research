# YM-T163 — Punktweise Block-Bochner-Matrix, eigenfunktionsgewichtete Dominanz und Defekt-Reduktion von K1

Datum 2026-12-06. Baut auf T162 (Satz 97, Kor. 97.1), T13 Bem. 11.3 (Lyapunov/BBCG), T13 Prop 11.1. T001–T162 unverändert.
Rust: `compute/ym_barrier/src/bin/block_bochner.rs` (sha256 e668de0b1ea630fc: Satz-98-Prüfung, Holley–Stroock, direkte (b)-Prüfung mit Eigenfunktion f = ψ₁/ψ₀ durch Refuter).

## 1. Satz 98 (Kandidat → siehe §4)
Setting wie Satz 97 (endliches Produkt kompakter zusammenhängender Riemann-Mannigfaltigkeiten, μ = e^{−H}dvol/Z, H glatt).
Punktweise: ρ_i(u_{≠i}) := Spektrallücke des bedingten Generators L_i bei festem u_{≠i}; κ_ij(u) := ‖∇_i∇_jH(u)‖_op;
M(u) := (ρ_i(u_{≠i})δ_ij − κ_ij(u)(1−δ_ij)); b_i(f)(u) := |∇_i f(u)|, also Σ_i b_i² = |∇f|².

**Behauptung.** Für alle glatten f: E(Lf)² ≥ E[b(u)ᵀM(u)b(u)]. Folgerungen:
(a) gap(L) ≥ inf_u λ_min(M(u)) ≥ λ_min(M_Satz97).
(b) Für jede Eigenfunktion Lf = λf, f ⊥ 1: λ ≥ E_{w_f}[Λ], Λ(u) := λ_min(M(u)), w_f := |∇f|² μ / E|∇f|².
(c) Blockform: bᵀMb ≥ Σ_{i<j}κ̃_ij(b_i−b_j)² + Σ_i V_i(u)b_i², V_i(u) := ρ_i(u_{≠i}) − Σ_j κ̃_ij(u), für jedes symmetrische κ̃_ij ≥ κ_ij(u)
    (b_i ≥ 0; Gleichheit nur bei κ̃ = κ). Für eine Eigenfunktion: λ E|∇f|² ≥ Σ_i E[V_i b_i²] + Σ_{i<j} E[κ̃_ij(b_i−b_j)²].

*Beweis.* Schritte 1–3 von Satz 97 punktweise (Bochner, Produktzerlegung, mittlere Blöcke weggelassen) ergeben
E(Lf)² ≥ Σ_i E[|∇_i∇_if|² + Ric_i(∇_if,∇_if) + ∇_i∇_iH(∇_if,∇_if)] − Σ_{i≠j}E[κ_ij(u) b_i b_j].
Bei festem u_{≠i} ist die i-te Klammer die integrierte Bochner-Identität der Faser, also ≥ ρ_i(u_{≠i})·E_i b_i² (Faser-
Spektralsatz; ρ_i hängt nur von u_{≠i} ab, daher Turm-Eigenschaft E = E E_i zulässig). Summe = E[bᵀM(u)b]. (a): bᵀMb ≥ Λ(u)|b|²
≥ (inf Λ)|∇f|², dann Spektralsatz. inf_u Λ(u) ≥ λ_min(M_97): M(u) ≥ M_97 eintragsweise mit nichtpositiven Nebendiagonalen,
Perron: der Minimierer von λ_min(M(u)) kann ≥ 0 gewählt werden, also aᵀM(u)a ≥ aᵀM_97a. (b): für Eigenfunktion E(Lf)² = λ²Ef² = λE|∇f|². (c): Identität mit κ, dann κ → κ̃ als Abschätzung (b_i ≥ 0). ∎

Anmerkung: (a) ist die offensichtliche punktweise Verschärfung von Otto–Reznikoff (Prior Art vermutlich EXTERN, ungesucht).
Neu und für K1 relevant ist (b)/(c): **Die Dominanz muss nicht im Worst Case gelten, sondern nur gemittelt unter dem
Gradientenenergie-Maß der ersten Anregung.** Das ist die präzise Form von T13 Bem. 11.3.

## 2. Defekt-Reduktion von K1 (BEDINGT, Reduktion)
Auf ν★ bei ℓ★: Block i heiße *gut* bei u, wenn V_i(u) ≥ v₀; *Defekt* sonst; sei V_i ≥ −K überall. Annahme: endliche
Reichweite (oder Summierbarkeit) von κ_ij und uniforme Schranken ⇒ K < ∞ volumen-uniform. Aus (c):

    λ E|∇f|² ≥ v₀ E|∇f|² − (v₀+K) Σ_i E[1_{D_i}(u) b_i²].

**Satz 98.1 (BEDINGT).** Gilt die *Defekt-Gradientenenergie-Schranke*
  (DGE)  Σ_i E[1_{D_i} b_i²] ≤ η E|∇f|²  für die erste Anregung f, mit η < v₀/(v₀+K),
dann gap(ν★) ≥ v₀ − (v₀+K)η > 0, volumen-uniform. Beweis: Einsetzen. ∎

Damit ist K1 ⟸ {V_i ≥ v₀ auf Nicht-Defekten (Dominanz *typischer* Blöcke)} ∧ {DGE}. Keine Worst-Case-Dominanz, keine
R-Dichte pro Konfiguration (die bei endlicher Defektdichte im unendlichen Volumen fast sicher verletzt wäre).

**Warum DGE nicht trivial ist.** Ohne Information über f folgt aus P(D_i) ≤ p nur E[1_{D_i}b_i²] ≤ ‖b_i²‖_∞·p, und
‖b_i‖_∞ ist nicht durch E b_i² kontrolliert. Lokalisierung der Gradientenenergie auf Defekte ist genau der Mechanismus, durch
den ein Defekt eine Lücke schließen könnte (lokalisierter Mode). DGE ist daher **äquivalent im Geist** zu „keine
lokalisierten Niedrigenergie-Moden auf Defekten“ — ein Agmon/Lyapunov-Typ-Statement, kein Umformulieren von K1 selbst:
~~es ist lokal und braucht nur P(D_i) klein + lokale Hypoelliptizität~~ (Refuter: falsch). DGE ist eine Aussage über die
Verteilung der *globalen* ersten Anregung: nicht K1 selbst, aber **nicht lokal**.

**Lyapunov-Route zu DGE (OFFEN, Programm).** BBCG-Mechanismus blockweise: Finde W_i ≥ 1 mit L W_i ≤ −θW_i + b·1_{D_i^c}
(Defekte werden vom Fluss verlassen). Dann (BBCG 2008, EXTERN; L hier Markov-Generator, Vorzeichen
entgegengesetzt zu §1) E[f²(−LW_i)/W_i] ≤ E|∇f|² ⇒ θE[1_{D_i}f²] ≤ E|∇f|² + (b−θ)E[1_{D_i^c}f²] ≤ (1+b/λ)E|∇f|² — zirkulär in
1/λ; Summe über i kostet Faktor N (nicht volumen-uniform). ~~E|∇f|²-lokal~~ unbewiesen. Das kontrolliert f² auf D_i, nicht b_i²; Übergang f² → |∇_if|² auf D_i braucht eine lokale
Caccioppoli-Ungleichung für Eigenfunktionen (für Lf=λf: E[χ²|∇f|²] ≤ 2λE[χ²f²] + 4E[f²|∇χ|²], Refuter nachgerechnet, Standard, BEWIESEN für glattes χ
auf kompakter Mannigfaltigkeit durch partielle Integration). Kette: DGE ⟸ Lyapunov-Drift auf Defekten + Caccioppoli + P(D_i)
klein. **Offen bleibt die Konstruktion von W_i für ν★** — sie braucht die Driftstruktur −∇S★ in Defektnähe.

*Selbstprüfung (negativer Befund).* Hängt W_i nur von u_i ab, so gilt LW_i = L_iW_i (Generator zerfällt über Blöcke), und
BBCG lässt sich in der Faser ausführen: θE_i[1_{D_i}g²] ≤ E_i|∇_ig|² + bE_i[1_{D_i^c}g²]. Mit g = f − m_i(u_{≠i}) und lokaler
Poincaré auf D_i^c ist das **nur eine untere Schranke an ρ_i(u_{≠i})** (Lyapunov-Beweis der Faserlücke) — es liefert keine
neue Information jenseits von Satz 98(a). Ein echter DGE-Gewinn braucht daher Defekte, deren Kontrolle *mehrere* Blöcke
koppelt (D_i hängt von u_{≠i} ab: das Problem ist κ_ij groß, nicht ρ_i klein), d. h. W über ein Blockcluster. Die
Clustergröße muss endlich und volumen-unabhängig sein; dafür ist Seltenheit von Defekten (Perkolation unterkritisch,
T13 OBL-1b-perc) nötig. Stand: OFFEN, mit dieser Präzisierung.

**Abgrenzung zu T158 (nächster Schritt dort, keine Wiederentdeckung).** T158 schlug eine *globale* Lyapunov-Funktion
W = e^{cΣ_p(1−Re V_p)} mit −LW ≥ θW − b·1_C vor (BBCG08, T13-P30.4), C = {ρ̃★ ≥ κ}. Global ist das im unendlichen Volumen
nicht volumen-uniform: Bei Defektdichte p > 0 hat C Wahrscheinlichkeit → 0, und die lokale Poincaré-Konstante auf C bzw.
b wachsen mit |Λ|. T163 ersetzt das durch (c): Defekte gehen blockweise mit Gewicht E[1_{D_i}b_i²] ein; Lyapunov nur
pro Block (W_i), gekoppelt über Caccioppoli. Das ist die notwendige Lokalisierung des T158-Programms, nicht dessen Ersatz.

## 3. Maxwell- und G₂-Kontrolle
U(1): V_i < 0 für *alle* Blöcke im IR (T162 §2, ρ_i ~ 1/(g²L²) < Σκ ~ 1/g²) — Defekte sind nicht selten, P(D_i) = 1,
DGE ist mit η = 1 trivial. Satz 98.1 liefert korrekt keine Lücke — das zeigt nur Korrektheit der Schranke,
keine Evidenz für DGE ((α) scheitert dort schon). Konsistent: die Reduktion verschiebt die Last nicht auf
eine Eigenschaft, die U(1) erfüllt. G₂ (zentrumslos): keine Aussage ohne K1-Input.

## 4. Test (EMPIRISCH) und Status
Rotor-Modell aus T162, 7 Fälle: inf_u λ_min(M(u)) ≤ gap in allen Fällen (Vorhersage bestätigt), Gleichheit bei Produktfall
(Schlupf 4e−15); Holley–Stroock ρ_i(u) ≥ e^{−osc_i(u)} in allen Fällen erfüllt. Refuter-Zusatz (b) mit echter Eigenfunktion: E|∇f|² = λEf² auf 1e−6, λE|∇f|² ≥ E[bᵀMb] ≥ E[Λ|∇f|²] in allen 7 Fällen,
Produktfälle exakt; Fall 4: E_w[Λ] = 0.361 gegenüber inf Λ = −0.594 (λ = 1.207) — echter Gewinn von (b) gegenüber (a).
Punktweise Matrix (a) gibt nur in Fall 5
(0.8034 vs 0.8031) eine messbare Verbesserung gegenüber Satz 97 — erwartet, da ρ und κ hier gleichförmig sind; der Gewinn
von (b)/(c) liegt bei seltenen Defekten, die das Zweirotor-Modell nicht hat.

| Punkt | Status |
|---|---|
| Satz 98 (a)–(c) | BEWIESEN (Refuter confirmed 0.90 nach Korrektur (c) „≥“, Perron-Schritt); (a) Prior Art EXTERN vermutet, ungesucht |
| Satz 98.1 (Defekt-Reduktion) | BEDINGT auf DGE und uniforme K |
| DGE ⟸ Lyapunov + Caccioppoli | research: blockweiser BBCG zirkulär in 1/λ bzw. Faktor N; Caccioppoli BEWIESEN; Cluster-W OFFEN |
| K1 | OFFEN: (α) V_i ≥ v₀ für typische ν★-Blöcke, (β) DGE |

## 5. Umkehrversuch: Folgt (β) aus (α) + Seltenheit? (INCONCLUSIVE, 2026-12-06)
Hypothese H_inv: Es gibt ein Modell mit festen v₀, K, endlicher Reichweite und P(D_i) ≤ p ≪ 1, in dem (α) gilt, aber kein
volumen-uniformer Gap existiert (dann trägt DGE echten Inhalt jenseits von Seltenheit). H0: (α) + Seltenheit ⇒ DGE.
Kandidat: Z₂-Spontanbrechung (Doppelmulden-Rotoren −h cos2θ_i − JΣcos(θ_i−θ_j), d ≥ 2, Peierls-Regime, EXTERN): Gap → 0
exponentiell in L^{d−1} über die globale Magnetisierungsumkehr, Gradientenenergie auf Domänenwänden (η ≈ 1).
**Befund:** Der Kandidat erfüllt (α) **nicht**. (i) Mit Einzelplatz-Blöcken ist die Faser selbst eine Doppelmulde, ρ_i ~ e^{−2h}
typisch klein. (ii) Mit Blöcken der Seite ℓ in reiner Phase ist die Faserlücke bei Tieftemperatur-Ising mit +-Rand selbst
nur polynomial/subexponentiell in ℓ (Lifshitz-Regime, EXTERN, aus Erinnerung), also ρ_i < Σκ_ij. In beiden Fällen
erscheint der Flaschenhals als **(α)-Versagen**, nicht als DGE-Versagen. H_inv ist daher weder bestätigt noch widerlegt.
Präzisierte offene Frage (Vermutung, OFFEN): *(α) für typische Blöcke mit festen v₀,K und unterkritischer Defektperkolation
schließt Metastabilität aus*, d. h. (α) + Seltenheit ⇒ DGE. Ein Gegenbeispiel müsste lokal starke Konvexität mit globalem
Flaschenhals kombinieren. Zwei bekannte Versagensmodi sind damit getrennt: IR-Weichheit (Maxwell: (α) scheitert überall)
und Metastabilität/SSB (scheitert ebenfalls an (α)). ~~Nächste Probe: Rust-Kette N=3–4~~ (selbst zurückgezogen: Volumen-Uniformität ist bei festem
kleinem N nicht entscheidbar, jedes endliche System hat Gap > 0). Nächster Schritt ist Herleitung: Flaschenhals-Argument
(Cheeger auf dem Konfigurationsraum) unter (α) + unterkritischer Defektperkolation, Pfadkonstruktion um Defektcluster.

## Reproduce
Arbeitsbaum auf Commit 544c9aa, rustc 1.100.1.
    cd compute/ym_barrier && cargo build --release --bin block_bochner && ./target/release/block_bochner
