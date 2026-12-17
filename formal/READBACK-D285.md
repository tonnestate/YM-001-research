# Read-back: TransferGap / TheoremAChain (blind, files in readback3/ only)

Notation from WeightedGrover (expanded). A *box* $R=(R_a,R_b,R_c,R_d)\in\mathbb R^4$ (real fields).
$\mathrm{dbl}_i R$ doubles coordinate $i\in\{0,1,2,3\}$ (= $a,b,c,d$); $\mathrm{dblAll}$ doubles all four.
For $Z:\mathbb R^4\to\mathbb R$: $\delta_i(Z,R)=2Z(R)-Z(\mathrm{dbl}_iR)$, $\Delta(Z,R)=16Z(R)-Z(\mathrm{dblAll}\,R)$.
$A_1(n)=(n,n,n,n)$, $A_2(n)=(2n,n,n,n)$, $A_3(n)=(2n,2n,n,n)$, $A_4(n)=(2n,2n,2n,n)$;
$S_1(n)=(n,2n,2n,2n)$, $S_2(n)=(4n,n,2n,2n)$, $S_3(n)=(4n,4n,n,2n)$, $S_4(n)=(4n,4n,4n,n)$.
$x_k^{\rm at}(n)=\delta_{k-1}(Z,A_k(n))$, $x_k^{\rm next}(n)=\delta_{k-1}(Z,\mathrm{dblAll}\,A_k(n))$.
$F(s)=-\log\!\big(1-(e^s-1)^2/2\big)$ (Mathlib $\log$: $\log 0=0$, $\log(-y)=\log y$; junk for nonpositive arguments).

## TransferGap

**satz25_finset.** For every finite $s\subset\mathbb N$ and every $a:\mathbb N\to\mathbb R$ with $a_n\ge0$ for all $n$:
$\sum_s a_n^2\le(\sum_s a_n)^2$ and $2\big((\sum_s a_n^2)^2-\sum_s a_n^4\big)\le\big((\sum_s a_n)^2-\sum_s a_n^2\big)^2$. ($s=\emptyset$ included.)

**satz25_tsum.** For $a\ge0$ with $\sum a_n$, $\sum a_n^2$, $\sum a_n^4$ all summable (infinite sums):
$$2\Big(\big(\textstyle\sum a_n^2\big)^2-\sum a_n^4\Big)\le\Big(\big(\sum a_n\big)^2-\sum a_n^2\Big)^2 .$$
Proof: the finite inequality holds for each partial sum over $\{0,\dots,N-1\}$; the difference of the two sides converges (products/differences of convergent sequences) to the infinite-sum difference, and a limit of nonnegative terms is nonnegative. Argument is sound; all three summabilities are assumed.

**F_dom.** For real $d$ with $0\le d\le 3/50$: $1-(e^d-1)^2/2>0$.

**one_direction_step.** For reals $S_1,S_2,S_4>0$ with $2(S_2^2-S_4)\le(S_1^2-S_2)^2$ and $1-(e^{2\log S_1-\log S_2}-1)^2/2>0$:
$2\log S_2-\log S_4\le F(2\log S_1-\log S_2)$.

**side** $(i,R)$ = the $i$-th coordinate of $R$ (index 3 also for any value $\ge3$, irrelevant for $i<4$). **dbl** $(i,R)=\mathrm{dbl}_iR$.

**IsTransferSpectrum$(Z,i,R,\mu,\ell,c)$** ($\mu:\mathbb N\to\mathbb R$, $\ell\in\mathbb N$, $c\in\mathbb R$) is the conjunction:
1. $\ell = \mathrm{side}_i(R)$ (as reals);
2. $\mu_n\ge0$ and $\mu_n\le\mu_0$ for all $n$, and $\mu_0>0$;
3. $\sum_n\mu_n^{\ell}$, $\sum_n\mu_n^{2\ell}$, $\sum_n\mu_n^{4\ell}$ summable;
4. $Z(R)=\ell c+\log\sum\mu_n^{\ell}$, $\ Z(\mathrm{dbl}_iR)=2\ell c+\log\sum\mu_n^{2\ell}$, $\ Z(\mathrm{dbl}_i\mathrm{dbl}_iR)=4\ell c+\log\sum\mu_n^{4\ell}$.

The **same** $\mu,c$ serve the three boxes $R,\mathrm{dbl}_iR,\mathrm{dbl}_i^2R$. $\mu$ is not required to be decreasing beyond $\mu_n\le\mu_0$; repeated values (multiplicity) allowed.

**TransferRep$(Z,i,R)$**: there exist $\mu,\ell,c$ with IsTransferSpectrum$(Z,i,R,\mu,\ell,c)$. Nothing relates the witnesses for different $R$ or different $i$; they may be arbitrary per pair $(i,R)$. The only coupling across boxes is through the single function $Z$ (e.g. $Z(\mathrm{dbl}_iR)$ is constrained both by the rep at $(i,R)$ and at $(i,\mathrm{dbl}_iR)$, and by reps in other directions).

