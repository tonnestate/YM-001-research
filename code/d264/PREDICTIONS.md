# D264 — Vorhersagen (vor der Rechnung, 2026-12-14)

Vorzeichen: J := S_glue − S_sep (Konvention des Auftrags) = −J_{D263}. μ_t ∝ e^{−S_sep − tJ}.
Dann KL(μ0‖μ1) = E0[J] − D mit D = log Z0 − log Z1 = 2 log Z_L − log Z_2L, und = ∫(1−t)Var_t(J)dt.

Analytisch erwartet (vor Rust): Integriert man die inneren Scheiben exakt aus (Transfermatrix T ≥ 0 nach RP),
so heben sich die extensiven Terme e^{∓c⟨a,a'⟩} vollständig weg: D = −log P, P = Tr T^{2L}/(Tr T^L)².
Die geforderte Ungleichung ist dann identisch zu Σ_k m_k(−log P_k) < 1/160 − B_UV, m = (8,4,2,1),
also zu D263-SANDWICH/D263-REJ-OPEN (Faktor-2-Fenster). Keine neue quantitative Schranke erwartet.

Kontrollrechnung (Rust, exakte Aufzählung, Z₂-Eichtheorie 2D, S = L = 2, 2^20 Konfigurationen):

| Nr | Vorhersage | Falls falsch |
|----|------------|--------------|
| E1 | E0[J] > 0 für β > 0 | Vorzeichen in D263/D264 neu prüfen |
| E2 | KL (direkt Σ p log p/q) = E0[J] − D, Abweichung < 1e-12 | Identität/Normierung falsch |
| E3 | ∫(1−t)Var_t(J)dt (Simpson, 2000 Intervalle) = KL, Abweichung < 1e-9 | Interpolationsdefinition falsch |
| E4 | Z0 = (c^A+s^A)², Z1 = c^{2A}+s^{2A}, A = 4 (Charakterformel); D = −log P | Transferidentität falsch |
| E5 | log(1+Z) ≤ D ≤ 2 log(1+Z), Z = tanh^A β | Sandwich falsch |

n = 1 pro β (exakt, deterministisch), β ∈ {0.1, 0.5, 1, 2}. Prior: alle erfüllt 0.95.
