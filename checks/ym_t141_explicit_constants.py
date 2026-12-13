"""YM-T141: explicit constants of the strong-coupling gap bound (see theory/YM-T141-*.md, sec. 6).

Phi(alpha, eta) = eta^4 ln(F(alpha)/eta) / (96 ln(1/eta)),  F(alpha) = z_alpha / (32 e^alpha),
z_alpha in (0,1) the root of z^4 = 32 alpha (1 - z).   Gap >= 3 kappa - (4/Phi) gamma.
Also: K = sum_{j>=1/2} (2j+1)^2 exp(-(j(j+1)-3/4)), and a brute-force check of the
lattice-animal bound #{connected N-sets of Z^4 containing 0} <= 32^(N-1) for N <= 5.
"""
import math


def z_alpha(a):
    lo, hi = 0.0, 1.0
    for _ in range(200):
        m = (lo + hi) / 2
        lo, hi = (m, hi) if m**4 < 32 * a * (1 - m) else (lo, m)
    return lo


def F(a):
    return z_alpha(a) / (32 * math.exp(a))


def Phi(a, eta):
    f = F(a)
    return 0.0 if eta >= f else eta**4 * math.log(f / eta) / (96 * math.log(1 / eta))


def fixed_animals(nmax, dim=4):
    """Redelmeier count of fixed animals in Z^dim (origin = lexicographically smallest cell)."""
    nbr = [tuple((s if k == i else 0) for k in range(dim)) for i in range(dim) for s in (1, -1)]
    o = (0,) * dim
    counts = [0] * (nmax + 1)

    def go(untried, seen, n):
        untried = list(untried)
        while untried:
            c = untried.pop()
            counts[n + 1] += 1
            if n + 1 < nmax:
                new = [q for q in (tuple(a + b for a, b in zip(c, d)) for d in nbr)
                       if q not in seen and q > o]
                go(untried + new, seen | set(new), n + 1)

    go([o], {o}, 0)
    return counts


if __name__ == "__main__":
    phi, a, e = max((Phi(a, e), a, e) for a in [i / 1000 for i in range(5, 1000, 5)]
                    for e in [F(a) * math.exp(-u / 1000) for u in range(10, 2000, 5)])
    print(f"alpha={a:.3f} eta={e:.6f} F={F(a):.6f} z={z_alpha(a):.4f} ln(1/eta)={math.log(1/e):.4f}")
    print(f"Phi={phi:.4e}  C=4/Phi={4/phi:.4e}  threshold 3Phi/4={3*phi/4:.4e}")
    print(f"full space: slope 2/Phi={2/phi:.4e}  threshold 3Phi/8={3*phi/8:.4e}")
    K = sum((j2 + 1)**2 * math.exp(-((j2 / 2) * (j2 / 2 + 1) - 0.75)) for j2 in range(1, 80))
    print(f"K={K:.4f}")
    # KP inequalities at the optimum, for several delta' in (0, 3/4]
    for d in (0.01, 0.25, 0.5, 0.75):
        tau, x = math.log(1 / e) / d, 2 * d * phi          # x = 2*lambda, lambda = d*Phi
        z = 32 * math.exp(a) * e * math.exp(48 * tau * x * e**-4)
        assert z < 1 and z**4 / (32 * (1 - z)) <= a * (1 + 1e-9), (d, z)
    print("KP per-cell condition verified at delta' in {0.01,0.25,0.5,0.75}")
    c = fixed_animals(5)
    for n in range(1, 6):
        assert n * c[n] <= 32**(n - 1)
        print(f"N={n}: fixed={c[n]}  containing-origin={n*c[n]}  bound 32^(N-1)={32**(n-1)}")
