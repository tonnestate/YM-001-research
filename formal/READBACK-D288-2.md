# READBACK — Continuum.lean / TheoremAChain.lean (blind audit, 2026-12-17)

Sources read: only `Continuum.lean`, `TheoremAChain.lean`, `mission_auditor.md` in this folder.
Not visible (imported, taken as compiled): `WeightedGrover` (Rect, A1, S1, doubleA..D, rectDefect,
dirDefect, F, chain), `TransferGap` (PosNatRect, TransferRep, IsTransferSpectrum, chain_seq,
spectral_defect, uniform_gap_spectral, physical_gap, purity_readout, rectDefect_path2341, s_geometry).
Inferred from usage (not seen): $A_1(x)=(x,x,x,x)$ (from `dens_double`), $S_1(n)=(n,2n,2n,2n)$
(from `hS1`, `q1`), `chain_seq` $\Rightarrow 75\,D(A_1(2^jL_0))\le (75\,D(A_1(L_0)))^{2^j}$.
Status labels: what Lean proves = BEWIESEN (modulo unseen imports); hypotheses = OFFEN/EXTERN inputs.

## `spectrum_of_family` (lemma)
If $(\mu,c)$ is a *transfer family* for $Z$ in direction 0 at the hypercube $A_1(m)$, $m\ge1$ —
i.e. $\mu_n\ge0$, $\mu_n\le\mu_0$, $\mu_0>0$, and for every integer $\ell>0$: $\sum_n\mu_n^\ell$ converges
and $Z(\text{box with side 0 replaced by }\ell)=\ell c+\log\sum_n\mu_n^\ell$ — then the (unseen) predicate
`IsTransferSpectrum Z 0 (A1 m) μ m c` holds (side $=m$, the same positivity facts, summability at
$m,2m,4m$, and the representation of $Z$ at $A_1(m)$, its direction-0 double and quadruple). Pure repackaging.

## 2. `half_period_thermal`
Hypotheses: (i) $Z$ is a `TransferFamily`: for **every** direction $i\in\{0..3\}$ and **every**
positive-integer box $R$ some $(\mu,c)$ is a transfer family of $Z$ at $R$ in direction $i$;
(ii) $L_0\ge1$; (iii) $\mathrm{rectDefect}_Z(A_1(L_0))\le 1/160$; (iv) $(\mu,c)$ is a transfer family in
direction 0 at $A_1(2^{j+1}L_0)$. Conclusion, with $n=2^jL_0$ (half the box side):
$$\sum_{k\ge0}\Big(\tfrac{\mu_{k+1}}{\mu_0}\Big)^{2^jL_0}\le \exp\!\Big(\tfrac1{75}\big(\tfrac{15}{32}\big)^{2^j}\Big)-1 .$$
Genuine inputs: (i) and (iii). Derived inside: `TransferRep` for all boxes (`transferRep_of_family`),
non-negativity of all directional defects, $\mathrm{dirDefect}_0(S_1(n))=2\log\sum\mu^n-\log\sum\mu^{2n}$,
$\mathrm{dirDefect}_0(S_1(n))\le\mathrm{rectDefect}(A_1(n))$ (path decomposition + non-negativity),
the doubling chain $\le\frac1{75}(75\cdot\frac1{160})^{2^j}=\frac1{75}(15/32)^{2^j}$, and
`zperp_le` ($\sum_{k\ge0}(\mu_{k+1}/\mu_0)^\ell\le e^{2\log Z_\ell-\log Z_{2\ell}}-1$). The box at which
the defect is taken is $(n,2n,2n,2n)$ vs. $(2n,2n,2n,2n)$: "half period" = direction-0 length $n$ inside a
box of side $2n$. (iv) only supplies $\mu$; it is tied to $Z$ by the representation.

