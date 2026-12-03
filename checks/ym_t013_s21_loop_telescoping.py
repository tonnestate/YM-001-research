"""T013 §21: check L_U >= eta0*w0/(L*M) for adjoint (SO(3)) connection Laplacian on a 2D torus,
using at each node the two plaquettes based there (+x+y and -x+y). Random links, w=1."""
import numpy as np
rng = np.random.default_rng(0)
def rand_so3(s):
    v = rng.normal(size=3) * s
    t = np.linalg.norm(v); n = v / t
    K = np.array([[0, -n[2], n[1]], [n[2], 0, -n[0]], [-n[1], n[0], 0]])
    return np.eye(3) + np.sin(t) * K + (1 - np.cos(t)) * K @ K
def run(N, s):
    idx = lambda x, y: (x % N) * N + (y % N)
    U = {}
    for x in range(N):
        for y in range(N):
            U[(idx(x, y), idx(x + 1, y))] = rand_so3(s)
            U[(idx(x, y), idx(x, y + 1))] = rand_so3(s)
    def T(a, b):  # transport f_b -> a
        return U[(a, b)] if (a, b) in U else U[(b, a)].T
    n = N * N; Lap = np.zeros((3 * n, 3 * n))
    for (a, b), _ in U.items():
        Tab = T(a, b)
        Lap[3*a:3*a+3, 3*a:3*a+3] += np.eye(3); Lap[3*b:3*b+3, 3*b:3*b+3] += np.eye(3)
        Lap[3*a:3*a+3, 3*b:3*b+3] -= Tab; Lap[3*b:3*b+3, 3*a:3*a+3] -= Tab.T
    use = {}
    def hol(path):
        H = np.eye(3)
        for a, b in zip(path, path[1:]):
            H = H @ T(a, b); e = (a, b) if (a, b) in U else (b, a); use[e] = use.get(e, 0) + 1
        return H
    eta = []
    for x in range(N):
        for y in range(N):
            i = idx(x, y)
            H1 = hol([i, idx(x+1, y), idx(x+1, y+1), idx(x, y+1), i])
            H2 = hol([i, idx(x, y+1), idx(x-1, y+1), idx(x-1, y), i])
            S = (np.eye(3)-H1).T @ (np.eye(3)-H1) + (np.eye(3)-H2).T @ (np.eye(3)-H2)
            eta.append(np.linalg.eigvalsh(S).min())
    lam = np.linalg.eigvalsh(Lap).min(); eta0 = min(eta); M = max(use.values()); Lmax = 4
    bound = eta0 / (Lmax * M)
    assert lam >= bound - 1e-10, (lam, bound)
    return lam, bound, eta0, M
if __name__ == "__main__":
    for N, s in [(4, 1.0), (6, 1.5), (8, 2.0), (6, 0.3)]:
        lam, bound, eta0, M = run(N, s)
        print(f"N={N} s={s}: lambda_min={lam:.4f} bound={bound:.4f} eta0={eta0:.4f} M={M}")
