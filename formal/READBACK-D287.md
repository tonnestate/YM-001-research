# READBACK 287: blind read of Continuum.lean (AllPeriods) and TheoremAChain.lean (theoremA_*)

Sources: only the two .lean files and mission_auditor.md. Lean was not run. TransferGap/WeightedGrover are not provided, so these are unseen:
`rectDefect, dirDefect, A1..A4, doubleA, dbl, side, PosNatRect, TransferRep, IsTransferSpectrum, chain_seq,
spectral_defect, purity_readout, root_le, physical_gap`. Status labels: **[Lean]** means the file contains a proof term (not checked by me; `#print axioms` output not seen).
**[Hyp]** means it is a hypothesis of the theorem. **[Inferred]** means I read it off the usage.

## Definitions (plain mathematics)
- $R=(a,b,c,d)$ is a 4-box with real sides. $\mathrm{setSide}_i(R,\ell)$ replaces side $i$ by $\ell$. $\mathrm{vol}(R)=abcd$. $\mathrm{cross}_i(R)$ is the product of the other three sides, so $\mathrm{vol}(\mathrm{setSide}_i(R,\ell))=\ell\,\mathrm{cross}_i(R)$ [Lean].
- $\mathrm{IsTransferFamily}(Z,i,R,\mu,c)$ holds when $\mu_n\ge0$, $\mu_n\le\mu_0$, $\mu_0>0$, and for **every** integer $\ell\ge1$: $\sum_n\mu_n^\ell<\infty$ and
  $$Z(\mathrm{setSide}_i(R,\ell))=\ell c+\log\textstyle\sum_n\mu_n^\ell .$$
- $\mathrm{TransferFamily}(Z)$: for every direction $i$ and every box $R$ with positive integer sides, some $(\mu,c)$ satisfies the above. One fixed spectrum per (direction, cross-section) works for all lengths.
- $\mathrm{dens}(a,b,c,d)=Z(a,b,c,d)/(abcd)$. $A1(m)=(m,m,m,m)$ and $\mathrm{doubleA}(A1(n))=(2n,n,n,n)$ [Inferred from `q1`, `hdn2`, `dens_double`].

## Lemmas [Lean]
- `lognorm_step/mono`: $\frac1{\ell'}\log\sum\mu^{\ell'}\le\frac1\ell\log\sum\mu^\ell$ for $\ell'\ge\ell\ge1$. This is monotonicity of $\ell^p$ norms, which is true.
- `density_mono_side` and `box_mono`: on integer boxes, $\mathrm{dens}$ is non-increasing in each side. This follows from TransferFamily alone.
- `transferRep_of_family`: TransferFamily implies $\forall i,R$ with positive integer sides, $\mathrm{TransferRep}(Z,i,R)$. The witness only uses lengths $\ell,2\ell,4\ell$ with $\ell=$ side $i$, so TransferRep looks like a three-length representation.
- `dens_double`: $\mathrm{dens}(m^4)-\mathrm{dens}((2m)^4)=\mathrm{rectDefect}(A1(m))/(16m^4)$. So $\mathrm{rectDefect}(A1 m)=16Z(m^4)-Z((2m)^4)$ [Inferred].

## Q1. every_period
**Assertion [Lean].** Assume:
- TransferFamily$(Z)$;
- $L_0\ge1$ and $\mathrm{rectDefect}(Z,A1(L_0))\le 1/160$ (a single-scale smallness);
- $n\ge L_0$;
- $(\mu,c)$ a transfer family for direction 0 on the hypercube $n^4$.

Then there is $k$ with $2^kL_0\le n\le 2^{k+1}L_0$ such that:
$$\forall i\neq0:\ (\mu_i/\mu_0)^{2L_0}\le\tfrac{15}{32},\qquad \sum_{i\ge1}(\mu_i/\mu_0)^n\le(\tfrac{15}{32})^{2^k}.$$
The first bound is a uniform transfer-matrix gap. In particular it excludes ground-state degeneracy, and that is derived, not assumed. The constant is $15/32=75\cdot\frac1{160}$.

**Strength.** TransferFamily ⟹ TransferRep (proved). The converse is not visible, since TransferRep only covers 3 lengths. So TransferFamily is **at least as strong, almost certainly strictly stronger** [Inferred, conf 0.8; TransferGap.lean unseen].

**Smuggling?** No gap and no smallness. $\mu_1=\mu_0$ is allowed, and $c$ is free. The ratios $\mu_i/\mu_0$ are fixed by $Z$, since the power sums for all $\ell$ determine the nonzero spectrum up to scale. What it does encode:
- a positive (non-negative), trace-class-for-all-$\ell\ge1$ transfer operator per cross-section;
- valid for all four directions and **all** integer boxes, including $\ell=1$.

This is a faithful formal rendering of "the transfer matrix in direction $i$ depends only on the cross-section, for all lengths", plus positivity (reflection positivity) and summability. Smallness enters only via `R3entry`.

## Q2. theoremA_allperiods: constraints on n
There is **no dyadic constraint**: $n$ need not equal $2^jL_0$. Compare theoremA_concrete, where the torus side is literally $2^{j}L_0$ and $\Lambda_p\le 2^{j}$. The remaining constraints [Hyp] are:
- $\forall p$, eventually in $N$: $L_0(N,p)\le n(N,p)$;
- $\forall p$, eventually in $N$: $\Lambda_p\le n/(2L_0)$, with $\Lambda_p\to\infty$;
- IsTransferFamily for direction 0 on $n^4$, required for **all** $N,p$ (not only eventually).