**PosNatRect$(R)$**: there are natural numbers $a,b,c,d\ge1$ with $R=(a,b,c,d)$.

**spectral_defect.** For all $Z,i,R$ with TransferRep$(Z,i,R)$:
$0\le\delta_i(Z,R)$, and if $\delta_i(Z,R)\le3/50$ then $\delta_i(Z,\mathrm{dbl}_iR)\le F(\delta_i(Z,R))$.
(No PosNatRect needed; the clause $\ell=\mathrm{side}_i R$ and $\mu_n\le\mu_0$ are not used.)

**rect_step_seq.** For $Z$, natural $m>0$, assuming (hTR) TransferRep$(Z,i,R)$ for **every** $i$ and **every** PosNatRect $R$, and (hD) $\Delta(Z,A_1(m))\le1/160$; with $n=m$:
$$\begin{aligned}x_1^{\rm next}&\le F(8x_1^{\rm at}+4x_2^{\rm at}+2x_3^{\rm at}+x_4^{\rm at}),\quad x_2^{\rm next}\le F(8x_2^{\rm at}+4x_3^{\rm at}+2x_4^{\rm at}+x_1^{\rm next}),\\ x_3^{\rm next}&\le F(8x_3^{\rm at}+4x_4^{\rm at}+2x_1^{\rm next}+x_2^{\rm next}),\quad x_4^{\rm next}\le F(8x_4^{\rm at}+4x_1^{\rm next}+2x_2^{\rm next}+x_3^{\rm next}),\end{aligned}$$
and all eight $x_k^{\rm at}(m),x_k^{\rm next}(m)\ge0$. Smallness ($\le3/50$) of $\delta_{k-1}(Z,S_k(m))$ and of $\Delta(Z,A_2),\Delta(Z,A_3),\Delta(Z,A_4)$ is **derived** sequentially inside the proof ($x_1^{\rm next}\le D/200$, $\Delta(A_2)\le2.01D$, $x_2^{\rm next}\le D/50$, $\Delta(A_3)\le4.03D$, $x_3^{\rm next}\le D/10$, $\Delta(A_4)\le8.17D$, $D=\Delta(A_1)\le1/160$), not assumed.

**chain_seq.** For $Z$, natural $L_0>0$, hTR as above, and $\Delta(Z,A_1(L_0))\le1/160$: for every $j\in\mathbb N$, with $D_j=\Delta(Z,A_1(2^jL_0))$:
$0\le D_j$, $D_j\le1/160$, and $75D_j\le(75D_0)^{2^j}$.

**uniform_gap_spectral.** For $Z$, $L_0>0$, hTR, $\Delta(Z,A_1(L_0))\le1/160$, any $j$, and **any** $\mu,\ell,c$ with IsTransferSpectrum$(Z,0,A_1(2^jL_0),\mu,\ell,c)$ (so $\ell=2^jL_0$ forced), and any $k\ne0$:
$$(\mu_k/\mu_0)^{L_0}\le 15/32 .$$
Chain used: $(\mu_k/\mu_0)^{2^jL_0}\le e^{\delta_0}-1\le75\,\delta_0(A_1)\le75D_j\le(75D_0)^{2^j}\le(15/32)^{2^j}$, then a $2^j$-th root.

**hypotheses_satisfiable.** For the constant function $Z\equiv0$: TransferRep$(0,i,R)$ for all $i$ and all PosNatRect $R$, and $\Delta(0,A_1(1))\le1/160$. Witness: $\mu=(1,0,0,\dots)$, $c=0$.

## TheoremAChain

**uniform_physical_gap.** For any type $\Theta$, functions $a:\Theta\to\mathbb R$, $L_0:\Theta\to\mathbb N$, real $\ell_0$, $Z:\Theta\to(\text{boxes}\to\mathbb R)$, $B:\Theta\to\mathbb R$, assuming for every $\theta$:
$a_\theta>0$; $L_0(\theta)>0$; $a_\theta L_0(\theta)\le\ell_0$; TransferRep$(Z_\theta,i,R)$ for all $i$ and all PosNatRect $R$; $B_\theta\ge0$; $\Delta(Z_\theta,A_1(L_0(\theta)))+B_\theta<1/160$.
Conclusion: for every $\theta$, $j$, every $\mu,\ell,c$ with IsTransferSpectrum$(Z_\theta,0,A_1(2^jL_0(\theta)),\mu,\ell,c)$, every $k\ne0$:
$$\mu_k\le\mu_0\,\exp\!\Big(-a_\theta\,\frac{\log(32/15)}{\ell_0}\Big).$$
($\ell_0>0$ is implied.) $B_\theta$ enters only by weakening the entry bound; nothing else is said about it.

