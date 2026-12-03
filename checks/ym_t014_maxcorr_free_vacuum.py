"""T014 control: maximal (canonical) correlation rho(w) of the free-field vacuum measure Omega^2
(covariance (1/2)(-Delta+m^2)^(-1/2), 1D open chain, lattice a=1) between the left part and the right
part separated by a gap of w sites. Expectation: massive -> rho ~ e^{-m w}; massless -> rho close to 1
(decays only like a power of w / L). Control for the Friedrichs-angle factorization of T014 §2."""
import numpy as np
def rho(N, m, w):
    L = 2*np.eye(N) - np.eye(N, k=1) - np.eye(N, k=-1) + m*m*np.eye(N)
    ev, U = np.linalg.eigh(L)
    C = 0.5 * U @ np.diag(ev**-0.5) @ U.T
    c = N // 2; A = np.arange(0, c - w // 2); B = np.arange(c + (w - w // 2), N)
    def isqrt(M):
        e, V = np.linalg.eigh(M); return V @ np.diag(e**-0.5) @ V.T
    K = isqrt(C[np.ix_(A, A)]) @ C[np.ix_(A, B)] @ isqrt(C[np.ix_(B, B)])
    return np.linalg.svd(K, compute_uv=False)[0]
if __name__ == "__main__":
    N = 400
    for m in [0.2, 0.05, 0.0]:
        r = [rho(N, m, w) for w in (4, 16, 64)]
        print(f"m={m}: rho(w=4,16,64) = " + ", ".join(f"{x:.4f}" for x in r)
              + ("" if m == 0 else f"   e^(-m w) = {np.exp(-m*4):.4f}, {np.exp(-m*16):.4f}, {np.exp(-m*64):.4f}"))
    rm = [rho(N, 0.2, w) for w in (16, 32, 64)]
    assert rm[2] < rm[1] < rm[0] and rm[2] < 0.01
    assert rho(N, 0.0, 64) > 0.3 and rho(N, 0.0, 64) > 30 * rho(N, 0.05, 64)
