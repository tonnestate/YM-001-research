"""Sanity checks for YM-T001 (exact arithmetic on S3 and Z2). Not proofs: every
statement checked here has a general proof in the theory file. Runs in seconds."""
from fractions import Fraction as Fr
from itertools import permutations, product
from math import comb, cosh, log

G = list(permutations(range(3)))
E = (0, 1, 2)
mul = lambda a, b: tuple(a[b[i]] for i in range(3))
inv = lambda a: tuple(sorted(range(3), key=lambda i: a[i]))
fix = lambda g: sum(g[i] == i for i in range(3))
sgn = lambda g: 1 if fix(g) != 1 else -1
CH = {"triv": lambda g: 1, "sign": sgn, "std": lambda g: fix(g) - 1}
DIM = {"triv": 1, "sign": 1, "std": 2}
w = lambda g: {3: Fr(5), 1: Fr(2), 0: Fr(1)}[fix(g)]  # positive class function, w(g)=w(g^-1)
coef = lambda f: {k: sum(f(g) * c(g) for g in G) / 6 for k, c in CH.items()}
c = coef(w)


def hol(U, path):  # path: list of (i, j) directed edges, U keyed by i<j
    h = E
    for i, j in path:
        h = mul(h, U[(i, j)] if i < j else inv(U[(j, i)]))
    return h


# tetrahedron boundary (a 2-sphere): 4 vertices, 6 edges, 4 faces
EDGES = [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]
FACES = [[(0, 1), (1, 2), (2, 0)], [(0, 1), (1, 3), (3, 0)], [(0, 2), (2, 3), (3, 0)], [(1, 2), (2, 3), (3, 1)]]
obs = lambda U: CH["std"](hol(U, FACES[3]))


def expect(free, fixed):
    Z = S = Fr(0)
    for vals in product(G, repeat=len(free)):
        U = {**dict(zip(free, vals)), **fixed}
        wt = Fr(1)
        for f in FACES:
            wt *= w(hol(U, f))
        Z += wt
        S += wt * obs(U)
    return Z / 6 ** len(free), S / Z


# (a) Thm 1.6.2 / 3.8: tree gauge fixing preserves Z and gauge-invariant expectations
tree = EDGES[:3]
Zfull, Wfull = expect(EDGES, {})
Zgf, Wgf = expect(EDGES[3:], {e: E for e in tree})
assert (Zfull, Wfull) == (Zgf, Wgf)

# (b) 2D closed form on the sphere with F faces: Z = sum_l d_l^2 (c_l/d_l)^F
assert Zfull == sum(DIM[k] ** 2 * (c[k] / DIM[k]) ** 4 for k in c)

# (c) Thm 3.9.2 Migdal: (w*w) has coefficients c_l^2/d_l
conv = lambda g: sum(w(mul(g, inv(h))) * w(h) for h in G) / 6
assert coef(conv) == {k: c[k] ** 2 / DIM[k] for k in c}

# (d) Counterexample 3.4: same counts, different attachment -> different Z
Ztorus = sum(w(mul(mul(a, b), mul(inv(a), inv(b)))) for a in G for b in G) / 36
assert Ztorus == sum(c[k] / DIM[k] for k in c) and Ztorus != w(E) == sum(c[k] * DIM[k] for k in c)

# (e) Z2, d=4: 6-staple coefficient of log cosh(beta*sum a_i) is 16 beta^6 + O(beta^8)
K6 = lambda b: sum((-1) ** k * comb(6, k) * log(cosh(b * (6 - 2 * k))) for k in range(7)) / 64
assert abs(K6(0.05) / (16 * 0.05**6) - 1) < 0.05 and K6(0.5) != 0

# (f) Thm 3.9.3 illustrated on S3 with 4 staples: log Phi is not a sum of pair functions
#     (ANOVA components of order >= 3 do not all vanish)
wf = {g: float(w(g)) for g in G}
logPhi = {S: log(sum(wf[mul(u, S[0])] * wf[mul(u, S[1])] * wf[mul(u, S[2])] * wf[mul(u, S[3])] for u in G) / 6)
          for S in product(G, repeat=4)}


def cond(R):  # average over the coordinates outside R
    out = {}
    for S, v in logPhi.items():
        key = tuple(S[i] for i in R)
        out[key] = out.get(key, 0.0) + v / 6 ** (4 - len(R))
    return out


subsets = [tuple(i for i in range(4) if m >> i & 1) for m in range(16)]
cnd = {R: cond(R) for R in subsets}
top = max(abs(sum((-1) ** (4 - len(R)) * cnd[R][tuple(S[i] for i in R)] for R in subsets)) for S in logPhi)
assert top > 1e-6, top

# (g) Thm 2.2: character coefficients of exp(beta*chi) are non-negative (T >= 0)
from math import exp
assert all(v > -1e-12 for v in coef(lambda g: exp(0.7 * CH["std"](g))).values())

# (h) SU(2): kappa_4(tr U) = m4 - 3 m2^2 with semicircle moments 1, 2  ->  -1
assert 2 - 3 * 1**2 == -1

# (i) Counterexample 3.2: reordering inside a path changes the holonomy class
a, b, cc = (1, 0, 2), (0, 2, 1), (1, 2, 0)
assert fix(mul(mul(a, b), cc)) != fix(mul(mul(a, cc), b))

# (j) Counterexample 3.6: doubled edge without flat cell decorrelates the twin loops
tri = [(0, 1), (1, 2), (2, 0)]
orig = sum(w(hol({(0, 1): x, (1, 2): y, (0, 2): z}, tri)) * CH["std"](hol({(0, 1): x, (1, 2): y, (0, 2): z}, tri)) ** 2
           for x in G for y in G for z in G)
twin = sum(w(mul(mul(x, y), inv(z))) * CH["std"](mul(mul(x, y), inv(z))) * CH["std"](mul(mul(x2, y), inv(z)))
           for x in G for x2 in G for y in G for z in G)
assert orig > 0 and twin == 0

print("OK: (a) tree gauge; (b) 2D sphere formula; (c) Migdal; (d) re-attachment; (e) Z2 six-staple term;"
      " (f) S3 non-closure, top ANOVA =", round(top, 6), "; (g) T>=0; (h) kappa4; (i) reorder; (j) twins")
