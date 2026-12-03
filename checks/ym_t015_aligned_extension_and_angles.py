"""YM-T015 checks: (1) abstract counterexample n - s2(n); (2) aligned frozen-bulk constant 9/4;
(3) even/odd maximal correlation of the Gaussian quantum-chain vacuum Omega^2."""
import numpy as np

# (1) E(n) = n - s2(n): superadditive, d_{2^k} = k, and violates d_n - d_{n-2} <= C
s2 = lambda n: bin(n).count("1")
E = lambda n: n - s2(n)
assert all(E(a + b) >= E(a) + E(b) for a in range(1, 300) for b in range(1, 300))
for k in range(2, 30):
    n = 2**k
    assert E(n) - E(n - 2) == k
    assert (E(n) - E(n - 2)) - (E(n - 2) - E(n - 4)) == k - 1   # step jump unbounded

# (2) aligned test state, Monte Carlo identities
rng = np.random.default_rng(0)
N = 2_000_000
s, b = 0.2, 0.3
w = np.c_[rng.normal(0, np.sqrt(s), (N, 2)), np.zeros(N)]
Y2 = rng.normal(0, np.sqrt(b), (N, 3))
assert abs(np.mean(np.sum(np.cross(w, Y2) ** 2, 1)) - 4 * s * b) < 3e-3
# <L^2> of Gaussian amplitude with variances v1,v2 in a plane: (v1-v2)^2/(4 v1 v2), via quadrature
v1, v2 = 0.5, 0.1
x = np.linspace(-6, 6, 1201); X, Yg = np.meshgrid(x, x, indexing="ij"); h = x[1] - x[0]
phi = np.exp(-X**2 / (4 * v1) - Yg**2 / (4 * v2)); phi /= np.sqrt(np.sum(phi**2) * h * h)
Lphi = X * np.gradient(phi, h, axis=1) - Yg * np.gradient(phi, h, axis=0)
assert abs(np.sum(Lphi**2) * h * h - (v1 - v2) ** 2 / (4 * v1 * v2)) < 1e-3

def bound(z, a=0.5, b=np.sqrt(0.25)):  # b* = argmin 1.5b + 3/(8b) = 1/2
    s = 0.5 / max(z, 1.0)
    trans = 1 / (4 * s) + z**2 * s                 # Y1 transverse oscillator
    longi = 1 / (8 * a) + 3 / (8 * b) + a * b + 2 * s * b   # y kinetic, Y2 kinetic, bond (exact)
    rot = 0.0 if z < 1 else 1 / (8 * z**2) + (0.5 - s) ** 2 / (2 * s * z**2)
    return trans + longi + rot - z
zs = np.linspace(0, 200, 200001)
excess = max(bound(z) for z in zs)
assert excess <= 2.25 + 1e-12, excess
print("sup_z excess over z:", round(excess, 4), "(claimed <= 9/4)")

# (3) Gaussian quantum chain: Omega^2 has covariance (1/2) K^{-1/2}; even/odd max correlation
def rho_eo_direct(n, m):
    K = (m**2 + 2) * np.eye(n) - np.roll(np.eye(n), 1, 0) - np.roll(np.eye(n), -1, 0)
    lam, U = np.linalg.eigh(K); S = (U / (2 * np.sqrt(lam))) @ U.T
    e, o = np.arange(0, n, 2), np.arange(1, n, 2)
    def isq(A):
        l, V = np.linalg.eigh(A); return (V / np.sqrt(l)) @ V.T
    return np.linalg.svd(isq(S[np.ix_(e, e)]) @ S[np.ix_(e, o)] @ isq(S[np.ix_(o, o)]), compute_uv=False)[0]
def rho_eo_formula(n, m):
    k = 2 * np.pi * np.arange(n) / n; om = np.sqrt(m**2 + 4 * np.sin(k / 2) ** 2)
    omp = np.sqrt(m**2 + 4 * np.sin((k + np.pi) / 2) ** 2)
    return np.max(np.abs(omp - om) / (omp + om))
for n in (16, 32, 64):
    for m in (1.0, 0.3, 0.05):
        d, f = rho_eo_direct(n, m), rho_eo_formula(n, m)
        assert abs(d - f) < 1e-9, (n, m, d, f)
    print(n, "m=1:", round(rho_eo_formula(n, 1.0), 4), "1-rho at m=0.05:", round(1 - rho_eo_formula(n, 0.05), 4))
print("ok")

# ---- T016 additions: continuous linear point symmetries of V and local sign flips ----
def gradV(x, n):
    X = x.reshape(n, 3); g = np.zeros_like(X)
    for i in range(n - 1):
        a, b = X[i], X[i + 1]; c = np.cross(a, b); g[i] += np.cross(b, c); g[i + 1] += np.cross(c, a)
    return g.ravel()
def V(x, n):
    X = x.reshape(n, 3); return 0.5 * sum(np.sum(np.cross(X[i], X[i + 1]) ** 2) for i in range(n - 1))
for n in range(2, 8):
    d = 3 * n; basis = []
    for p in range(d):
        for q in range(p + 1, d):
            A = np.zeros((d, d)); A[p, q], A[q, p] = 1, -1; basis.append(A)
    rows = []
    for _ in range(3 * len(basis)):
        x = rng.normal(size=d); gv = gradV(x, n); rows.append([gv @ (A @ x) for A in basis])
    sv = np.linalg.svd(np.array(rows), compute_uv=False)
    dim = int(np.sum(sv < 1e-9 * sv[0]))
    assert dim == (4 if n in (2, 3) else 3), (n, dim)
    x = rng.normal(size=d); y = x.copy().reshape(n, 3); y[rng.integers(n)] *= -1
    assert abs(V(x, n) - V(y.ravel(), n)) < 1e-9
print("T016 symmetry checks ok")
