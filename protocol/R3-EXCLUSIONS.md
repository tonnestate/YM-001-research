# R3 — Ausschlussliste und Vorfilter (Stand 2026-12-13, D156–D259)

Quelle: `protocol/RESEARCH-LOG.md` (D-Nummern). Ziel unverändert: limsup_{a→0} D₄(a) < ln(450/449),
D₄ = 16 log Z_{n(a)} − log Z_{2n(a)} = Σ_m Δ_m (R1) + D₄^{(0)} (R3). R2 relativ geschlossen (D154).

## Vorfilter (D174) — vor jeder Rechnung prüfen
Ein Mechanismus wird erst gerechnet, wenn er
1. für SU(2), SU(3) und G₂ gilt;
2. für Maxwell/U(1) versagt und 5D-Konfinement nicht mitbeweist;
3. an Phasenkoexistenzpunkten versagt (konkrete Wirkung benutzt; D173);
4. die volle nichtlineare Wirkung erfasst;
5. den absoluten Volumendefekt D₄ kontrolliert;
6. keine Lücke, kein exponentielles Clustering, keine Purity voraussetzt;
7. keine Zeile unten wiederholt.
Zusatz: die 4D/5D-Grenze allein genügt nicht — das Vorzeichen des Kopplungsflusses muss eingehen (D174-Vorfilter 1).

## Ausgeschlossen (DO-NOT-RE-ATTACK)
Reichweite (D175): Jede Zeile schließt nur die genannte Konstruktion/Realisierung aus, nicht den zugrunde liegenden Mechanismus. Ausweitung nur mit eigener mathematischer Begründung.

| Richtung | Grund | D |
|---|---|---|
| Stufe-0-Quotient = Σ Kopplungsresets; Schranke Ce^{−KL_p} ohne IR-Eingabe | a₀ = 1 ⇒ Stufe-0-Torus fest; Q₄ = I_q/I_p^{16}; Maxwell | D156 |
| Getrennte Schranken an f_L (SDP/Bootstrap, Eriksson) | Fehler addieren sich; Präzision 2.3·10⁻⁵/L⁴ nötig | D158 |
| Defektträger-Kombinatorik endlicher Gruppen (auch δ-Schwelle) | P(U_P = I) = 0; Kleinfeldsektor = Photon | D158 |
| „Identische lokale Leseträger ⇒ D₄ klein“ | Gegenprobe s_x = s_y: D₄ = 15 log 2 | D159 |
| Faizal–Shabir-Kopplungskontraktion | unabhängige Schranken g, K; Vorzeichen; (10.72)/(10.73) | D161 |
| Einzelnormierung von Haar-Faktoren statt Blockvariablen | 𝒞_β = (I₁(2β)/β)², log 𝒞 ≈ 4β | D161 |
| Anisotrop→isotrop-Interpolation bei L ~ √β̄ | isotroper Endpunkt Kleinbox, D₄ ≈ 3.5·10³ (bedingt) | D163, D167 |
| Kleine KL/Störung zwischen 16 Tori und großem Torus | symmetrisierte KL = βN_L(w_L + w_{2L}) ~ 384βL³ | D168 |
| Zentrumsfluss/Zentrumswirbel als Mechanismus | G₂; Gewichtung = Konfinierungsfrage | D165, D169, D173 |
| Frobenius–Schur-Vorzeichen | SU(3) (0), G₂ (+1) | D172, D173 |
| Twist-Mittelung / r-Faktor | = Tomboulis-Größe Z(B)/Z(0) (T093/D73) | D172 |
| Lokale Kommutator-Kontraktion | T181 | D173 |
| Endliche Log-Oszillation, RP als Schutz | Koexistenz möglich (Bhanot–Creutz, van Enter–Shlosman) | D173 |
| Pfadkollisionen (Erdős–Taylor) | φ⁴₄-Kontrolle; q = T180 | D174-VF1 |
| Strukturtreue Interpolation L → 2L | D168, D163, §15, Tomboulis | D174-VF2 |
| Bedingte Rekonstruktion / Kreuzverhältnis C_L | = Purity-Bootstrap D67 (eingefroren), Transfermatrix | D174-VF3 |
| NUR Einteilchen-Caging in extern vorgegebenem Eichfeld | abelsches Caging existiert ebenso; keine Eichfelddynamik | D174-VF4, D175 |
| NUR Einteilchen-/Materie-Analogie (Einteilchentransport als Erklärung) | Einteilchenbild erfasst keine Eichfelddynamik | D174-VF5, D175 |
| NUR getrennte Spur-/Variationsschranken für Tr T^ℓ und λ₀ (inkl. Araki–Lieb–Thirring, F1 mit T_V ≤ 1) | extensiver Fehler ∝ L³ gegen geforderte absolute Genauigkeit 10⁻⁴ (analog D158/D168); RP-Schachbrett-/Infrarotschranken NICHT erfasst | D253, D253-R |
| RP-Schachbrett/Infrarotschranke mit Zentrums-Twist (direkter Quotient λ_e/λ₀, Z_e/Z₀) | Schachbrett gibt nur r_k ≤ (Z_alt/Z)^{1/L²}; alternierendes Twistmuster für gerades L (jedes N) exakt ⇒ r_k ≤ 1 (= Z_e ≥ 0); Infrarotschranke für SU(N) nicht verfügbar, Maxwell-gesättigt. NICHT ausgeschlossen: Schachbrett+Peierls/Kontur, RP auf andere Observable | D254, D254-R |
| NUR Replica-Mischung einzelner Plaketten mit konstantem q (Shen-Realisierung) bzw. maximale Kopplung einzelner Links (van den Berg–Maes) auf der isotropen Trajektorie | q ≤ min w = e^{−c_Gβ}; sup TV → 1, Kriterium versagt; gruppenagnostisch (U(1) identisch). NICHT ausgeschlossen: Replica-Splitting auf geblockten/RG-Variablen | D255, D255-R |

