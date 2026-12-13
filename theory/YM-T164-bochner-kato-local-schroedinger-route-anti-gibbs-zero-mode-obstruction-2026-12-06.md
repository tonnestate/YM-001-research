# YM-T164 — Bochner–Kato-Route zu lokaler Defektkontrolle: Ungleichung gilt, aber Anti-Gibbs-Nullmode macht sie auf S¹ leer

Datum 2026-12-06. Baut auf T163 (Satz 98, DGE nicht lokal). Ziel: (β) durch eine **lokale** Bedingung ersetzen.
Rust: `compute/ym_barrier/src/bin/block_bochner.rs` (sha256 afe993fffef3af71, Block „Satz 99“).

## 1. Satz 99 (BEWIESEN, Herleitung; Prior Art EXTERN: Bochner–Kato/Schrödinger-Methode, Elworthy–Li, Carron „Kato-Klasse-Ricci“, aus Erinnerung)
Setting wie Satz 97. k_i(u) := λ_min(Ric_{M_i} + ∇_i²H(u)), κ_ij(u) := ‖∇_i∇_jH(u)‖, V_i(u) := k_i(u) − Σ_{j≠i} κ_ij(u).
Ist inf spec_{L²(μ)}(−L + V_i) ≥ r für alle i, dann gap(L) ≥ r.
*Beweis.* Bochner: E(Lf)² = E|∇²f|² + E[(Ric+∇²H)(∇f,∇f)]. Kato blockweise: |∇²f|² = Σ_{i,j}|∇_j∇_if|² ≥ Σ_i |∇b_i|², b_i = |∇_if|.
Mischterme wie Satz 97, 2b_ib_j ≤ b_i²+b_j² mit symmetrischem κ: E(Lf)² ≥ Σ_i E[|∇b_i|² + V_i b_i²] ≥ r Σ_i E b_i² = r E|∇f|².
Für Eigenfunktionen E(Lf)² = λE|∇f|². Formbereich: Eigenfunktionen glatt, b_i Lipschitz ⇒ b_i ∈ H¹, V_i beschränkt.
Für r ≤ 0 ist die Aussage trivial. ∎ (Refuter: Kato blockweise über metrischen Zusammenhang, Ric blockdiagonal — korrekt.)
Reiz: V_i ist **lokal** (hängt nur von u nahe Block i ab), die Bedingung ist ein *einzelner* lokaler Topf im vollen Generator —
im Gegensatz zu DGE (T163) keine Aussage über die globale Anregung.

## 2. Obstruktion: Anti-Gibbs-Nullmode (BEWIESEN)
Für g = e^{H} (in L²(μ), M kompakt) gilt Lg = ΔH·e^{H}, also
    ⟨g,(−L+V)g⟩/⟨g,g⟩ = ∫(V − ΔH)e^{H}dvol / ∫e^{H}dvol.
