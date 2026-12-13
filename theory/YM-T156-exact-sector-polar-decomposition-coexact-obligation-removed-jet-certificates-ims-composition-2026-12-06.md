# YM-T156 — Exakter Sektor: Polarzerlegung, Wegfall der koexakten Pflicht, Jet-Zertifikate, IMS-Komposition (Anschluss PNP-T363)

Datum: 2026-12-06. Auftrag: „YM-001 — Eliminate the Coexact-Sector Obligation“ (Owner), dazu der Owner-Hinweis vom selben Tag: Gewichtsidentität und Anschluss an PNP-T363. Korrigiert T155 §3 und §7.

**Rahmen.** M = G^E ist kompakt und zusammenhängend, die Metrik bi-invariant, die Eichgruppe 𝒢 = G^V wirkt isometrisch.
- Ω > 0 ist der eichinvariante Grundzustand: glatt nach elliptischer Regularität, positiv nach Perron–Frobenius.
- μ = Ω² dU und V := −2 ln Ω.
- Nach der Grundzustandstransformation gilt K = H − E₀ ≅ κL mit L = −Δ_μ = ∇*_μ∇ auf L²(μ).
- Der physikalische Raum ist ℋ := L²(μ)^𝒢. K vertauscht mit 𝒢.
- Ω ist auf M nach oben und unten beschränkt. Daher stimmen L²(μ) und L²(dU) als topologische Räume überein, ebenso Abschlüsse und Bildräume.

## 1. Satz 76 (BEWIESEN): Polarzerlegung — die positive Skalarspektralmenge ist das Spektrum des Partners auf dem Abschluss des exakten Bildes

Sei D := √κ·d : ℋ ⊃ H¹ → L²(Λ¹, μ) abgeschlossen und dicht definiert. Dann gilt D*D = K|_ℋ. Ein eichinvariantes f hat horizontales und 𝒢-invariantes df, also D(ℋ) ⊂ 𝔄 := {invariante horizontale 1-Formen}.

**Aussage.**
1. Polarzerlegung: D = U|D| mit |D| = K^{1/2}.
2. U ist eine partielle Isometrie von (ker D)^⊥ = {f ∈ ℋ : ⟨f,1⟩_μ = 0} (d.h. Ω^⊥ im Originalbild) auf X := cl ran D.
3. DD*|_X = U (K|_{Ω^⊥}) U*. Insbesondere ist σ(K|_ℋ) \ {0} = σ(DD*|_X).
4. Auf exakten Formen gilt DD* = κ dδ_μ = κΔ_μ^{(1)}, denn d² = 0. Δ_μ^{(1)} ist der Witten-Laplace auf 1-Formen.
5. Folglich ist

  gap(K|_ℋ) = κ · inf_{α ∈ X ∩ H¹, α≠0} B(α)/‖α‖²_μ,  B(α) := ∫ (|∇α|² + Ric(α,α) + Hess V(α,α)) dμ.

**Beweis.**
- (1)–(3) sind der Standardsatz über die Polarzerlegung abgeschlossener Operatoren bzw. die Kommutationsformel σ(DD*)\{0} = σ(D*D)\{0} (EXTERN, Standard; nicht neu gelesen).
- ker D = Konstanten, da M zusammenhängend ist und μ eine positive Dichte hat.
- X reduziert DD*, weil ker D* = X^⊥ reduzierend ist.
- (4)–(5): Bochner–Weitzenböck für den Witten-Laplace, Δ_μ^{(1)} = ∇*_μ∇ + Ric + Hess V. Glatte exakte Formen liegen dicht im Formbereich auf X, da M kompakt und Ω glatt ist. ∎

Äquivalent als Skalarform: gap = κ·inf_{f⊥1} ∫(Lf)² dμ / ∫|∇f|² dμ, der integrierte Γ₂-Quotient. Die Gleichheit gilt exakt, weil ∫λ²dν / ∫λdν ≥ λ₁ für jede Spektralmenge auf [λ₁,∞) gilt, mit Gleichheit am Eigenvektor.

**Konsequenz.** Die koexakte Spektrallücken-Pflicht aus T155 §3/§7 entfällt vollständig. Harmonische und koexakte 1-Formen liegen in X^⊥ = ker D* und tragen zur physikalischen Skalarlücke nichts bei. Der Abschnitt „koexakter Teil Vermutung“ in T155 Satz 75 betraf den Zieloperator auf *allen* Formen und war eine Artefakt-Pflicht. Satz 75 bleibt als Aussage über diesen Zieloperator richtig, ist aber für die Lücke irrelevant.

