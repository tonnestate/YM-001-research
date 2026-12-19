# T1: Konsolidierung D248 + gekoppelte Differenz + Abschlussrechnung (2026-12-18)

Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

Ziel (unverändert): D₄(β(a)) = 16 log Z(L₀⁴) − log Z((2L₀)⁴) < 1/160, a·L₀ ≤ ℓ₀, gleichmäßig in a.
Startidentität (D69 §10.4, BEWIESEN): D₄(β) = ∫₀^β (β−t)[16Var_L(S) − Var_{2L}(S)]dt.
Keine neuen Experimente, keine neuen Schwellen, keine neuen Pflichten.

## 0. Reuse-Suchlog (dieser Schritt)
- Eigene Quellen: REGISTER.md, LEDGER.md, RESEARCH-LOG (D141, D153, D178, D224, D246–D248, D252, D257, D260, D294),
  formal/YM001/{FluxNecessity, SpectralCertificate, Continuum, D4Bootstrap}.lean.
- X1 @3456e5e (Scratchpad-Klon): `YM/SectorNext/RECONNECTED_LOCALITY/Pinned.lean:156` (`pays_enlargement`),
  `Parts.lean:40` (`region X s := s.biUnion X`), `verification/declaration-usage.tsv`, `module-usage.tsv`.
- Mathlib: `Mathlib/Probability/CondVar.lean:136` (`integral_condVar_add_variance_condExp`, für Satz M).
- KI-Labor-Suche: siehe neubewertung_kosten_2026-12-18.md (heute, Rate-Limit danach); keine neue Fundstelle zu D₄/Gap.

## 1. D248 konsolidiert (Punkt 1)
| Bedingung | Status | Beleg | Notwendig? |
|---|---|---|---|
| (P) | BEWIESEN | D224 („(P) geschlossen“) | ja für D248-Kette, erledigt |
| (S) C_jB⁸𝔟^{−1/16} ≤ η/2 | BEWIESEN ab β̂ ≥ β_j^{(b)} | D246 Pkt. 6, D247, D248 („alle schließlich erfüllt“) | nur Kleinfeld-Hälfte; schließlich erfüllt |
| (C′) κ₁βt_f² ≥ V_h(σ+3+η)+log(…) | BEWIESEN ab β̂ ≥ β_j^{(b)} | wie oben | Komponenten-Hälfte; schließlich erfüllt |
| r_enl = h_loc·B, h_loc = 12 | BEDINGT (Textlesart) | D248 | siehe unten |
| Markenvollständigkeit (L1)–(L4) | BEDINGT | D233-(b) | unverändert |
| Manuskript-Lemmata 11.12–13.12 | EXTERN | D153 | unverändert |

**r_enl und X1 (neu geprüft, verified).** X1 legt den Vergrößerungsradius **nicht** fest:
`pays_enlargement` ist generisch in Y mit `Y s ⊆ region X s` (Vereinigung der Träger), und
`verification/declaration-usage.tsv` führt es mit Status `outside` (nicht auf dem Pfad des Kopftheorems
`JointExistence`). Damit kann X1 die Lesart nicht pinnen; sie bleibt BEDINGT. Kein Fehler gefunden, keine Entlastung.
**Konsequenz für T1:** D248 betrifft nur UV-Stufen mit β̂ ≥ β_j^{(b)}. Auch vollständig entlastet, berührt es die Restungleichung (§4) nicht. Die BEDINGT-Punkte sind daher für T1 **nicht** der Engpass.

## 2. Gekoppelte Differenz und vorzeichenbehaftete Kompensation (Punkte 2, 3)
**(a) Absolutwert-Hindernis (BEDINGT auf S1 = spektrale_kompression_2026-12-18.md, refuter confirmed 0.85; Korrektur 2026-12-18: nicht „Satz“).** Jede Schranke der Form |16Var_L − Var_{2L}| ≤ 16Var_L + Var_{2L}
ist ≥ c·n⁴ (S1: det G ≥ ΠdetB_k bzw. Varianz ≥ Summe bedingter Varianzen, confirmed 0.85), also
D₄-Schranke ≥ c n⁴β²/2 ≫ 1/160. Getrenntes Majorisieren ist damit beweisbar nutzlos; das rechtfertigt Punkt 2.