## Ausdrücklich NICHT ausgeschlossen (D175)
- Wechselwirkende Vielteilchensysteme, dynamische Eichfelder.
- Nichtabelsche Tensorprodukt-Kompensation, z. B. M₂ = ¼Σ_jU_j⊗U_j = −(1/3)Σ_aσ_a⊗σ_a (Singulett +1, Triplett −1/3).

Eingefroren: D67, D80, D87, D88 (Purity-Bootstrap, gewichtetes Purity-Kriterium, Transfermatrix, Gibbs–Bogoliubov).

## Positiv festgehalten (bewiesen, elementar; kein R3-Fortschritt)
- Anisotrope Referenz D₄ ≤ 32L²/(e^{L²/β} − 1) (D162); Interpolation 4. Ordnung, b ≤ 0.005/L⁴ (D163).
- k-fache Vakuumentartung ⇒ D₄ → 15 log k (D159); Z₂-Eichtheorie geordnet ⇒ 45 log 2 (D169).
- Holonomie-Ungleichung ‖[A,U]‖² + ‖[B,U]‖² ≥ 2 dist(U,{±I})² (D165).
- 0 < 𝓕 ≤ 1 für die tatsächliche Forced-Summe (D160, D162).

## Dokumentierte Einzelkonstruktionen D256–D259 — Mechanismen bleiben OFFEN (Owner 2026-12-13)
Owner-Entscheid 2026-12-13: D256–D259 werden NICHT ausgeschlossen. Dokumentiert ist nur das Scheitern der jeweils genannten
Einzelrealisierung; der zugrunde liegende Mechanismus bleibt offen. Der bilineare Fluktuationsmechanismus aus D259 ist
ausdrücklich für D260/D261 relevant.

| Richtung | Befund | D |
|---|---|---|
| Kommutator-Tal-Relativungleichung (Gauß-Lift im Cartan-Sektor) | Umformulierung von O-cross; L1 Methodengrenze BEDINGT; L2 Frustration BEWIESEN | D256, D256-R |
| Holonomie-Koerzivität (Misumi) auf untwistetem Wilson-Maß | ohne Fluss durch Krümmung bezahlt; (H-hol) gleichartig zu O-cross | D257, D257-R |
| Nullstellenfreier Korridor / analytische Fortsetzung von D₄ | wiederholt D28; h > h* widerspricht D₄ → 16Φ(x)−Φ(2x) ≠ 0 (BEDINGT); Vorfilter-Fehlschlag | D258, D258-R |
| NUR lineare N2-Scores (Sigma-Modell-Architektur) in 4D | Eichinvarianz ⇒ Score nur über du, Gewicht |k|⁻² (UV-quadratisch, kein Log); bilineare Scores OFFEN und Gegenstand von D260 | D259, D259-R |

