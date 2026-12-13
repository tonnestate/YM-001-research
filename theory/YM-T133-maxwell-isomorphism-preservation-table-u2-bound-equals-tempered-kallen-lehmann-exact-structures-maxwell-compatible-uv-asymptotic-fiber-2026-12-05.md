# YM-T133 — Was der Maxwell-Isomorphismus erhält; IR-Spektren; nichtabelsche Information; Ausschluss? (2026-12-05)

H6′ wird nicht vorausgesetzt. Quellen (gelesen): summary.md:43–102, 206–216, 372–375, 416–422, 486–630;
statement.md:405–482, 551–554; Lean YM/Maxwell/Equation.lean, YM/MergeProof/Chaletbin.lean.
Kontrollen: Maxwell = freies 𝔤-Maxwell (Negativkontrolle), G₂ (Strukturkontrolle).

## H8: Welche Strukturen erhält F_d ≅ M_d? — Befund (ZITAT summary.md)
| Struktur | exakt erhalten | nur asymptotisch (r_k→0, Rahmen U_k) | nicht erhalten |
|---|---|---|---|
| graduierter Vektorraum, Konjugation, Spiegelungen | ✓ (416–418) | | |
| O(4)-Wirkung | ✓ exakte Verflechter V_d: R_d = V_d R^Max_d V_d⁻¹ (605) | | |
| Linie erhaltener Tensoren, Translations-/Rotations-Ward | ✓ als Identitäten (586–593, 607) | Normierung c über freien Limes | |
| Nullideal N_d | ✓ = freies Ideal unter Umetikettierung (T132 §7) | | |
| Ableitung ∂: F_d→F_{d+1} | nur Ränge: Injektivität/Surjektivität offen ⇒ rank ∂ ≥ rank ∂^Max | U_k⁻¹∂U_k → ∂^Max | feste Verflechtung nicht behauptet |
| OPE-Koeffizienten | | nur führende Ordnung; OPE ist endliche Ordnungsschranke, nicht konvergent (67, 102) | anomale Dimensionen/Logs: U_k driftet (626: „frames are necessary“) |
| Spektralmaße μ_{AΩ} | | UV-Ende (Spurgesetz, nur ξ_*) | IR vollständig ungebunden |
Urteil H8: Isomorphismus = UV-asymptotische Gleichheit plus exakte kinematische Gleichheit. Die Dynamik
(OPE-Drift, ∂-Verflechtung, Spektrum) ist nicht erhalten. Konfidenz 0.85 (Zusammenfassung, Lean nur stichprobenartig).

## Satz 4 (BEWIESEN): u²-Schranke ⟺ temperiertes Källén–Lehmann-Maß bei 0
Skalares A mit KL-Maß ρ, Testfunktion f, f̂(0) ≠ 0, u klein:
μ_{AΩ}(0<E≤u) = ∫dρ(s) ∫_{p²+s≤u²} |f̂|² d³p/(2√(p²+s)).
Oben: ≤ C|f̂(0)|² π u² ρ([0,u²]). Unten, für s ≤ u²/2: innerer Term ≥ 4π(u²−s)^{3/2}/(6u) ≥ (π/(3√2)) u²
⇒ μ ≥ c u² ρ([0,u²/2]). Also μ(0<E≤u) ≤ M u² ⟺ sup_{u≤1} ρ([0,u²]) < ∞, und das gilt für **jedes**
temperierte KL-Maß. Tensorfelder: gleiche Rechnung mit polynomialem Faktor in p.
⇒ Die etablierte Niederenergie-Schranke ist informationsgleich mit Temperiertheit; sie trennt nichts.
Kontrollen: masseloses Skalarfeld sättigt (Atom bei 0), Maxwell-F erfüllt sie mit u⁴, G₂ unberührt.

## H9: Vollständige Klasse gapl. IR-Spektren (nur Axiome + Satz 4)
Lücke ⟺ für alle A aus einer zyklischen Familie gilt ρ_A^{trunk}([0,m²)) = 0. Gaplose Typen für ρ := ρ_A nahe 0:
(G1) Atom bei 0 (masseloses Teilchen; nach Weinberg–Witten |h| ≤ 1, bosonisch);
(G2) absolut stetig mit Dichte ~ s^α ℓ(s) (Zweiteilchen-Kontinua, IR-CFT, α > −1);
(G3) Atome m_n² → 0 ohne Atom bei 0 (Akkumulation ohne masselose Teilchen);
(G4) singulär stetig nahe 0;
(G5) log-periodisch modulierte Dichten (diskrete Skaleninvarianz, keine CFT).
Jeder Typ ist mit allen in H8 als exakt markierten Strukturen und mit Satz 4 verträglich. G3–G5 brauchen
weder masselose Pole noch einen Fixpunkt. Damit gilt: „keine masselosen Pole“ oder „keine IR-CFT“
implizieren keine Lücke (BEWIESEN, als Maßaussage).

