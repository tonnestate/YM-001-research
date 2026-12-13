# YM-T154 — Dynamische Widerlegung: Doppelkommutator-Identität, f-Summe, Momenten-Versteck-Lemma, Ausweg über Spuren

Datum: 2026-12-06. Auftrag: „YM-001 — Dynamical Refutation of Gapless States“ (Owner).
Vorgänger: T143 (Purity-Bootstrap), T152 (Satz 62: Grundzustandstransformation), T153 §7 (Ω_d).

## 1. Satz 70 (BEWIESEN, analytisch und numerisch geprüft): Doppelkommutator gemischter Plaketten
KS: H = −κ Σ_e Δ_e + V, mit V als Multiplikationsoperator. Δ_e = Σ_a E_a^{(e)}E_a^{(e)}, wobei E_a f(U) = d/dt f(e^{itσ_a/2}U) (Casimir 3/4 in Spin ½). F, G seien Funktionen der Links (Multiplikationsoperatoren).

(a) [F,[H,G]] = 2κ Σ_e Σ_a (E_aF)(E_aG).
*Beweis.* [Δ,G]g = (ΔG)g + 2∇G·∇g. In [F,[H,G]] heben sich die Terme (ΔG) auf, und es bleibt 2κ ∇F·∇G. Der Term V vertauscht mit F und G. ∎

(b) SU(2), F_X = ½Tr X, die Plaketten p und q teilen genau die Kante e mit Link U:
- **gleiche Orientierung** (F_p = ½Tr(UA), F_q = ½Tr(UB)): [F_p,[H,F_q]] = (κ/2)(F_XF_Y − F_{XY}) mit X = UA, Y = UB. Hier ist XY die Achterschleife (die Kante e wird zweimal durchlaufen). Das ist die Owner-Formel und **bestätigt**.
- **entgegengesetzte Orientierung** (der koplanare, konsistent orientierte Fall: F_q = ½Tr(U⁻¹B)): [F_p,[H,F_q]] = −(κ/2)(F_pF_q − F_{p∪q}). Dabei ist F_{p∪q} = ½Tr(AB) die **2×1-Rechteck-Wilson-Schleife**. Der Doppelkommutator erzeugt also die Fusion zweier Schleifen; das ist die Hamilton-Form der Makeenko–Migdal-Struktur.
- **diagonal**: [F_p,[H,F_p]] = 2κ Σ_{e∈p} ¼(1 − F_p²) = 2κ(1 − F_p²).
- *Beweis.* Fierz-Identität Σ_a(σ_a)_{ij}(σ_a)_{kl} = 2δ_{il}δ_{jk} − δ_{ij}δ_{kl}. Daraus folgt Σ_a Tr(τ_aX)Tr(τ_aY) = ¼(2Tr XY − TrX TrY). E_a(U⁻¹) = −U⁻¹iτ_a liefert das Vorzeichen und Z = BU⁻¹. ∎

(c) **Nichtabelscher Gehalt.** Schreibe X = cos α + i sin α n̂·σ und Y = cos β + i sin β m̂·σ. Dann gilt F_XF_Y − F_{XY} = sin α sin β (n̂·m̂). Bei U(1) (Maxwell, F = cos θ) steht dieselbe Formel mit n̂·m̂ ≡ 1: cos a cos b − cos(a+b) = sin a sin b. Die Formel unterscheidet sich von der abelschen nur durch den Winkelfaktor n̂·m̂ ∈ [−1, 1]. Die Lesart „das ist der ganze nichtabelsche Gehalt“ ist eine Interpretation, keine bewiesene Aussage.

Numerik: Rust `dcomm_check`, 20 000 zufällige SU(2)-Tripel, zentrale Differenzen mit h = 1e−5. Maximaler Fehler 1.1e−11 (gleiche Orientierung), 1.1e−11 (Rechteck), 1.5e−11 (diagonal) und 2.2e−16 (n̂·m̂-Form). Prüfung per assert. Die Diagonale ist numerisch nur für eine vorwärts orientierte Kante geprüft. Für die übrigen Kanten gilt sie analytisch: Das Vorzeichen aus E_a(U⁻¹) quadriert sich weg, und F_X ist zyklisch invariant. Der n̂·m̂-Check ist fast tautologisch und daher kein unabhängiger Beleg.

