# Read-back: TransferGap + TheoremAChain (blind)

Sources read: `TransferGap.lean`, `TheoremAChain.lean`, `rect_defs.lean`, `mission_auditor.md`. The statement of `WeightedGrover.chain` is **not** in these files; I only see how it is used (it returns two facts `hdom`, `hit` at index $j$). I did not run Lean.

Definitions used (from `rect_defs.lean`): a $\mathrm{Rect}$ is a 4-tuple $(a,b,c,d)\in\mathbb R^4$. $A_1(n)=(n,n,n,n)$, $\mathrm{doubleA}(a,b,c,d)=(2a,b,c,d)$. For $Z:\mathrm{Rect}\to\mathbb R$: $x_1^{\mathrm{at}}(Z,n)=2Z(n,n,n,n)-Z(2n,n,n,n)$. $F(s)=-\log\bigl(1-(e^s-1)^2/2\bigr)$ (with Lean's junk convention $\log x=\log|x|$, $\log 0=0$, when the argument is $\le 0$). $w_D(x_1,x_2,x_3,x_4)(j)=8x_1(j)+4x_2(j)+2x_3(j)+x_4(j)$.

## TransferGap.purity_readout
For every sequence $\lambda:\mathbb N\to\mathbb R$, every $\ell,k\in\mathbb N$ with $k\ne 0$, if $\lambda_n\ge 0$ and $\lambda_n\le\lambda_0$ for all $n$, $\lambda_0>0$, and $\sum_n\lambda_n^{\ell}$, $\sum_n\lambda_n^{2\ell}$ are summable (write $S_1,S_2$ for the sums), then
$$(\lambda_k/\lambda_0)^{\ell}\le \exp(2\log S_1-\log S_2)-1 \;(=S_1^2/S_2-1).$$
Edge: $\ell=0$ makes $\sum 1$ non-summable, so the hypotheses are unsatisfiable (vacuous). If $\lambda_k=\lambda_0$ for some $k\neq0$ the bound still holds (RHS $\ge 1$ then).

## TransferGap.root_le
For reals $r,q\ge 0$ and naturals $L_0,N$ with $N\ne 0$: $r^{N L_0}\le q^N \Rightarrow r^{L_0}\le q$.

## TransferGap.defect_of_transfer
For any $Z:\mathrm{Rect}\to\mathbb R$ and reals $n,c,S_1,S_2$: if $Z(n,n,n,n)=nc+\log S_1$ and $Z(2n,n,n,n)=2nc+\log S_2$, then $x_1^{\mathrm{at}}(Z,n)=2\log S_1-\log S_2$. (Pure algebra; $c$ cancels; no positivity of $S_i$ needed.)

## TransferGap.dyadic_transfer_gap
Data: four sequences $x_1,\dots,x_4:\mathbb N\to\mathbb R$, $L_0\in\mathbb N$, a doubly indexed $\lambda_{j,n}$. Hypotheses:
- $x_i(j)\ge0$ for all $i,j$;
- (Grover steps, all $j$) $x_1(j{+}1)\le F(8x_1(j)+4x_2(j)+2x_3(j)+x_4(j))$, $x_2(j{+}1)\le F(8x_2(j)+4x_3(j)+2x_4(j)+x_1(j{+}1))$, $x_3(j{+}1)\le F(8x_3(j)+4x_4(j)+2x_1(j{+}1)+x_2(j{+}1))$, $x_4(j{+}1)\le F(8x_4(j)+4x_1(j{+}1)+2x_2(j{+}1)+x_3(j{+}1))$;
- $w_D(0)\le 1/160$ (non-strict);
- for all $j,n$: $\lambda_{j,n}\ge0$, $\lambda_{j,n}\le\lambda_{j,0}$, $\lambda_{j,0}>0$; $\sum_n\lambda_{j,n}^{2^jL_0}$ and $\sum_n\lambda_{j,n}^{2\cdot2^jL_0}$ summable;
- for all $j$: $x_1(j)=2\log\sum_n\lambda_{j,n}^{2^jL_0}-\log\sum_n\lambda_{j,n}^{2\cdot 2^jL_0}$.

Conclusion: for all $j$ and all $k\ne0$, $(\lambda_{j,k}/\lambda_{j,0})^{L_0}\le 15/32$.
Note the exponent is $L_0$, not $2^jL_0$: the bound per unit of $L_0$ is the same at every $j$ (no improvement with $j$). $L_0=0$ makes summability fail (vacuous). $x_2,x_3,x_4$ are tied to $\lambda$ only through the Grover inequalities. Proof route: $r^{2^jL_0}\le e^{x_1(j)}-1\le 75x_1(j)\le(75w_D(0))^{2^j}\le(15/32)^{2^j}$, the third step taken from `chain` (unseen).

## TransferGap.ratio_exp
For $r\ge0$, $L_0\in\mathbb N$, $L_0>0$: $r^{L_0}\le 15/32\Rightarrow r\le\exp\bigl(-\log(32/15)/L_0\bigr)$.

## TransferGap.physical_gap
For reals $r,a,\ell_0$ and $L_0\in\mathbb N$ with $L_0>0$, $a>0$, $aL_0\le\ell_0$, $r\ge0$, $r^{L_0}\le15/32$: $r\le\exp\bigl(-a\log(32/15)/\ell_0\bigr)$. (Forces $\ell_0>0$.)

## TheoremAChain.uniform_physical_gap
Data: an arbitrary type $\Theta$ (possibly empty); $a:\Theta\to\mathbb R$; $L_0:\Theta\to\mathbb N$; a single real $\ell_0$; $x_1..x_4:\Theta\to\mathbb N\to\mathbb R$; $B_{UV}:\Theta\to\mathbb R$; $Z:\Theta\to(\mathrm{Rect}\to\mathbb R)$; $\lambda:\Theta\to\mathbb N\to\mathbb N\to\mathbb R$; $c:\Theta\to\mathbb N\to\mathbb R$. Hypotheses, for every $\theta$ (and every $j,n$ where indexed):
- $a_\theta>0$, $L_{0,\theta}\ge1$, $a_\theta L_{0,\theta}\le\ell_0$;
- $x_{i,\theta}(j)\ge0$; $B_{UV,\theta}\ge0$; $w_D(x_\theta)(0)+B_{UV,\theta}<1/160$;
- the four Grover-step inequalities above, for $x_\theta$;
- $x_{1,\theta}(j)=x_1^{\mathrm{at}}\bigl(Z_\theta,\,2^jL_{0,\theta}\bigr)=2Z_\theta(n_j,n_j,n_j,n_j)-Z_\theta(2n_j,n_j,n_j,n_j)$ with $n_j=2^jL_{0,\theta}$;
- (Transfer) $\lambda_{\theta,j,n}\ge0$, $\le\lambda_{\theta,j,0}$, $\lambda_{\theta,j,0}>0$; summability of $\sum_n\lambda_{\theta,j,n}^{n_j}$ and $\sum_n\lambda_{\theta,j,n}^{2n_j}$; and
$Z_\theta(n_j,n_j,n_j,n_j)=n_jc_{\theta,j}+\log\sum_n\lambda_{\theta,j,n}^{n_j}$, $Z_\theta(2n_j,n_j,n_j,n_j)=2n_jc_{\theta,j}+\log\sum_n\lambda_{\theta,j,n}^{2n_j}$.

Conclusion: for all $\theta$, $j$, $k\ne0$:
$$\lambda_{\theta,j,k}\le\lambda_{\theta,j,0}\cdot\exp\Bigl(-a_\theta\,\frac{\log(32/15)}{\ell_0}\Bigr).$$

**(1) What is tied, what is free.** $x_1$ is tied to $Z$ (only through $Z$ at the two shapes $(n_j)^4$ and $(2n_j,n_j,n_j,n_j)$, $j\in\mathbb N$). $Z$ is tied to $\lambda$ only through those same two values per $j$, with a free offset $c_{\theta,j}$; since $c$ cancels, the net constraint is exactly $x_{1,\theta}(j)=2\log S_1-\log S_2$ of $\lambda_{\theta,j,\cdot}$. $Z$ at every other rectangle is unconstrained. $\lambda_{\theta,j,\cdot}$ is an arbitrary nonnegative sequence with max at index 0; nothing says it is the spectrum of any operator, nor which spatial volume it belongs to (only the label $j$). $x_2,x_3,x_4$ are free sequences (not tied to $Z$; the `x2at`..`x4at` definitions are not used) constrained only by nonnegativity, the entry bound and the Grover inequalities. $B_{UV}$ is free; it only weakens the entry condition to $w_D(0)<1/160-B_{UV}\le1/160$. Different $\theta$ are entirely unrelated to one another.

**(2) Uniformity / volumes.** Constants $\log(32/15)$, $\ell_0$ are the same for all $\theta,j,k$; the bound is uniform in $j$ and $k$ and holds for each $\theta$ with the shared $\ell_0$. Covered: for each $\theta$, only the shapes $n_j=2^jL_{0,\theta}$, $j\ge0$, i.e. equal-sided 4-boxes and their doubling in the first coordinate (whatever $Z$ means there). Not covered: non-dyadic sizes, sizes below $L_{0,\theta}$, non-cubic/other aspect ratios, doubling in coordinates $b,c,d$, and any infinite-volume limit (no limit statement appears).

**(3) Lattice spacing.** $a_\theta$ enters only via $a_\theta>0$, $a_\theta L_{0,\theta}\le\ell_0$, and the exponent in the conclusion. The ratio bound $e^{-a_\theta m}$ with $m=\log(32/15)/\ell_0$ has $m$ independent of $a$; the ratio itself tends to 1 as $a_\theta\to0$. Nothing requires $\{a_\theta\}$ to approach 0, nor that the hypotheses for different $\theta$ come from one theory; uniformity in $a$ is exactly "the same entry constant $1/160$ and the same $\ell_0$ are assumed for every $\theta$". The intermediate bound actually proved is per lattice step $\log(32/15)/L_{0,\theta}$; the $a$-form is a weakening via $1/L_0\ge a/\ell_0$.

**(4) Degenerate cases.** $\Theta=\emptyset$: conclusion vacuous. Hypotheses are jointly satisfiable non-trivially-checked: e.g. $x\equiv0$, $B_{UV}=0$, $\lambda_{\theta,j}=(1,0,0,\dots)$, any $Z$ with the two required values ($F(0)=0$ so Grover steps hold). In that case the conclusion is $0\le\dots$, trivial. Any $\lambda$ with a single nonzero entry gives $x_1=0$ and a trivial conclusion. Conversely, a repeated top eigenvalue ($\lambda_k=\lambda_0$, $k\ne0$) is excluded by the hypotheses (it would give $x_1(j)\ge\log2$, violating entry/chain), so the conclusion forbids it. $L_{0,\theta}=0$ is excluded by $hL0$. Singleton $\Theta$: statement is a single-lattice statement with no $a\to0$ content.

**(5) Opaque propositions.** None in the conclusion: it is a concrete real inequality. Hypotheses are concrete inequalities/equations too, but `GroverStep` and `R3entry` are assumed, not derived from any action or measure; `Transfer` is a numerical relation, not a definition of $\lambda$ as a transfer-matrix spectrum.

## TheoremAChain.theoremA_conditional
Same data and hypotheses as above, plus an arbitrary proposition $\mathrm{TheoremA}$ and a hypothesis $\mathrm{Continuum}$: "(the conclusion of uniform_physical_gap) $\Rightarrow\mathrm{TheoremA}$". Conclusion: $\mathrm{TheoremA}$. It is modus ponens. Opaque: $\mathrm{TheoremA}$ and the implication $\mathrm{Continuum}$ (all continuum/infinite-volume/reconstruction content would live there). Concrete: everything else (identical to uniform_physical_gap). With $\mathrm{TheoremA}:=\mathrm{True}$ or $:=$ the gap conclusion itself, the theorem is trivial.

## Points I flag as suspicious / worth checking against intent
1. `WeightedGrover.chain` is unseen; the step $75x_1(j)\le(75w_D(0))^{2^j}$ and $x_1(j)<1$ rest on it.
2. $\lambda$ is not formally the spectrum of a Wilson transfer matrix; the identification lives only in two values of $Z$ per $j$, with $c$ free. Spatial volume of $\lambda_{\theta,j}$ is not represented.
3. Grover steps and entry bound are hypotheses per $\theta$; nothing proves them for any lattice gauge theory, nor uniformly in $a$.
4. Only dyadic $n_j$ and one doubling direction (first coordinate) are covered; no statement about general $L$ or $L\to\infty$.
5. $F$ uses junk $\log$ for large arguments; harmless only if the chain keeps arguments small (not visible here).
6. $B_{UV}$ is decorative in this theorem.