**(b) Interpolationsidentität (exakt, elementar).** Für jede Familie S_s zwischen Referenz (s=0) und Wilson (s=1)
mit translationsinvarianter lokaler Dichte w_s von ∂_sS_s gilt
  ~~D₄(Wilson) − D₄(Ref) = +∫₀¹ N(2L)·[⟨w_s⟩_{L} − ⟨w_s⟩_{2L}] ds~~ Korrektur 2026-12-18 (Refuter, an Quelle geprüft: d/ds log Z = −⟨∂_sS⟩):
  D₄(Wilson) − D₄(Ref) = −∫₀¹ N(2L)·[⟨w_s⟩_{L} − ⟨w_s⟩_{2L}] ds,   N(2L) = 16N(L), Z = ∫e^{−S}.
Die extensiven Kompensatoren heben sich **exakt** über die Volumina weg (Faktor 16 = Gitterpunktverhältnis).
Übrig bleibt die Endlichvolumen-Einpunktdifferenz der Interpolationsdichte.
- β-Verschiebung: w = Plakettedichte ⇒ Rest = 96n⁴(u_L − u_{2L}) = ∂_βD₄ (D178). Die Kompensation ist exakt,
  liefert aber genau die Ableitung der Zielgröße (Selbstbezug, kein Gewinn).
- Gaußsche Referenz ohne IR-Masse: D₄(Ref) = (45/2)log β + C_n → ∞ (D178-MAXWELL, BEWIESEN). Der Kompensator
  muss eine divergente Größe exakt aufheben ⇒ als Referenz unbrauchbar. Korrektur: Divergenz BEWIESEN nur für Maxwell; SU(2)-Analogon BEDINGT (Satz 231).
- Gaußsche Referenz mit Masse: Rest = gekoppelte Einpunktdifferenz der Massendichte entlang des Pfads; ihre
  Kontrolle braucht Endlichvolumen-Unterdrückung entlang des ganzen Pfads (D260 liefert nur Steifigkeitsabsenkung).
- Satz M (bulk-Stufen) hat dieselbe Form: N_j(2L)[E_{μ_L}v_j − E_{μ_{2L}}v_j].

**Befund:** Alle vorhandenen Hebungen/Absenkungen reduzieren sich nach exakter Kompensation auf gekoppelte
Einpunkt-Endlichvolumendifferenzen. Vorzeichenbehaftete Aufhebung **findet statt** (extensiver Teil exakt null),
erzeugt aber keine Zusatzunterdrückung jenseits dessen, was die Zielgröße selbst enthält.

## 3. Gemitteltes statt gleichmäßiges Koerzivitätsmaß (Punkt 4) — ELIMINATE
D₄ hängt nur von den normierten Spektren der vier Boxen ab (D141 §1, Lean `doubling_purity_factorisation`).
Diese sind **gemittelte** Größen (Transfermatrix-Spuren). Eine gleichmäßige Hessian-Untergrenze über alle
Hintergründe wird nicht gebraucht. D257 (Lifshitz, inf spec = 0 f.s.) schließt nur gleichmäßige Hebung aus und
~~**ist kein Hindernis für T1**~~ Korrektur 2026-12-18: wird von T1 nicht benötigt (D257-HHOL bleibt als eigene Route OFFEN). Die Pflicht „gleichmäßige Koerzivität“ wird gestrichen (nicht notwendig).

## 4. Kombination und Abschlussrechnung (Punkte 5, 6)
Zweiseitige Äquivalenz (vorhanden, nicht neu): d_k = 2log(1+A_k(m)) − log(1+A_k(2m)),
  log(1 + |s|q) ≤ d_k ≤ 2 log(1+A_k(m))   (untere: Lean `flux_necessity`, D294; obere: A_k(2m) ≥ 0).
Damit (Lean `entry_forces_flux_gap`): D₄ ≤ 1/160 ⇒ je 7 Zustände Gewicht ≤ 1/8953; umgekehrt genügt
A_k(m) ≤ 1/(160·30) ≈ 2.1·10⁻⁴ für alle vier Boxen. **T1 ist bis Faktor ≈ 2 äquivalent zur Spektralunterdrückung.**