## 2. Satz 71 (BEWIESEN): Im Vakuum ist die Identität genau die Dirichlet-Form aus T152
Für hermitesches A gilt ⟨Ω,[A,[H,A]]Ω⟩ = 2 Σ_n (E_n − E₀)|⟨n|A|Ω⟩|². Mit Satz 70(a) folgt

  Σ_n (E_n − E₀)|⟨n|A|Ω⟩|² = κ ⟨Ω, Σ_e |∇_eA|² Ω⟩   (f-Summenregel).

Das ist die Dirichlet-Form E_Ω(A,A) der Grundzustandstransformation (T152 Satz 62, mit κ = g²/2). Die Identifikation stützt sich auf T152 und wurde im Refuter-Lauf nicht neu geprüft. Für die Schranke muss Var_Ω(A) > 0 sein. Gemischte Plaketten liefern die Nebendiagonale der Matrix S₁ = κ⟨Ω,G_{pq}Ω⟩ mit G_{pq} wie in Satz 70(b).

**Folgerung.** Die f-Summe liefert zusammen mit S₀ = Var_Ω(A) die Feynman–Bijl-Schranke (E₁ − E₀) ≤ S₁(A)/S₀(A). Das ist eine **obere** Schranke. Das stimmt mit Nancarrow–Xin überein: Ihr Abstract spricht von „rigorous bound on the gap“, der Haupttext von „upper bound on the gap“ (ZITAT, HTML v2 teilweise gelesen).

## 3. Satz 72 (BEWIESEN unter der Innenhypothese; Seitenfläche siehe 72″): Momenten-Versteck-Lemma — Vakuummomente können keine untere Lückenschranke liefern
Seien A₁,…,A_r beliebige Operatoren, auch kollektive mit wachsendem Träger und impulsaufgelöste A_k = Σ_x e^{ikx}O_x. Seien die Daten **endlich viele** Vakuummomente

  M_{ij}^{(s)} = ⟨Ω, A_i^*(H − E₀)^s A_j Ω⟩ (s ≤ N),

und alle Bootstrap-Bedingungen (Operatoridentitäten wie Satz 70, Bewegungsgleichungen, Fusionsregeln, PSD) seien Bedingungen an diese Zahlen. Liegt die wahre Momentenfolge des matrixwertigen Spektralmaßes ρ (auf ]0,∞[, Vakuumanteil abgezogen) im **Inneren** des Momentenkegels K_N, dann gibt es für jedes η > 0 ein positives Maß ρ' mit **identischen** Daten M^{(s)}, s ≤ N, und einem Atom bei η.

*Beweis.* K_N ist der konvexe Kegel, der von v_t ⊗ P (t ≥ 0, P ⪰ 0 vom Rang 1, v_t = (1, t, …, t^N)) erzeugt wird. Für jedes M ∈ int K_N und kleines ε > 0 gilt M − ε v_η⊗P ∈ int K_N, denn das Innere ist offen. Für konvexe Kegel gilt int(cl K_N) = int K_N, also hat M − εv_η⊗P eine endlich-atomare Darstellung ρ''. Setze ρ' = ρ'' + ε δ_η P. ∎

**Satz 72″ (BEWIESEN): Bewegungsgleichungen und Nachkommen.** Bootstraps mit Nachkommen A_{i,k} = (H−E₀)^k A_i (Nancarrow–Xin) erzwingen exakte lineare Relationen. Die Daten M liegen dann auf einer **Seitenfläche** von K_N und nicht im Inneren. Lösung durch Reduktion auf die Primärfelder: Alle Nachkommendaten sind Momente der Primär-Matrixmaße ρ_prim vom Grad N′ = N + 2k_max. Ist die Block-Hankel-Matrix von ρ_prim bis Grad N′ positiv definit, so liegt sie im Inneren des Primärkegels. Auf ρ_prim wird dann Satz 72 angewendet. Die gestörten Nachkommendaten sind wieder Momente des gestörten ρ′_prim, erfüllen also automatisch alle Relationen der Seitenfläche. ∎
- **Skalarfall vollständig:** Bei **einem** Primärfeld A mit unendlichem Träger von ρ_A sind alle Hankel-Matrizen positiv definit. Sämtliche Vakuumdaten von A und all seinen Nachkommen bis zu festem Grad sind dann mit einem Atom bei beliebigem η > 0 verträglich. Unendlicher Träger gilt z. B. für jedes Kontinuum, also für Maxwell und ebenso für Mehrteilchen-Kontinua einer Theorie mit Lücke.
- OFFEN: mehrere Primärfelder mit exakten Polynomrelationen Σ_i q_i(H)A_iΩ = 0. Dann ist die Block-Hankel-Matrix singulär; Satz 72 müsste dafür auf der relativen Seitenfläche bewiesen werden.

