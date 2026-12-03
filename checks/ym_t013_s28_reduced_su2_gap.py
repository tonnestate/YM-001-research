"""T013 §28: check owner's bound Delta_inv > 0.10 g^(2/3) for the reduced SU(2) two-matrix model.
Comparison operator per vector: h = 2^(-4/3) g^(2/3) (-Delta_u + |u|) on R^3.
Radial eigenvalues of -f'' + (l(l+1)/r^2 + r) f by finite differences (g = 1 units)."""
import numpy as np
from scipy.special import ai_zeros
from scipy.linalg import eigh_tridiagonal
a = -ai_zeros(2)[0]
def radial(l, R=20.0, n=6000):
    r = np.linspace(R / n, R, n); h = r[1] - r[0]
    d = 2 / h**2 + l * (l + 1) / r**2 + r
    return eigh_tridiagonal(d, -np.ones(n - 1) / h**2, select="i", select_range=(0, 1))[0]
c = 2 ** (-4 / 3)
e0, e0b = radial(0); e1 = radial(1)[0]
assert abs(e0 - a[0]) < 1e-3 and abs(e0b - a[1]) < 1e-3
owner_l1 = 1.5 + 2 ** (-2 / 3) * a[0]
assert e1 >= owner_l1
E1_owner = c * min(a[0] + a[1], 3 + 2 ** (1 / 3) * a[0])
E1_exact_cmp = c * min(a[0] + a[1], 2 * e1)
E0_upper = 9 / 4
print(f"Airy a1,a2 = {a[0]:.5f}, {a[1]:.5f}; l=1 radial exact {e1:.5f} vs owner bound {owner_l1:.5f}")
print(f"E1_inv lower (owner) = {E1_owner:.5f}, with exact l=1 = {E1_exact_cmp:.5f}; E0 <= {E0_upper}")
print(f"Delta_inv >= {E1_owner - E0_upper:.5f} (owner), {E1_exact_cmp - E0_upper:.5f} (exact comparison) [g^(2/3)]")
assert E1_owner - E0_upper > 0.10
