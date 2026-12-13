# YM-T168 — Mehrskalen-/Lokalisierungswege für kompakte Links: was trägt, was nicht (2026-12-06)

Frage aus T167: Die Kriterien von T166/T167 verlangen Gleichmäßigkeit über alle Ränder. Gibt es einen fertigen Mehrskalen- oder
Lokalisierungsrahmen, der nur typische Daten braucht und auf SU(2)-Links bei β★ ≈ 2 anwendbar ist?

## 1. Gelesene Quellen (ZITAT nur für Gelesenes)
- **Li–Lu, arXiv 2610.35759** (gelesen S. 1–13, 25, 32).
  - Polchinski-Kriterium η = ‖b‖_{L²(ds)} < 1, mit b(s) = sup_y ‖Q_s∇²V_s(Q_s y)Q_s‖.
  - Setting: U = ½⟨q,Aq⟩ + V₀ auf ℝ^d, A ⪰ Id, Gaußsche Referenz.
  - Bauerschmidt–Bodineau [BB21, Thm 1.2] ist das statische Analogon mit einseitiger Hesse-Schranke je Skala (dort zitiert, nicht gelesen).
- **Caputo–Chen–Parisi, arXiv 2503.19419** (gelesen §2–3).
  - Stochastische Lokalisierung (SL) für Spinsysteme mit *quadratischer* Paarwechselwirkung ⟨η,Γη⟩ (HS-Zerlegung).
  - Lemma 3.2: Kovarianzschranke λ(Cov[T_v ρ_t]) ≤ κ(t) **für alle Kippungen v**.
- **Bonati–Cossu–D'Elia–Di Giacomo, arXiv 0911.1721** (gelesen).
  - SU(2)-Higgs mit fester Länge, Standard-Wilson-β.
  - β = 2.5: Crossover, keine Transition, Korrelationslänge ≈ 10.
  - β ≥ 2.775: erste Ordnung bei κ ≈ 0.70.
  - Endpunkt β_c = 2.7266(16) (EXTERN-Numerik).

## 2. Lemma 106 (BEWIESEN, elementar; bekannt: Eldan/Chen–Eldan-Varianzerhaltung, CCP Lemma 3.2 ist die Entropiefassung): Varianzerhaltung bei linearer SL auf Sphären
- **Setting.** ρ auf (S³)^N ⊂ ℝ^{4N} und ρ_t ∝ ρ·e^{⟨c_t,x⟩−t|x|²/2} mit dc_t = dB_t + m_t dt, wobei m_t der Mittelwert von ρ_t ist. Wegen |x_l| = 1 ist der Gauß-Faktor konstant, die Kippung also rein linear.
- **Martingal.** Für f ist M_t = ∫f dρ_t ein Martingal mit dM_t = ⟨Cov_t(f,x), dB_t⟩.
- **Varianz.** d E Var_t f = −E|Cov_t(f,x)|² dt ≥ −α(t) E Var_t f, falls ‖Cov(ρ_t)‖_op ≤ α(t) f.s. (Cauchy–Schwarz). Daraus folgt E Var_{ρ_T} f ≥ e^{−∫₀^T α} Var_ρ f.
- **Dirichletform.** ∫|∇f|²dρ_t ist ebenfalls ein Martingal.
- **Folge.** gap(ρ) ≥ e^{−∫₀^T α}·essinf gap(ρ_T).

## 3. Befunde
- **Lineare Linkfelder sind Higgs-Felder (unitäre Eichung; Refuter bestätigt).** Wilson + Σ h_l·x_l mit h_l = κe₀ ist genau das
  SU(2)-Higgs-Modell mit fester Länge (Haar erhalten). Felder g_x κe₀ g_{x+μ}^{−1} sind dazu eichäquivalent.
  - Lemma 106 braucht ein volumengleichmäßiges sup_h ‖Cov‖ über *alle* Linkfelder.
  - [0911.1721] stützt das (EXTERN-Numerik) nur für skalare Mittelwert-Suszeptibilitäten χ_G, χ_P, χ_M: bei β = 2.5
    (Sättigung, ξ ≈ 10 aus der Sättigung geschätzt, am Crossover-κ), bei β = 2.725 und bei κ = 0.85, β ≈ 2.2.
  - Erste Ordnung belegt bei β ∈ {2.775, 2.79, 2.8}.
  - Nicht gemessen: ‖Cov(x)‖_op und ein κ-Scan für β ∈ [2.0, 2.5).
  - Die erreichbare Grobkopplung β★ ≈ 2.0–2.5 (T165) liegt *falls* die Grobwirkung als reine Wilson-Wirkung mit β_{1/2}
    gelesen wird, im Crossover-Gebiet (Vermutung). Die Ein-Schritt-Wirkung (hep-lat/0609047, Tab. 3) hat adjungiert β₁
    bis −0.31, Bonatis Diagramm gilt für reine Wilson-Wirkung. Die Spanne 1.99–2.55 ist eine Mehrdeutigkeit des
    Dezimationsschemas, kein gemessener Wert.
  - *Vorab-Erwartung (nicht vorher protokolliert): erste Ordnung bei β★ ≈ 2 — durch die Quelle WIDERLEGT.*
  - Inhomogene oder frustrierte Felder: OFFEN.
