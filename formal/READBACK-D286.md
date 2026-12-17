# READBACK — `theoremA_concrete` (blind, Lean text only)

Scope: TheoremAChain.lean, Continuum.lean, TransferGap.lean. Not seen: WeightedGrover, ResidualCert, D271Budget
(`rectDefect`, `A1`, `F`, `s_geometry`, `rect_step_seq` internals are inferred only from their use). No `sorry`/`axiom`/
`admit`/`native_decide` in the three files (grep); Lean was not run, so "proved" = *as written, unchecked by me*.

## 1. What is concluded, from what
Put $m := \log(32/15)/\ell_0$. **Conclusion:** (i) $P=0$; (ii) for every $F\in\iota$: $\nu_F((-\infty,m))=0$;
(iii) for every $F$ and every real $t\ge0$: $0\le S_F(t)\le e^{-mt}S_F(0)$.

Hypotheses (class: a = external/physical input, b = bookkeeping, c = contains part of the conclusion):
| # | Hypothesis (plain math) | Class |
|---|---|---|
| H1 | $a_N>0$, $a_N\to0$ (lattice spacings) | b |
| H2 | $L_0(N,p)\in\mathbb N_{>0}$, $a_N L_0(N,p)\le \ell_0$ for all $N,p$ (only an *upper* bound) | b |
| H3 `TransferRep` | for all $N,p$, every direction $i$ and every rectangle with positive integer sides, $Z_{N,p}$ has a transfer-spectrum representation: $\exists\,\lambda\ge0$, $\lambda_n\le\lambda_0$, $\lambda_0>0$, summable powers, $Z(R)=\ell c+\log\sum\lambda_n^\ell$, same at the doubled and twice-doubled rectangle | a (reflection-positivity-type input) |
| H4 `R3entry` | $\forall p$, eventually in $N$: $\mathrm{rectDefect}(Z_{N,p},A_1(L_0))+B^{UV}_{N,p}<1/160$, with $B^{UV}\ge0$ | **a with a c-component** (see below) |
| H5 `hspec` | $\forall N,p$: $\mu_{N,p}$ is a transfer spectrum of $Z_{N,p}$ in direction 0 on the hypercube of side $2^{j(N,p)}L_0$, with $\ell(N,p)=2^{j}L_0$ | a |
| H6 | $\Lambda_p\to\infty$ and $\forall p$, eventually in $N$: $\Lambda_p\le 2^{j(N,p)}$ | b |
| H7 | weights $c_{F,N,p}(n)\ge0$, $\sum_n c(n+1)<\infty$; $V_{F,N,p}(\tau)=\sum_{n} c(n+1)(\mu_{n+1}/\mu_0)^\tau$ (**vacuum term $n=0$ excluded**) | b (definition of $V$) |
| H8 `hL53` | $\forall F,t\ge0,p$, eventually in $N$: $\lvert T_F(t,N,p)-V_{F,N,p}(\lfloor t/a_N\rfloor)\rvert\le zB_F+\sqrt{zB_F}$, $z=\sum_n(\mu_{n+1}/\mu_0)^{\ell}$, $B_F\ge0$ | a (model lemma, assumed) |
| H9 | $T_F(t,N,p)\to \mathrm{row}_F(t,p)$ as $N\to\infty$; $\mathrm{row}_F(t,p)\to S_F(t)$ as $p\to\infty$ | a (existence of limits) |
| H10 | $\nu_F$ finite measures on $\mathbb R$, $e^{-tx}$ integrable for $t\ge0$, $S_F(t)=\int e^{-tx}\,d\nu_F$ | a (OS/Laplace identification) |
| H11 | $E$ complex normed space, $\psi:\iota\to E$ with dense span; $P:E\to E$ continuous linear with $\lVert P\psi_F\rVert^2=\nu_F((-\infty,m))$ | a; **P is otherwise arbitrary** |

**Adversarial (c) check.** No hypothesis states the final mass gap, clustering of $S$, or $\nu_F((-\infty,m))=0$ directly.
But H4 is not neutral: by `purity_readout`/`zperp_le` (proved here), for any transfer spectrum $\lambda$ on $A_1(L_0)$,
$\sum_n(\lambda_{n+1}/\lambda_0)^{L_0}\le e^{D}-1$ with $D$ the direction-0 defect $\le$ rectDefect. So H4 already *is* a
quantitative finite-volume transfer-gap statement at the single scale $L_0$ (box of physical side $\le\ell_0$), uniform
in $N$ eventually: $(\lambda_1/\lambda_0)^{L_0}\le e^{1/160}-1$. The theorem's own work is propagating this to boxes
$2^jL_0$ (via `chain_seq`, using H3) and through the two limits. Verdict on (c): **partial circularity — a one-scale,
finite-volume gap is assumed; the infinite-volume/continuum gap is derived from it.** H11 carries the "spectral" meaning
of $P$ entirely by assumption.