## 1. `bounded_connected_close`
Data: $r:\mathbb N\to\mathbb R$, $a_{kl}$, $d_k$, $M\in\mathbb R$, $h,t\in\mathbb N$. Hypotheses:
$r_0=1$, $0\le r_k\le1$, $\sum_k r_k^h<\infty$, $t\le h$; $a_{kl}\ge0$, each row summable with
$\sum_l a_{kl}\le M^2$; $|d_k|\le M$ (forces $M\ge0$). With $W=\sum_k r_k^{2h}$:
$$\Big|\Big(\tfrac{\sum_k r_k^{2h-t}\sum_l r_l^t a_{kl}}{W}-\Big(\tfrac{\sum_k r_k^{2h}d_k}{W}\Big)^2\Big)
-\Big(\sum_l r_l^t a_{0l}-d_0^2\Big)\Big|\le 6M^2\sum_{k\ge0} r_{k+1}^h .$$
(Natural subtraction $2h-t$ is honest since $t\le h$.) Constant: with $z=\sum_{k\ge1}r_k^h$,
$w=\sum_{k\ge1}r_k^{2h}\le z$: numerator term $|(g_0+R)/(1+w)-g_0|\le 2M^2z$ ($R\le M^2z$ uses
$r^{2h-t}\le r^h$, i.e. needs $t\le h$; $w g_0\le M^2 z$); mean term $|\bar d-d_0|\le 2Mw\le2Mz$
(`torus_vacuum_close`), $|\bar d+d_0|\le 2M$, so $|\bar d^2-d_0^2|\le4M^2z$. $2+4=6$: **justified**, slightly
loose ($w\le z$ used). Edge: $h=0$ makes $\sum_k r_k^0=\sum 1$ non-summable → hypothesis false (vacuous only there).

## `theoremA_bounded` — conclusion and hypotheses (3.)
Conclusion, with $m_*=\log(32/15)/\ell_0$: $P=0$, and for every $F$: $\nu_F((-\infty,m_*))=0$ and for all
$t\ge0$: $0\le S_F(t)\le e^{-m_*t}S_F(0)$.

| hyp | content | class |
|---|---|---|
| a, ha, ha0 | lattice spacings $a_N>0$, $a_N\to0$ | (b) |
| L0, hL0 | integer base scales $L_0(N,p)\ge1$ | (b) |
| ℓ0, hphys | $a_NL_0(N,p)\le\ell_0$ (forces $\ell_0>0$) | (b) physical-size cap; sets the rate |
| Z, TransferFamily | every $Z_{N,p}$ has transfer-matrix spectral rep. in all 4 directions on all integer boxes | (a) EXTERN-plausible (reflection positivity / positive transfer matrix), not proved here |
| BUV, hBUV | $BUV\ge0$, only enters as $D+BUV<1/160$ | (c) slack (take 0) |
| **R3entry** | $\forall p$, eventually in $N$: $\mathrm{rectDefect}_{Z_{N,p}}(A_1(L_0))+BUV<1/160$ | **(a) the decisive unproved physics input** |
| j, μ, cc, hfam | $\mu_{N,p}$ is a direction-0 transfer family at hypercube side $2^{j+1}L_0$ | (a)/(b) links μ to Z |
| Λ, hΛ, hΛinf | $\Lambda_p\le2^{j(N,p)}$ eventually, $\Lambda_p\to\infty$ (forces $j\to\infty$ in $p$) | (b) |
| am, dg, Mo, ham, hams, hamM, hdg | arbitrary arrays: $a_{kl}\ge0$, row sums $\le Mo^2$, $|d_k|\le Mo$ | (a)-mild: "bounded observable"; identification with matrix elements NOT formalized |
| hdiag | $a_{00}=d_0^2$ | (b) |
| T, hT | $T$ **defined** as the finite-period connected correlator formula (period $2h$, $h=2^jL_0$, $\tau=\lfloor t/a_N\rfloor$) | (b) definition |
| hhalf | $\forall t\ge0$, ev. $p$, ev. $N$: $\lfloor t/a_N\rfloor\le 2^jL_0$ | (b) but constrains volume (6.) |
| row, S, hconvN, hconvp | iterated limits $N\to\infty$ then $p\to\infty$ of $T$ exist | (a) existence of continuum/infinite-volume limit — assumed |
| ν, hint, hOS | $S_F(t)=\int e^{-tx}d\nu_F$, finite $\nu_F$ | (a) OS/spectral representation of the limit — assumed |
| E, ψ, hD | span of $\psi_F$ dense in a complex normed space | (b)/(a) cyclicity interface |
| P, hP | $\|P\psi_F\|^2=\nu_F((-\infty,m_*))$ | (b) interface; P is *any* CLM with this property — no Hamiltonian appears |

**Derived inside (not assumed)** inputs of `continuum_core`:
- `hgap` ($\mu_k\le\mu_0e^{-a_Nm_*}$, $k\ne0$, ev. N): from R3entry + `transferRep_of_family` +
  `spectrum_of_family` + (unseen) `uniform_gap_spectral`, `physical_gap` via `uniform_physical_gap`.