- **Zirkularität der isotropen linearen SL (BEWIESEN).**
  - c_T = T·X + W_T hat vollen Träger in ℝ^{4N}, und c ↦ gap(ρ_c) ist bei festem N stetig (Holley–Stroock).
  - Also gilt essinf gap(ρ_T) = inf_c gap(ρ_c) ≤ gap(ρ). Die Schranke kann e^{−∫α}·gap(ρ) nie übertreffen, für jedes N.
- **Eigentliches Hindernis: 4-Linearität, nicht Sphärengeometrie.** Bei isotroper SL (Treiber ∝ Id) ist der Gauß-Term auf
  (S³)^N konstant, der Endpunkt also nicht deterministisch entkoppelt. Die Γ-adaptierte SL (CCP §3.2, Treiber (2Γ)^{1/2}dB_t)
  entkoppelt dagegen bei quadratischer Wechselwirkung deterministisch zu einem Produktmaß. Dessen Lücke ist auf S³ nach dem
  vMF-Lemma (T165) gleichmäßig ≥ 3, für jedes Feld. Die Wilson-Plaquette ist aber 4-linear in den Links, also gibt es keine Γ-Zerlegung.
- **Polchinski/BB:** braucht eine Gaußsche Referenz auf ℝ^d. Ein Polchinski-Fluss auf Produkten von S³ wurde nicht gesucht.

## 4. Stand
- Unter den drei geprüften Rahmen trägt keiner direkt.
- Alle geprüften Kriterien verlangen Gleichmäßigkeit über äußere Daten. Das gilt auch in ihren erfolgreichen Anwendungen
  (CCP: Ising bis zur Baum-Eindeutigkeit, gleichmäßig in Feldern), unterscheidet also nicht.
  - Für Links bei β★ ≈ 2 ist die Gleichmäßigkeit über Ränder widerlegt (T166/T167).
  - Über Felder ist sie OFFEN.
  - Eine Γ-Zerlegung fehlt wegen der 4-Linearität.
- **Bedingte Reduktion (research).** Es fehlen:
  - (a) sup_h ‖Cov(μ_{β★,h})‖ ≤ A, volumengleichmäßig;
  - (b) eine nicht-isotrope oder Erwartungs-Variante von Lemma 106, die die Zirkularität vermeidet;
  - (c) ein Lemma gap(μ_b) ≥ max(3, c·b) auf S³ (fehlt; Monotonie in b ist nur EMPIRISCH);
  - dazu alle |c_{T,l}| ≫ 6(d−1)β★/c, was f.s. nicht gilt und in (b) aufgefangen werden muss.
  Dann folgte über Satz 97 eine Lücke e^{−TA}·(…).
- **Nächste Probe:** Lässt sich e^{(β/2)Re Tr U_p} als Mischung (HS-artig) von Maßen mit quadratischer Link–Link-Kopplung plus
  Einzellinkfeldern schreiben? Ja ⇒ die Γ-adaptierte CCP-Route lebt. Nein ⇒ 4-Linearität als Grund ins DO-NOT-RE-ATTACK.
- **DO-NOT-RE-ATTACK:** isotrope lineare SL auf S³-Links (Zirkularität exakt). Γ-adaptierte oder nicht-isotrope Schemata sind nicht erfasst.

## Refuter
2026-12-06 prototype (Kern confirmed 0.85: Lemma 106 nachgerechnet, Zirkularität exakt, Higgs-Identifikation und Normierungen
T165/Bonati/Tomboulis–Velytsky konsistent). Korrigiert:
- E1: Hindernis ist die 4-Linearität, nicht die Sphäre.
- E2: Bonati-Aussagen eingeschränkt.
- E3: β★-Identifikation nur als Vermutung (adjungierter Anteil).
- E4: falsche Zuschreibung an Satz 102 entfernt, fehlendes Lemma (c) ergänzt.
- E5: m_t definiert, Geltungsbereich präzisiert.
