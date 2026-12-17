# READBACK — blind audit of `theoremA_bounded` chain (Continuum.lean, TheoremAChain.lean)

Scope: comment-stripped files only. Names defined outside these two files (`Rect`, `A1`, `S1`, `dbl`, `doubleA/B/C/D`,
`rectDefect`, `dirDefect`, `PosNatRect`, `IsTransferSpectrum`, `TransferRep`, `chain_seq`, `uniform_gap_spectral`,
`physical_gap`, `spectral_defect`, `rectDefect_path2341`) were NOT visible: they are treated as EXTERN (unaudited).
Nothing was compiled; "proved" below means "a proof term is present and was read", not "kernel-checked here".

## Read-backs of the focus declarations

**spectrum_of_family.** For $Z$ on rectangles, $m\ge1$, a sequence $\mu$ and $c\in\mathbb R$: if $(\mu,c)$ is a transfer family
for $Z$ in direction 0 at $A_1(m)$, i.e. $\mu_n\ge0$, $\mu_n\le\mu_0$, $\mu_0>0$ and for every $\ell\ge1$: $\sum_n\mu_n^\ell<\infty$ and
$Z(A_1(m)\text{ with side}_0=\ell)=\ell c+\log\sum_n\mu_n^\ell$, then the (external) predicate IsTransferSpectrum holds at $A_1(m)$ with $\ell=m$.

**half_period_thermal.** If $Z$ is a TransferFamily (every positive-integer rectangle, every direction admits such a $(\mu,c)$),
$L_0\ge1$, $\mathrm{rectDefect}_Z(A_1(L_0))\le 1/160$, and $(\mu,c)$ is a transfer family in direction 0 at $A_1(2^{j+1}L_0)$, then with $n=2^jL_0$:
$$\sum_{k\ge1}(\mu_k/\mu_0)^{n}\le \exp\!\big(\tfrac1{75}(15/32)^{2^j}\big)-1 .$$

**bounded_connected_close.** For $r_k\in[0,1]$ with $r_0=1$, $\sum_k r_k^h<\infty$, $t\le h$ (naturals), $a_{kl}\ge0$ with
$\sum_l a_{kl}\le M^2$ (each row summable), $|d_k|\le M$: with $W=\sum_k r_k^{2h}$,
$$\Big|\Big(\tfrac1W\sum_k r_k^{2h-t}\sum_l r_l^t a_{kl}-\big(\tfrac1W\sum_k r_k^{2h}d_k\big)^2\Big)-\Big(\sum_l r_l^t a_{0l}-d_0^2\Big)\Big|\le 6M^2\sum_{k\ge1}r_k^h .$$
($h=0$ allowed: then $t=0$; $0^0=1$ convention applies.)

**continuum_core.** Given mesh $a_N>0$, $a_N\to0$; $m\ge0$; arrays $\mu_{N,p,n}\ge0$, $\mu_{N,p,0}>0$; exponents $\ell_{N,p}$;
(hgap) for each $p$, eventually in $N$: $\mu_{N,p,k}\le\mu_{N,p,0}e^{-a_Nm}$ for all $k\ne0$;
$\zeta_p\ge0$, (hzζ) for each $p$ eventually in $N$: $z_{N,p}:=\sum_{n\ge1}(\mu_{N,p,n}/\mu_{N,p,0})^{\ell_{N,p}}\le\zeta_p$, and $\zeta_p\to0$;
an index type $\iota$; weights $c_{F,N,p,n}\ge0$ with $\sum_n c_{F,N,p,n+1}<\infty$; $V_{F,N,p}(\tau)=\sum_{n\ge0}c_{F,N,p,n+1}(\mu_{n+1}/\mu_0)^\tau$;
$T_F(t,N,p)$, $B_F(t)\ge0$; (hL53) for every $F$, $t\ge0$: **eventually in $p$, eventually in $N$**,
$|T_F(t,N,p)-V_{F,N,p}(\lfloor t/a_N\rfloor)|\le z_{N,p}B_F(t)+\sqrt{z_{N,p}B_F(t)}$; limits $T_F(t,N,p)\to_N \mathrm{row}_F(t,p)\to_p S_F(t)$;
finite measures $\nu_F$ on $\mathbb R$ with $e^{-tx}$ integrable and $S_F(t)=\int e^{-tx}d\nu_F$ for $t\ge0$; a complex normed space $E$,
vectors $\psi_F$ with dense span, a continuous linear $P$ with $\|P\psi_F\|^2=\nu_F((-\infty,m))$.
Conclusion: $P=0$, and for all $F$: $\nu_F((-\infty,m))=0$ and $0\le S_F(t)\le e^{-mt}S_F(0)$ for all $t\ge0$.

## Q1. What `theoremA_bounded` proves (plain mathematics) — hypotheses classified

Conclusion: with $m_*=\log(32/15)/\ell_0$: $P=0$, $\nu_F((-\infty,m_*))=0$, $0\le S_F(t)\le e^{-m_*t}S_F(0)$ ($t\ge0$, all $F$).