## H10: Nichtabelsche Information der Konstruktion — Inventar
(N1) Spurgesetz 3dim𝔤/π⁴, nur ξ_*, r→0 (β₀ kürzt sich, T131).
(N2) Steigung b_* = κ_G = 11C_𝔤/(24π²), nur führend logarithmisch, kein Zwei-Schleifen-Term (79–80, 375).
(N3) Drift der Rahmen U_k (anomale Dimensionen zusammengesetzter Felder), r→0.
(N4) Gitter-Schwinger–Dyson exakt, im Kontinuum nur als freies Nullideal + Umetikettierung (T132 §7).
(N5) Werte der Schwinger-Funktionen bei endlichem Abstand — nicht strukturell charakterisiert.
Maxwell: N1 = 0 (Θ≡0), N2 = 0, N3 trivial. G₂: N1 = 42/π⁴, N2 > 0 (C_{G₂} ≠ 0), Zentrum trivial.
Befund: N1–N3 sind r→0-Asymptotiken; N4 ist im Kontinuum Maxwell-gleich; N5 ist nicht explizit verfügbar.
Alle Kopplungsstufen liegen im Band [β̂_m/2, 2β̂_m] (375): Die Konstruktion kontrolliert nur Skalen ≤ 1.

## Satz 5 (BEWIESEN): exakte Strukturen sind Maxwell-verträglich
Freies 𝔤-Maxwell (einfaches 𝔤) erfüllt jede in H8 als „exakt“ markierte Struktur: dieselben F_d,
dieselbe O(4)-Wirkung, eindeutige Linie erhaltener Grad-4-Tensoren (summary.md:569–571), dieselben
Ward-Identitäten, dasselbe Nullideal, Satz 4. Es ist gaplos (G1, Photonen). ⇒ Keine Kombination exakter
Strukturen impliziert eine Lücke. Negativkontrolle bestanden.

## Satz 6 (BEWIESEN, Zweipunktebene): UV-asymptotische Faser
Ist eine Familie von Zweipunktfunktionen gegeben, so lässt jede Asymptotik bei r→0 (beliebige Ordnung,
mit Logarithmen) jede positive IR-Abänderung ρ ↦ ρ + ν mit ν auf [0,ε], ν endlich, unverändert: Beitrag
O(r⁻²) gegenüber r^{−2Δ}log^k. Höhere Punkte: OPE ist nur asymptotisch, daher gilt dieselbe
Nichtbestimmtheit für jede endliche OPE-Ordnung. ⇒ N1–N3 legen kein IR-Spektrum fest.

## H11: Schließt die Kombination exakt ∪ UV-asymptotisch gaplose Maße aus? — INCONCLUSIVE
- Satz 5: exakter Teil allein nein. Satz 6: UV-Teil allein (auf Zweipunkt- und endlicher OPE-Ebene) nein.
- Kombination: Ein gaploser Zeuge mit beiden Eigenschaften ist nicht bekannt. Freies Maxwell verletzt N1.
  GFF-Zeugen verletzen die Feldraumstruktur. Banks–Zaks verletzt F_d ≅ M_d. Zu SU(N) bei θ=π
  (GKKS-Anomalie: nicht trivial gegapt; Optionen T-Bruch / gaplos / TQFT; EXTERN, nicht gelesen) ist kein
  Zeuge etabliert, und die Konstruktion hat θ=0.
- Fehlendes Glied, präzise: ein UV→IR-Transferprinzip. Bekannt sind zwei: (T1) konvergente OPE + Crossing
  + Positivität (Bootstrap) — hier nicht verfügbar, die OPE ist nur asymptotisch (summary.md:67, 102).
  (T2) Kontrolle des RG-Flusses über Skalen > 1 — von der Konstruktion nicht geliefert (375).