Stärkste gerechtfertigte Schranke, nach Kopplungsbereich:
| Bereich | Schranke | Status |
|---|---|---|
| Starke Kopplung β ≤ β_sc | D₄ = O(n⁴e^{−cn}) (D178-STRONG), F_L = O(z^L) (D258-1) | ~~BEWIESEN~~ BEDINGT (Osterwalder–Seiler EXTERN, REGISTER.md:157); nicht a-gleichmäßig |
| alle β unter ZF_h | |D₄| ≤ C_hL⁴(1+β)exp[−cL e^{−πβ/(2h)}] (D258-2, RESEARCH-LOG:8045) | BEDINGT unter ZF_h (offen; scheitert für U(1)); bei β̂₀ ≥ 2^224 nur nützlich, wenn L_p e^{−πβ̂₀/(2h)} groß ist — nicht geprüft |
| UV-Stufen β̂ ≥ β_j^{(b)} | Σ_j B_UV, B_UV ≤ 16c⁴(16/e)⁸Γ⁻⁴e^{−Γ/2}/(1−e^{−Γ(√3−1)/2}) | BEDINGT (r_enl, L1–L4, EXTERN) |
| Stufe 0 / Crossover (D252: β̂₀ ≥ 2^224, L_p ~ e^{β̄/(2b₀)}) | keine unbedingte Schranke < extensiv (D156-Form Ce^{−KL_p} FALSIFIED) | offen |

Abschluss (Befund, kein Satz): Mit den vorhandenen Schätzungen ist die Summe nicht < 1/160 gezeigt, weil der Stufe-0-Term keine nicht-extensive Schranke hat.

**Exakte Restungleichung (R).** Für das Stufe-0-Maß (D252) auf den vier Boxformen der Seite L_p, 2L_p bei β̂₀:
  Σ_k w_k [2log(1+A_k(m)) − log(1+A_k(2m))] < 1/160 − Σ_j ε_j^{UV},
hinreichend A_k(m) ≤ 2·10⁻⁴, notwendig (Lean D294) Gewicht ≤ 1/8953 je 7 Zustände.

**Einordnung.**
- (R) ist **notwendig** (Lean D294, BEDINGT auf die eingesetzte Zerlegung D = 8d₁+4d₂+2d₃+d₄ = D91/D141, Hypothese hD; obere Schranke d ≤ 2log(1+A) nicht formalisiert) — also kein Artefakt einer Konstruktion; jede T1-Beweismethode muss es liefern.
- (R) ist **nicht widerlegt**; Modell-Evidenz (D141/D294) stützt es ab ℓ₀√σ ≳ 3.3 (EMPIRISCH).
- Das Scheitern der vorhandenen Schätzungen ist eine **erfolglose Konstruktion**: keine vorhandene Schätzung
  arbeitet im Crossover-Fenster (starke Kopplung braucht kleines β, D248 braucht β̂ ≥ β_j^{(b)}).
- **Echte Hindernisse nur für Methodenklassen** (bewiesen): getrenntes Absolutwert-Majorisieren (§2a),
  masselose Gaußsche Referenz (§2b, D178-MAXWELL), gleichmäßige Hebung (D257). Keines betrifft (R) selbst.

## 5. Status
- T1: OFFEN, reduziert auf (R). Theorem A ist bedingt bewiesen: T1 ⇒ Theorem A.
- Neu bewiesen: nur die elementare Interpolationsidentität §2b (Vorzeichen korrigiert) (FTC + Translationsinvarianz) — kein neuer
  quantitativer Gewinn, daher keine Lean-Formalisierung (Regel: nur bei neuem quantitativen Ergebnis).
- Eliminiert: gleichmäßige Koerzivität (§3). Unverändert BEDINGT: r_enl, L1–L4.
- Konfidenz Gesamturteil „keine Schließung aus vorhandenen Schätzungen; Rest = (R)“: 0.8
  (Prior 0.6, Likelihood ~2.5× durch Lean-Notwendigkeit und fehlende Crossover-Schätzung; Residuum:
  ein ungelesener Abschnitt von D252/D178, der doch eine Stufe-0-Schranke enthielte).

## 6. Refuter (Haiku, 2026-12-18, Befunde an Quelle geprüft)
- Kern CONFIRMED (0.8): keine Schließung aus vorhandenen Schätzungen; Rest = (R), notwendig (bedingt auf D91-Zerlegung), nicht widerlegt.
- Übernommen: Vorzeichen §2b; D178-STRONG BEDINGT; §2a BEDINGT; „beweisbar“ → Befund; §3 umformuliert; Maxwell-Spezifik; D258-2 als bedingte Schranke ergänzt.
- ~~Offen gelassen: D258-2 bei β̂₀~~ Abgeschlossen 2026-12-18: ZF_h ist als Annahme vom Owner ausgeschlossen (REGISTER.md:229), und D258-R (RESEARCH-LOG:8061, BEDINGT auf Skalierung) zeigt, dass ZF_h mit h > h* entlang der Trajektorie D₄ → 0 superexponentiell erzwänge, im Widerspruch zum Skalierungsregime. D258-2 liefert für (R) nichts.
