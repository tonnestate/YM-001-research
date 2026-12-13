# YM-T172 — Kommutator-Kontraktion unter Wärmekern-Unordnung (SU(2), G₂, U(1))

Datum 2026-12-06. Vorhersage vorab im RESEARCH-LOG (T172 PREDICTION).

## Größen
U,V unabhängig, je Wärmekern-verteilt (Brownsche Bewegung auf G, Zeit s), C = UVU⁻¹V⁻¹, Darstellung R, d = dim R.
Unordnungsgrad δ := 1 − E[χ_R(U)]/d = 1 − e^{−s c_R} (konventionsfrei als Abszisse). Kontraktion Γ := 1 − E[χ_R(C)]/d.

## Lemma 118 (Grenzwerte) — BEWIESEN (R irreduzibel, unitär)
(a) Haar (s→∞): E[R(C)] = I/d² (Owner-Identität, Schur zweimal) ⇒ Γ → 1 − 1/d². (b) U(1): C ≡ 1 ⇒ Γ ≡ 0.

## Lemma 119 (führende Ordnung) — BEWIESEN (Refuter 0.93); numerisch bestätigt
Exakter Beweis: f(U,V)=χ_R(UVU⁻¹V⁻¹) ist endliche Summe von Matrixkoeffizienten ⇒ E f = (e^{sΔ_U}e^{sΔ_V}f)(1,1) = Σ_{m,n} s^{m+n}/(m!n!) Δ_U^mΔ_V^n f(1,1) exakt (endlichdim. invarianter Raum). Da f(U,1)=f(1,V)=d konstant, verschwinden alle Terme mit m=0 oder n=0; führend ist s²Δ_UΔ_Vf(1,1) = 2s²Σ_{ab}tr([T_a,T_b]²) = −2s²·dim g·C_A ⇒ Γ = 2s²dim g C_A/d + O(s³), δ² = s²c_R² + O(s³). Ungerade Ordnungen fehlen nicht nötig zu argumentieren.
BCH-Skizze (heuristisch, gleiches Ergebnis):
Γ = κ_R δ² + O(δ³), κ_R = 2·C₂(adj)/C₂(R) (normierungsfrei).
Herleitung: U = e^X, V = e^Y mit X,Y ≈ Gauß, E X² = −2s c_R·I; log C = [X,Y] + O(3), tr log C = 0 (spurlose Algebra);
χ(e^Z)/d = 1 + tr Z²/(2d) + O(Z³) ⇒ Γ ≈ (1/2d)E‖[X,Y]‖² = (2s²/d)·dim g·C_A, δ ≈ s c_R = s·dim g/d ⇒ κ = 2dC_A/dim g = 2C_A/c_R.
Werte: SU(2) fund 16/3, SU(N) fund 4N²/(N²−1), G₂ (7) 4, U(1) 0. G₂-Casimirwerte im Code geprüft (c₇=2, C_A=4 bei
Frobenius-orthonormaler Basis von g₂ = so(7) ⊖ φ(ℝ⁷); Abgeschlossenheit und φ-Invarianz assertiert).

## Messung (EMPIRISCH; Rust `comm_contraction`, BM-Schrittweite dt ≤ 0.002 (SU(2)) bzw. 0.01 (G₂), SU(2)-Schrittbias relativ in δ ≈ dt/3 ≤ 7e−4, unter dem statistischen Fehler)
| G | δ | Γ ± se | Γ/δ² |
|---|---|---|---|
| SU(2) | 0.0045 | 1.06e−4 ± 3.6e−7 | 5.28 ± 0.02 |
| SU(2) | 0.0149 | 1.155e−3 ± 3.9e−6 | 5.21 |
| SU(2) | 0.139 | 0.0814 | 4.19 |
| SU(2) | 0.777 | 0.722 | 1.20 |
| SU(2) | 0.989 | 0.7506 ± 1.2e−3 | (Haar 0.75) |
| G₂ | 0.0060 | 1.42e−4 ± 9.8e−7 | 3.96 ± 0.03 |
| G₂ | 0.0198 | 1.54e−3 | 3.93 |
| G₂ | 0.181 | 0.108 | 3.29 |
| G₂ | 0.865 | 0.927 | 1.24 |
| G₂ | 0.993 | 0.9779 ± 2.5e−3 | (Haar 0.9796) |
Extrapolation δ→0 (Refuter): SU(2) 5.315±0.018 (5.333), G₂ 3.984±0.027 (4.000), je < 1σ. Vorhersage bestätigt; zwei Gruppen mit verschiedenem C_A/c_R diskriminieren die Formel.

## Einordnung (was das NICHT zeigt)
- Die nichtabelsche Kontraktion ist bei schwacher Unordnung **zweiter Ordnung** in δ: lokal-abelsches Verhalten bei
  kurzen Abständen ist quantitativ (Γ ≈ κδ²). Für eine Lücke über Frage 4 braucht man δ(ℓ★) = O(1) gleichmäßig in a.
- Unabhängige, gleichverteilte U,V sind eine Modellannahme; die bedingten Gesetze echter Holonomien sind korreliert.
- Frage 5 (läuft die Zeitweitergabe durch Kommutatoren?) ist unberührt.
- Provenienz: Grenzwert (a) Frobenius/Schur (bekannt); s²-Koeffizient ist Standard-Wärmekern-Momentrechnung: bekannt (vermutlich; Lévy, YM auf Flächen), ungesucht.

## Reproduce
`cd compute/ym_barrier && cargo run --release --bin comm_contraction` (~3 min; xorshift-Seed fest). Ausgabe: results/comm_contraction_2026-12-06.txt.

## Lemma 120 (exakte SU(2)-Formel, Owner-Vorschlag) — Herleitung + Datenabgleich; Refuter ausstehend
Fundamental, unsere Konvention (C_A=4, c=3/2): Γ(s) = ¾(1−e^{−4s})² exakt.
Herleitung: E_U[R(U)⊗R̄(U)] = P₁ + e^{−sC_A}P₃ (2⊗2̄ = 1⊕3) ⇒ E_U tr(UAU†B) = ½(1−e)trA trB + e·tr(AB), e=e^{−sC_A};
mit A=V, B=V†, E_V|trV|² = 1+3e (T171) ⇒ E χ(C)/2 = (1+6e−3e²)/4 = 1 − ¾(1−e)². Kleines s: ¾(4s)² = 12s² = κδ² mit δ≈1.5s ✓.
Abgleich mit Messung (Γ gemessen vs. Formel): s=0.01 0.001155 vs 0.001153; 0.1 0.08136 vs 0.08152; 0.3 0.36627 vs 0.36624;
1 0.72213 vs 0.72277; 3 0.75064 vs 0.75000 — alle ≤ 0.7σ.