**theoremA_conditional.** For an **arbitrary proposition** TheoremA, the same data and hypotheses as above, plus a hypothesis "Continuum": (the conclusion of uniform_physical_gap) $\Rightarrow$ TheoremA. Conclusion: TheoremA. This is modus ponens; TheoremA has no content in the file, all of it lies in the Continuum hypothesis.

## Answers

**(1)** Remaining hypotheses: $a_\theta>0$, $L_0(\theta)>0$, $a_\theta L_0(\theta)\le\ell_0$, TransferRep on all PosNatRect boxes in all 4 directions, $B_\theta\ge0$, entry bound $\Delta(Z_\theta,A_1(L_0))+B_\theta<1/160$; for theoremA_conditional additionally Continuum. No hypothesis states a Grover step $x'\le F(\dots)$, no $\le3/50$ smallness on any box, no gap criterion. These are derived (spectral_defect via satz25_tsum + one_direction_step; smallness sequentially in rect_step_seq; gap via purity readout). Caveat: Continuum/TheoremA is an opaque implication.

**(2)** TransferRep is invoked (in rect_step_seq/chain_seq/uniform_gap_spectral) at $n=2^jL_0$ on: $A_1..A_4(n)$ (dir $0..3$ resp.); $A_1$ dir 1, $\mathrm{dbl}_bA_1$ dir 2, $\mathrm{dbl}_c\mathrm{dbl}_bA_1$ dir 3; $A_2$ dir 0, $\mathrm{dbl}_aA_2$ dir 2, $\mathrm{dbl}_c\mathrm{dbl}_aA_2$ dir 3; analogous for $A_3,A_4$; $S_1..S_4(n)$ (dir $0..3$); and $\mathrm{dbl}_{k}S_k(n)$ (dir $k$). All are PosNatRect. For PosNatRect $R$, $\mathrm{side}_i R$ is a positive natural, so the clause $\ell=\mathrm{side}_iR$ always has exactly one solution $\ell$; no type clash. Not vacuous: $Z\equiv0$ works (hypotheses_satisfiable), and (my own check, not formalized) e.g. $Z(R)=\log(1+q^{R_aR_bR_cR_d})$, $0<q<1$, satisfies TransferRep with $\mu=(1,q^{P},0,\dots)$, $P$=product of the other three sides, $c=0$, has nonzero defects, and meets the entry bound for small $q$. hypotheses_satisfiable establishes hTR and $h_0$ of uniform_gap_spectral jointly (with $L_0=1$), but only for the degenerate $Z\equiv0$ (all defects $0$, $\mu_k=0$ for $k\ne0$, conclusion trivial); hspec is then satisfiable too. It does not address the extra hypotheses of uniform_physical_gap (trivially satisfiable with $a=L_0=\ell_0=1$, $B=0$, but not stated) and exhibits no example with nontrivial spectrum.

**(3)** One function $Z$ (per $\theta$) for all directions and boxes. What may vary freely per $(i,R)$ is the witness $(\mu,c)$. Nothing ties $Z$ to any Wilson action; $Z$ is an arbitrary real function on $\mathbb R^4$.

**(4)** In IsTransferSpectrum, $\ell$ is tied ($=\mathrm{side}_iR$); $\mu$ (subject to $0\le\mu_n\le\mu_0$, $\mu_0>0$, summabilities) and $c$ are free. Yes, one $\mu$ and one $c$ for the three boxes $R,\mathrm{dbl}_iR,\mathrm{dbl}_i^2R$. Representations for different $R$ or $i$ are not related except through $Z$'s values on shared boxes.

**(5)** The conclusion is universal over every $(\mu,\ell,c)$ representing $Z_\theta$ in direction 0 at $A_1(2^jL_0(\theta))$ (any such representation, not one fixed in advance). It is not vacuous under the hypotheses: TransferRep at that PosNatRect box guarantees at least one such $\mu$. As a side effect it implies $\mu_k<\mu_0$ for all $k\ne0$ (a repeated top value is excluded by the hypotheses).

**(6)** satz25_tsum limit argument is correct (requires $\sum a_n$ summable, assumed via IsTransferSpectrum). rect_step_seq: each smallness check feeding st/F_mono_small/f_le is derived from $D\le1/160$ with the stated constants; the $F$-bounds are rewritten via the exact geometric identities s_geometry; next-scale quantities equal at-scale quantities at $2n$ definitionally (next_eq_at). Nothing suspicious found in the arithmetic. Points to note: (a) hTR assumes representations on all PosNatRect boxes of all sizes and aspect ratios (stronger than the finitely many per scale actually used); (b) $\mu$ is unrestricted per box (no claim it comes from one transfer matrix); (c) theoremA_conditional's TheoremA is an arbitrary Prop discharged by an assumed implication; (d) $B_\theta$ is otherwise uninterpreted; (e) the gap is per lattice spacing $a_\theta$ with uniform $\ell_0$; no limit $a\to0$ is taken.