**Provenienz.** Die Struktur ist bekannt: Helffer–Sjöstrand-Kovarianzdarstellung Cov(F,G) = ∫⟨∇F, (Δ_μ^{(1)})⁻¹∇G⟩dμ, sowie Witten/SUSY-Partner. Neu ist hier nur die Ausrichtung auf G^E mit 𝒢-Invarianz. EXTERN, nicht neu gelesen.

**Numerischer Beleg (Maxwell als dynamische Negativkontrolle, U(1)-Einzelplakette).**
- `compute/ym_barrier/src/bin/hodge_plaquette.rs`, erweitert um den T156-Test; Lauf `./target/release/hodge_plaquette`, m = 2000/4000, g² ∈ {4, 2, 1, 0.5}.
- Die Partner-Unterkante im geraden Formsektor ist ≈ 0 (Betrag 1.9e−9 bis 9.2e−6, O(h²)). Das ist die μ-harmonische Form 1/Ω, also H¹(S¹) ≠ 0. Sie liegt außerhalb von ran d.
- Auf dem exakten Bild, also orthogonal zu dieser Form, stimmt das Partnerspektrum mit dem positiven Skalarspektrum überein (Paritätswechsel):

| g² | 2. gerader Partner-EW | ungerader Skalar | ungerader Partner | 2. gerader Skalar |
|----|----|----|----|----|
| 4 | 8.01299 | 8.01299 | 8.02859 | 8.02859 |
| 2 | 4.10095 | 4.10095 | 4.22267 | 4.22267 |
| 1 | 2.59309 | 2.59309 | 3.34331 | 3.34331 |
| 0.5 | 2.55434 | 2.55434 | 4.68049 | 4.68049 |

Die Assertion (relative Abweichung < 2 %) ist bestanden; die Übereinstimmung gilt auf alle 5 Stellen. SU(2), H¹ = 0: Partner-Unterkante = Lücke, wie in T155. Dies ist empirische Evidenz für ein bereits bewiesenes Resultat und dient nur als Implementationskontrolle.

## 2. Satz 76′ (BEWIESEN): Exaktes Bild = geschlossen + invariant; Horizontalität ist automatisch

Sei G zusammenhängend, kompakt und halbeinfach. Dann gilt H¹_dR(G^E) = 0 (Künneth, H¹(G) = 0). Aussage:

  X = {α ∈ L²Λ¹ : dα = 0 schwach, α 𝒢-invariant}.

Jede geschlossene invariante Form ist automatisch horizontal.

**Beweis.**
- „⊆“ ist klar.
- „⊇“: Auf kompaktem M hat d abgeschlossenes Bild (Hodge, endlichdimensionale Kohomologie). Mit H¹ = 0 gilt daher α = dF mit F ∈ H¹.
- Mittelung über das kompakte 𝒢: F̄ := ∫ g*F dg. Dann ist dF̄ = ∫ g*α dg = α, und F̄ ∈ ℋ.
- Horizontalität: Für ein fundamentales Feld ξ_M ist L_ξα = d(ι_ξα) + ι_ξ dα = d(ι_ξα) = 0. Also ist ι_ξα = c(ξ) konstant.
- c ist ein Lie-Algebra-Homomorphismus nach ℝ, verschwindet also auf [𝔤,𝔤] = 𝔤. Das ist dasselbe Mittelungsargument wie H¹_bas = 0 in T155. ∎

Für U(1) (Maxwell) gilt b₁(T^E) = |E| > 0. Geschlossen ≠ exakt: Die μ-harmonischen Formen bilden einen Kern von Δ_μ^{(1)} der Dimension b₁ (eichinvarianter, horizontaler Anteil = Zyklenraum). Sie sind nicht physikalisch (Satz 76).

## 3. Satz 77 (BEWIESEN): Decke für skalare Gewichtskompensation — die Owner-Identität stellt die koexakte Pflicht wieder her

**Identität (Owner, nachgerechnet).** Für glattes h > 0 und jede 1-Form α gilt, mit β = α/h und W_h := (−Δ_μ h)/h:

  ∫|∇α|² dμ = ∫ h²|∇(α/h)|² dμ + ∫ W_h |α|² dμ.

