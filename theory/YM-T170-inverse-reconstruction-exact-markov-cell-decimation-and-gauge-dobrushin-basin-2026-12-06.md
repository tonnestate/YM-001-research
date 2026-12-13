# YM-T170 — Inverse Rekonstruktion: exakte Markov-Zellendezimation, Eich-Dobrushin-Becken, Einwände Tomboulis/Ito–Seiler

Datum 2026-12-06. Direktive „Inverse Constructive Renormalization“. Status je Aussage markiert.

## 0. Literatur und Einwände (ZITAT: 0707.2179 §3–§6, 0803.3019, 0901.4246 gelesen)

Tomboulis: MK-artige Dezimationen liefern obere (ζ=b^{d−2}) und untere Schranken für Z; Interpolation
c̃_j(α) zwischen ihnen mit α so gewählt, dass Z exakt erhalten bleibt (eine skalare Gleichung pro Schritt);
analog für Z⁺=(Z+Z⁻)/2; Schluss auf Z⁻/Z über ein gemeinsames α* (Anhang C, Satz IFT).

| Einwand | Inhalt (Ito–Seiler) | Antwort dieses Rahmens |
|---|---|---|
| E-NA | MK-Fluss geht für U(1) und SU(N) in d≤4 zur starken Kopplung; U(1) hat Coulomb-Phase (Guth, Fröhlich–Spencer) ⇒ jedes Argument ohne nichtabelsche Eigenschaft beweist Falsches | **nicht beantwortet**: die in §3 versuchte U(1)-Kontrolle ist nicht trennscharf (Refuter, siehe §3) |
| E-IFT | ∂_tΨ≠0 gibt nur lokale Lösung; Kanazawa Ψ=e^{−t}−1+2λ hat keine Fortsetzung bis λ=1 | keine IFT-Fortsetzung; die RG-Abbildung ist eine exakte Marginalisierung (Satz 108), kein Parameterabgleich |
| E-r | r<1 ⇒ effektive Dimension D=4−2ln r/(2ln b+ln r)>4, Fluss zur schwachen Kopplung (Bifurkation β≈4.8 bei r=0.9) | keine modifizierte Approximation; keine MK-Rekursion wird als exakt angenommen |
| E-Z | Erhalt von Z (und Z⁺) erhält nicht die Theorie; gemeinsames α* unbewiesen | Satz 108 erhält das **Maß** (Push-forward), Clustering überträgt sich exakt, nicht über Partitionsfunktionen |

Der Einwand „Spektralerhalt aus Z-Erhalt“ (E-Z) ist durch Satz 108 strukturell erledigt (Clustering-Sinn, nicht Spektrum des Transfer-Operators); E-NA bleibt die
inhaltliche Hürde und bestimmt, was der fehlende Schritt (§4) leisten muss.

## 1. Satz 108 (exakte Markov-Zellendezimation) — BEWIESEN (elementar)

Setting: Gitter Λ=(ℤ/Lℤ)^d, b|L, Würfelzellen C_k der Seitenlänge b, S = Menge der Links, die im
(d−1)-Skelett der Zellzerlegung liegen (beide Endpunkte auf Zellrändern und Link in einer Randhyperfläche).
μ = Gibbsmaß einer eichinvarianten Wirkung, die Summe lokaler Terme ist, deren Träger jeweils in einer
abgeschlossenen Zelle C̄_k liegt (z. B. Wilson-Plaquetten; auch Mehrdarstellungs-/Mehrschleifenterme
mit Träger ≤ einer Zelle).

**Aussage.** (i) Bedingt auf U_S sind die Innenvariablen {U_{C_k°}} unabhängig. (ii) Die Marginale ν von
μ auf S hat bzgl. Haar die exakte Dichte ∏_k W_k(U_{∂C_k}) mit W_k = Z_{C_k}(Randdaten) (Zellpartitionsfunktion).
(iii) Für eichinvariante F, G mit Träger in C̄_i bzw. C̄_j, i≠j, gilt Cov_μ(F,G) = Cov_ν(F̄,Ḡ),
F̄ = E_μ[F|U_S] (hängt nur von U_{∂C_i} ab).

