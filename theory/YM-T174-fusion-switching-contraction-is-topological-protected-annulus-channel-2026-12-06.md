# YM-T174 — Fusionswechsel: Kontraktion ist topologisch, Ringkanal geschützt (2026-12-06)

Status: Refuter 2026-12-06: Satz 123 confirmed 0.95, Satz 124 confirmed 0.93 (numerisch), Prop 125 nur unter (a)–(c) (0.80), H174 prototype 0.65; Gesamt prototype 0.70. Korrekturen eingearbeitet. Anlass: Owner-Vorschlag 2026-12-06 (Q173/Q174).

## Satz 123 (isolierte Fusion kontrahiert nicht) — BEWIESEN, klassisch
P=∫_G ⊗ᵢR_i(g)dg (Haar-Wahrscheinlichkeitsmaß) erfüllt P*=P=P², ist der orthogonale Projektor auf Inv_G(⊗V_{R_i}); ‖P‖=1 falls Inv≠0. Rekopplungsmatrizen (6j) sind unitär. Gilt für U(1), SU(2), G₂ gleichermaßen. (Oeckl–Pfeiffer hep-th/0008095.)

## Satz 124 (Paarungswechsel) — BEWIESEN (Owner-Herleitung nachgerechnet), klassisch
A=(1/d)Σ e_i⊗e_i*⊗e_j⊗e_j*, B=(1/d)Σ e_i⊗e_j*⊗e_j⊗e_i* in V⊗V*⊗V⊗V*, d=dim V, R irreduzibel unitär. ‖A‖=‖B‖=1, ⟨A,B⟩=1/d, ‖P_AP_B‖=1/d, ‖(P_AP_B)^n‖=d^{−(2n−1)}. U(1): d=1, keine Kontraktion.
Provenienz: Gram-Matrix der Paarungen ⟨σ,τ⟩=d^{#Zyklen(σ⁻¹τ)−k} (Brauer-Algebra, Weingarten-Kalkül, Collins–Śniady 2006); 't Hooft-Genusunterdrückung.
Anmerkung: Inv(V⊗V*⊗V⊗V*) hat Dim 2 (SU(N), N≥2), für G₂ (7 reell) Dim 4 (7⊗7=1+7+14+27). A, B spannen nicht immer den vollen Fusionsraum.

## Proposition 125 (Topologische Zählung) — BEDINGT, klassisch (Drouffe–Zuber 1983; Kazakov/Kostov, Gross–Taylor)
Voraussetzungen: (a) S orientierbar und so orientiert, dass an jeder Kante U und U⁻¹ auftreten (für selbstduale R, z.B. SU(2), G₂, sonst auch nichtorientierbare Flächen; pseudoreell: Frobenius–Schur-Vorzeichen); (b) S an jeder Ecke Mannigfaltigkeit (sonst d^{#Zyklen}); (c) eingebettet: keine Kante mit 4 Plaquetten gleicher R (sonst lokales Weingarten-Gewicht 1/(d²−1), −1/(d(d²−1)), keine χ-Funktion).
Charakterentwicklung e^{b cos θ_p}/Z=Σ_R d_Rλ_Rχ_R. Eine geschlossene Plaquettenfläche S (jede Kante in genau 2 Plaquetten von S), alle Plaquetten in Darstellung R: Kantenintegrale geben d^{−1} je Kante, Spuren an Ecken d je Ecke ⇒ Gewicht d^{F−E+V}λ_R^{F}=d^{χ(S)}λ_R^{F}.
Folgerung (nur unter (a)–(c)): Der d-Abzug ist eine Funktion von χ, nicht von Abstand oder Fläche.

## Hypothese H174 (geschützter Kanal) — OFFEN/prototype (0.65)
Geltungsbereich: führende Starkkopplungsordnung, eine Darstellung, eingebettete Flächen; KEINE Aussage über das volle Maß oder schwache Kopplung. „Keine Kontraktion durch Wechsel“ ≠ „kein Abfall“ (Röhre fällt mit λ^{Fläche}, Fläche ∝ Umfang×Abstand).
Verbundene Korrelation ⟨W_R(C₁)W_R(C₂)†⟩_c (bzw. ⟨W W⟩ nur für selbstduale R — orientierte Ringfläche induziert entgegengesetzte Randorientierung), führender Term: Ringfläche (χ=0) ⇒ d⁰=1, Abfall nur λ_R^{Fläche} (Faltungsverdünnung, die U(1) ebenso hat). Nichtplanare/höhergeschlechtliche Beiträge tragen d^{−2g}.
⇒ Fusionswechsel liefern keine abstandsextensive Kontraktion; sie unterdrücken nur Topologie. Q174 (geschützte Kanäle?) für Einzel-Darstellungs-Flächen: ja, genus-0-Röhren.
In Z⁴ sind 1-Zyklen nicht verschlingbar; eingebettete Ringflächen existieren stets (Refuter-Suche ohne Gegenbeispiel).
Offen: gleichorientierte Korrelatoren komplexer R (SU(3) ⟨W_F W_F⟩: kein Einzel-R-Ring, führend baryonische Verzweigung mit ε-Knoten, drei Blätter) und allgemein verzweigte Schaum-Konfigurationen (mehrere Darstellungen, 6j an Kanten mit ≥3 Plaquetten) — hier könnten Vorzeichen/6j-Werte abstandsextensiv wirken; keine Evidenz.
Kontrollen: U(1) (d=1, Abzug fehlt, Ringkanal identisch); großes N ('t Hooft: planarer Sektor dominiert und ist gerade der ungeschützte-Kontraktions-freie Sektor).