**Folgerung (Satz 72′, BEDINGT auf positiv definite Primär-Hankel-Matrix).** Kein Widerlegungsschema, dessen Daten endlich viele Vakuumkorrelatoren sind, beweist eine Lücke ≥ m > 0. Das gilt für beliebige Operatoridentitäten, Fusionsregeln und PSD-Bedingungen, auch mit kollektiven Observablen und beliebig großem, aber festem Träger. Ausnahme: Die wahren Daten liegen auf dem Rand von K_N, d. h. das Spektralmaß hat höchstens ~N/2 Atome. Dass das in unendlichem Volumen generisch ausgeschlossen ist, ist eine Vermutung.
- Gemeinsame Ursache: Positivitätsbedingungen sind Summen nichtnegativer Beiträge. Ein hypothetischer lückenloser Zustand mit kleinem Überlapp kostet beliebig wenig.
- Kontrolle: Maxwell und G₂ erfüllen jeweils ihre Versionen von Satz 70. Satz 72 ist gruppenunabhängig; die Unterscheidung muss deshalb aus Daten kommen, die Satz 72 nicht unterliegen.
- Status der Owner-Richtung „Ω_d um exakte Dynamik erweitern“: Mit Vakuumdaten allein ist sie **beweisbar unzureichend**. Das ist ein negativer Befund über die Methode, nicht über die Lücke.

## 4. Ausweg: Daten, in denen sich kein Zustand verstecken kann
Drei Klassen entgehen Satz 72:
1. **Spuren und Zählung.** In Z(β) = Tr e^{−βH} selbst trägt jeder Zustand das Gewicht e^{−βE}; ein Atom mit kleinem Gewicht gibt es dort nicht. In Tr(e^{−βH}X) mit X ≠ 1 geht ein versteckter Zustand dagegen weiterhin nur mit dem möglicherweise kleinen Gewicht |A_mn|² ein. T143 und Lu (Purity) arbeiten mit reinen Z-Quotienten und liefern deshalb **untere** Lückenschranken (T143 Satz 27, außerhalb dieser Note geprüft). Der Doppelkommutator lässt sich in Spurform schreiben:
   Tr(e^{−βH}[A,[H,A]]) = Σ_{m,n}(e^{−βE_m} − e^{−βE_n})(E_n − E_m)|A_{mn}|² = 2κ Tr(e^{−βH} Σ_e|∇_eA|²) ≥ 0.
   Exakt auf jedem endlichen Torus mit **untrunkiertem** L²(SU(2)^E). Eine Darstellungsabschneidung (Truncation N) verletzt Satz 70(a) nahe dem Cutoff; die Probe muss das berücksichtigen.
2. **Negative Momente / euklidischer Zerfall.** inf supp ρ_A = lim_j (m_{−j})^{−1/j}, bzw. die Zerfallsrate von C_A(t) = ⟨Ω,A e^{−t(H−E₀)}A Ω⟩. Das sind Resolventen- bzw. Zeitdaten, keine Polynomidentitäten.
3. **Unendliche Momentenfamilien mit gleichmäßiger Kontrolle.** Das ist dasselbe Problem in anderer Form.