| Hypothesis | Literal content | Class |
|---|---|---|
| ha, ha0 | $a_N>0$, $a_N\to0$ | structural |
| hL0, hphys | $L_0(N,p)\ge1$, $a_N L_0(N,p)\le\ell_0$ (entry box has physical size $\le\ell_0$) | structural |
| TransferFamily | every $Z_{N,p}$ has spectral (transfer-matrix) free-energy form in all 4 directions on all positive-integer boxes | physical input (reflection positivity / positive transfer matrix) |
| hBUV, **R3entry** | $B^{UV}\ge0$; for each $p$, eventually in $N$: $\mathrm{rectDefect}(Z_{N,p})(A_1(L_0))+B^{UV}<1/160$ | **physical input — the decisive one** |
| j, hfam | $(\mu_{N,p},c)$ is a direction-0 transfer family at $A_1(2^{j+1}L_0)$ | bookkeeping (picks spectrum at period $2h$, $h=2^jL_0$) |
| hΛ, hΛinf | $\Lambda_p\le 2^{j(N,p)}$ eventually in $N$, $\Lambda_p\to\infty$ | structural (period grows with $p$) |
| ham, hams, hamM, hdg, hdiag | $a_{kl}\ge0$, row sums $\le M_F^2$, $|d_k|\le M_F$, $a_{00}=d_0^2$ | structural (bounded observable) |
| **hT** | $T$ *is defined* as the periodic connected correlator (formula of bounded_connected_close with $r=\mu/\mu_0$, $h=2^jL_0$, $t\to\lfloor t/a_N\rfloor$) | modelling identification (bookkeeping) |
| hhalf | each $t\ge0$: eventually $p$, eventually $N$: $\lfloor t/a_N\rfloor\le 2^jL_0$ | structural (time ≤ half period) |
| hconvN, hconvp | iterated limits $N\to\infty$ then $p\to\infty$ of $T$ exist | physical input (continuum + volume limit) |
| hint, hOS | limits are Laplace transforms of finite positive measures | physical input / external theorem (OS reconstruction) |
| hD, hP | dense family $\psi_F$; $\|P\psi_F\|^2=\nu_F((-\infty,m_*))$ | external theorem (spectral theorem link), assumed |
Internal derivations: gap via `uniform_physical_gap` (EXTERN `uniform_gap_spectral`, `physical_gap`); thermal bound via `half_period_thermal` (EXTERN `chain_seq`); error bound hL53 via `bounded_connected_close` (proved here).

## Q2. Is the conclusion, a gap, clustering or thermal smallness assumed?
- No hypothesis states $S_F(t)\le e^{-mt}S_F(0)$, $\nu_F((-\infty,m))=0$, clustering, or a bound on $\sum_{k\ge1}r_k^h$. hgap and hzζ of
  `continuum_core` are **produced inside** the proof (read: lines building `hgap`, `hzζ`, `hL53`), not taken as inputs. Verdict: CONFIRMED (0.85; residual: EXTERN lemmas unread, no compile).
- **But R3entry is a disguised finite-scale gap hypothesis.** In spectral form a direction defect is $2\log\sum\mu^\ell-\log\sum\mu^{2\ell}$, which is small
  iff the thermal weight $\sum_{k\ge1}(\mu_k/\mu_0)^\ell$ at $\ell\approx L_0$ is small, i.e. iff $\mu_1/\mu_0\lesssim e^{-c/L_0}$; with $a_NL_0\le\ell_0$ that is a
  lattice gap $\gtrsim1/\ell_0$ in physical units, required for each $p$ and all large $N$ (uniform as $a\to0$). The Lean proof *amplifies*
  this (doubling chain → $(15/32)^{2^j}$, gap transported to all scales), which is genuine content, but the "uniform-in-$a$ smallness at scale $\ell_0$"
  that a mass-gap proof must establish is an **assumed input**. Verdict on "gap derived, not assumed": literally TRUE; substantively the gap input is
  R3entry. Confidence 0.8 (the equivalence argument is mine, from visible formulas; `rectDefect`/`A1` definitions not seen).

## Q3. Constant $6M^2$ — two-level hand check
$r=(1,r_1)$, $A=\begin{pmatrix}1&0\\0&-1\end{pmatrix}$, $M=1$, $z=r_1^h$, $w=z^2$. Then $a=\begin{pmatrix}1&0\\0&1\end{pmatrix}$, $d=(1,-1)$, $C_{vac}(t)=1-1=0$,
numerator $=(1+r_1^{2h})/(1+w)=1$, $\langle A\rangle=(1-w)/(1+w)$, so $C_{per}=4w/(1+w)^2$ and $|C_{per}-C_{vac}|=4z^2/(1+z^2)^2\le1.3\,z\le6z$. ✓
(e.g. $r_1=\tfrac12,h=2,t=1$: ratio to $M^2z$ = 0.886, matches script.) Random search, 2×2 symmetric $A$, $h\le5$, $t\le h$, $M^2=\max(\text{row sums},d_k^2)$,
200 000 draws: max ratio $|C_{per}-C_{vac}|/(M^2z)=1.87$; every case also matched the explicit trace $\mathrm{Tr}(T^{2h-t}AT^tA)/\mathrm{Tr}T^{2h}-\langle A\rangle^2$ to $10^{-12}$.
Proof's decomposition: $\le M^2z$ (stated $2M^2z$, slack) for the two-point part + $4M^2z$ for $\langle A\rangle^2$. Verdict: constant VALID, ~3× slack. Confidence 0.92.
Reproduce: `python3 -I /tmp/claude-0/s/621659582771/scratchpad/rb288_check.py` (seed 0).

