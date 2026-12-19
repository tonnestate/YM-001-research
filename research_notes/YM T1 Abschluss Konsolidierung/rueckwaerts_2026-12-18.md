# T1 rückwärts: Eintritt ⟸ Spektralunterdrückung, ohne hmatch (2026-12-18)

Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

Ziel (unverändert, TheoremAChain Part II): D₀ + B_UV < 1/160 auf dem Stufe-0-/Eintrittstorus, aL₀ ≤ ℓ₀.

## Reuse
- ADOPT: `D4Bootstrap.doubling_purity_factorisation` (D91), `Continuum.zperp_le` (A ≤ e^d − 1),
  `FluxNecessity` (Exp-Schranke), `TheoremAChain.entry_M1/entry_D271` (bisherige Eintrittswege; brauchen (M1′) bzw. hmatch).
- Neu nur die Verbindung (Glue): `formal/YM001/EntrySpectral.lean`.

## Vorhersage (vor dem Lean-Lauf)
| Ergebnis | Schluss |
|---|---|
| kompiliert, nur Standardaxiome | dritter Eintrittsweg formal; hmatch nicht notwendig |
| scheitert an tsum-Algebra | Glue reparieren, Inhalt unberührt |
| scheitert an Ungleichung | Konstante 1/10000 falsch gewählt, neu rechnen |
Ergebnis: Zeile 1 (lean 4.35.0, Mathlib /opt/lean-mathlib, 2 min; alle vier Sätze `[propext, Classical.choice, Quot.sound]`).

## Rückwärtskette (Lean, ohne sorry)
1. D₄ = 8d₁ + 4d₂ + 2d₃ + d₄ (D91, Lean).
2. log(1+A_k) ≤ d_k ≤ 2 log(1+A_k), A_k = Σ_{n≥1}(λ_n/λ_0)^ℓ (`purity_two_sided`; obere Hälfte neu).
3. Hinreichend: alle A_k ≤ 10⁻⁴, B_UV ≤ 1/320 ⇒ D₀ + B_UV ≤ 3·10⁻³ + 1/320 < 1/160 (`entry_of_spectral`).
4. Notwendig: D₀ ≤ 1/160 ⇒ A₁ ≤ 1/1279 (`entry_forces_spectral`). Abstand hinreichend/notwendig < Faktor 8.
5. Für B_UV = 0 (direkt am Wilson-Torus, D₄ RG-invariant) reicht bereits A_k ≤ 1/4800 (30·log(1+1/4800) < 1/160).

**Was das leistet:** Der Eintritt braucht weder das D265-Referenzmaß noch hmatch/(M1′). Diese hinreichenden
Bedingungen werden umgangen; übrig bleibt die bis Faktor < 8 notwendige Größe selbst. Keine gleichmäßige
Koerzivität, keine Sektor-für-Sektor-Schranke: A_k ist die Summe über alle Anregungen.

## Vorwärtsseite und Treffpunkt
- Vorwärts erreicht: Satz C (Lean `theoremC_gap`): Lücke ≥ 4/5 bei L = 8 nur für β ≤ 4.3·10⁻⁴ (D265-Eingaben).
- D248: UV-Stufen β̂ ≥ β_j^{(b)} (BEDINGT r_enl, L1–L4).
- Treffpunkt = einzige verbleibende Schlussfolgerung:
  **(R′)** Für die Transferoperatoren der vier Boxformen am Eintrittstorus (Wilson bei β(a), Seite L₀(a) ≤ ℓ₀/a,
  gleichmäßig in a) gilt Σ_{n≥1}(λ_n/λ_0)^{L₀} ≤ 1/4800.
- Unbegründet ist genau der Transport von Spektralunterdrückung aus dem Starkkopplungsbereich
  (β ≤ 4.3·10⁻⁴) zur Kopplung β(a) des Eintrittstorus. Keine vorhandene Schätzung leistet ihn.


## Refuter (Haiku, 2026-12-18; Befunde an Quelle geprüft: REGISTER.md:244, RESEARCH-LOG:9138/9156)
- `purity_le_two_log` neu (confirmed 0.9). Numerik bestätigt; Abstand notwendig/hinreichend ≈ 7.8.
- Korrektur 2026-12-18: Die Zuordnung d_k ↔ D91-Faktoren braucht einen positiven Transferoperator je Box
  (Reflexionspositivität). Für den **Wilson-Torus** BEWIESEN (Satz 24; D263-RP); für das **Stufe-0-Blockmaß
  OFFEN** („RP des Blockmaßes im Ledger nicht gezeigt“). ~~dritter Eintrittsweg am Stufe-0-Torus~~ →
  gültig ist der Weg direkt am Wilson-Torus mit B_UV = 0: **T1 ⟸ (R′)** (A_k ≤ 1/4800), ohne RG, ohne hmatch.
  Am Stufe-0-Torus nur BEDINGT auf RP des Blockmaßes.
- Einordnung (research 0.7): hmatch entfernt, aber (R′) ist bis Faktor ≈ 7.8 äquivalent zu T1 (FluxNecessity).
  Das ist keine Entlastung von T1, sondern die schärfste formal belegte Form der Restpflicht.

## Status
- BEWIESEN (Lean): Schritte 1–4. Neu: `purity_le_two_log`, `entry_of_spectral`, `entry_forces_spectral` (Glue).
- ELIMINATE (am Wilson-Torus): hmatch und (M1′) sind für T1 nicht notwendig (ersetzt durch (R′), das bis Faktor < 8 notwendig ist).
- OFFEN: (R′). T1 nicht geschlossen; Theorem A bedingt bewiesen: T1 ⇒ Theorem A.