*Herleitung:* |∇α|² = h²|∇β|² + ½∇(h²)·∇|β|² + |β|²|∇h|². Partielle Integration mit L_μ(h²) = 2hL_μh − 2|∇h|² liefert die Behauptung. Sie gilt für beliebige metrische Bündelzusammenhänge. Mit h²|∇β|² ≥ 0 folgt B(α) ≥ ∫ (Ric_V + W_h)(α,α) dμ, wobei Ric_V := Ric + Hess V.

**Satz 77.**
- (a) Für jedes h > 0 gilt inf_x λ_min(Ric_V + W_h)(x) ≤ λ_min(Δ_μ^{(1)} auf allen L²-1-Formen) = min(gap/κ, λ(X^⊥)). X^⊥ enthält nicht nur koexakte und harmonische Formen, sondern auch exakte Formen nicht-invarianter Funktionen (geladener Sektor) und nicht-horizontale Formen (Refuter-Korrektur).
- (b) Allgemeiner: Jedes Zertifikat der Form „B(α) ≥ ∫Q_x(α,α) für alle α ∈ 𝔉“ mit Q ≥ m punktweise beweist höchstens m ≤ inf_{𝔉} B/‖·‖². Das gilt für jede Klasse 𝔉 ⊇ X.
- (c) Für U(1) mit b₁ > 0 und 𝔉 = alle geschlossenen Formen ist diese Decke 0, unabhängig von der tatsächlichen (positiven) Lücke bei endlichem L.

**Beweis.**
- (b) ist die Variationscharakterisierung.
- (a) folgt aus (b), weil die Gewichtsidentität für alle Formen gilt.
- (c): Für μ-harmonisches α gilt Δ_μ^{(1)}α = 0, nach Bochner also B(α) = ⟨α,Δ_μ^{(1)}α⟩ = 0 (analytisch; Tabelle §1 nur Illustration). ∎

Bemerkung: Wegen ∫W_h h dμ = 0 ist W_h nie global positiv. Die Gewichtswahl verschiebt also Positivität von Ric_V um, erzeugt aber keine.

**Folgerung.**
- Skalare Gewichte (BJ 1710.08106, (3.3) mit A = h⁻¹·I) und jede Kompensation, die nicht von Exaktheit Gebrauch macht, sind durch die Unterkante auf allen Formen begrenzt. Sie verlangen implizit λ(X^⊥) ≥ Ziel.
- Um die Pflicht wirklich loszuwerden, muss das Zertifikat eine Identität benutzen, die für koexakte Formen *falsch* ist. Zwei Wege:
  1. Matrixgewichte A, die nicht mit d vertauschen (BJ-Intertwining mit nicht-skalarem A).
  2. Jet-Zertifikate auf symmetrischem ∇α (§4).
- Die Owner-Identität bleibt nützlich, nämlich innerhalb von §4 als isotroper Spezialfall.

## 4. Satz 78 (BEWIESEN, Korrektheit): PSD-Jet-Zertifikate auf dem exakten Sektor

Für geschlossenes α = df ist ∇α = Hess f =: S symmetrisch.

**Korrektur nach Refuter (2026-12-06).** Die erste Fassung forderte (J) für alle (a,S) ∈ T*⊕Sym². Integriert zertifiziert das B(df) ≥ m‖df‖² für *jedes* f, auch nicht-invariante. Die Decke (Satz 77b mit 𝔉 = alle exakten Formen) ist dann λ₁(L) auf ganz L²(μ), also die Lücke des geladenen Sektors, die echt unter der invarianten liegen kann (frei: Einzellink-Casimir 3/4 gegenüber Plakettenschleife 3). Die Behauptung, (J) entkomme der Decke, war so falsch. **Richtig ist:** (J) wird nur auf der invariant-horizontalen Jet-Menge gefordert, d. h. a ∈ T*_hor und S mit den vertikalen Blöcken, die Satz 78′ durch a festlegt (S_hv = S_vh = ⟨∇_aY,·⟩, S_vv entsprechend), frei bleibt nur S_hh ∈ Sym²(T*_hor). Dann ist die Decke inf_X B/‖·‖² = gap/κ.

**Zertifikat.** Sei Ψ ein glattes Tensorfeld, Ψ_x : T*×T* → T symmetrisch bilinear. Sei Φ_Ψ(a,a) := (div_μΨ)(a,a), und sei 2⟨Ψ:S, a⟩ der Term aus ∇(Ψ(α,α)), in dem ∇α durch S ersetzt ist. Gilt punktweise für alle a ∈ T*_{x,hor} und S = S(a, S_hh) gemäß Satz 78′, S_hh ∈ Sym²(T*_{x,hor})

  |S|² + (Ric_V − m)(a,a) + Φ_Ψ(a,a) + 2⟨Ψ:S, a⟩ ⪰ 0   (Q_x ⪰ 0, quadratisch in (a,S)),   (J)

