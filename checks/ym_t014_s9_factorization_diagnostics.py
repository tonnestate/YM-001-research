"""YM-T014 s9 (owner release 2026-12-02, bounded): spectral factorization diagnostics.
Canonical correlations rho_F = sigma_max(C_FF^-1/2 C_FG C_GG^-1/2) <= rho(A,B) between the outer regions
A^c, B^c of a two-block cover of a periodic chain, for growing invariant observable families.
Test set: massive/massless Gaussian ground-state references (exact + sampled), periodic SU(2) matrix
chain H = -1/2 sum Lap_i + 1/2 sum |X_i x X_{i+1}|^2 (g=1), n=4,8,16, overlap w=0,1,2.
Vacuum samples: path-integral MC, free-end paths of length beta, mid-slice density -> Omega^2
(projection error ~exp(-beta Delta), Trotter error O(tau^2)); HMC with DCT Fourier acceleration.
Limits: <=10k effective samples, <=32 features/block, 4 threads, <2GB, 30 min total."""
import os, sys, json, time
os.environ.setdefault("OMP_NUM_THREADS", "4")
import numpy as np
from scipy.fft import dct, idct
from scipy.linalg import eigh

def regions(n, w):
    h = n // 2
    if h - w < 1: return None
    return list(range(0, h - w)), list(range(h, n - w))

# ---------- features ----------
def feats(X, R, stage, rff=None):
    """X: (N,n,3). Invariant features of region R (stage>=2); stage 1 = raw components (diagnostic)."""
    Xi = X[:, R, :]; F = []
    if stage == 1: return Xi.reshape(len(X), -1)
    nr = len(R)
    F += [np.sum(Xi**2, -1)]                                                   # S2 |X_i|^2
    if stage >= 3 and nr > 1: F += [np.sum(np.cross(Xi[:, :-1], Xi[:, 1:])**2, -1)]   # S3 K_i^2
    if stage >= 4 and nr > 1: F += [np.sum(Xi[:, :-1] * Xi[:, 1:], -1)]       # S4 X_i.X_{i+1}
    if stage >= 5:
        F += [np.stack([np.sum(Xi[:, a] * Xi[:, b], -1) for a in range(nr) for b in range(a + 2, nr)], 1)
              if nr > 2 else np.zeros((len(X), 0))]
        F += [np.sum(Xi**2, -1)**2]
        if nr > 2: F += [np.einsum('nij,nij->ni', Xi[:, :-2], np.cross(Xi[:, 1:-1], Xi[:, 2:]))]
    F = np.concatenate(F, 1)[:, :32]
    if stage == 6:
        Z = (F - F.mean(0)) / (F.std(0) + 1e-12)
        W, b = rff(Z.shape[1]); F = np.cos(Z @ W + b)
    return F

def rff_factory(seed=7, D=32):
    cache = {}
    def f(d):
        if d not in cache:
            r = np.random.default_rng(seed + d)
            cache[d] = (r.normal(size=(d, D)) / np.sqrt(d), r.uniform(0, 2*np.pi, D))
        return cache[d]
    return f

def cca(F, G):
    F = F - F.mean(0); G = G - G.mean(0); N = len(F)
    def wh(A):
        C = A.T @ A / N; w, U = eigh(C); keep = w > 1e-10 * w.max()
        return A @ (U[:, keep] / np.sqrt(w[keep]))
    return np.linalg.svd(wh(F).T @ wh(G) / N, compute_uv=False)[0]

def analyse(X, chain_id, R1, R2, rff, rng, nboot=30, nperm=20):
    out = {}
    for s in range(1, 7):
        F, G = feats(X, R1, s, rff), feats(X, R2, s, rff)
        r = cca(F, G)
        ids = np.unique(chain_id)
        bs = [cca(*(lambda m: (F[m], G[m]))(np.concatenate([np.flatnonzero(chain_id == c)
              for c in rng.choice(ids, len(ids))]))) for _ in range(nboot)]
        nl = [cca(F, G[rng.permutation(len(G))]) for _ in range(nperm)]
        out[s] = dict(rho=r, se=float(np.std(bs)), null_mean=float(np.mean(nl)),
                      null95=float(np.quantile(nl, .95)), p=(F.shape[1], G.shape[1]))
    return out

# ---------- Gaussian reference ----------
def gauss_cov(n, m):
    L = 2*np.eye(n) - np.roll(np.eye(n), 1, 1) - np.roll(np.eye(n), -1, 1)
    w, U = eigh(L + m*m*np.eye(n)); om = np.sqrt(np.clip(w, 0, None))
    inv = np.where(om > 1e-6, 1/np.where(om > 1e-6, om, 1), 0.0)   # massless: zero mode projected out
    return 0.5 * (U * inv) @ U.T                                       # Omega^2 covariance per component

def gauss_exact_rho(S, R1, R2):
    def isq(A):
        w, U = eigh(A); keep = w > 1e-12*w.max(); return U[:, keep] / np.sqrt(w[keep]), U[:, keep]
    W1, _ = isq(S[np.ix_(R1, R1)]); W2, _ = isq(S[np.ix_(R2, R2)])
    return np.linalg.svd(W1.T @ S[np.ix_(R1, R2)] @ W2, compute_uv=False)[0]

# ---------- PIMC for the SU(2) chain ----------
def V_and_grad(x, g2=1.0):
    y = np.roll(x, -1, axis=-2); c = np.cross(x, y)
    V = 0.5 * g2 * np.sum(c*c, axis=(-1, -2))
    gx = np.cross(y, c); gy = -np.cross(x, c)
    return V, g2 * (gx + np.roll(gy, 1, axis=-2))