## Q4. Is hT a faithful transfer-matrix formula?
For $T=\sum_k\mu_k|k\rangle\langle k|\ge0$, period $L=2h$, bounded self-adjoint $A$:
$\mathrm{Tr}(T^{L-\tau}AT^{\tau}A)/\mathrm{Tr}T^L=\sum_{k,l}\mu_k^{L-\tau}\mu_l^{\tau}|A_{kl}|^2/\sum_k\mu_k^L$, $\langle A\rangle=\sum_k\mu_k^LA_{kk}/\sum\mu_k^L$.
hT: outer $k$ carries $2h-\tau$, inner $l$ carries $\tau$, weight $a(k,l)$; normaliser exponent $2h$; $h=2^jL_0$ and hfam is at side $2^{j+1}L_0=2h$. **No index or exponent mismatch.**
$a(k,l)=|A_{kl}|^2$, $d_k=A_{kk}$ satisfy ham, hamM ($\sum_l|A_{kl}|^2=\|Ae_k\|^2\le\|A\|^2$), hdg, hdiag. Notes:
(i) natural subtraction truncates $2h-\tau$ to 0 if $\tau>2h$ — junk values, but hhalf makes them irrelevant eventually;
(ii) symmetry $a_{kl}=a_{lk}$ is not required (weaker hypotheses, harmless);
(iii) hT identifies $T$ with this formula by fiat — that the Yang–Mills lattice correlator equals it is a modelling step outside Lean.
(iv) $\mu$ refers to the cross-section of $A_1(2h)$, so the spatial box grows with $j$ (unless `A1` says otherwise — not visible).
Verdict: FAITHFUL. Confidence 0.88.

## Q5. Satisfiability; soundness of "eventually in p"
- Trivial instance: $a\equiv0$, $d\equiv0$ ⇒ $T\equiv0$, $S\equiv0$, $\nu=0$, $P=0$ — satisfies everything except Z-side hypotheses; conclusion empty.
- Z-side degenerate instance: $Z=c\cdot\mathrm{vol}$ gives TransferFamily with $\mu=(1,0,0,\dots)$, all defects 0, so R3entry holds; hfam then forces a one-point
  spectrum (power-sum identity for all $\ell$) — consistent but trivial.
- Non-degenerate instance: any family of reflection-positive 4D lattice models with positive transfer matrices in all directions and lattice gap
  $\ge m'/a_N$, $m'\ell_0$ large, with $L_0\approx\ell_0/a_N$, $j(N,p)$ s.t. $2^jL_0a_N\ge p$, bounded $A$ with convergent correlators. Plausible, NOT constructed
  in Lean or here. hhalf, hΛ, hphys are mutually compatible ($2^j\ge\max(\Lambda_p,t/(a_NL_0))$). Verdict: non-vacuous; INCONCLUSIVE on an explicit witness
  (missing check: a Lean/hand instance of TransferFamily+R3entry with non-trivial $\mu$). Lean 0.7.
- Tension worth noting: R3entry forbids $L_0$ fixed in lattice units as $a_N\to0$ for a theory without a gap at short scales; it forces $L_0\sim\ell_0/a_N$ — fine, by design.
- Weakening hL53 to "eventually $p$, eventually $N$": used only through `lemma53_error_vanishes` (accepts exactly that form) and `iterated_limit_le/nonneg`
  (need only eventually-in-$p$ row bounds because $S=\lim_p\mathrm{row}$). Combination with hgap/hzζ (∀p, eventually N) is via `filter_upwards` inside the
  eventually-$p$ set. SOUND. Confidence 0.9.
- Call sites: `theoremA_concrete` and `theoremA_allperiods` pass `fun F t ht => Eventually.of_forall fun p => hL53 F t p ht` (their hL53 is ∀p, eventually N,
  argument order F t p ht) — correct strengthening→weakening; `theoremA_bounded` passes its own derived hL53 (eventually p via hhalf). Statically correct;
  not compiled here. Confidence 0.85.

## Overall
theoremA_bounded: proof chain internally coherent; error term (Lemma 5.3 analogue) now *derived* for bounded observables; thermal bound and gap *derived* —
but from R3entry, a uniform-in-$a$ finite-scale defect smallness that is the substantive mass-gap input, plus assumed continuum limits (hconvN/p),
OS/Laplace representation (hOS) and spectral link (hP). Verdict on the statement as a conditional theorem: prototype-grade CONFIRMED (0.8).
Verdict on "unconditional mass gap": NOT what it says (0.95).