dann ist gap ≥ κm.

**Beweis.** Integriere (J) mit α = df, f ∈ ℋ (dann ist (∇f(x), Hess f(x)) in der zulässigen Jet-Menge, Satz 78′). Es gilt ∫ div_μ(Ψ(α,α)) dμ = 0 auf kompaktem M, und die Divergenz ist genau Φ_Ψ + 2⟨Ψ:∇α, α⟩ mit ∇α = S. Anschließend Satz 76. ∎

**Eigenschaften.**
- **Decke = gap/κ (keine Restpflicht):** Die zulässige Jet-Menge wird genau von X realisiert. Geschlossenheit (S symmetrisch) schließt koexakte Formen aus, Invarianz/Horizontalität (Satz 78′-Blöcke) schließt den geladenen Sektor aus. Erst beides zusammen (Satz 76′) entfernt jede Fremdpflicht.
- **Isotroper Spezialfall:** Ψ(a,a) = −|a|²∇ln h ergibt die Owner-Gewichtsidentität. Nicht-isotrope Ψ, etwa Ψ(a,a) = ⟨a,w⟩a, koppeln Nebendiagonalen von S und benutzen dabei die Symmetrie.
- **Lokalität:** (J) ist eine punktweise SDP-Bedingung. Auf einer Region R mit kompakt getragenem α genügt Q_x ⪰ 0 für x ∈ R; Divergenzen integrieren zu 0. Das ist das YM-Gegenstück zu PNP-T363 **Lemma L**: Lokalität ohne Eingriff in die Exaktheit (§6).
- **Maxwell:** Für U(1) gelten (J)-Zertifikate auf allen geschlossenen Formen, die Decke ist 0 (Satz 77c). Dagegen ist das kein Einwand für halbeinfaches G. Physikalische Masselosigkeit des Photons zeigt sich anders: Bei L → ∞ hat X selbst Unterkante → 0, im Gaußfall ist κ Hess V = Photonfrequenz ~ 2π/L. Diese beiden Effekte nicht verwechseln.

**Vollständigkeit** (sup_Ψ = gap/κ?): OFFEN. Punktweise SOS-Klassen sind im Allgemeinen nicht vollständig.

## 5. Satz 78′ (BEWIESEN): Unreduzierter O'Neill-Term aus Eichinvarianz — singularitätsfrei

Sei X = ∇f mit f ∈ ℋ glatt, und sei Y ein Killingfeld der 𝒢-Wirkung. Wegen ⟨X,Y⟩ ≡ 0, Killing und L_YX = 0 gilt

  Hess f(Z,Y) = ⟨∇_X Y, Z⟩,  Hess f(Y,Z) = ⟨∇_Y X, Z⟩ = ⟨∇_X Y, Z⟩.

Damit sind die vertikale Zeile und Spalte von Hess f nullter Ordnung in X festgelegt, und es folgt

  |Hess f|² = |Hess_hh f|² + 𝒱(X,X),  𝒱 ⪰ 0 punktweise, rein geometrisch.

Also gilt B(df) ≥ ∫ |Hess_hh f|² + (Ric + 𝒱 + Hess V)(∇f,∇f) dμ. Dieser Gewinn stammt aus der Invarianz, nicht aus der Exaktheit; er gilt auf allen invarianten horizontalen Formen.

**Kontrollen.**
- **Maxwell:** Die Killingfelder auf T^E sind parallel, also 𝒱 ≡ 0. Kein Gewinn.
- **SU(2)-Einzelplakette:** Die Orbits sind geodätische Sphären um 1 auf S³ vom Radius R. Für f = f(r) gilt 𝒱 = 2cot²(r/R)/R² · |X|², also Ric + 𝒱 = (2/R²)csc²(r/R).
  - Das ist exakt die Konvexität des Weyl-/Jacobi-Potentials −2 ln sin(r/R) der reduzierten Beschreibung (BEWIESEN, geschlossene Rechnung).
  - Der unreduzierte O'Neill-Term erzeugt die Orbit-Volumen-Konvexität also ohne singuläre Orbitkoordinaten. Bei r = 0 ist 𝒱(X,X) ~ cot²·r² beschränkt.