**Einschränkung (Vermutung, OFFEN).** Auch thermische Erwartungswerte **lokaler** Observablen sehen delokalisierte Niederenergiezustände nicht. Deren lokale Marginalen gleichen denen des Vakuums (Energiedichte O(1/V); vgl. Nancarrow–Xin §2.1: „the energy density for all low energy states are the same“, ZITAT). Energie-Entropie-Balance mit lokalen A erbt dieses Problem. Wirksam ist erst die **globale Zählung** (Z-Quotienten). Dort tritt die Extensivitätsfrage aus T153 Satz 68 wieder auf, sofern die Extensivterme nicht exakt wegfallen wie in T143 Satz 28.

**Konsequenz für Ω_d^dyn (Programm, OFFEN).** Zu widerlegen ist nicht ψ_k selbst, sondern der Seed-Zweig „u(x) > 1/450“ auf einem endlichen Torus (T153 §7). Das Orakel A_psd muss Spurdaten verwenden:
- Purity-Quotienten, deren Extensivterme exakt wegfallen;
- thermische Doppelkommutator-Identitäten aus Satz 70 in Spurform;
- KMS-Bedingungen.
Der Momenten-Bootstrap im Vakuum (Nancarrow–Xin) und sein grobkörniges Gegenstück (Cho et al.) liefern nur die obere Seite bzw. Energieschranken.

## 5. Literatur
- Nancarrow–Xin, arXiv:2211.03819 v2. HTML teilweise gelesen, ZITAT für die zitierten Stellen. Sie erhalten nur **obere** Lückenschranken, rigoros im unendlichen Gitter (TFIM); Impulssektoren und Nachkommen-Bewegungsgleichungen werden verwendet. Für h < 1 (lückenlos) schließen die Schranken richtigerweise nichts aus.
- Cho–Nancarrow–Tadić–Xin–Zheng, arXiv:2412.07837 v4. Einleitung und §2.1–2.3 sowie Teile von §3 gelesen. Die Grobkörnung erfolgt per uMPS-Isometrie (VUMPS); die Variablenzahl wächst linear in N. Sie geben Schranken für **lokale Erwartungswerte**, auch bei endlicher Temperatur mit Energie-Entropie-Balance. Im gelesenen Text steht keine Aussage zu Lücken oder angeregten Zuständen. Keine Eichtheorie. §4–5 sind ungelesen, EXTERN.
- Die Owner-Einschätzung „kein unterer Masselückenbeweis“ ist bestätigt. Die strukturelle Ursache ist Satz 72.

## 6. Status
| Punkt | Status |
|---|---|
| Satz 70: Doppelkommutator, Achter- und Rechteckform, n̂·m̂-Faktor | BEWIESEN + numerisch (1e−11) |
| Satz 71: f-Summe = Dirichlet-Form aus T152, nur obere Schranken | BEWIESEN |
| Satz 72/72″: Momenten-Versteck-Lemma, inkl. Bewegungsgleichungen per Primärreduktion | BEWIESEN bei positiv definiter Primär-Hankel-Matrix; Skalarfall vollständig; Polynomrelationen OFFEN |
| Spurform des Doppelkommutators | BEWIESEN (endlicher Torus) |
| Lokale thermische Daten sehen delokalisierte Niederenergiezustände nicht | Vermutung, OFFEN |
| Ω_d^dyn mit Spur-Orakel widerlegt den Seed-Zweig | OFFEN; nächste Probe |

Nächste Probe: KS auf einem 2³-Torus (SU(2), Truncation N wie T139). Berechne die Spurform aus §4 für Plakettenpaare (Achter und Rechteck). Prüfe, ob sie zusammen mit Purity-Quotienten eine untere Schranke für P_i(x) liefert, die mit dem rohen Purity-Wert nicht gegeben ist. Kontrollen: U(1) muss bei kleinem g² scheitern; G₂ läuft parallel.

Reproduce: `cd compute/ym_barrier && cargo build --release --bin dcomm_check && ./target/release/dcomm_check` (2026-12-06).

REFUTE 2026-12-06 (frischer Kontext): Sätze 70 und 71 sowie die Spurform bestätigt; Lücke bei Satz 72′ gefunden (Bewegungsgleichungen erzwingen eine Seitenfläche). Geschlossen durch Primärreduktion (72″); Fall mit Polynomrelationen OFFEN. Interpretationen herabgestuft, Truncation-Vorbehalt ergänzt. Urteil: prototype (0.75).