The torus is always the symmetric hypercube $n^4$ with time in direction 0. "All periods" means all cubic sizes $n\ge L_0$, not asymmetric $T\times L^3$ tori.

**Rate.** $m=\log(32/15)/(2\ell_0)$, half the rate in theoremA_concrete, which is $\log(32/15)/\ell_0$. The factor 2 comes from bracketing $2^kL_0\le n\le2^{k+1}L_0$. The purity readout at length $n$ is only converted to length $2^{k+1}L_0=2^k\cdot(2L_0)$, which gives $(\mu_i/\mu_0)^{2L_0}\le15/32$. `physical_gap` is then applied with $(2L_0,2\ell_0)$ using $a\cdot 2L_0\le2\ell_0$.

## Q3. continuum_core
Both top theorems end with `exact Continuum.continuum_core ...` [Lean].

Lattice inputs to continuum_core:
- `hgap`: $\mu_k\le\mu_0e^{-a_N m}$ eventually in $N$;
- `hzζ`: thermal sum $\le\zeta_p$, with $\zeta_p\ge0$ and $\zeta_p\to0$.

All of these are **discharged in both top theorems**:
- *concrete*: `hgap` via `uniform_physical_gap` (from TransferRep and R3entry). `hzζ` and `hζ` via `thermal_vanishes` and `thermal_suppression`.
- *allperiods*: `hgap` via `every_period` and `physical_gap`. `hzζ` via `every_period` with $\Lambda_p\le n/(2L_0)\le2^k$. `hζ` via $(15/32)^{\Lambda_p}\to0$. $\zeta_p\ge0$ via rpow_pos.

The remaining continuum-side hypotheses [Hyp], identical in both top theorems:
- `hL53`: $|T_{F,t,N,p}-V_{F,N,p}(\lfloor t/a_N\rfloor)|\le zB+\sqrt{zB}$, where $B_F(t)$ is uniform in $N,p$, and $V=\sum_{n\ge1}c_{n+1}(\mu_{n+1}/\mu_0)^\tau$ with $c\ge0$ summable;
- `hconvN`, `hconvp`: the iterated limit $T\to\mathrm{row}\to S$ exists (first $N\to\infty$ at fixed $p$, then $p\to\infty$);
- `hOS`: $S_F(t)=\int e^{-tx}d\nu_F$ with $\nu_F$ finite, and `hint`;
- `hD`, `hP`: $\{\psi_F\}$ has dense span and $\|P\psi_F\|^2=\nu_F((-\infty,m))$.

None of these states a gap of the limit or a clustering bound on $S$. Both the decay $S(t)\le e^{-mt}S(0)$ and $\nu(-\infty,m)=0$ are **conclusions** [Lean]. However, existence of the continuum limit, its spectral (OS) representation, and the uniform lattice-to-spectral estimate `hL53` are all **assumed**, not constructed.

## Q4. Vacuity, quantifier traps, surprises
- **Trivial model.** The hypotheses are jointly satisfiable trivially: $c=0$, $T=\mathrm{row}=S=0$, $\nu=0$, $P=0$. They are therefore not contradictory, but the conclusion is then empty. All physical content rests on whether the assumed $T,S,\nu,P$ are the Yang–Mills ones; the Lean text cannot certify that.
- **Empty index.** If $\iota=\emptyset$, `hD` forces $E=\{0\}$, which is harmless.
- **`hL53` is the strongest unproved bridge.** The constant $B_F(t)$ must be uniform in the continuum and volume limits.
- **Real vs lattice time.** Real $t\ge0$ is mapped to lattice time $\lfloor t/a_N\rfloor$. `floor_mesh_tendsto` handles this correctly.
- **Order of limits.** All lattice statements hold for "each $p$, eventually in $N$", and the limit order is $N$ first, then $p$. This is consistent throughout.
- **Physical volume is not forced to grow.** `hphys` only gives an upper bound $a_NL_0\le\ell_0$. Nothing bounds $a_NL_0$ from below, so the physical torus side $a_Nn$ need not tend to infinity, and for fixed $p$ it may even tend to 0. "Large volume" holds only in units of $L_0$, through $n/L_0\ge2\Lambda_p$.
- **Unused slack.** `BUV` is only weakened away: $\mathrm{rectDefect}+\mathrm{BUV}<1/160$ with $\mathrm{BUV}\ge0$.
- **$\ell_0>0$** is derived from $N=0,p=0$, which is fine.
- **Proof check (manual).** The arithmetic in `every_period` checks out: $d\le 2D_k+D_{k+1}/8\le\frac{17}{600}q^{2^k}$, and $\frac{d}{1-d}\le q^{2^k}$.

## Q5. Verdict
- **Lattice to gap, all periods.** Proved in Lean, conditional on TransferFamily, single-scale smallness `R3entry`, and the unseen TransferGap lemmas (`chain_seq`, `purity_readout`, `physical_gap`). The new material removes the dyadic restriction at the cost of the rate dropping to $\log(32/15)/(2\ell_0)$. TransferFamily is a plausible encoding of cross-section-only transfer matrices and smuggles in no gap or smallness.
- **Continuum.** The statement is CONDITIONAL. The limit theory's existence, OS/spectral representation, and the uniform `hL53` estimate are hypotheses. The gap and clustering are not assumed. Nothing ties the physical volume to infinity.

Read-back faithfulness: confidence **0.80**. The residual is the unseen definitions in TransferGap/WeightedGrover and the fact that Lean/axioms were not run. Claim "the top theorems do not assume their conclusion": **0.85**. Claim "this alone establishes a Yang–Mills mass gap": **FALSIFIED as stated** (bridge hypotheses assumed), conf 0.9.
