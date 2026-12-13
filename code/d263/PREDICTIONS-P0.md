# D263 Teil 0 – Vorhersagen (vor dem Lauf, 2026-12-13)
Gegenstand: Owner-Rekursion D'=8x1'+4x2'+2x3'+x4', x_i' ≤ f(s_i), f(s)=−log(1−(e^s−1)²/2) (aus Grover 2611.07400 Gl. (3), (A3)–(A7), d=3).
| # | Prüfung | Vorhersage | Prior |
|---|---|---|---|
| Q1 | Worst case über x≥0 mit Σw·x=D ist x=(0,0,0,D); skalare Majorante G(D) exakt | ja | 0.8 |
| Q2 | sup_{D≤1/160} G(D)/D² ≤ 75 (Owner) | ja, ≈ 61–63 (führend 60) | 0.85 |
| Q3 | f(s) ≤ 0.6 s² für s ≤ 8/160+δ | ja (f/s² ≈ 0.53 bei 0.05) | 0.95 |
| Q4 | Fixpunkt G(D*)=D*: Eintrittsschranke für G(D)<D | D* ≈ 0.014–0.017 > 1/160 | 0.6 |
