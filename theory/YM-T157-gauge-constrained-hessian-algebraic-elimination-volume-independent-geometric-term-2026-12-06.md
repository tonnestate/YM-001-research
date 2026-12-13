# YM-T157 — Eichbeschränkte Hesse-Matrix: algebraische Elimination, volumenunabhängiger geometrischer Term

Datum: 2026-12-06. Auftrag: „YM-001 — Algebraic Elimination of the Gauge-Constrained Hessian“ (Owner). Die Owner-Herleitung wird unabhängig nachgeprüft und integriert. Baut auf T156 auf (Satz 76–79; 78′ = vertikaler O'Neill-Anteil 𝒱).

**Rahmen.**
- M = G^E über einem Graphen ohne Selbstkanten. Gruppe G kompakt, Metrik ⟨X,Y⟩ = −½Re tr(XY) (bi-invariant).
- Rechtstrivialisierung: Ein Tangentialvektor am Link e ist ω_e U_e.
- Eichwirkung: U_e ↦ g_s U_e g_t⁻¹, mit s = s(e), t = t(e).
- f ist eichinvariant und glatt, ω := ∇f, S := Hess f.

## 1. Satz 81 (BEWIESEN): Die Eichidentität und ihre explizite Form

Das Killingfeld zu ξ ∈ 𝔤^V ist (Aξ)_e = ξ_s − Ad_{U_e}ξ_t. Es gilt

  S·Aξ = ∇_ω(Aξ) =: Bξ,  B_e(ξ) = −½ [ω_e, ξ_s + Ad_{U_e} ξ_t].

**Beweis.**
- Identität: Aus ⟨∇f, Aξ⟩ ≡ 0 folgt durch Ableiten längs Z die Gleichung ⟨∇_Z∇f, Aξ⟩ = −⟨∇f, ∇_Z Aξ⟩. Wegen der Killing-Antisymmetrie ist die rechte Seite ⟨∇_{∇f}Aξ, Z⟩. Das bestätigt die Owner-Identität; sie ist auch T156 Satz 78′.
- Explizite Form: Für bi-invariante Metriken gilt ∇_W L(b) = ½ L([w,b]) mit w = U⁻¹W.
  - Für das rechtsinvariante Feld R(a) = L(Ad_{U⁻¹}a) ist W(Ad_{U⁻¹}a) = −[w, ·]. Daraus folgt ∇_W R(a) = −½[ω_W, a]·U und ∇_W L(b) = ½[ω_W, Ad_U b]·U.
  - Mit Aξ = R(ξ_s) − L(ξ_t) ergibt sich die Formel. ∎

**Struktur.** Es ist B = −½ ad_ω ∘ C. Dabei ist C der vorzeichenlose kovariante Inzidenzoperator (Cξ)_e = ξ_s + Ad ξ_t, das Gegenstück zum vorzeichenbehafteten A. AᵀA ist der kovariante Vertex-Laplace auf 𝔤^V, ein Faddeev–Popov-artiger Operator.

**Numerische Prüfung** (`compute/ym_barrier/src/bin/gauge_hess.rs`, Lauf `./target/release/gauge_hess`):
- Gruppen: SU(2), SU(3), SO(5), G₂ und U(1). G₂ wird als Stabilisator der Oktonionen-3-Form in so(7) berechnet; dim = 14 und Abgeschlossenheit unter der Klammer sind per Assertion geprüft.
- Gitter: Schleife aus 2 Links, Ring mit 4 Links, 2D L = 3, 3D L = 3 (3D nur für SU(2) und U(1)).
- Konfigurationen: zufällig, Kleinfeld (Amplitude 0.3) und reduzibel (alle Links in einer gemeinsamen Ein-Parameter-Untergruppe).
- Ergebnis: max |HA − B| / max|B| ≤ 4.2e−7. Die Hesse-Matrix wurde aus Finite-Differenzen-Polarisation berechnet, mit Schritt 2e−4.

## 2. Satz 82 (BEWIESEN): ‖B‖²_F = 2 Ric(∇f,∇f)

Es gilt Ric(ω,ω) = ¼Σ_e ‖ad_{ω_e}‖²_F.

**Beweis.**
- Die Spalte (v,b) trifft genau die Links mit s(e) = v bzw. t(e) = v. Es gibt keine Selbstkanten, also tritt keine Interferenz auf.
- Ad ist orthogonal, daher gilt Σ_b |[ω_e, Ad T_b]|² = ‖ad_{ω_e}‖²_F. Das ergibt ‖B‖² = Σ_e 2·¼‖ad_{ω_e}‖² = 2 Ric. ∎

Numerisch ist die Gleichheit auf Maschinengenauigkeit erfüllt: |‖B‖²/2Ric − 1| ≤ 7e−15.

Konstanten c_adj := ‖ad_ω‖²/|ω|² in der Metrik −½tr:

| Gruppe | c_adj | numerisch |
|---|---|---|
| SU(N) | 4N | SU(2): 8.000, SU(3): 12.000 |
| SO(N) | 2(N−2) | SO(5): 6.000 |
| G₂ (in SO(7)) | 8 | 8.000 |
| U(1) | 0 | B ≡ 0 |

Normierungsfrei gilt Ric = (c_adj/4)·g für einfaches G.

## 3. Satz 83 (BEWIESEN): Inversenfreies Dualzertifikat; sein Supremum ist exakt 𝒱

Für jedes Y gilt

  ‖S‖²_F ≥ 2⟨B,Y⟩ − ‖sym(YAᵀ)‖²_F.

Weiter gilt sup_Y (rechte Seite) = 𝒱 := min{‖S′‖² : S′ = S′ᵀ, S′A = B}. Das ist der vertikale O'Neill-Anteil aus T156 §5.

**Beweis.**
- Ungleichung: ‖S − Z‖² ≥ 0 mit Z = sym(YAᵀ). Da S symmetrisch ist, gilt ⟨S,Z⟩ = ⟨S, YAᵀ⟩ = ⟨SA, Y⟩ = ⟨B,Y⟩. Das ist die Owner-Ungleichung; sie braucht weder eine Inverse noch konstanten Rang.
- Exaktheit:
  - Die Menge {sym(YAᵀ)} ist genau die Menge der symmetrischen Matrizen mit verschwindendem hh-Block, denn AᵀP_h = 0.
  - Der Minimierer S* hat S*_hh = 0 und liegt daher in dieser Menge.
  - Mit Z = S* gilt 2⟨S,S*⟩ − ‖S*‖² = ‖S*‖², weil S − S* nur einen hh-Block hat. ∎

**Optimierung per exakter Elimination (PNP-Anschluss).** Q = AR entsteht durch Gram–Schmidt mit mitgeführten Koeffizienten R. Rangabfall an reduziblen Punkten wird durch Weglassen abhängiger Spalten behandelt; eine Pseudoinverse wird nie gebildet. Damit gilt

  SQ = BR,  𝒱 = 2‖BR‖² − ‖Qᵀ BR‖².

Kreuzprobe gegen die Finite-Differenzen-Hesse-Matrix: Die maximale relative Abweichung ist 3.5e−8 über alle Gruppen und Gitter.

## 4. Satz 84 (BEWIESEN, Owner-Schranke bestätigt): 𝒱 ≥ Ric(∇f,∇f)/d_max

**Beweis.**
- Setze Y = tB. Dann ist ‖sym(BAᵀ)‖ ≤ ‖B‖_F‖A‖_op.
- Optimierung über t ergibt 𝒱 ≥ ‖B‖²/‖A‖²_op.
- Es gilt ‖Aξ‖² ≤ Σ_e 2(|ξ_s|² + |ξ_t|²) ≤ 2d_max‖ξ‖².
- Zusammen mit Satz 82 folgt die Behauptung. ∎

In Owner-Normierung (Einheits-S³, c_adj = 8) lautet das ‖Hess f‖² ≥ (c_adj/4d_max)|∇f|², also 1, ½ und ⅓ für 1D, 2D und 3D. Die Owner-Tabelle ist bestätigt.

Normierungsfrei ist der garantierte geometrische Anteil **Ric/d_max**, gleich für SU(N), SO(N) und G₂. Für U(1) ist er 0, weil ad ≡ 0 gilt und die Killingfelder parallel sind; numerisch ist 𝒱 = 0 per Assertion geprüft.

Numerisch gilt die Kette ‖S‖² ≥ 𝒱 ≥ ‖B‖²/λ_max(AᵀA) ≥ Ric/d_max in allen 39 nicht-abelschen Fällen, ebenso an reduziblen Konfigurationen.

## 5. Satz 85 (BEWIESEN): Integration in Bochner, ohne Doppelzählung

Nach T156 Satz 76 und 78′ gilt für f ∈ ℋ:

  ∫(Lf)² dμ = ∫ |Hess_hh f|² + 𝒱(∇f) + (Ric + Hess V)(∇f,∇f) dμ ≥ ∫ (Ric·(1 + 1/d_max) + Hess V)(∇f,∇f) dμ.

**Doppelzählung.**
- Ric ist hier die Ricci-Krümmung des Totalraums G^E. 𝒱 ist der vertikale Hesse-Anteil.
- Auf dem Orbitraum entspricht die Summe Ric + 𝒱 der Größe Ric_B − Hess ln vol(Orbit) (gewichtete O'Neill-Formel, Lott, EXTERN).
- Wer im Orbitraum arbeitet, darf 𝒱 nicht zusätzlich addieren. Die Owner-Schranke ist eine untere Schranke für 𝒱, kein neuer Term.

**Einbau in T156.**
- (J): Satz 84 ist das Jet-Zertifikat mit Ψ = 0, eingeschränkt auf die invariant-horizontale Jet-Menge.
- Satz 79: Die Schranke ist punktweise. Sie gilt daher in jeder Region der Klein-/Großfeld-Zerlegung unverändert und wird durch die IMS-Abschneidung auf Skalaren nicht verletzt.

## 6. Empirische Evidenz: tatsächliche Größe von ρ_geo(U) := inf_{X hor} 𝒱(X,X)/|X|²

𝒱 ist eine quadratische Form in X, und jedes horizontale X ist an regulären Punkten der Gradient einer invarianten Funktion. ρ_geo wird daher ohne Wahl von f berechnet: Elimination, 𝒲_h, Jacobi-Eigenwerte. Lauf `./target/release/gauge_hess rho`, 3 min 26 s. Pro Zelle n = 5 Konfigurationen; angegeben sind min und Median des kleinsten Eigenwerts, normiert auf Ric/d_max.

**Vorhersage vor der Messung (Priors):**
- konstant in L: 0.6;
- fallend gegen 1: 0.3;
- wachsend (IR-Verstärkung): 0.1.

| SU(2) | Amp 0.1 | Amp 0.5 | Amp 2.5 |
|---|---|---|---|
| 2D L3 | 60.4 | 5.52 | 5.17 |
| 2D L4 | 30.9 | 6.08 | 6.01 |
| 2D L6 | 21.0 | 6.30 | 6.06 |
| 2D L8 | 15.8 | 6.28 | 6.07 |
| 3D L3 | 18.9 | 5.12 | 4.96 |
| 3D L4 | 11.5 | 5.33 | 5.28 |

SU(3) und G₂ in 2D L4 bei Amplitude 2.5: 6.21 und 6.35; dort liegt der Median höchstens 3 % über dem Minimum. Bei SU(2), Amplitude 0.1, L = 4 sind es bis zu +18 %. Das 3D-Plateau ist mit nur L = 3, 4 (4.96 → 5.28, steigend) nicht belegt.

**Befund.**
- Bei generischen Feldern gilt ρ_geo·d_max/Ric ≈ 6.1 in 2D und ≈ 5.3 in 3D. Das ist volumenunabhängig (L = 4…8), also ρ_geo ≈ 1.5 Ric in 2D und ≈ 0.9 Ric in 3D. Die Owner-Schranke unterschätzt um den Faktor 5–6. Grund ist die grobe Abschätzung über λ_max: Die Elimination gewichtet mit (AᵀA)⁺ statt mit 1/λ_max.
- Die Kleinfeld-Überhöhung bei Amplitude 0.1 fällt in 2D ungefähr wie 125/L (124, 126, 127 für L = 4, 6, 8; L = 3 weicht ab mit 181). In 3D folgt sie diesem Gesetz nicht (L·ρ = 56.6 → 46). **Hypothese, kein Befund** (Refuter): Ohne Amplitudenscan lässt sich 1/L nicht von einem Gesetz in amp·L bzw. amp²·L^d trennen. Ob eine IR-Verstärkung im Kleinfeld bei L → ∞ überlebt, ist OFFEN.
- Das Ergebnis entspricht dem Prior-0.6-Ausgang „konstant“, mit Einschränkung: Es ist ein Zufallsstichproben-Minimum, kein Infimum über alle Konfigurationen. Garantiert ist nur Satz 84.

Status: empirische Evidenz. Die Vermutung ρ_geo ≥ c_d·Ric mit c₂ ≈ 1.5 und c₃ ≈ 0.88 ist OFFEN. Probe: Infimum über U per Gradientenabstieg auf λ_min(𝒲_h).

## 7. Satz 86 (BEDINGT auf asymptotische Skalierung): Was die Aufhebung überlebt

- Der geometrische Gesamtterm κ(Ric + 𝒱) ≥ κ Ric(1 + 1/d_max) ist O(g²) in Gittereinheiten. In physikalischen Einheiten ist er ~ g²(a)/a → ∞, also eine UV-Größe wie die κ Ric-Scheinmasse in T155 §8.
- Bei asymptotischer Skalierung, gap·a⁻¹ → m_phys, also gap ~ e^{−1/(2b₀g²)} ≪ g², muss Hess_hh V_Ω den Term Ric + 𝒱 im niederenergetischen exakten Sektor bis auf O(gap/κ) aufheben (Refuter-Korrektur: O, nicht o). **Konsolidierung T158:** Diese Aussage ist T13-P3 (BEWIESEN) zusammen mit T13-P8.2. Satz 86 wird als Zitat geführt und erhält keinen eigenen Inhalt.
- Die Aufteilung zwischen Geometrie und Dynamik ist sauber: 𝒱 ist durch die Eichgeometrie und ∇f festgelegt (Satz 81–83). Hess_hh V = Hess_B V_red (O'Neill: der horizontale Hesse-Block einer Basisfunktion ist der Basis-Hesse-Block) ist dagegen durch keine Eichidentität beschränkt.
- Folgerung: Der geometrische Beitrag allein überlebt im Kontinuum nicht als Masse. Die offene Kernaufgabe ist eine integrierte untere Schranke für ∫ Hess_hh V_Ω(∇f,∇f) auf dem exakten Sektor, relativ zu ∫(Ric + 𝒱).
- Die Kontrollen sind konsistent: Für Maxwell sind Ric und 𝒱 gleich 0; die Photonlücke ~ 2π/L kommt allein aus Hess V.

## 8. Status

- BEWIESEN: Satz 81, 82, 83 (inklusive Exaktheit des Dualsupremums), 84 (Owner-Schranke, normierungsfrei Ric/d_max, für alle kompakten einfachen G; U(1) gleich 0) und 85.
- BEDINGT: Satz 86.
- Empirisch (prototype, Konfidenz 0.6): ρ_geo ≈ 6·Ric/d_max in 2D bei generischen Feldern; 3D und Kleinfeld OFFEN.
- Refuter (frischer Kontext, 2026-12-06): Satz 81–85 confirmed, 0.90 (eigene Herleitung, Lauf reproduziert); §6 prototype 0.6; Satz 86 O statt o.
- Konsolidierung (T158): Satz 82 baut auf T13-P5 auf; Satz 86 = T13-P3/P8.2. Neu bleiben Satz 81, 83, 84 und ihr Einbau in Merge-Lemma M1 (T158 §4).
- OFFEN:
  - Infimum von ρ_geo über alle U;
  - Lean-Formalisierung von Satz 83/84 (reine lineare Algebra, gut geeignet);
  - integrierte Kontrolle von Hess_hh V_Ω.
- Nächste Probe (discovery): Hess_hh V_Ω in Elimination-Darstellung. V_Ω ist selbst eichinvariant, also gilt S_V A = B_V mit ω → ∇V. Dadurch ist der vertikale Teil von Hess V bekannt, und der hh-Block lässt sich aus der Transfer-Matrix (Strong-Coupling-Reihe) bestimmen. Vorhersage: λ_min(Hess_hh V) < −ρ_geo − Ric irgendwo im Kleinfeld bei g² ≤ 1.
