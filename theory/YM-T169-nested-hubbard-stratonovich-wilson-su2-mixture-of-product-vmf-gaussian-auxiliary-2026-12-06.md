# YM-T169 — Verschachtelte HS-Zerlegung des SU(2)-Wilson-Maßes: Mischung von Produkt-vMF-Maßen über Gauß-Hilfsfelder (2026-12-06)

Anlass: T168 (Refuter E1) benennt die 4-Linearität der Plaquette als Hindernis für Γ-adaptierte SL/BB-Methoden. Hier zeige ich,
dass sie sich durch zweistufige Hubbard–Stratonovich-Zerlegung (HS) exakt auflösen lässt.

## 1. Lemma 107 (BEWIESEN, unabhängig nachgerechnet; Provenienz BEKANNT: Vairinhos–de Forcrand arXiv 1409.8442, im Kern dieselbe verschachtelte HS-Zerlegung, 0-Link-Wirkung −Σ_l log Z — Refuter gelesen; neu höchstens die Quaternionenform)
**Bezeichnungen.** SU(2) ≅ S³ ⊂ ℍ ≅ ℝ⁴, ⟨a,b⟩ = ½Tr(a b†). Plaquette U_p = U₁U₂U₃†U₄†, Gewicht e^{(β/2)ReTr U_p} = e^{β⟨X,Y⟩} mit
X := U₁U₂ und Y := U₄U₃, beide Einheitsquaternionen.

(i) Für |a| = |b| = 1 gilt ⟨a,b⟩ = (|a+b|² − 2)/2. Mit der Gauß-Laplace-Transformation folgt

    e^{β⟨X,Y⟩} = e^{−β}·E_{φ∼N(0,βI₄)} e^{⟨φ,X⟩ + ⟨φ,Y⟩}.

(ii) Für φ ≠ 0 und φ̂ := φ/|φ|: ⟨φ, U₁U₂⟩ = |φ|⟨U₁, φ̂U₂†⟩, da Rechtsmultiplikation mit U₂† eine Isometrie ist. Dabei ist φ̂U₂†
eine Einheitsquaternion. Nach (i) gilt

    e^{⟨φ,U₁U₂⟩} = e^{−|φ|}·E_{ψ∼N(0,|φ|I₄)} e^{⟨ψ,U₁⟩ + ⟨ψ,φ̂U₂†⟩}.

Der zweite Exponent ist linear in U₂: ⟨ψ, φ̂U₂†⟩ = ⟨φ̂†ψ, U₂†⟩ = ⟨ψ†φ̂, U₂⟩ (Links-Multiplikation und Konjugation
sind Isometrien), also das Feld w = ψ†φ̂ mit |w| = |ψ|. Für Y analog, mit eigenem ψ'.