- `hzζ`: from `half_period_thermal` with $\zeta_p=\exp(\frac1{75}(15/32)^{\Lambda_p})-1$; `hζ0`, `hζ` ($\zeta_p\to0$) derived from hΛinf.
- `hV`: definitional (`rfl`), $V(\tau)=\sum_{l\ge0}a_{0,l+1}r_{l+1}^\tau$; `c` := row 0 of `am`; `hcs` from `hams`.
- `hL53`: derived from `bounded_connected_close` (needs hhalf for $t\le h$) + hdiag, with $B_F=6Mo_F^2$;
  the $\sqrt{zB}$ term is pure slack. `hμnn`, `hμ0`, `hm`, `hB` derived.

## 4. Hidden assumptions / satisfiability
- **R3entry carries the mass gap.** Through compiled lemmas alone (no limits) it yields the *lattice*
  gap $\mu_k/\mu_0\le e^{-a_N m_*}$ uniformly in $N$ — i.e. a uniform physical gap $\ge m_*$ at every
  spacing. The smallness of the defect at a box of physical size $\le\ell_0$ is a quantitative
  finite-volume gap/clustering statement in disguise (defect $\approx$ excited-state weight; the code
  itself reads off $(\mu_i/\mu_0)^{2L_0}\le15/32$-type bounds from it in `every_period`). It does not
  state the continuum conclusion, but it assumes its lattice core uniformly as $a\to0$. Nothing proves R3entry for YM here.
- hconvN/hconvp/hOS assume existence and Laplace representation of the limit; hP defines P via ν.
- No contradiction found. **Trivial instance**: $\mu=(1,0,0,\dots)$, $Z=\kappa\cdot\mathrm{vol}$
  (all defects 0), $a_{0l}=0$ for $l\ge1$, $a_{00}=d_0^2$ ⇒ $T\equiv0$, $S\equiv0$, $\nu_F=0$, $P=0$:
  all hypotheses hold and the conclusion is empty. Note: with $\tau=0$, $0^0=1$, $T(0)=\sum_{l\ge1}a_{0l}$,
  so $a_{0l}\ne0$ in this instance would make hOS unsatisfiable (S discontinuous at 0) — junk-value edge.
  Non-trivial satisfiability hinges on whether a real lattice theory meets R3entry uniformly — OFFEN.

## 5. Gap rate
$m_*=\log(32/15)/\ell_0\approx0.758/\ell_0$; $15/32=75/160$ comes from the entry threshold $1/160$ and the
factor 75 in the doubling chain; $\ell_0$ is the physical-size cap from hphys. Path: R3entry ⇒ (unseen
`uniform_gap_spectral`) eigenvalue-ratio bound at scale $\sim L_0$ ⇒ `physical_gap` with $a L_0\le\ell_0$ ⇒
`hgap` ⇒ `vacuum_correlation_bound` $V(\tau)\le e^{-m_*a\tau}V(0)$ ⇒ limits (`floor_mesh_tendsto`,
`iterated_limit_le`) ⇒ $S(t)\le e^{-m_*t}S(0)$ ⇒ `laplace_gap` ⇒ $\nu_F((-\infty,m_*))=0$ ⇒ density ⇒ $P=0$.
(`theoremA_allperiods` gets only $\log(32/15)/(2\ell_0)$.) Exact exponent of `uniform_gap_spectral` not visible.

## 6. hhalf
Respected: used exactly to supply $t\le h$ to `bounded_connected_close`; nothing is claimed outside it
(where $2h-\tau$ would truncate). It constrains volume: for each $t$, eventually
$a_N 2^{j}L_0\ge t-a_N$, so the physical half-side must grow without bound along $p$ (for all $t$);
compatible with hphys only via growth of $2^{j}$ (or $L_0\sim\ell_0/a_N$ with $j_p\to\infty$). Also hΛinf forces $j\to\infty$.

## Refutation attempts (falsification-first)
- "6M² unjustified" — FALSIFIED: 2M²z + 4M²z traced line by line.
- "hL53 / hzζ / hgap / hV assumed in bounded" — FALSIFIED: all four constructed in the proof body.
- "hypotheses contradictory" — FALSIFIED by trivial instance above (which also shows non-vacuity is not automatic).
- "no hypothesis encodes a gap" — FALSIFIED: R3entry (+hphys) alone yields the uniform lattice gap.

VERDICT: Proofs are faithful to their statements (constant 6M², derivations of hgap/hzζ/hL53/hV, hhalf use all
check out); theoremA_bounded is a CONDITIONAL theorem: lattice gap is imported via R3entry, continuum limit and OS
representation via hconvN/hconvp/hOS, and P/ν are abstract interfaces — it is not an unconditional mass-gap proof.
Faithfulness confidence of this read-back: 0.85 (residual: unseen definitions A1, S1, rectDefect, chain_seq,
uniform_gap_spectral, physical_gap, IsTransferSpectrum inferred from use).
