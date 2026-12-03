"""YM-T005: Z2 gauge theory on the 1 x L strip (free boundary) = Ising chain, transverse field beta,
longitudinal field 2*g1, wall cost g3, '+' boundary. Exact diagonalisation, L <= 10 (small check, no simulation).
Claim checked: m(beta) >= 2*g1 + 2*g3 - 4*beta = m0 - 4*beta, and at g1 = 0 the bound is approached as L grows."""
import numpy as np
from math import log

def gap(L, beta, g1, g3):
    n = 1 << L
    en = np.empty(n)
    for s in range(n):
        bits = [(s >> i) & 1 for i in range(L)]
        ext = [0] + bits + [0]
        walls = sum(ext[i] != ext[i + 1] for i in range(L + 1))
        en[s] = g3 * walls + 2 * g1 * sum(bits)
    c, sh = np.cosh(beta / 2), np.sinh(beta / 2)
    E = np.array([[1.0]])
    for _ in range(L):
        E = np.kron(E, np.array([[c, sh], [sh, c]]))
    T = E @ np.diag(np.exp(-en)) @ E
    ev = np.sort(np.abs(np.linalg.eigvalsh(T)))[::-1]
    return -log(ev[1] / ev[0])

g3 = 1.0
for g1 in (0.0, 0.01, 0.1, 0.5):
    for beta in (0.05, 0.2, 0.4):
        row = []
        for L in (2, 4, 6, 8, 10):
            m = gap(L, beta, g1, g3)
            assert m >= 2 * g1 + 2 * g3 - 4 * beta - 1e-9, (L, beta, g1, m)
            row.append(round(m, 4))
        print(f"g1={g1} beta={beta}: m0-4beta={2*g1+2*g3-4*beta:.4f}  m(L=2..10)={row}")
print("OK")
