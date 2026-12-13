# YM-T142 — Volumenskalierung des Zwei-Kopien-Zertifikats vs. Stabilitätsroute (2026-12-05)

Bezug: T139 (B′_n, Satz 20a/b, Zwei-Kopien-Identität), T140 (Yarotsky-Route), T141 (explizite Konstanten, Agent).

## 1. Benötigte Abschneidung N* als Funktion von N_e (empirische Evidenz, Rechnung)
Kriterium: N_e·t_N² ≤ 1e−3 mit t_N = Π_{m≤N} min(1, J/(κc(m)−δ)), c(m)=m(m+2)/4, J = γ·N_p(e)·‖W‖ = 8γ (d=3, SU(2)).

| g² | J/κ | δ | N_e=12 | 1e2 | 1e3 | 1e4 | 1e6 | 1e9 | 1e12 |
|---|---|---|---|---|---|---|---|---|---|
| 40 | 0.02 | 1.5κ | 2 | 2 | 2 | 3 | 3 | 4 | 4 |
| 40 | 0.02 | 3κ | 3 | 3 | 3 | 3 | 4 | 4 | 5 |
| 20 | 0.08 | 1.5κ | 2 | 3 | 3 | 3 | 4 | 5 | 5 |
| 20 | 0.08 | 3κ | 3 | 3 | 4 | 4 | 5 | 5 | 6 |
| 8 | 0.5 | 1.5κ | 4 | 4 | 5 | 5 | 6 | 7 | 8 |
| 8 | 0.5 | 3κ | 5 | 5 | 5 | 6 | 6 | 7 | 8 |

**Satz 22 (BEWIESEN, elementar).** Da t_N ≤ (J/κ)^{N−n₀} Π c(m)^{−1}·const ≤ (C·J/κ)^N/(N!)², gilt N* = O(log N_e / log log N_e). Der *Abschneidefehler* ist also nur logarithmisch volumenabhängig.

## 2. Kosten: exponentiell in N_e (empirische Evidenz, exakte Zählung)
Dimension des eichinvarianten Raums, s = ln dim / N_e (reale Kanten):

| Graph | N | dim | N_e | s |
|---|---|---|---|---|
| cube | 1 | 32 | 12 | 0.29 |
| box2x1x1 | 1 | 868 | 20 | 0.34 |
| box3x1x1 | 1 | 25676 | 28 | 0.36 |
| box2x2x1 | 1 | 360264 | 33 | 0.39 |
| cube | 3 | 14879 | 12 | 0.80 |
| cube | 5 | 1007699 | 12 | 1.15 |
| torus L=2 | 1 | 13251039 | 24 | 0.68 |
| torus L=2 | 2 | 3.53e13 | 24 | 1.30 |

s(N) wächst mit N und im Volumen zu einem Grenzwert (Randeffekte; Torus = Bulk). Kosten des Zwei-Kopien-Zertifikats ~ exp(2 s(N*) N_e).

**Folgerung (BEWIESEN als Kostenaussage, für die direkte Diagonalisierung):** Das zertifizierte Rayleigh–Ritz/Zwei-Kopien-Verfahren liefert nur für endlich viele Volumina Zertifikate; es kann keine volumenuniforme Aussage erzeugen. Es ist eine *Kalibrierung*, kein Beweis des Limes. Das ist eine Grenze der Methode, nicht der Theorie.

## 3. Rollenteilung
- Volumenuniform: nur über eine Stabilitäts-/Clusterentwicklung (T140, BEDINGT auf [Y05]; T141 soll Konstanten explizit machen). Deren Gültigkeitsbereich γ/κ < c₀ ist klein (erwartet c₀ ≪ 0.02).
- Endliche Volumina: Zertifikate (T139) prüfen die Stabilitätsaussage im Überlappbereich (g² ≳ 20) und messen den tatsächlichen Gap jenseits von c₀ (g² = 8, 4).
- Die Lücke zwischen c₀ und dem Schwach-Kopplungs-Kontinuumslimes (γ/κ → ∞) bleibt die Kernfrage (T046 IR); keine der beiden Routen überbrückt sie. OFFEN.

## 4. Algebraische Kontraktion ohne Aufzählung (Stand)
- Schnittzerlegung 𝓗 = ⊕_c 𝓗_L(c) ⊗ 𝓗_R(c) (exakte Dimensionen, T139/ks_dim3d) liefert *obere* Schranken an E₀, E₁ (Variationsansatz in Blockform).
- Untere Schranken brauchen Trägheit (Sylvester/Cholesky) auf dem Vollraum oder eine Zerlegung H = Σ h_i mit gap(h_i)-Kontrolle. Die κ/2-pro-Fläche-Zerlegung ist frustriert (T139 Tabelle), f/Δ ~ 1e−5 bei g²=20, ~0.08 bei g²=2.
- **Hypothese H142 (OFFEN):** Eine Knabe/Gosset–Mozgunov-Ungleichung für *frustrierte* lokale Terme mit Frustration f liefert gap(H_Λ) ≥ gap(H_{Λ₀}) − C·f/Δ_local, volumenunabhängig. H0: Die Frustrationskorrektur skaliert mit |Λ|. Probe: f/Δ auf box2x1x1 vs cube bei gleichem g² vergleichen (ks_graph `frust`), Vorhersage: konstant innerhalb 20 %.

## 5. Ledger
- ruled_out: volumenuniforme Aussage aus endlich vielen RR-Zertifikaten (Kostenargument §2).
- Laufend: box2x1x1 N=2 spec2 bei g² = 20, 8 (eine Matvec 16 s), cube N=5 bei g² = 4, 3.