*Beweis.* Jeder Wirkungsterm hat Träger in einer C̄_k; ein Innenlink von C_k erscheint nur in Termen von C̄_k.
Plaquetten, die ganz in einer gemeinsamen Randfläche zweier Zellen liegen, hängen nur von U_S ab und werden genau einer der beiden Zellen zugeordnet. Also faktorisiert die Dichte bedingt auf U_S über die Zellinneren ⇒ (i), (ii). (iii): Gesetz der totalen
Kovarianz, Cov_μ(F,G)=E[Cov(F,G|U_S)]+Cov(E[F|U_S],E[G|U_S]); der erste Term verschwindet nach (i), da F
von U_{C̄_i} und G von U_{C̄_j} abhängt und gemeinsame Variablen nur in S liegen. ∎

**Folgerung.** Exponentielles Clustering von ν für Funktionen der Zellränder (Rate m, volumengleichmäßig)
(m gemessen pro Zellschritt) ⇒ exponentielles Clustering von μ für lokale eichinvariante Observablen mit Rate m/b in Gittereinheiten
(Korrelationssinn der Massenlücke). Die effektive Wirkung −ln W_k enthält alle Darstellungen und alle
Schleifen auf ∂C_k: **keine Wilson-Familien-Annahme**, keine Approximation. Iteration: ν ist wieder ein
Maß mit lokaler Produktdichte, aber auf einem Skelett, nicht auf einem Grobgitter; eine zweite exakte
Markov-Stufe innerhalb von S existiert nicht (Flächen derselben Zelle koppeln über W_k).
Provenienz: Markov-Eigenschaft von Gibbsmaßen — bekannt (Standard); neu ist nur die Verwendung als
Rückgrat der inversen Route.

## 2. Lemma 110 (Eich-Dobrushin-Decke) — BEWIESEN (L≥3); Zahl EMPIRISCH (Mittelpunktsregel ohne Fehlerschranke; unabhängig mit scipy/MC reproduziert)

Variablen: Strata σ_i (Linkgruppen) mit eichkovarianter Spezifikation γ_i(·|σ_rest). Dobrushin-Koeffizient
C_ik = sup_{σ,σ' differ only at k} TV(γ_i(·|σ), γ_i(·|σ')).

**Aussage.** Für jeden Platz x, an dem Links von Stratum i hängen, und jedes g∈G:
Σ_{k∈N(x)∖i} C_ik ≥ τ_i(x) := sup_σ TV(γ_i(·|σ), (g_x)_*γ_i(·|σ)).
Für Einzellink-Strata i=(x,y) und L≥3 sind N(x), N(y) disjunkt ⇒ Σ_k C_ik ≥ τ_i(x)+τ_i(y).

*Beweis.* Eichinvarianz: γ_i(·|g·σ_rest) = (g_x)_*γ_i(·|σ_rest); σ und gσ unterscheiden sich in den Strata
k∈N(x)∖i; Teleskop über eine Kette von Einzel-Stratum-Änderungen und Dreiecksungleichung. ∎

SU(2)-Wilson, Einzellinks: γ ist vMF auf S³ mit b=β|Σ Klammern| ≤ 2(d−1)β; sup über g ergibt
τ = TV(vMF_b(v), vMF_b(−v)) = ∫₀¹sinh(bt)√(1−t²)dt / ∫₀¹cosh(bt)√(1−t²)dt.
Dobrushin (Σ<1) erfordert τ(b_max)<1/2 ⇔ b_max < 1.2907 ⇔ **β < 0.2151 (d=4)**
(`dobrushin_gauge`, Mittelpunktsregel n=2·10⁵; Vergleich: Satz 102 (OR) β<1/6). Für das ungewichtete Zeilensummen-Kriterium sup_i Σ_k C_ik in Einzellinks liegt die Schwelle also zwischen 1/6 (hinreichend, OR) und 0.2151 (notwendig); gewichtete, Spaltensummen- und Dobrushin–Shlosman-Blockkriterien sind davon nicht erfasst.
Vermutung (unbewiesen): Dieselbe Decke gilt in jeder Variablenwahl mit Rest-Eichsymmetrie an Grobplätzen (Bałaban-Blockvariablen);
dann verlangte ein Dobrushin-Becken, dass die bedingten Grobgesetze nahezu Haar-invariant sind, d. h.
**starke effektive Kopplung der Grobvariablen**.