- Nächste Probe 1: Lässt sich die endliche OPE-Schranke im Θ-Kanal zu Konvergenz in einem Sektor
  verstärken (z. B. nach RP und Analytizität in der Zeit, statement.md:578)? Falls ja, ist T1 anwendbar.
- Nächste Probe 2: Niederenergietheorem ∫⟨ΘΘ⟩_c = subtrahierte Summenregel ⇒ ∫_0 ρ_Θ ds/s < ∞ schließt
  im Θ-Kanal nur α ≤ 0 aus. Voraussetzung ist eine Λ-Familie, die die Konstruktion nicht hat (Teilfolgen).
  Urteil vorläufig: nicht anwendbar.

## Rust
Vor einem Lauf geprüft. Satz 4–6 sind analytisch exakt. Eine Zählung von dim M_d (SU(2), G₂) würde nur
die exakte Kinematik bestätigen, die Maxwell teilt (Satz 5). Kein informativer Lauf identifiziert;
Kandidat für später: zertifizierte Θ-Kanal-Momentenprobleme, falls Probe 1 eine Konvergenz liefert.

## Ledger
| # | Hypothese | Urteil | Konfidenz | Beleg |
|---|---|---|---|---|
| H8 | Isomorphismus erhält Dynamik (OPE, ∂, Spektrum) | FALSIFIED | 0.85 | Tabelle |
| H9 | „keine Pole / keine CFT“ ⇒ Lücke | FALSIFIED | 0.95 | G3–G5 |
| H10 | nichtabelsche Info reicht ins IR | FALSIFIED für N1–N4; N5 offen | 0.8 | Inventar |
| H11 | exakt ∪ UV-asymptotisch ⇒ Lücke | INCONCLUSIVE | – | fehlendes T1/T2; Proben 1–2 |
| H6′ | Feldinhalts-Rigidität ⇒ Lücke | OFFEN, nicht vorausgesetzt | – | T132 |
DO-NOT-RE-ATTACK: H8, H9, Satz 5 als Gap-Route; Satz 6 für jede endliche OPE-Ordnung.

## Probe 1 ausgewertet (summary.md:687–712, statement.md:576–580, ZITAT)
- Die OPE ist eine Schranke endlicher Ordnung: |Rest| ≤ r^{D+1−w−ε}; ε schluckt Logarithmen. Die Koeffizienten
  sind ausgelesen, nicht eindeutig; Konvergenz für D→∞ wird ausdrücklich nicht behauptet.
- Kontakterweiterungen: RP auf überlappenden Trägern, Kontakt-Ward-Identitäten, Eindeutigkeit und
  Konvergenz sind nicht etabliert.
- Analytizität besteht nur in komplexen Zeiten bei reellen Raumpunkten, nicht im vollen Vorwärtsrohr.
- statement.md:577 (item 10): Nichtfreiheit schließt nur endliche Wick-Profile aus. Verallgemeinerte freie
  Felder mit **kontinuierlichem Massenspektrum** sind ausdrücklich nicht ausgeschlossen.
Urteil: T1 (Bootstrap) ist mit den etablierten Daten nicht anwendbar — FALSIFIED als verfügbare Route,
Konfidenz 0.9. Für den Zweipunktkanal von Θ bestätigt die Konstruktion selbst H9/Satz 6: ein gapl. GFF mit
Kontinuum (Typ G2/G4) erfüllt den Spurtest.
Was T1 bräuchte, präzise: OPE-Konvergenz in einem Sektor bei endlichem r. Perturbativ bewiesen für massives
φ⁴ (Hollands–Kopper 2012, EXTERN, nicht gelesen). Für YM nichtperturbativ offen.

## Konsolidiert nach T133
Die genuin nichtabelsche Information der Konstruktion (N1–N3) ist rein UV-asymptotisch. Die exakten
Strukturen sind Maxwell-gleich (Satz 5). Die u²-Schranke ist Temperiertheit (Satz 4). Ein Gap-Beweis
braucht ein UV→IR-Transferprinzip (T1 oder T2), das die Konstruktion nicht enthält. Die Kombination
bleibt INCONCLUSIVE (kein Zeuge, kein Beweis). Offene Proben: (P-a) OPE-Konvergenz im Θ-Sektor;
(P-b) N5 explizit machen, d. h. Schwinger-Werte bei endlichem Abstand, bis Skala ~ Λ⁻¹.
