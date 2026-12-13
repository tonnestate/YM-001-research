# YM-T171 — Exakte Wärmekern-Blockierung: Rekonstruktionsidentitäten, Kumulanten, Komposition, Schutz gegen künstliche Unordnung

Datum 2026-12-06. Owner-Ansatz (Vorwärts-Wärmekern). Gruppe G kompakt, beliebig (SU(2), SU(N), G₂, U(1)).
Feines Maß μ auf G^{E} (eichinvariant, Wirkung S), Blockabbildung Q: G^{E}→G^{E'} eichkovariant
(Q_E(U^h) = h(x_E)Q_E(U)h(y_E)^{-1} für Grob-Eichtransformationen). K_t normierter Wärmekern:
K_t = Σ_R d_R e^{−tC₂(R)} χ_R, Klassenfunktion, ∫K_t = 1, K_t ≥ 0, K_t(g)=K_t(g^{-1}), K_s*K_t = K_{s+t}.
Markov-Kern P_t(dV|U) = ∏_{E∈E'} K_t(V_E Q_E(U)^{-1}) dV; ν = μP_t, d.h. e^{−S'(V)} = ∫e^{−S(U)}∏K_t(V_EQ_E(U)^{-1})dU.

Literatur: Sonoda–Suzuki 2012.03568 (ZITAT §3–4) definieren e^{S_{n+1}} = e^{½Δ}∫δ(U−W'(bU'))e^{−½Δ'}e^{S_n};
der Faktor e^{−½Δ'}e^{S_n} ist Rückwärts-Wärmeleitung, nichtperturbativ nicht als existent gezeigt. Die
hiesige Variante ist ein positiver Markov-Kern: Existenz, Positivität, Z-Erhalt trivial.

## Satz 112 (Rekonstruktion, allgemeine Form) — BEWIESEN
Für jedes F ∈ L²(G^{E'}, Haar): E[F(V) | U] = (e^{tΔ'}F)(Q(U)), Δ' = Σ_E Δ_E (Laplace-Beltrami pro Grobkante).
Spin-Netzwerk-Funktionen Ψ (Färbung R_E je Kante, Verflechter an Ecken) sind Eigenfunktionen:
E[Ψ(V)|U] = e^{−t c_Ψ} Ψ(Q(U)), c_Ψ = Σ_E C₂(R_E).
*Beweis.* Gegeben U sind V_E unabhängig mit V_E = W_E Q_E(U), W_E ~ K_t. Für Matrixkoeffizienten:
∫R(W)K_t(W)dW = Σ_S d_S e^{−tC₂(S)}∫R(W)χ_S(W)dW = e^{−tC₂(R)}·I (Schur; C₂(R̄)=C₂(R)). Produkt über Kanten,
Linearität, Dichtheit der Matrixkoeffizienten in L² (Peter–Weyl). ∎
Sonderfälle: (a) Wilson-Schleife durch n verschiedene Grobkanten: E[W_R(V)|U] = e^{−ntC₂(R)} W_R(Q(U)) (Owner-Identität).
(b) Kantenwiederholung: nicht ein Faktor, sondern Zerlegung nach Fusionskanälen, z. B. SU(2):
E[χ_{1/2}(V_E)²|U] = 1 + e^{−2t}χ₁(Q_E); U(1) gleiche Orientierung: e^{−4t}e^{2iθ}. (Rust `heat_recon`: nur bei Q=1 geprüft, Assert-Toleranz 1e−6; Q-Abhängigkeit ungetestet.)

## Satz 113 (Kumulanten) — BEWIESEN
Voraussetzungen: jede Grobkante höchstens einmal je Netzwerk; für die Folgerung Q translationskovariant. Feine Trägerüberlappung über Q ist unschädlich (Unabhängigkeit stammt vom Rauschen W).
Für paarweise kantendisjunkte Spin-Netzwerke Ψ_1,…,Ψ_k gilt für jede Teilmenge A: E_ν[∏_{A}Ψ_i] = e^{−tΣ_A c_i} E_μ[∏_A Ψ_i∘Q],
und für die gemischte Kumulante κ_ν(Ψ_1,…,Ψ_k) = e^{−tΣ_i c_i} κ_μ(Ψ_1∘Q,…,Ψ_k∘Q).
*Beweis.* Bedingte Unabhängigkeit der V_E über disjunkte Kantenmengen + Satz 112 für die Momente; die
Kumulante ist Σ_π (|π|−1)!(−1)^{|π|−1}∏_{B∈π} E[∏_B]; jeder Term trägt den Faktor ∏_B e^{−tΣ_B c} = e^{−tΣ_all c}. ∎
**Folgerung (keine künstliche Lücke):** Für feste Ψ_1,Ψ_2 und Translation um r (Träger disjunkt) ist die
Zerfallsrate liminf −r^{−1}ln|Cov| unter ν und unter μ∘Q **identisch, für jedes t**. Glättung ändert nur
den r-unabhängigen Vorfaktor. Eine aus ν gewonnene Clustering-Aussage ist exakt eine Aussage über μ.

## Satz 114 (exakte Dichte) — BEWIESEN
dν/dHaar(V) = Σ_Ψ e^{−t c_Ψ} conj(E_μ[Ψ∘Q]) Ψ(V) (Ψ orthonormale Spin-Netzwerkbasis, L²-konvergent für t>0).
(Spin-Netzwerk-Basis genügt für eichinvariantes ν, sonst alle Matrixkoeffizienten; Konvergenz: Dichte ≤ ∏ sup K_t.) ν bestimmt alle E_μ[Ψ∘Q] und umgekehrt (Faktor e^{tc_Ψ} invertierbar): verlustfrei auf der Q-Algebra.

## Satz 115 (Komposition, Einzelpfad-Dezimation) — Identität BEWIESEN, Deutung research; Provenienz: bekannt (Migdal 1975 exakte Wärmekern-Rekursion; Brownsche Bewegung auf G, Driver/Lévy)
Ist Q'' ein Pfadprodukt von n Grobkanten (Q''(V) = V_{E_1}⋯V_{E_n}), so gilt Q''(V) = W·Q''(Q(U)) mit W ~ K_{nt},
unabhängig über disjunkte Pfade. *Beweis.* W_1Q_1W_2Q_2 = W_1(Q_1W_2Q_1^{-1})Q_1Q_2; Konjugationsinvarianz
von K_t macht Q_1W_2Q_1^{-1} ~ K_t unabhängig von W_1; K_t*K_t = K_{2t}; Induktion. ∎
**Folgerung (Entartung bei fester Schrittzeit):** Iteration mit Blockfaktor b (Pfadlänge b) und fester
Schrittzeit t gibt Grobzeit t_n = b t_{n−1} + t ≥ t b^{n−1}. Für eine Grobplaquette ist der
Rekonstruktionsfaktor e^{4t_n C₂(fund)}, t_n ≈ t bⁿ/(b−1): ein zusätzlicher **Perimeter**-Faktor. Glättung renormiert nur den Perimeterkoeffizienten und kann kein Flächengesetz erzeugen; schon μ∘Qⁿ bei t=0 geht bei Perimetergesetz (auch Maxwell) auf festen Grobplaquetten gegen Haar (n ≤ log_b L). Pfade mit verschiedenen Kanten; gilt nicht für mittelnde Blockungen (Bałaban). Zulässig sind nur Fahrpläne mit
beschränkter Grobzeit t_n ≤ T (feine Schrittzeiten t_k ≲ T b^{−(n−k)}) oder eine einzige Blockierung b^n
mit Grobzeit T = O(1). Für Gradient-Flow-Q (Sonoda–Suzuki) gilt Satz 115 nicht (nichtlinear); offen.

## Satz 116 (Maxwell-Kontrolle: lokale S' ≠ Lücke) — BEWIESEN für b=1 (Gauß); b>1 prototype (Zeilenverhältnis ≥1 hergeleitet, nicht gerechnet). Nullmode: P'(0)=0 ⇒ konstante (Holonomie-)Mode flach, ν auf dem Torus uneigentlich (Nullmode abzutrennen).
Nichtkompaktes Maxwell (Feynman-Eichung ≅ d freie masselose Felder), lineare Blockung Q, Gauß-Glättung t:
exakte Präzision P' = (QCQ^T + t)^{-1} hat P'(p=0)=0 ⇒ Σ_{j≠i}|P'_ij| ≥ |Σ_{j≠i}P'_ij| = P'_ii: Gauß-Dobrushin-
Zeilenverhältnis ≥ 1 für alle t, b. Für b=1: P'=(1/t)(I−R), R=(1+tÂ)^{-1} ≥ 0 eintragsweise, Zeilensumme 1 ⇒
Verhältnis **genau 1** (Rust: 1.0000000000 bei t=0.1,1,10, L=8, d=4). Zugleich ist S' exponentiell lokal
(Reichweite ~√t, Nullstellen von 1+tÂ(p) bei cosh κ = 1+1/(2t)). ⇒ Lokalität und Kleinheit der
S'-Koeffizienten sind kein Lückenkriterium.
Kompaktes U(1), β > β_FS (EXTERN Fröhlich–Spencer, Villain): Aktivitäten e^{−tc_Ψ}|E_μΨ∘Q| ≤ e^{−t·(Kantenzahl)}
beliebig klein, dennoch nach Satz 113 kein exponentielles Clustering von ν. Rigoros (Widerspruch): eine Expansion, die exponentielles Clustering von ν bewiese, bewiese es nach
Satz 113 für μ — von Fröhlich–Spencer (EXTERN) ausgeschlossen. (Die Lesart „keine unabhängige Polymerexpansion“ ist Heuristik.) **Schutzregel:** Ein
Lückenzertifikat für ν muss die nichtlokale Spezifikation von ν bzw. die Kumulanten von μ kontrollieren,
nie nur Größe/Reichweite einzelner S'-Koeffizienten.

## Satz 117 (Vollständigkeit bei b=1 und Spektrallemma) — Spektrallemma BEWIESEN; Äquivalenz BEDINGT auf: (i) endliches räumliches Volumen, unendliche Zeitausdehnung (auf Zeittorus ist Cov eine Spur); (ii) T injektiv ⇒ Zeitschicht-Vektoren dicht im OS-Raum (Lüscher 1977, Osterwalder–Seiler, EXTERN); (iii) m gleichmäßig im räumlichen Volumen (unendliches Volumen: OS-Raum ≠ L²(⊗Haar), Dichtheit braucht globale Markov-Eigenschaft, OFFEN). ν muss nicht reflexionspositiv sein.
Spektrallemma (BEWIESEN): T selbstadjungiert, 0≤T≤1, D dicht in Ω^⊥; gilt ⟨ψ,T^nψ⟩ ≤ C_ψ e^{−mn} für ψ∈D,
so ‖T|_{Ω^⊥}‖ ≤ e^{−m}. (Spektralmaß μ_ψ: μ_ψ((e^{−m+ε},1])·e^{(−m+ε)n} ≤ C_ψe^{−mn} ∀n ⇒ Masse 0; Spektralprojektor
verschwindet auf D, also auf Ω^⊥.) Vorfaktoren C_ψ sind beliebig.
Mit Q = id (b=1), beliebigem t>0: Zeitschicht-Spin-Netzwerke sind dicht (Peter–Weyl); nach Satz 113 haben ihre
Zeit-Kovarianzen unter ν und μ dieselbe Rate. ⇒ **Massenlücke von μ (Wilson-Wirkung, eichinvarianter Sektor)
⇔ gleichmäßige Rate m der zeitlichen Spin-Netzwerk-Kovarianzen von ν_t**, für jedes feste t. Die
e^{tc}-Vorfaktoren schaden nicht. (Bei b=1 ist das eine exakte, verlustfreie, aber nicht vereinfachende Umformung.)
Für b>1 ist die Q-Algebra echt kleiner; ergänzend nötig: Cov_μ(F,G) = E[Cov(F,G|V)] + Cov(E[F|V],E[G|V])
— bedingtes Clustering der Feinfelder gegeben V (Fluktuationsfeld mit Massenterm aus K_t; Bałaban-analog) — OFFEN.

## Nichtabelsche Strukturen, die die exakte Dynamik von Maxwell unterscheiden (Status)
Sätze 112–117 sind gruppenunabhängig: sie unterscheiden nichts (bewusst; E-NA). Unterscheidung muss aus den
erzeugten Termen von S' kommen. Kandidaten (Vermutung, ungeprüft):
1. **Adjungierte Trivalenz** (nicht zentrumsbasiert): adj ⊂ adj⊗adj ⇔ f^{abc}≠0 ⇔ G nichtabelsch. Bei U(1) ist adj trivial,
   daher enthält S' keine Spin-Netzwerk-Terme mit adjungierten 3-Vertices (Gluon-Selbstkopplung); β₀ ∝ C_A.
2. **Abschirmung durch Fusion**: R ⊂ adj^{⊗k} für alle R mit trivialer Zentrumsladung; G₂: für alle R (7 ⊂ 14⊗7),
   SU(2): ganzzahlige j, U(1): nur R=0. Bei G₂ ist das die einzige (nicht-Zentrums-)Quelle von Flussbruch.
3. ~~Nichtadditivität der Casimir-Dämpfung (Singulett-Kanal)~~ — gestrichen: auch U(1) (n ⊗ −n → 0 ungedämpft).
Nächste Probe (Rust): Koeffizient des adjungierten Trivalenz-Terms in −ln dν/dHaar nach einem exakten Schritt
auf einem kleinen Graphen (SU(2) und G₂), Vorzeichen/Größe gegen die bekannte Ein-Schleifen-Richtung (β₀>0).

## Reproduce
`cd compute/ym_barrier && cargo run --release --bin heat_recon` (2026-12-06): SU(2) E χ_{1/2}=2e^{−3t/4}, E χ_{1/2}²=1+3e^{−2t},
U(1) E cos2θ = e^{−4t} (t=0.1,0.5,1, Fehler <1e−8); Maxwell b=1 Verhältnis 1.0000000000 (t=0.1,1,10; L=8, d=4).

Verwandt (aus Erinnerung, ungeprüft): Kogut–Susskind/Ashtekar–Lewandowski (Spin-Netzwerk-Eigenfunktionen), Carosso–Hasenfratz–Neil 2018 (stochastische RG).
