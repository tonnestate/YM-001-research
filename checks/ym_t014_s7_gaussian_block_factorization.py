"""YM-T014 s7: linear-function block-variance factorization constant for Gaussian measures.
C_lin = sup_v <v,Q^{-1}v> / sum_B <v_B,(Q_BB)^{-1}v_B> = 1/lambda_min(M Q),  M = sum_B E_B Q_BB^{-1} E_B^T
(additive Schwarz). 1D periodic chain, physical length Lam, mass m, block size ell, overlap delta;
lattice spacing a = ell/L.  Q_euc = -Lap + (ma)^2 (Euclidean, local);  Q_vac = 2 sqrt(-Lap + (ma)^2)
(ground-state measure Omega^2 of the free field, nonlocal).  Falsification check only."""
import numpy as np
from scipy.linalg import eigh, sqrtm

def lap(N):
    A = 2*np.eye(N) - np.eye(N, k=1) - np.eye(N, k=-1); A[0, -1] = A[-1, 0] = -1; return A

def C_lin(Q, L, ov):
    N = Q.shape[0]; M = np.zeros_like(Q)
    for s in range(0, N, L):
        idx = np.arange(s - ov, s + L + ov) % N
        M[np.ix_(idx, idx)] += np.linalg.inv(Q[np.ix_(idx, idx)])
    # lambda_min of MQ = generalized eigenproblem Q^{-1} v = lam M^{-1}... use symmetric form
    Ms = np.real(sqrtm(M)); return 1.0 / eigh(Ms @ Q @ Ms, eigvals_only=True)[0]

def run(m=1.0, ell=2.0, Lam=40.0, Ls=(4, 8, 16, 32, 64)):
    out = {}
    for L in Ls:
        a = ell / L; N = int(round(Lam / a)); D = lap(N) + (m*a)**2*np.eye(N)
        w, U = eigh(D); Qv = 2*(U*np.sqrt(w)) @ U.T
        out[L] = [C_lin(D, L, 0), C_lin(Qv, L, 0), C_lin(D, L, L//4), C_lin(Qv, L, L//4)]
        print(f"L={L:3d} a={a:.4f}  euc,disj={out[L][0]:9.2f}  vac,disj={out[L][1]:7.3f}  "
              f"euc,ov={out[L][2]:7.3f}  vac,ov={out[L][3]:7.3f}")
    return out

if __name__ == "__main__":
    o = run(); r = lambda j: o[64][j]/o[8][j]
    assert r(0) > 6          # Euclidean, disjoint blocks: C ~ 1/(m^2 a ell), grows like 1/a
    assert 1.2 < r(1) < 3    # Omega^2, disjoint blocks: grows, but only logarithmically
    assert r(2) < 1.15 and r(3) < 1.15  # physical overlap delta = ell/4: a-uniform
    print("mass -> 0 at fixed a (L=8), volume Lam = 20/m (Maxwell-type limit):")
    c = [run(m=m, Lam=20.0/m, Ls=(8,))[8] for m in (0.5, 0.25, 0.125)]
    assert c[2][2] > 3.5*c[1][2] and c[1][2] > 3*c[0][2]  # Euclidean, overlap: C ~ 1/(m ell)^2
    assert c[2][3] > 1.8*c[1][3] and c[1][3] > 1.6*c[0][3]  # Omega^2, overlap: C ~ 1/(m ell)
    print("OK")