## 2. Origin of the rate $\log(32/15)/\ell_0$
Derived, not assumed. Chain: H4 $\Rightarrow$ rectDefect at $A_1(L_0)\le 1/160$ $\Rightarrow$ (`chain_seq`, H3)
$75\,D_j\le(75D_0)^{2^j}\le(15/32)^{2^j}$ since $75\cdot\frac1{160}=\frac{15}{32}$ $\Rightarrow$ (`purity_readout` on H5,
$e^x-1\le 75x$ step) $(\mu_k/\mu_0)^{2^jL_0}\le(15/32)^{2^j}$ $\Rightarrow$ (`root_le`) $(\mu_k/\mu_0)^{L_0}\le 15/32$
$\Rightarrow$ (`ratio_exp`, H2) $\mu_k\le\mu_0\,e^{-a_N m}$ for all $k\ne0$. So $32/15$ is the reciprocal of
$75\times$ the entry threshold, and $\ell_0$ enters only through $a_NL_0\le\ell_0$. Holds for each $(N,p)$ where H4 holds.
Then `vacuum_correlation_bound`: $0\le V(\tau)\le e^{-m a_N\tau}V(0)$; with H8 and $z\le(15/32)^{\Lambda_p}\to0$
(`thermal_suppression`, `thermal_vanishes`) the error $\eta_p\to0$; limits give (iii); `laplace_gap` gives (ii);
density gives (i).

## 3. Order of limits
$N\to\infty$ first at fixed $p$ (H9a), then $p\to\infty$ (H9b) — iterated, via `iterated_limit_le/_nonneg`.
No joint or uniform-in-$(N,p)$ bound is assumed or proved; all thresholds ($N_0$ in H4, H6, H8) may depend on $p$
(and on $F,t$ in H8). The gap rate $a_N m$ itself is uniform (same $m$ for all $N,p$) wherever H4 holds.
Caveat: nothing forces the physical box $2^ja_NL_0$ to grow; only $2^j\ge\Lambda_p\to\infty$ in units of $L_0$, and
$a_NL_0$ has no lower bound.

## 4. Satisfiability / vacuity
Jointly satisfiable by a trivial model: $\iota=\mathrm{Unit}$, $a_N=1/(N+1)$, $L_0=1$, $\ell_0=1$, $Z\equiv0$,
$\mu=\delta_0$ (the witness in `hypotheses_satisfiable`), $j(N,p)=p$, $\Lambda_p=p$, $B^{UV}=0$, $c\equiv0$, $T\equiv0$,
$\mathrm{row}=S\equiv0$, $\nu_F=0$, $E=\mathbb C$, $\psi=1$, $P=0$. Conclusion then trivial.
Degenerate routes making the conclusion empty: $\nu_F=0$ (forced whenever $c\equiv0$, since then $S\equiv0$);
$\iota$ empty (then density forces $E=\{0\}$, $P=0$ automatically); $E=\{0\}$. Also $\ell_0$ may be taken
arbitrarily large, making $m$ arbitrarily small. **Consequence:** the statement is non-vacuous but its strength rests
entirely on exhibiting a non-degenerate model meeting H3–H11 (true Yang–Mills data); the Lean text contains none.

## 5. Quantifier traps
- Gap on $\mu_{N,p}$: proved only for $(N,p)$ with H4, i.e. eventually in $N$ for each $p$; fine for the limit statements.
- Lattice times: finite-$N$ bounds are at $\tau=\lfloor t/a_N\rfloor$; the conclusion holds for **all real** $t\ge0$
  (via `floor_mesh_tendsto`, $a_N\lfloor t/a_N\rfloor\to t$).
- $\mu$ is any sequence matching three power sums of $Z$ (not unique); the gap is about the chosen $\mu$, which is
  the same $\mu$ used in $V$ and H8.
- **$P=0$ vs a spectral gap.** $(-\infty,m)$ contains $0$. If $\nu_F$ were spectral measures of a Hamiltonian $H$ for
  $\psi_F$, a vacuum component would put mass at $0$; the conclusion forbids that. So $P=0$ means "no spectrum below
  $m$ at all on $\overline{\mathrm{span}}\,\psi=E$", which is a gap statement only if $E$ is the vacuum-orthogonal
  sector and $\psi_F$ are truncated (consistent with H7 dropping $n=0$, but nowhere stated). $P$ is not tied to any $H$;
  $P=0$ follows from H11 + (ii) by pure linear algebra. With only H11, "$P=0$" encodes $\nu_F((-\infty,m))=0$ for all
  $F$, nothing more.

## 6. Verdict
Status: **BEDINGT** (theorem under named hypotheses; Lean-proof as written, not re-checked by running Lean). Not a
proof of a Yang–Mills mass gap: (a) inputs H3, H5, H8–H11 are unproved model properties; H4 contains a one-scale
finite-volume gap; satisfiable only trivially within the given text. The rate is genuinely derived from H4's threshold.
Refuter class: *research* (sound conditional reduction, not *confirmed* for the physical claim).
Confidence 0.85 in this read-back: residual = unseen definitions of `rectDefect`/`A1`/`F` (WeightedGrover) and the
unrun Lean check; a different `rectDefect` could change the H4-circularity reading (~0.10) or the proofs might fail (~0.05).
