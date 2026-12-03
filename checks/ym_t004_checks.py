"""Sanity checks for YM-T004 Thm 1 (replica-cut bound) on Z2, two edges, one 'plaquette' w = s1*s2.
Not a proof. (a) |Cov_n(f,g)| <= 2|f||g| P(slice 0 <-> slice n), exact enumeration, n = 2.
(b) |lambda_1|/lambda_0 <= e^{-theta} whenever Delta*p_s*R(theta) < 1 (Delta = 1 here)."""
from itertools import product
from math import exp, sqrt
import random

S = (1, -1)
SL = list(product(S, S))  # slice configurations (s1, s2)


def setup(r, beta, n):
    k = lambda a, b: 1 + r * a * b
    bt = lambda t: beta / 2 if t in (0, n) else beta
    def weight(U):
        x = 1.0
        for t in range(n + 1):
            x *= exp(bt(t) * U[t][0] * U[t][1])
        for t in range(n):
            x *= k(U[t][0], U[t + 1][0]) * k(U[t][1], U[t + 1][1])
        return x
    return k, bt, weight


def connected(chi_b, chi_p, n):  # sites (e,t); bonds (e,t)-(e,t+1); plaquette-time joins (0,t),(1,t)
    seen, todo = {(0, 0), (1, 0)}, [(0, 0), (1, 0)]
    while todo:
        e, t = todo.pop()
        nb = []
        if t < n and chi_b[(e, t)]: nb.append((e, t + 1))
        if t > 0 and chi_b[(e, t - 1)]: nb.append((e, t - 1))
        if chi_p[t]: nb.append((1 - e, t))
        for s in nb:
            if s not in seen:
                seen.add(s); todo.append(s)
    return any(t == n for _, t in seen)


def check_cov(r, beta, n=2):
    k, bt, weight = setup(r, beta, n)
    eta = 1 - r
    confs = list(product(SL, repeat=n + 1))
    wt = {U: weight(U) for U in confs}
    Z = sum(wt.values())
    bonds = [(e, t) for e in (0, 1) for t in range(n)]
    marks = [(dict(zip(bonds, cb)), cp) for cb in product((0, 1), repeat=len(bonds)) for cp in product((0, 1), repeat=n + 1)]
    conn = {i: connected(cb, cp, n) for i, (cb, cp) in enumerate(marks)}
    pconn = 0.0
    for U in confs:
        for V in confs:
            pb = {(e, t): 1 - eta**2 / (k(U[t][e], U[t + 1][e]) * k(V[t][e], V[t + 1][e])) for e, t in bonds}
            pp = [1 - exp(-bt(t) * (2 + U[t][0] * U[t][1] + V[t][0] * V[t][1])) for t in range(n + 1)]
            pc = 0.0
            for i, (cb, cp) in enumerate(marks):
                if conn[i]:
                    x = 1.0
                    for b in bonds: x *= pb[b] if cb[b] else 1 - pb[b]
                    for t in range(n + 1): x *= pp[t] if cp[t] else 1 - pp[t]
                    pc += x
            pconn += wt[U] * wt[V] / Z**2 * pc
    worst = 0.0
    for f in (lambda s: s[0], lambda s: s[0] * s[1], lambda s: s[0] + 0.3 * s[1]):
        Ef = sum(wt[U] * f(U[0]) for U in confs) / Z
        Eg = sum(wt[U] * f(U[n]) for U in confs) / Z
        Efg = sum(wt[U] * f(U[0]) * f(U[n]) for U in confs) / Z
        sup = max(abs(f(s)) for s in SL)
        cov = abs(Efg - Ef * Eg)
        assert cov <= 2 * sup * sup * pconn + 1e-12, (r, beta, cov, pconn)
        worst = max(worst, cov / (2 * sup * sup * pconn))
    return worst


def eig_ratio(r, beta):  # 4x4 symmetric transfer matrix, power iteration free: use closed-form via numpy-less Jacobi
    import numpy as np
    T = np.array([[exp(beta * (a[0] * a[1] + b[0] * b[1]) / 2) * (1 + r * a[0] * b[0]) * (1 + r * a[1] * b[1]) / 4
                   for b in SL] for a in SL])
    ev = sorted(abs(np.linalg.eigvalsh(T)), reverse=True)
    return ev[1] / ev[0]


worst = max(check_cov(r, b) for r, b in [(0.2, 0.1), (0.6, 0.5), (0.9, 1.5), (0.5, 0.01)])
random.seed(1)
tested = 0
while tested < 200:
    r, beta = random.uniform(0.01, 0.9), random.uniform(0, 0.3)
    pt, ps = 1 - ((1 - r) / (1 + r)) ** 2, 1 - exp(-4 * beta)
    x = sqrt(pt)  # p_t e^theta with e^theta = p_t^{-1/2}
    R = 1 / (1 - x) + x**3 / (1 - x**3)
    if ps * R < 1:
        assert eig_ratio(r, beta) <= x + 1e-12
        tested += 1
print("OK: (a) covariance <= 2|f||g|P(0<->n), max ratio", round(worst, 4), "; (b) eigenvalue ratio <= sqrt(p_t) on", tested, "admissible points")
