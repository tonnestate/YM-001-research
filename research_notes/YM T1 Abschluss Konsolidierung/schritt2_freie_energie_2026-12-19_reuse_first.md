# reuse-first-Durchlauf zu Theorem A / O-1 (2026-12-19)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

SPARI 1–8, nur YM-001:
1. Ziel: Theorem A (`theoremA_allperiods`/`theoremA_ext`): gleichmäßige Lücke m_* = log(32/15)/ℓ₀ im Kontinuumslimes.
2. Pflichten: TransferRep, (H5), (H6) hOS, (H7) hD/hP, O-1 = R3entry, hL53, herr/hL53fin.
3./4./5. Entscheidungen: TransferRep ADOPT (RECON-D20, Hand, 0.82); (H5) ADOPT extern (`YM_TONN_ext_of_Converges`); gleiche Kopplung (D204-O1) ADOPT (D154/D206, extern relativ); B_UV ELIMINATE (D303, `exact_entry_of_histories`); Nichttrivialität ADOPT extern (`nonzero_unselected_two_point`, Wortabgleich offen); (H6)/(H7) EXTERN Standard; O-1: kein ADOPT/COMPOSE (Suchprotokoll §17.8).
6. Restpflicht: O-1 allein.
§11 Notwendigkeit: ~~O-1 ist kein künstlicher Zusatz.~~ Korrektur 2026-12-19 (Owner-Einwand berechtigt): Bewiesen ist nur „O-1 ⇒ A₁ ≤ 1/1279“ (`entry_forces_spectral`) und „A_k ≤ 10⁻⁴ ⇒ O-1“ (`entry_of_spectral`). Dass O-1 für *jeden* Beweis von Theorem A notwendig ist, folgt daraus nicht; die Rückrichtung Lücke ⇒ O-1 braucht zusätzlich Zustandsdichtekontrolle (OFFEN). O-1 ist notwendig nur für die gewählte Kette (`chain_seq`/`uniform_gap_spectral`). `entry_forces_spectral` (Lean) + D252-SPEC: O-1 ⇔ (bis Faktor 2) Σ_{i≥1}e^{−L₀E_i} ≲ 10⁻⁴ in vier Boxformen. Umgekehrt liefert Theorem A mit Zustandsdichtekontrolle O-1 für großes ℓ₀ (D141-Modell). ~~Nicht eliminierbar, nicht abschwächbar ohne Verlust von m_*.~~ (gestrichen, s. Korrektur)
§23 Vakuität: O-1 ist unter unseren Hypothesen erfüllbar (positive Kontrolle D141-Modell ℓ₀√σ ≳ 3.3, EMPIRISCH; einzige harte Untergrenze D₄ ≥ 15 log g₀ verlangt eindeutigen Torus-Grundzustand, für SU(N) im Confinement und für G₂ nicht verletzt). Quantoren: ∀a ∃L₀(a) mit aL₀(a) ≤ ℓ₀ ist bereits die schwächste Form; ℓ₀(a) variabel ändert nichts, solange m_* > 0 bleiben soll.
§13 Rückwärts: Treffpunkt = D255-R3X (Stufe-0-Defekt D₄^{(0)} ≤ 1/320 auf dem n_p-Torus bei β̄, exakt = O-1 nach D303). Keine Komposition erreicht ihn von der anderen Seite (D285, EntrySpectral, T200, D265 verbrauchen ihn oder gelten nur bei starker Kopplung; D303 Befund 1).
7./8. Entscheidung: RESEARCH, beschränkt auf genau R3entry. Kein Abschluss behauptet. Theorem A ist bedingt bewiesen: O-1 ⇒ Theorem A.
