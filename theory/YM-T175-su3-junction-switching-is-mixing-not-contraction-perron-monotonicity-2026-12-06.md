# YM-T175 — SU(3)-Knotenwechsel ist Mischung, keine Kontraktion; Perron-Monotonie (2026-12-06)

Status: Refuter 2026-12-06: Gesamt prototype 0.80; Lemma 126 + Positivität confirmed; Prop 127 Koeffizient korrigiert; H175 Schlusssatz als Überclaim gestrichen. Schließt die in T174 offene Probe (gleichorientierte Korrelatoren komplexer R).
Konvention: SU(3), Wilson-Wirkung, e^{(β/3)ReTr U}/z(β) = 1+Σ_{R≠0} d_Rλ_Rχ_R(U), λ_R>0 für alle R
(f=(β/6)(χ_F+χ_F̄) hat nichtnegative Fourier-Koeffizienten; Tensorprodukt-Multiplizitäten ≥0 ⇒ alle Koeffizienten von fⁿ/n! ≥0; jede Irrep liegt in einem F^a⊗F̄^b ⇒ >0. λ_F=β/18+β²/216, λ_6≈β²/432, λ_8≈β²/288 = O(λ_F²).)

## Lemma 126 (C-Zerlegung) — BEWIESEN
C: U→Ū ist Symmetrie des Maßes. χ_F=a+ib, a C-gerade, b C-ungerade ⇒ ⟨ab⟩=0 und
⟨χ_F(p1)χ_F(p2)⟩_c=⟨aa⟩_c−⟨bb⟩_c, ⟨χ_F(p1)χ_F(p2)*⟩_c=⟨aa⟩_c+⟨bb⟩_c.

## Proposition 127 (führende Ordnung 1×1×L) — Herleitung, Prüfung ausstehend
p1,p2 parallele Einheitsplaquetten im Abstand L (gleiche Gitterorientierung), Röhre aus 4L Wänden, Querschnitte q_z, z=1..L−1.
(i) ⟨χ_F(p1)χ_F(p2)*⟩_c = λ_F^{4L}+O(λ^{4L+1}) (Ring, χ=0, T174).
(ii) ⟨χ_F(p1)χ_F(p2)⟩_c: kein Einzel-R-Ring (Orientierung, ∫χ_F²=0). Führend: Ring unten (F, Fläche 4z), Ring oben (Fläche 4(L−z)), Scheibe q_z (Koeffizient d_Fλ_F), drei Blätter am Knotenkreis J=∂q_z: ∫χ_F(j)³dj=1 (ε-Knoten).
Gluing (2D-YM auf 2-Komplexen, Charakter-Orthonormalität): Beitrag λ^{4z}·λ^{4(L−z)}·d_Fλ_F·1 je z ⇒
⟨χ_Fχ_F⟩_c = 3(L+1)λ_F^{4L+1}+O(λ^{4L+2}) (Refuter-Korrektur: auch z=0 und z=L tragen bei — dort spielt der Wirkungsterm 3λχ_F an p1 bzw. p2 die Scheibe). Keine Konkurrenz gleicher Ordnung (6̄-Scheibe O(λ^{4L+2}), 8 passt nicht an den Knoten). Orientierung geprüft: jeder J-Link trägt drei U in F, ∫U^{⊗3}=εε/6; Eckfaktoren heben sich (Klassenfunktionen von W_J, ∫χ_F(W)³dW=1).
(iii) Resummiert (Transfermatrix im {F,F̄}-Röhrensektor, je Schicht λ⁴[[1,3λ],[3λ,1]]): Eigenwerte λ_F⁴(1±3λ_F) ⇒
m_C± = −4logλ ∓ 3λ + O(λ²) (Form log(1±3λ) überpräzise; O(λ²)-Korrekturen je Schicht). Amplituden ∝ (1±3λ)^{L+1}.
Folgerung: Der Fusionswechsel F↔F̄ über den ε-Knoten verlangsamt den C-geraden Kanal (Anti-Kontraktion) und beschleunigt nur den C-ungeraden. Q174 für die SU(3)-Röhre: negativ.
Kontrollen: U(1) — Ladung 1+1+1≠0, kein Knoten, keine Mischung; Z₃ (abelsch) hat denselben Knoten (Mischung nicht nicht-abelsch-spezifisch). SU(2)/G₂: F selbstdual, kein C-ungerader Plaquettenkanal dieses Typs.
Provenienz: C-Aufspaltung von Gluebällen in Starkkopplung ist klassisch (Münster 1981, Seo 1982 — EXTERN, nicht gelesen); Ordnung λ_F durch Baryonknoten ungeprüft gegen Quelle.

## Hypothese H175 (Perron-Monotonie) — BEDINGT
Ist die Röhren-Transfermatrix im Darstellungsraum eintragsweise ≥0 (alle d_Rλ_R>0, Multiplizitäten ≥0, keine Vorzeichen aus Frobenius–Schur/6j), so erhöht jede zusätzliche Wechselamplitude den Spektralradius (Perron–Frobenius: ρ monoton in den Einträgen). ⇒ Wechsel kann den führenden Kanal nie kontrahieren.
Unter dieser Nichtnegativitätsannahme ist nur der führende Eigenwert geschützt; der C-ungerade Sektor wird sehr wohl kontrahiert (1−3λ). Mögliche Vorzeichenquellen außerhalb der Annahme (nicht erschöpfend): Frobenius–Schur, 6j, Weingarten an höherwertigen Ecken (−1/(d(d²−1))), Ursell/Kumulanten-Vorzeichen, Rekopplung bei Multiplizität>1 — vgl. CNS 2505.16585 Remark 1.7.
Grenze: Aussage in führender Starkkopplung/Röhrensektor; kein Satz über das volle Maß.

## Reproduce
cd compute/ym_barrier && cargo run -q --release --bin su3_weyl → results/su3_weyl_2026-12-06.txt (∫|χ|²=1, ∫χ²=0, ∫χ³=1, ∫χ²χ̄=0, Quadratur 400², Toleranz 1e-8). Die „transfer“-Zeilen in su3_weyl.rs drucken nur 1+3λ — keine Prüfung von Prop 127; diese ruht auf der analytischen Faktorisierung (unabhängig vom Refuter nachgerechnet).