- **Provenienz:** gewichtete O'Neill-Formel (Lott 2003, Bakry–Émery–Ricci von Basen mit Faservolumen) — EXTERN, nicht gelesen. Singer 1981 (Krümmung des Orbitraums) — EXTERN.

**Größenordnung — OFFEN (erste Fassung zurückgenommen).** ~~„𝒱 = O(1) auch bei kleinem Feld“~~ widerspricht der eigenen S³-Kontrolle: Der Koeffizient 2cot²/R² divergiert bei r → 0, also nahe reduziblen Punkten. Die Kleinfeldkonfiguration U ≡ 1 ist maximal reduzibel (Stabilisator = globale G). Wie groß κ𝒱 bei typischen Kleinfeldfluktuationen (|A| ~ g) auf dem Gitter in den physikalisch relevanten Richtungen ist, ist unbestimmt; nur die globalen Richtungen (dim G) sind offensichtlich betroffen. Probe: 𝒱 auf dem 2-Plaketten-Orbitraum entlang U = exp(gA) für Zufalls-A, Skalierung in g.

## 6. Satz 79 (BEWIESEN): Exaktheitserhaltende Klein-/Großfeld-Komposition (IMS auf Skalaren, nicht auf Formen)

**Prinzip.** Abgeschnitten wird das Potential f, nie die Form α. χ·df ist nicht exakt, d(χf) = χdf + f dχ dagegen schon. IMS-Formel, mit χ_s² + χ_ℓ² = 1, glatt und eichinvariant:

  ⟨f,Kf⟩ = Σ_{i∈{s,ℓ}} ⟨χ_i f, K χ_i f⟩ − κ∫(|∇χ_s|² + |∇χ_ℓ|²) f² dμ.

**Satz 79.** Sei ε_loc := κ sup(|∇χ_s|² + |∇χ_ℓ|²) und η² := ∫(1 − χ_s)² dμ ≤ μ(supp χ_ℓ). Es gelte:
- (i) Kleinfeld: ⟨u,Ku⟩ ≥ m_s(‖u‖² − |⟨u,1⟩_μ|²) für u mit supp u ⊂ supp χ_s;
- (ii) Großfeld: ⟨u,Ku⟩ ≥ m_ℓ‖u‖² für supp u ⊂ supp χ_ℓ. Das ist eine Dirichlet-Unterkante; sie wird durch rekursive Widerlegung zertifiziert und benötigt kein Ω-Gewicht.

Dann gilt gap ≥ min(m_s, m_ℓ) − m_s η² − ε_loc.

**Beweis.** IMS liefert ⟨f,Kf⟩ ≥ m_s(‖χ_sf‖² − |⟨χ_sf,1⟩|²) + m_ℓ‖χ_ℓf‖² − ε_loc‖f‖². Für f ⊥ 1 ist ⟨χ_sf,1⟩ = ⟨f,χ_s − 1⟩, also |·| ≤ η‖f‖. ∎

**Zum Owner-Einwand** („geringe Großfeldwahrscheinlichkeit allein genügt nicht“): Die Großfeldwahrscheinlichkeit tritt nur in η² auf, also nur im Vakuumüberlapp. Eine Anregung, die sich im Großfeld konzentriert, wird durch (ii) erfasst, die Dirichlet-Unterkante, nicht durch Wahrscheinlichkeit. Beide Bedingungen sind getrennt nachzuweisen.

**~~Satz 80~~ → zurückgezogen (T158): Das ist T086 Prop 4.1 (BEWIESEN). Einskalige IMS reicht nicht.**
- Pro Plakette (Durchmesser O(1) des Plakettenfaktors; G^E selbst hat Durchmesser ~√|E|) erzwingt die Trennung von Kleinfeldkern und Großfeld über eine Breite δ ≤ diam die Abschätzung ε_loc ≥ c·κ/δ² ≥ c′κ.
- Bei Produktabschneidern χ = Π_p χ_p wird sup Σ|∇χ_p|² sogar volumenextensiv.
- Einskalige Komposition kann also keine Lücken unterhalb O(g²) beweisen. Die Verluste müssen multiskalig und polymer-lokal summierbar werden. Das ist die Rolle von Bałabans RG, EXTERN.

## 7. Anschluss PNP-T363 (Komposition übernehmen, nicht neu entwickeln)