def pimc(n, beta=8.0, tau=0.1, C=32, T=2700, burn=150, eps=0.15, L=10, seed=0, probe=(2.0,)):
    rng = np.random.default_rng(seed); M = int(round(beta/tau)); K = M + 1
    wk = np.ones(K); wk[0] = wk[-1] = 0.5
    lam = 2 - 2*np.cos(np.pi*np.arange(K)/K); mq = (lam/tau + beta)[None, :, None, None]
    def S_grad(x):
        d = np.diff(x, axis=1)
        kin = np.sum(d*d, axis=(1, 2, 3)) / (2*tau)
        gk = np.zeros_like(x); gk[:, :-1] -= d/tau; gk[:, 1:] += d/tau
        V, gV = V_and_grad(x)
        return kin + tau*np.sum(wk*V, 1), gk + tau*wk[None, :, None, None]*gV
    x = rng.normal(scale=0.7, size=(C, K, n, 3)); S, gS = S_grad(x); acc = []
    mid = M // 2; kpro = [int(round(b/tau)) for b in probe]
    samp, samp_pro = [], {k: [] for k in kpro}
    for t in range(T + burn):
        p = rng.normal(size=x.shape) * np.sqrt(mq); H0 = S + 0.5*np.sum(p*p/mq, axis=(1, 2, 3))
        xn, g = x.copy(), gS.copy(); pn = p - 0.5*eps*dct(g, axis=1, norm='ortho')
        for l in range(L):
            xn = xn + eps*idct(pn/mq, axis=1, norm='ortho')
            Sn, g = S_grad(xn)
            pn = pn - (eps if l < L-1 else 0.5*eps)*dct(g, axis=1, norm='ortho')
        H1 = Sn + 0.5*np.sum(pn*pn/mq, axis=(1, 2, 3))
        a = rng.random(C) < np.exp(np.minimum(0, H0 - H1)); acc.append(a.mean())
        x[a], S[a], gS[a] = xn[a], Sn[a], g[a]
        if t >= burn:
            samp.append(x[:, mid].copy())
            for k in kpro: samp_pro[k].append(x[:, k].copy())
    A = np.stack(samp, 1)                      # (C,T,n,3)
    return A, {k: np.stack(v, 1) for k, v in samp_pro.items()}, float(np.mean(acc))

def tau_int(series):   # series (C,T): integrated autocorrelation time, Sokal window
    s = series - series.mean(1, keepdims=True); T = s.shape[1]
    f = np.fft.rfft(s, 2*T, axis=1); ac = np.fft.irfft(f*np.conj(f), axis=1)[:, :T].mean(0)
    ac /= ac[0]; ti = 0.5
    for k in range(1, T):
        ti += ac[k]
        if k >= 6*ti: break
    return ti

def main():
    t0 = time.time(); rng = np.random.default_rng(1); rff = rff_factory(); res = {"gauss": {}, "su2": {}}
    # Gaussian references: exact + sampled (estimator validation), N = 10000 iid
    for m in (1.0, 0.0):
        for n in (4, 8, 16):
            S = gauss_cov(n, m); Lc = np.linalg.cholesky(S + 1e-12*np.eye(n)) if m > 0 else None
            if m == 0: w, U = eigh(S); Lc = U * np.sqrt(np.clip(w, 0, None))
            X = np.einsum('ij,njc->nic', Lc, rng.normal(size=(10000, n, 3)))
            cid = np.arange(10000) % 64
            for wv in (0, 1, 2):
                R = regions(n, wv)
                if R is None: continue
                ex = gauss_exact_rho(S, *R)
                res["gauss"][f"m={m},n={n},w={wv}"] = dict(exact_lin=ex, exact_inv=ex**2,
                                                          est=analyse(X, cid, *R, rff, rng, nboot=10, nperm=10))
    print("gauss done", round(time.time()-t0), "s", flush=True)
    for n in (4, 8, 16):
        A, P, acc = pimc(n, seed=n)
        C, T = A.shape[:2]
        ti = tau_int(np.sum(A**2, axis=(2, 3)))
        thin = max(1, int(np.ceil(2*ti))); X = A[:, ::thin].reshape(-1, n, 3)
        if len(X) > 10000: X = X[:10000]
        cid = np.repeat(np.arange(C), A[:, ::thin].shape[1])[:len(X)]
        k2 = list(P)[0]; Pm = P[k2]
        proj = dict(mid_X2=float(np.mean(np.sum(A**2, -1))), probe2_X2=float(np.mean(np.sum(Pm**2, -1))),
                    mid_X2_se=float(np.std(np.mean(np.sum(A**2, -1), (1, 2)))/np.sqrt(C)))
        entry = dict(acc=acc, tau_int=ti, N_eff=len(X), projection=proj, blocks={})
        for wv in (0, 1, 2):
            R = regions(n, wv)
            if R is None: continue
            entry["blocks"][f"w={wv}"] = analyse(X, cid, *R, rff, rng)
        res["su2"][f"n={n}"] = entry
        print(f"n={n} acc={acc:.2f} tau_int={ti:.1f} N_eff={len(X)} t={time.time()-t0:.0f}s", flush=True)
    # Trotter check (n=4, tau=0.2)
    A2, _, _ = pimc(4, tau=0.2, T=600, seed=99)
    res["trotter_n4"] = dict(tau01=res["su2"]["n=4"]["projection"]["mid_X2"], tau02=float(np.mean(np.sum(A2**2, -1))))
    res["seconds"] = time.time() - t0
    out = sys.argv[1] if len(sys.argv) > 1 else "ym_t014_s9_results.json"
    json.dump(res, open(out, "w"), indent=1, default=float); print("total", round(res["seconds"]), "s")

if __name__ == "__main__":
    main()