(iii) Folglich gilt mit ζ = (φ_p, ψ_p, ψ'_p)_p:

    μ_β(dU) = ∫ π(dζ) ∏_l vMF_{H_l(ζ)}(dU_l),
    π(dζ) ∝ ∏_p [N(0,β)(dφ_p) N(0,|φ_p|)(dψ_p) N(0,|φ_p|)(dψ'_p) e^{−β−2|φ_p|}] · ∏_l Z(|H_l(ζ)|).

Hier ist H_l(ζ) ∈ ℝ⁴ die Summe der linearen Felder auf l aus allen 2(d−1) Plaquetten durch l, und Z(r) = ∫e^{⟨h,x⟩}dHaar mit |h| = r.
Alle Gewichte sind positiv; es handelt sich um eine exakte Mischung von Produktmaßen. ∎
**Glatte Variante (vorzuziehen, nach 1409.8442):** ⟨φ,U₁U₂⟩ = (|φU₂† + U₁|² − |φ|² − 1)/2, also
e^{⟨φ,U₁U₂⟩} = e^{−(1+|φ|²)/2}·E_{ψ∼N(0,I)} e^{⟨ψ,U₁⟩+⟨ψ†φ,U₂⟩} — konstante Varianz, Felder bilinear in (ψ,φ), reell-analytisch;
der e^{−|φ|²}-Term geht in die φ-Gaußverteilung ein (Präzision 1/β + 2). Die |φ|-Varianz-Fassung (ii) ist bei φ = 0 nur
Hölder-½ (V nicht C¹) und sollte nicht verwendet werden.
(φ = 0 ist eine Nullmenge. Umparametrisierung ψ = |φ|^{1/2}ξ mit ξ ∼ N(0,I) ergibt eine Standard-Gauß-Referenz in (φ/√β, ξ, ξ').)

**Einstufige Variante.** Bedingt auf φ allein ist das Maß quadratisch in den Linkvektoren: ⟨φ,U₁U₂⟩ = x₁ᵀR(φ)x₂ mit R(φ) = |φ|·O, O ∈ O(4)∖SO(4) (det = −1), also eine Paarwechselwirkung ⟨x,Γ(φ)x⟩ auf (S³)^N. Γ(φ) ist zufällig und unbeschränkt (|φ| ~ 2√β); Anwendbarkeit von CCP 2503.19419 ungeprüft (dort diskrete Spins) — Hypothese.

**Numerische Kontrolle (EMPIRISCH, `hs_check`, Rust).** Die Isometrie- und Polarisationsidentitäten aus (ii) gelten auf
1.8e−15 (10⁵ Zufallsproben). Ein MC-Schätzer der vollen Identität für eine Plaquette (2·10⁶ Proben) liefert:
- β = 0.1: |z| ≤ 1.4 in 4 Proben.
- β = 0.5 und 2: systematisch zu klein (z bis −6.9 bei Seed 7/11; Refuter mit Seed 5: −10.2). Das ist erwartet, weil der Schätzer schwer verteilt ist (e^{ψ·…}, lognormal-artig).
  Die Identität selbst ist analytisch (Gauß-Laplace-Transformation), der MC ist wegen schwerer Ränder als Evidenz unbrauchbar. Belastbar: exakte
  Radialquadratur des Refuters für eine Plaquette, Mischung = Z(β) auf 10 Stellen bei β = 0.1, 0.5, 2, 4.

## 2. Folgen
- **Exakte, bekannte Umformung; das Hindernis ist verlagert, nicht beseitigt** (Korrektur meiner Erstfassung „4-Linearität
  erledigt“): Die 4-Linearität steckt nun in der ζ-Marginale über Σ_l log Z(|H_l(ζ)|) mit nichtlinearem H_l.
- **Vergleichslemma (BEWIESEN, Standard; Refuter 0.9).** Var f = E Var(f|ζ) + Var(E[f|ζ]) ≤ (1/3)E|∇f|² + a·Var f, also
  gap_Langevin(μ_β) ≥ 3(1 − a); a = quadrierte maximale Korrelation U↔ζ, 1 − a = Lücke der U-Marginalkette des
  Zwei-Block-Datenaugmentations-Samplers (Liu–Wong–Kong 1994, EXTERN). Struktur wie Bauerschmidt–Bodineau 2019 (EXTERN, nicht gelesen).
- **Restfrage a < 1 volumengleichmäßig: OFFEN und gleich stark wie das Ziel.** In der glatten Variante passt nur das Setting
  (Gauß-Referenz auf ℝ^m + explizites Potential); keine Voraussetzung von BB21 geprüft. Nichtkonvexität ist nicht β★-spezifisch
  (−log Z konkav in H, H quadratisch in ζ). Schwache EXTERN-Evidenz: 1409.8442 berichtet verschlechterte Autokorrelationen
  durch die Hilfsfelder (a nahe 1 für lokale Sampler).
- **Kontrolle U(1) = S¹ ⊂ ℝ²:** vMF-Schranke dort 1 statt 3. Kompakte U(1) in d = 4 ist für β ≳ 1.01 in der Coulomb-Phase
  (Guth 1980, Fröhlich–Spencer 1982, aus Erinnerung, EXTERN) mit Potenzgesetz-Korrelationen, unverträglich mit volumengleichmäßiger
  Langevin-Lücke ⇒ a → 1 dort. Jedes Argument für a < 1 muss genau dort versagen.
- **Nächste Probe:** glatte Variante in Rust, a exakt für eine Plaquette (1 − a = O(β)?), dann 2⁴-Gitter U(1) vs SU(2) bei gleichem β:
  trennt a die Gruppen nicht, trägt die 3(1−a)-Route keine SU(2)-spezifische Information.

## Reproduce
```
cd /root/fruits/research/YM-001/compute/ym_barrier && cargo build --release --bin hs_check && ./target/release/hs_check 0.1 2000000 5
```
hs_check.rs sha256 df3436dc68600265…, 2026-12-06.

## Refuter
2026-12-06 research 0.85: Lemma 107 confirmed 0.95 (bekannt, 1409.8442), Vergleichslemma 0.9; 'Hindernis erledigt' und
'BB21 formal anwendbar' KILL wie formuliert → korrigiert; glatte Variante übernommen; Maxwell-Kontrolle korrigiert.