| PNP-T363 | YM (dieser Text) | Status |
|---|---|---|
| Lemma M (D′ ⊆ D widerlegt ⇒ …) | Zertifikat auf 𝔉 ⇒ Zertifikat auf 𝔉′ ⊆ 𝔉; die Schranke ist monoton in der zulässigen Klasse: alle Formen ⊇ invariant-horizontal ⊇ geschlossen-invariant = X. Satz 77 = „Widerlegung auf zu großer Domäne“ | BEWIESEN |
| Lemma L (induziertes Teilinstanz ⇒ global) | Punktweise Jet-SDP (J) mit Divergenz-Nullterm ist lokal ⇒ global gültig; Lokalisierung nur skalar (Satz 79), sonst ist sie nicht „induziert“ (Exaktheit bricht) | BEWIESEN |
| Kontraktionsgesetz (bedingter Widerspruch → Domänenlöschung) | Großfeldregion mit zertifizierter Dirichlet-Unterkante m_ℓ wird zur Konstanten in Satz 79; ihre innere Beweisgeschichte wird verworfen | BEWIESEN (Satz 79) |
| Theorem S′ (Bottom-up mit expliziter Zerlegung, additive Kosten) | Rekursive IMS-Bäume: jeder Knoten verliert ε_loc + m η²; Verluste addieren sich entlang der Tiefe | Komposition BEWIESEN; **uniforme Konstanten OFFEN** |
| §7 Komplexität n^{O(k)} bei unbeschränkter Strahler-Zahl | Verlustakkumulation über Skalen; Satz 80: Tiefe 1 reicht nicht, summierbare Multiskala nötig | BEDINGT |
| Gauß-Elimination (Grad 1, widerlegt allein nichts) | Gaußsches Kleinfeld: (J) mit Ψ = 0 ist scharf für *nicht-kompaktes* Maxwell und liefert die Photonfrequenz → 0 (kompakter Torus: Decke 0, Satz 77c) | BEWIESEN (Gaußrechnung T155 §8) |

Übertragbar ist die Kompositionsmethodik: Soundness jedes Schritts, Monotonie, Lokalität, Kontraktion. Nicht übertragen ist die Uniformität der Konstanten (Owner-Einschätzung geteilt).

## 8. Status, offene Proben, Anomalien

- BEWIESEN: Satz 76, 76′, 77, 78 (Korrektheit; Decke = gap/κ erst nach Einschränkung auf die invariant-horizontale Jet-Menge), 78′, 79 (mit m_s ≥ 0, μ(M)=1).
- Vermutung: Satz 80. OFFEN: Größenordnung von 𝒱 bei kleinem Feld (§5).
- Refuter (frischer Kontext, 2026-12-06): prototype 0.80; einziger Fehler (78 „entkommt der Decke“ bei voller Jet-Menge) korrigiert.
- OFFEN:
  - Vollständigkeit von (J);
  - ein explizites nicht-isotropes Ψ, das auf dem 2-Plaketten-Orbitraum Q_x ⪰ 0 mit m > inf λ_min(Ric + 𝒱 + Hess V) liefert;
  - multiskalige Summierbarkeit.
- **Nächste Probe (discovery):** `be_two_plaq` erweitern zu einer punktweisen SDP über (a,S) mit Ψ aus einem kleinen Ansatzraum (Ψ(a,a) = Σ ⟨a,w_k⟩ M_k a), Jet-Menge invariant-horizontal (a horizontal, vertikale S-Blöcke nach 78′). Daneben Kontrolle: λ₁(L) nicht-invariant vs. invariante Lücke auf der Einzelplakette (Vorhersage: kleiner). Vorhersage: m_(J) > ρ_min = 0.3183 (bei g² = 4, nmax = 4). Falls m_(J) = ρ_min für alle Ansätze, ist der lokale Jet-Hebel dort leer. Kein großer Plakettenlauf; der laufende Lauf `be_two_plaq 6 6 4,2,1` wurde gemäß Auftrag abgebrochen.
- **Anomalie** (Ledger, unerklärt): `be_two_plaq` meldet 8 negative Koeffizienten im Grundzustandsvektor, obwohl Perron–Frobenius Positivität der Funktion verlangt, nicht der Koeffizienten. Eine Basis aus Charakterprodukten muss keine positiven Koeffizienten haben. min Ω = 0.898 > 0 auf dem Gitter. Hypothese: Basiseffekt, kein Fehler. Probe: Ω auf einem feinen Gitter auswerten, das Vorzeichen von min Ω prüfen.
- **T155-Korrektur:** §3 „ko-exakter Teil Vermutung“ und §7 „koexakte Pflicht“ sind durch Satz 76 gegenstandslos.