Notwendig für Satz 99 ist daher r ≤ min_i E_{e^{H}}[V_i − ΔH] = min_i E_{e^{H}}[V_i + |∇H|²] (partielle Integration) unter dem
**Anti-Gibbs-Maß e^{+H}dvol**; dieses konzentriert sich auf den Maxima von H (seltenste Konfigurationen = Defekte) nur bei
starker Kopplung/großer Oszillation von H.
- Gesamtraum S¹ (ein Block, Ric = 0): V − ΔH = 0 ⇒ **r ≤ 0, Satz 99 leer.** Produkt von S¹-Blöcken: e^{H_i(u_i)} (nicht e^{H}:
  dessen Mittel ist E|H_j'|² > 0) ist exakte positive Nullmode von −L + ∂_i²H_i ⇒ r ≤ 0, und r = 0 per Perron–Frobenius
  (positiver Grundzustand). Nicht-Produkt S¹×S¹: V_1 − ΔH = −∂_2²H − |∂_1∂_2H| ist nicht punktweise ≤ 0 (dort, wo
  ∂_2²H < 0); Leerheit dann nur numerisch (r < 0 in allen 5 gekoppelten Fällen, EMPIRISCH), nicht bewiesen.
- n ≥ 2, Ric > 0 (SU(2): Ric = 2 in Normierung Einheits-S³; λ_min(Ric+∇²H) = Ric + λ_min(∇²H) nur für Einstein-Blöcke): an
  Maxima von H ist λ_min(∇²H) − ΔH = −Σ_{übrige}λ ≥ 0, die Obstruktion ist dort nicht automatisch (der −Σκ-Term kann das
  Vorzeichen dennoch kippen); offen, ob für ν★ nichttrivial. Notwendige Bedingung (explizit): E_{e^{H}}[Ric + λ_min(∇²H) − Σκ − ΔH] ≥ r.

## 3. Test (EMPIRISCH), Vorhersagen aus dem Ledger
Rotor-Modell (T162), r = min_i (λ_min(S + V_i) − e₀) im 2D-Fourier-Ritz-Raum:

| Fall | gap | Satz 98(a) | Satz 99 r |
|---|---|---|---|
| (1,1.5,0.3,0) | 1.0399 | 0.8495 | −0.179 |
| (2,0.5,0.6,0.2) | 0.8567 | 0.0549 | −0.382 |
| (0,0,1,0) | 0.6619 | 0.1655 | −0.414 |
| (3,3,1.2,0.4) | 1.2074 | −0.594 | −0.913 |
| (0.5,0.5,0.1,0.05) | 0.9882 | 0.8034 | −0.079 |
| Produkt (1,1.5) | 1.1655 | 1.1655 | 0.000 |
| Produkt (2,0.5) | 1.0416 | 1.0416 | 0.000 |

Vorhersage 1 (r ≤ gap) bestätigt. Vorhersage 2 (Produkt: r < gap, nichttrivial) **falsifiziert**: r = 0 exakt (Nullmode §2).
Vorhersage 3 (r > Satz 98a bei seltenen Defekten) **falsifiziert** für diese 7 Fälle (EMPIRISCH; Satz-98(a)-Wert ist
Gitterinfimum, also obere Schranke des wahren Wertes; Ritz-r ist obere Schranke von r bis e₀ ≤ 2e−7 — „r < 0“ daher sicher).

## 4. Status
| Punkt | Status |
|---|---|
| Satz 99 (Bochner–Kato, lokaler Schrödinger-Operator) | BEWIESEN (Refuter confirmed 0.85, numpy-Replik), Prior Art EXTERN |
| Anti-Gibbs-Obstruktion (Identität) | BEWIESEN |
| Leerheit: S¹ und Produkte von S¹ | BEWIESEN; gekoppelte S¹-Blöcke EMPIRISCH; DO-NOT-RE-ATTACK für Ric = 0 |
| Nichttrivialität für SU(2)-Blöcke (Ric = 2) | §5 Einzelblock fast scharf: Refuter confirmed 0.9 (n bis 4000, scipy); §6 Paar r ≈ β ≫ Satz 97: prototype 0.8, Schärfe gegen wahre Lücke ungeprüft; unendliches Volumen OFFEN |
| K1 | OFFEN (unverändert: (α) + (β) aus T163) |

Lehre: Lokalisierung der Defektkontrolle durch Kato kehrt die Gewichtung um (e^{+H} statt e^{−H}) — genau die Defekte dominieren.
Ein lokaler Ersatz für DGE muss die Gibbs-Gewichtung erhalten (Lipschitz-/Kopplungsform oder Faserlücken statt Krümmung).

## 5. SU(2)-Block (EMPIRISCH, `su2_kato.rs` sha256 da44332d166b8da8)
Ein Block S³ (Einheitsradius, Ric = 2), H = −β cosψ (Wilson-artig), ∇²H = β cosψ·g, V = 2 + β cosψ; Defekt bei ψ ≈ π mit
V = 2 − β < 0 für β > 2 (Bakry–Émery punktweise leer). Radiale FD (Sektoren l = 0,1; Sturm-Bisektion), n = 2000 und 4000
identisch auf 5 Stellen.

| β | gap | r (Satz 99) | 2−β (BE punktweise) |
|---|---|---|---|
| 0 | 3.0000 | 2.0000 | 2 |
| 2 | 3.5164 | 2.6474 | 0 |
| 4 | 4.8782 | 4.3342 | −2 |
| 8 | 8.6089 | 8.4328 | −6 |
| 16 | 16.545 | 16.473 | −14 |
| 32 | 32.521 | 32.487 | −30 |

Vorhersagen: (1) gap ≥ r bestätigt; (2) β = 0: gap 3, r 2 bestätigt (Lichnerowicz-Kontrolle); (3) r > 0 für β > 2
**bestätigt** — r wächst wie β, gap − r → 0 (0.033 bei β = 32); (4) r ≥ 2−β bestätigt.
**Befund:** Auf S³ ist die Kato-Schrödinger-Bedingung nicht leer, sondern fast scharf: der Defekt bei ψ = π (Kodimension 3)
wird durch den |∇H|²-Term im Anti-Gibbs-Mittel kompensiert. Auf S¹ ist dieselbe Methode beweisbar leer (§2).
**Methodische Trennung S³ vs S¹ auf Einzelblock-Ebene** — nicht physikalisch (der U(1)-Einzelblock hat selbst eine Lücke ~β),
aber Satz 99 ist für SU(2)-Variablen ein brauchbares lokales Werkzeug.
Grenze: nur ein Block, κ = 0. Der relevante Test sind gekoppelte SU(2)-Blöcke (−Σκ in V_i) — OFFEN, nächste Probe.

## 6. Zwei gekoppelte SU(2)-Blöcke (EMPIRISCH, `su2_pair_kato.rs` sha256 7761306505c1f41e)
x, y ∈ S³ ⊂ ℝ⁴, H = −β(x₀+y₀) − k x·y (x·y = ½Re tr(UV†)). Hess_1 H = (βx₀ + k x·y)g, Mischhesse −kP_xP_y mit ‖P_xP_y‖ = 1,
also V_1 = 2 + βx₀ − k(1 − x·y); punktweises min V = 2 − β − 2k. Der positive Grundzustand von −L + V_1 ist eindeutig, daher
SO(3)-invariant (H, V invariant unter simultaner Konjugation) ⇒ r exakt im invarianten Sektor (ψ₁, ψ₂, γ), Gewicht
sin²ψ₁ sin²ψ₂ sinγ e^{−H}, |∇g|² = g₁² + g₂² + (csc²ψ₁ + csc²ψ₂)g_γ². gap_inv = 2. Eigenwert im invarianten Sektor ≥ wahre
Lücke (obere Schranke). FD-Gitter n³, inverse Iteration + CG (Lanczos verworfen: unkonvergiert, Kontrolle e₀ verletzt).
Kontrollen: e₀(−L) ≤ 3e−14; β = k = 0: r = 2 exakt, gap_inv → 3 (2.990 bei n=16, 2.996 bei n=24).

| β | k | gap_inv | r (Satz 99) | min V |
|---|---|---|---|---|
| 1 | 0.5 | 2.921 | 1.754 | 0 |
| 4 | 0.5 | 6.394 | 4.190 | −3 |
| 4 | 1 | 6.605 | 4.088 | −4 |
| 4 | 2 | 6.817 | 3.970 | −6 |
| 8 | 1 | 14.683 | 8.293 | −8 |
| 8 | 2 | 14.966 | 8.195 | −10 |
| 8 | 4 | 15.074 | 8.073 | −14 |
(n = 24; n = 16 weicht ≤ 0.003 bei r ab. FD-r konvergiert **von oben** (k = 0-Kontrolle, Refuter: 4.3358 bei n = 24 gegen exakt
4.3342) — r ist Schätzung, keine rigorose Schranke. **gap_inv ist weit von der wahren Lücke entfernt** (k = 0: 6.12 vs 4.878
bei β = 4; 13.76 vs 8.609 bei β = 8), die wahre Lücke liegt im nicht-invarianten Vektorsektor; „r ≤ gap_inv“ sagt daher
nichts über die Schärfe von r. Offene Probe: niedrigster Vektorsektor-Eigenwert des Paars.)

Vorhersagen: (1) r ≤ gap_inv bestätigt; (2) r > 0 bei min V < 0 **bestätigt** (alle 6 Fälle); (3) r fällt mit k bestätigt
(schwach: −0.22 von k = 1 nach 4 bei β = 8). Vergleich Satz 97 (Worst-Case): ρ ≈ Einzelblock-Lücke bei Feld β−k minus κ = k (Annahme, nicht bewiesen: bedingte
Lücke monoton im Feld, Minimum bei y = −e₀; Daten stützen das),
z. B. β = 8, k = 4: ≈ 4.88 − 4 ≈ 0.9; Satz 99 liefert 8.07. **Die Kopplung geht in V₁ nur über die Fehlausrichtung
k(1 − x·y) ein** (in −L zusätzlich über e^{−H}) (der Hess_1-Anteil +k x·y kompensiert κ = k bis auf diesen Term) — typisch klein, im Defekt groß.

**Konsequenz für K1 (Vermutung, OFFEN).** Für SU(2)-Variablen ist V_i = 2 + (Feldterm) − Σ_j κ(1 − x_i·x_j) + …; die
Bedingung −L + V_i ≥ r verlangt nur, dass die *lokale* Fehlausrichtungsenergie im Anti-Gibbs-Mittel kleiner als Ric = 2 plus
Feldterm bleibt. ~~O(4)-Kontrolle~~ (Refuter: tautologisch, da Satz 99 bewiesen ist, folgt r ≤ gap → 0 automatisch). Informative Probe:
O(4)-Ring aus N SU(2)-Rotoren in d = 1: gap ~ 3/N für N ≲ ξ ~ k, ~1/k für N → ∞ (Schätzung, globale Rotationsmode) — die
Frage ist, ob r die Skala ~1/k für k → ∞ **verfolgt** (Schärfe), nicht ob r > 0.

## 7. Schärfe im Paar (EMPIRISCH, su2_pair_kato.rs sha256 b22d5bacd45507b8)
Obere Schranke der wahren Lücke aus Vektorsektor-Testfunktionen f = e·(c₁Im x + c₂Im y), c₁ = ±c₂, orbit-gemittelt
(E|∇f|² = E[Σc_i²(1 − s_i²/3)], Var = E[(c₁²s₁² + c₂²s₂² + 2c₁c₂s₁s₂cosγ)/3]). Da gap ≤ gap_ub: r/gap ≥ r/gap_ub.

| β | k | r | gap_ub | r/gap_ub |
|---|---|---|---|---|
| 0 | 0 | 2.000 | 3.000 | 0.667 (Lichnerowicz, exakt) |
| 4 | 0 | 4.336 | 5.079 (exakt 4.878) | 0.854 |
| 1 | 0.5 | 1.754 | 2.863 | 0.613 |
| 4 | 0.5 / 1 / 2 | 4.191 / 4.089 / 3.971 | 4.955 / 4.861 / 4.733 | 0.846 / 0.841 / 0.839 |
| 8 | 1 / 2 / 4 | 8.293 / 8.195 / 8.073 | 8.673 / 8.609 / 8.527 | 0.956 / 0.952 / 0.947 |
(n = 20.) Vorhersagen: (1) r ≤ gap_ub bestätigt; (2) Kontrolle k = 0, β = 4: 4.1 % über exakt, bestätigt; (3) r/gap_ub ≥ 0.8
**falsifiziert bei β = 1** (0.61), bestätigt für β ≥ 4. **Befund:** Satz 99 auf dem SU(2)-Paar ist bei schwacher Kopplung (β groß) fast scharf (≥ 0.95 bei β = 8); bei β = 1
Verlust 0.61 (stärker als 2/3). ~~Kein Fenster~~ (Refuter: überzogen — nur k ≤ β/2 getestet, und die Kette zeigt bei
k = β/2 ein Fenster, §8).

## 8. Satz 100: volumen-unabhängige Cluster-Reduktion von Satz 99 (BEWIESEN, Herleitung)
Sei N ∋ i ein endlicher Blockcluster (Refuter: N ⊇ N₁(i) nicht nötig) und μ besitze eine DLR-Spezifikation mit glatter
bedingter Dichte auf N (für ν★: BEDINGT auf endliche Reichweite; bei nur quasilokaler Wechselwirkung braucht es einen
Abschneidefehler). Dann
    inf spec_{L²(μ)}(−L + V_i) ≥ inf_{u_{N^c}} λ₀(−L_N^{u_{N^c}} + V_i(·, u_{N^c})),
wobei −L_N^{u_{N^c}} der Generator der bedingten Verteilung auf N bei festem Rand u_{N^c} ist.
*Beweis.* E|∇g|² ≥ E|∇_N g|²; Desintegration über u_{N^c}: E[|∇_Ng|² + V_ig²] = E_{N^c}[⟨g,(−L_N + V_i)g⟩_{N|u_{N^c}}] ≥
inf λ₀ · E g². ∎ Mit Satz 99: gap ≥ min_i inf_bc λ₀ — ein **endlichdimensionales, volumen-unabhängiges** Kriterium.
Unterschied zu Satz 97/T090: ~~Rand nur über das bedingte Maß~~ (falsch, der Rand geht auch in V_i ein). Größere Cluster
lassen die Fehlausrichtungs-Defekte innerhalb des Clusters relaxieren. Fairer Vergleich wäre Block-Dobrushin auf demselben
Zwei-Platz-Cluster (nicht gerechnet).

**Probe (EMPIRISCH, su2_pair_kato.rs sha256 abaa5c865ba71f4b, Modus cluster).** Kette d = 1 aus SU(2)-Rotoren,
H = −βΣx_{i,0} − kΣx_i·x_{i+1}, Cluster N = {x, y}, äußere Nachbarn **nur kollinear** ±e₀ (nicht bewiesener Worst Case).
Vergleich Ein-Platz-Cluster r_site = r_single(|β−2k|) − 2k (Worst Case nur unter angenommener Monotonie von r_single im Feld).
~~≈ Satz-97-Niveau~~: Satz 97 auf der Kette ist gap_single(|β−2k|) − 2k, bei (8,2) ≈ 0.88 > r_site = 0.34.

| β | k | r_cluster (2 Plätze) | r_site |
|---|---|---|---|
| 4 | 0.5 | 3.174 | 2.399 |
| 4 | 1 | 2.027 | 0.647 |
| 4 | 2 | −0.188 | −2.000 |
| 8 | 1 | 6.264 | 4.392 |
| 8 | 2 | 4.118 | 0.336 |
| 8 | 4 | −0.125 | −6.000 |
(n = 22; n = 16 gleich auf 2e−3.) Vorhersagen (1) r_cl ≥ r_site, (2) r_cl > 0 bei (8,2), (3) r_site < 0 bei (4,2): alle
bestätigt. Bei k = β/2 scheitern beide Clustergrößen knapp (−0.19/−0.12), während die Kettenlücke positiv ist — dort **gibt es ein
Fenster** für diese Clustergröße. Invariante Reduktion nur für kollineare Ränder gültig. Solver vom Refuter mit 400 It.,
Tol 1e−13 auf 5e−5 bestätigt.
Status: Satz 100 BEWIESEN (Refuter prototype 0.80, nach Korrektur der Hypothesen); Worst-Case über nicht-kollineare Ränder OFFEN; Konvergenz in der Clustergröße OFFEN.
**Für K1 (BEDINGT auf endliche Reichweite/Gibbs-Eigenschaft von ν★, T091 §4):** Satz 99 + 100 reduzieren K1 auf ein endliches Problem auf ν★ (Cluster bei ℓ★ mit Worst-Case-Rand) — aber nur,
falls das Kriterium bei der tatsächlichen Kopplung von ν★ greift; ν★ selbst bleibt unbekannt (Fenster ε_B < g < √72, T091).

**Clusterwachstum N = 3 (EMPIRISCH, `su2_cluster.rs` sha256 cf07f37dda4cd295).** Allgemeiner Kronecker-Ritz-Löser (Basis
Polynom vom Grad ≤ D mal e^{bx₀/2} je Platz, keine Symmetriereduktion, beliebige Ränder). Kontrollen: N = 2 reproduziert FD
(4,1): 2.0255 vs 2.027; (8,2): 4.1170 vs 4.118; (4,2): −0.1893 vs −0.188 (D = 5). N = 3, mittlerer Platz, kollineare Ränder:
(4,2): r = 2.972 (D = 3) / 2.964 (D = 4, e₀ ≤ 2.3e−4) / 2.962 (D = 5, e₀ ≤ 6.7e−6; konvergiert auf ≈ ±0.002, r fällt monoton in D); (8,4): 7.141 (D = 3) / 7.153 (D = 4, e₀ = 3.2e−3;
nicht monoton in D, Genauigkeit ≈ ±0.02); (4,1): 3.696 (D = 3). r sind obere Ritz-Schätzungen, keine Schranken;
der Worst-Case-Rand ist angenommen (kollinear antiparallel), nicht bewiesen.
**Das Fenster bei k = β/2 schließt sich mit dem 3-Platz-Cluster** (−0.19 → 2.96). Vorhersage (c) bestätigt (Refuter: Code confirmed 0.85, Fensterschließung prototype 0.75).
Nicht-kollineare Zufallsränder: N = 2 (30 Proben, D = 4) unterbieten (−,−) nicht (Vorhersage (d) bestätigt); N = 3 (10 Proben,
D = 3, `results/su2_cluster_N3_D3_b4_k2_rand.txt`): alle > 2.97, Minimum bleibt der kollineare antiparallele Rand.

## 9. Grenze: Wilson-Plaquette-Wirkung mit Einzel-Link-Blöcken (BEWIESEN, Herleitung)
SU(2)-Wilson-Wirkung in d Dimensionen, Blöcke = einzelne Links x_l ∈ S³ ⊂ ℝ⁴. Jeder Plaquette-Term ist −β x_l·(A x_{l'} B ⋯)
mit Einheitsquaternionen-Multiplikation (orthogonal auf ℝ⁴). Daher, pro Plaquette p ∋ l:
- Diagonalbeitrag zu Hess_l: β(x_l·w_p) g mit |x_l·w_p| ≤ 1 (w_p Staple, Einheitsquaternion);
- Mischhesse zu jedem der drei anderen Links l' ∈ p: −βP_{x_l}R P_{x_l'}, R orthogonal; zwei 3-dimensionale Unterräume
  des ℝ⁴ schneiden sich nichttrivial ⇒ ‖·‖ = β exakt.
Mit 2(d−1) Plaquetten pro Link: V_l = 2 + Σ_p β x_l·w_p − 3·2(d−1)β ≤ 2 − 4(d−1)β, also für d = 4: V_l ≤ 2 − 12β
**punktweise**. Mit der Testfunktion g ≡ 1: r ≤ E_μ[V_l] ≤ 2 − 12β < 0 für β > 1/6, **für jeden Cluster** (Satz 100 hilft
nicht, die Schranke ist unabhängig vom Cluster).
**Ursache:** Das Verhältnis Mischterme : Diagonale ist pro Plaquette 3 : 1 (drei Partnerlinks, ein Diagonalterm). In der
Kette (§6–8) ist es pro Bindung 1 : 1, deshalb kompensiert dort der Hess-Anteil +k x·y die Kopplung κ bis auf den
Fehlausrichtungsterm k(1 − x·y). Bei Plaquette-Wechselwirkung bleibt ein systematischer Rest −2βΣ_p 1 — kein Defekt,
sondern struktureller Verlust (Operatornormen ignorieren Eichauslöschungen).
**Status:** Satz 99 mit Einzel-Link-Blöcken für die Wilson-Wirkung ist nur im Starkkopplungsbereich β < 1/6 (d = 4) nicht
leer — das ist der bekannte Starkkopplungsbereich (T13 (B)), keine neue Information. **DO-NOT-RE-ATTACK:** Einzel-Link-
oder Einzel-Grob-Link-Blöcke für plaquette-artige Wirkungen (auch für ν★, sofern dessen führender Term Wilson-artig ist).
Offen und nötig: Blöcke, deren gegenseitige Kopplung bindungsartig (1 : 1) ist, oder eine Kato-Fassung mit Faserlücke
statt punktweiser Krümmung (Hybrid aus Satz 98 und Satz 99) — sonst greift die Methode in Eichtheorien nicht.

## Reproduce
Commit 544c9aa (Arbeitsbaum), rustc 1.100.1.
    cd compute/ym_barrier && cargo build --release --bin block_bochner && ./target/release/block_bochner   # ~9 s
    cargo build --release --bin su2_kato --bin su2_pair_kato && ./target/release/su2_kato 2000 && ./target/release/su2_pair_kato 24   # ~50 s
    ./target/release/su2_pair_kato 22 0 cluster
