# D265 — Vorhersagen (vor der Rechnung, 2026-12-14)

Ledger-Abdeckung: D36/D37/D39 (Polymerroute für Y_n = Z_n e^{−n^D φ}, braucht φ), D40 (kein absolutes Kriterium
für β ≥ 6.24 SU(2)), D43 (Trunkierung). Neu hier: ψ = 1 (Haar-Projektion der Konstanten, eichinvariant, kein Vakuum),
Λ := log(TrA/q) = log Z_tor(L) − log Z_open(2L) + log Z_open(L): φ-frei, Bulk und Ränder heben sich exakt.

Analytisch (vor Rust): Nur Cluster, die ≥ L Zeitschritte überdecken, überleben; jeder Schritt kostet ≥ κ = min(4, L)
Plaketten (Haar-Verschwinden ⇒ Zyklus im Schrittgraphen). KP (elementare Zählung Δ² = 400, 24 Nachbarn):
|Λ_k| ≤ 27·V_k·ρ^{κL}, ρ = 424·e·ε, ε = sup|e^{(β/N)Re tr U}/c₀ − 1| ≤ e^β − 1.
R3 hinreichend: 1728·L⁴·ρ^{κL} + B_UV < 1/160.

| Nr | Vorhersage | Falls falsch |
|----|------------|--------------|
| G1 | ε_exakt(β) ≤ e^β − 1 (SU(2) exakt via 2I₁/β; SU(3) Weyl-Quadratur), β ∈ [1e-5, 1e-2] | ε-Lemma falsch |
| G2 | 3D Z₂ (2×2-Scheibe), exakte Transfermatrix: Z_exc ≤ TrA/q − 1 für alle L ≤ 12, β ∈ {0.05, 0.2, 0.5, 1} | Zertifikat falsch |
| G3 | dort fällt Λ(L) exponentiell, Steigung ≈ 2 log tanh β pro L (κ = 2 bei Scheibe 2) | Matching-Argument falsch |
| G4 | 3D-KP-Schranke (12V + 2V/L)(160·e·tanh β)^{2L} ≥ exaktes Λ bei β = 1e-3 | Konstanten falsch |
| G5 | Schwelle: ρ ≤ 1/2 für β ≤ 4.3e-4; dann Zertifikat < 1/160 für alle L ≥ 8 (1728·8⁴·2^{−32} = 1.65e-3) | Arithmetik |

n = 1 (exakt, deterministisch). Prior je 0.9. Maxwell: ε = ∞ (nicht kompakt) ⇒ nicht anwendbar; 2Λ ≥ D ≥ 0.0222.
