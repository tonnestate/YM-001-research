"""YM-T004 Prop 5.1 on Z2, 1x2 open strip: gauge-invariant states = subsets of {p1,p2}.
m(beta) = m0 - beta^2 * kappa(g1) + O(beta^4) with kappa ~ 1/g1 as g1 -> 0 (edge gap in direction 1)."""
import numpy as np
from math import exp, log

def gap(beta, g1, g3):
    r1, r3 = exp(-g1), exp(-g3)
    K = np.diag([1, r1**2 * r3**2, r1**2 * r3**2, r1**4 * r3**2])  # {}, {1}, {2}, {1,2}
    W = np.array([[0, 1, 1, 0], [1, 0, 0, 1], [1, 0, 0, 1], [0, 1, 1, 0]], float)
    w, V = np.linalg.eigh(W)
    E = V @ np.diag(np.exp(beta * w / 2)) @ V.T
    ev = sorted(abs(np.linalg.eigvalsh(E @ K @ E)), reverse=True)
    return -log(ev[1] / ev[0])

g3 = 1.0
for g1 in (0.2, 0.1, 0.05, 0.025):
    b = g1 / 50
    kappa = (2 * g1 + 2 * g3 - gap(b, g1, g3)) / b**2
    print(f"g1={g1}: kappa*g1 = {kappa * g1:.4f}")
    assert 0.5 < kappa * g1 < 2
print("OK")
