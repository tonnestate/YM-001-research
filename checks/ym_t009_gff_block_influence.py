"""YM-T009 sanity check (exact linear algebra, no sampling).
Massive lattice GFF, d=2, cubic block of side L, killing rate from mass m*a = m*ell/L.
R_face = sup_u P_u(walk exits block through one given face before killing)
= l_inf block-Dobrushin coefficient of the face neighbour (Prop 4 of YM-T009).
Asserts R_face -> 1 as L grows at fixed physical m*ell."""
import numpy as np
def r_face(L, mell):
    ma = mell / L; n = L * L; idx = lambda x, y: x * L + y
    A = np.zeros((n, n)); b = np.zeros(n); deg = 4 + ma * ma
    for x in range(L):
        for y in range(L):
            i = idx(x, y); A[i, i] = deg
            for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                X, Y = x + dx, y + dy
                if 0 <= X < L and 0 <= Y < L: A[i, idx(X, Y)] -= 1
                elif X == -1: b[i] += 1          # face x=-1 belongs to neighbour block j
    return np.linalg.solve(A, b).max()
if __name__ == "__main__":
    prev = 0
    for L in (4, 8, 16, 32, 48):
        r = r_face(L, 2.0); print(L, round(r, 4)); assert r > prev; prev = r
    assert prev > 0.9
    print("ok: face influence -> 1, four faces => row sum -> 4 > 1")