## 3. Folgerung 111 (U(1)-Kontrolle) — KILL als Kontrolle (Refuter 0.85)

Logisch gültig, aber nicht trennscharf: Lemma 110 gilt auch für ν (Rest-Eichsymmetrie an jedem Skelettplatz).
Die Plaquetten in den Randflächen gehen mit nacktem β in W_k ein; bei reiner Eichkonfiguration konzentriert
sich (Laplace) das bedingte Gesetz eines Skelettlinks für β→∞, Verschiebung g_x=−1 gibt τ→1, also Σ_k C_ik→2.
⇒ Einzellink-Dobrushin auf ν scheitert bei großem β für **jede** kompakte Gruppe (auch SU(2)) und jedes b.
„U(1) scheitert für jedes b“ ist daher trivial und trennt nicht. Exaktheit (Skelettvariablen) und
Dobrushin-Becken (nur in Grob-/Blockvariablen möglich) sind in **diesem** Rahmen (Markov-Zellendezimation + ungewichtetes Einzellink-Dobrushin) nicht gleichzeitig zu haben. KORREKTUR 2026-12-06 (Owner): Das ist **keine** allgemeine Unverträglichkeit von Exaktheit und Grobvariablen; exakte eichkovariante Blocktransformationen mit Wärmekern existieren (T171).
(EXTERN, falls benutzt: Fröhlich–Spencer/Guth für Villain-Wirkung, Potenzzerfall der Feldstärke-Korrelation.)

## 4. Inverse Frage, präzise (OFFEN)

K-inv: Gibt es zu jedem β≥β₁ eine Zellgröße b(β) mit b(β)·a(β) ≤ C (physikalisch beschränkt bei
asymptotisch freiem a(β)), sodass die bedingten Grobgesetze der exakten Zellfaktoren W_k (gleichmäßig in
Randdaten bzw. in einer gewichteten Dobrushin–Shlosman-Form) im Becken von Lemma 110 liegen?
- In Skelett-Linkvariablen für alle Gruppen nein (§3). Nur in Block-/Dobrushin–Shlosman-Form sinnvoll; dort ist K-inv das bekannte Endliche-Größen-/Strong-Mixing-Kriterium (Dobrushin–Shlosman 1985; Martinelli–Olivieri; EXTERN) — äquivalente Umformulierung, nicht neu.
- Kontrollmodell 2D-O(3): dieselbe Konstruktion (Markov-Zellen + Dobrushin) ergibt die Lücke, wenn ein endliches Blockkriterium gleichmäßig in β gilt (nur diese Richtung); die O(3)-Lücke ist offen ⇒ eine Methode, die K-inv
  für SU(2)₄ löst, muss mindestens die Mechanik enthalten, die O(3)₂ löst.
- Fenster: Lemma-110-Becken β_eff ≲ 0.2 (g²≳18) vs. perturbative Kontrolle (Bałaban) g² ≪ 1. Der fehlende
  Schritt ist die zertifizierte Kontrolle der exakten Zellfaktoren durch das Crossover-Fenster
  β_eff ∈ [0.2, ~3]; das ist der Inhalt von K1/K2 und kann nicht durch U(1)-blinde Schranken erfolgen.

Nächster Schritt (nicht äquivalent umformuliert, sondern Mechanismussuche): nichtabelsche Eigenschaft der
exakten Zellfaktoren, die für U(1) falsch ist — Kandidat: Konzentration des Holonomie-Gesetzes großer
Randschleifen (Zentrumsvortex-Unordnung) gleichmäßig in Randdaten; Prüfung zuerst am 2D-O(3)-Analogon
(Rust), dann 3D-SU(2).

## Reproduce

`cd compute/ym_barrier && cargo run --release --bin dobrushin_gauge` (Rust stable, Datum 2026-12-06):
TV(1)=0.40124, TV(2)=0.69328, b*=1.290703, β*=0.215117.
