# Read-backs: `YM001.TheoremAChain`

Written blind from `TheoremAChain.lean` (comments removed) and `preamble_F.lean`. Only the statements are read back, not the proofs. This is a Markdown file, so the LaTeX uses single backslashes. If the text goes into a JSON payload, double every backslash.

**Shared notation.** Throughout, $F$ is the real function `YM001.WeightedGrover.F`:
$$F(s) = -\log\!\Big(1 - \tfrac{(e^{s}-1)^2}{2}\Big), \qquad s \in \mathbb{R}.$$
Here $\log$ is Mathlib's total real logarithm: $\log 0 = 0$ and $\log y = \log|y|$ for $y<0$. So $F$ is defined for every real $s$. For $s \ge \ln(1+\sqrt2) \approx 0.881$ the argument $1-(e^s-1)^2/2$ is $\le 0$, and $F(s)$ is then a junk value. It equals $0$ when $s = \ln(1+\sqrt2)$, and $-\log\lvert\,\cdot\,\rvert$ of the negative argument for larger $s$. It does not represent $+\infty$ or an undefined value. For $0 \le s < \ln(1+\sqrt2)$, the argument lies in $(0,1]$ and $F(s) \ge 0$, with $F(0)=0$.

Statements marked *(auditor arithmetic)* are my own hand calculations. They are not checked by Lean and are not part of the statements.

---

## `wD`

**Definition.** Take four real sequences $x_1, x_2, x_3, x_4 : \mathbb{N} \to \mathbb{R}$ and an index $j \in \mathbb{N}$. The definition sets
$$w_D(x_1,x_2,x_3,x_4)(j) \;=\; 8\,x_1(j) + 4\,x_2(j) + 2\,x_3(j) + x_4(j).$$
This is a fixed linear combination with weights $8,4,2,1$ of the four sequences at the same index $j$. Nothing restricts the signs of the $x_i$, so $w_D$ can be negative. No other structure is attached to it.

---

## `theoremC_gap`

**Statement.** Let $m, \rho, \Lambda$ be arbitrary real numbers. Assume:

- $0 < \rho$ and $\rho \le \tfrac12$;
- $0 < \Lambda$;
- $\Lambda \le 216 \cdot 8^4 \cdot \rho^{32}$, where the exponent $32$ is a fixed constant, not a parameter;
- $e^{-8m} \le e^{\Lambda} - 1$.

The statement concludes the non-strict bound
$$\tfrac45 \le m.$$

This is a purely real-number implication. Here $m$ is just a real variable with no tie to any operator, spectrum or lattice. $\rho$ enters only through the upper bound on $\Lambda$.

**Edge cases.** The hypotheses can all hold at once: take $\rho = \tfrac12$, $\Lambda = 216\cdot 8^4\cdot 2^{-32}$ and $m$ large, so the statement is not vacuous. *(Auditor arithmetic.)* Since $\rho \le \tfrac12$, the hypotheses force $\Lambda \le 884736/2^{32} \approx 2.06\times10^{-4}$. The last hypothesis then forces $m \ge -\tfrac18\ln(e^{\Lambda}-1) \gtrsim 1.06$. So the stated conclusion $m \ge 0.8$ is weaker than what the hypotheses imply.

---

## `entry_M1`

**Statement.** Let $L \in \mathbb{N}$ with $8 \le L$. Let $\rho \in \mathbb{R}$ with $0 \le \rho \le \tfrac12$; the case $\rho = 0$ is allowed. Let $\Lambda_0, \Lambda_1, \Lambda_2, \Lambda_3, D_{\mathrm{eff}}, D_0, B_{UV}$ be arbitrary real numbers. Write $q := L^4 \rho^{4L}$, where $L$ is cast to a real and $4L$ is a natural-number exponent. Assume:

- $\Lambda_0 \le 27q$, $\Lambda_1 \le 54q$, $\Lambda_2 \le 108q$, $\Lambda_3 \le 216q$. These are upper bounds only; the $\Lambda_i$ may be negative.
- $D_{\mathrm{eff}} \le 2\,(8\Lambda_0 + 4\Lambda_1 + 2\Lambda_2 + \Lambda_3)$. This is an upper bound only.
- $\lvert D_0 - D_{\mathrm{eff}} \rvert \le \tfrac1{320} - B_{UV}$.

The statement concludes the strict bound
$$D_0 + B_{UV} < \tfrac1{160}.$$

**Edge cases.**

- The last hypothesis forces $B_{UV} \le \tfrac1{320}$, because an absolute value is nonnegative.
- No sign is required of $B_{UV}$, $D_0$ or $D_{\mathrm{eff}}$, and $D_0$ may be arbitrarily negative.
- Only upper bounds enter. *(Auditor arithmetic.)* Combining the bounds gives $D_{\mathrm{eff}} \le 1728\,q$. Under $L \ge 8$ and $\rho \le \tfrac12$ this is at most $1728\cdot 8^4\cdot 2^{-32} \approx 1.65\times10^{-3} < \tfrac1{320}$.
- The hypotheses are satisfiable, for example with everything equal to $0$, so the statement is not vacuous.

---

## `entry_D271`

**Statement.** Let $D_0, D_{IR}, B_{UV}$ be arbitrary real numbers. Assume:

- $D_{IR} \le \tfrac{27}{16384}$;
- $B_{UV} \le \tfrac1{320}$;
- $D_0 - D_{IR} \le \tfrac{16}{12000} + \tfrac1{11999}$.

The statement concludes the strict bound
$$D_0 + B_{UV} < \tfrac1{160}.$$

**Edge cases.** All hypotheses are one-sided upper bounds, and no variable has a lower bound or sign condition. The statement involves no $L$, no $\rho$ and no sequences. It is a linear-arithmetic consequence of the constant inequality $\tfrac{27}{16384} + \tfrac1{320} + \tfrac{16}{12000} + \tfrac1{11999} < \tfrac1{160}$. *(Auditor arithmetic:* the left side is $\approx 0.0061896$, the right side is $0.00625$.) The names $D_{IR}$ and $B_{UV}$ are only labels and carry no further meaning. The hypotheses are satisfiable, for example with everything equal to $0$.

---

## `below_threshold`

**Statement.** Let $x_1, x_2, x_3, x_4 : \mathbb{N} \to \mathbb{R}$ be sequences. Assume:

- **Nonnegativity:** $x_i(j) \ge 0$ for all $j$ and all $i = 1,\dots,4$.
- **Sequential recursive upper bounds** for all $j \in \mathbb{N}$. Each update already uses the new values at $j+1$ of the components updated before it:
$$\begin{aligned}
x_1(j{+}1) &\le F\big(8x_1(j) + 4x_2(j) + 2x_3(j) + x_4(j)\big),\\
x_2(j{+}1) &\le F\big(8x_2(j) + 4x_3(j) + 2x_4(j) + x_1(j{+}1)\big),\\
x_3(j{+}1) &\le F\big(8x_3(j) + 4x_4(j) + 2x_1(j{+}1) + x_2(j{+}1)\big),\\
x_4(j{+}1) &\le F\big(8x_4(j) + 4x_1(j{+}1) + 2x_2(j{+}1) + x_3(j{+}1)\big).
\end{aligned}$$
- **Initial condition:** $w_D(0) = 8x_1(0)+4x_2(0)+2x_3(0)+x_4(0) \le \tfrac1{160}$. This is non-strict.

The statement concludes the strict bound
$$w_D(2) = 8x_1(2) + 4x_2(2) + 2x_3(2) + x_4(2) \;<\; \log\tfrac{450}{449}.$$
*(Auditor arithmetic:* $\log\tfrac{450}{449} \approx 2.2247\times10^{-3}$.)

**Edge cases.**

- The conclusion is about index $j = 2$ only. It says nothing about $j=1$, $j \ge 3$, or any limit.
- The hypotheses give only upper bounds on $x_i(j{+}1)$, never equalities.
- $F$ takes its junk values when its argument is $\ge \ln(1+\sqrt2)$. The initial condition keeps the step-0 arguments far below that point, but the hypotheses at later $j$ are stated for all $j$ with that junk extension.
- The hypotheses are satisfiable, for example by $x_i \equiv 0$ since $F(0) = 0$, so the statement is not vacuous.

---

## `entry_is_needed`

**Statement.** The statement has no variables or hypotheses. It asserts the closed numerical fact
$$\neg\Big(75^3 \cdot \big(\tfrac1{100}\big)^4 < \log\tfrac{450}{449}\Big), \quad\text{i.e.}\quad \log\tfrac{450}{449} \le \tfrac{75^3}{10^8} = 0.00421875.$$
That is all it states. *(Auditor arithmetic:* the left side is $\approx 0.0022247$, so the inequality holds with a wide margin.) The statement contains no sequence, no $F$, no $w_D$ and no quantity $\tfrac1{160}$. Nothing in the statement itself says that some entry condition is "needed"; the declaration name is the only place that idea appears.

---

## `theoremA_conditional`

**Statement.**

- $\Theta$ is an arbitrary type in an arbitrary universe. It may be **empty**.
- $\mathrm{TheoremA}$ and $\mathrm{UniformLatticeGap}$ are **arbitrary propositions**. They are passed in as variables, with no definition and no content.

Given families of real sequences $x_1, x_2, x_3, x_4 : \Theta \to (\mathbb{N} \to \mathbb{R})$, written $x_i^\theta(j)$, and $B_{UV} : \Theta \to \mathbb{R}$, assume:

1. **Nonnegativity:** $x_i^\theta(j) \ge 0$ for all $\theta, j, i$, and $B_{UV}(\theta) \ge 0$ for all $\theta$.
2. **Entry (R3entry):** for every $\theta$, the strict bound $w_D(x^\theta)(0) + B_{UV}(\theta) < \tfrac1{160}$.
3. **Grover step:** for every $\theta$, the four sequential recursive upper bounds of `below_threshold` hold for $x_1^\theta, \dots, x_4^\theta$ at all $j$.
4. **GapCriterion:** the implication
$$\Big(\forall \theta \in \Theta:\ w_D(x^\theta)(2) < \log\tfrac{450}{449}\Big) \;\Longrightarrow\; \mathrm{UniformLatticeGap}.$$
5. **Continuum:** the implication $\mathrm{UniformLatticeGap} \Longrightarrow \mathrm{TheoremA}$.

The statement concludes $\mathrm{TheoremA}$.

**What is and is not constrained.** $\mathrm{TheoremA}$ and $\mathrm{UniformLatticeGap}$ appear only in hypotheses 4 and 5. Nothing ties them to $\Theta$, to the sequences, or to any lattice, gauge theory, operator or spectrum beyond those two implications, whatever their names suggest. The theorem is therefore a schema valid for *every* pair of propositions $P, Q$:
$$(\text{numeric hyps}) \wedge (G \Rightarrow Q) \wedge (Q \Rightarrow P) \;\Rightarrow\; P,$$
where $G$ is the uniform bound $\forall\theta,\ w_D(x^\theta)(2) < \log\tfrac{450}{449}$.

- The sequences and $B_{UV}$ are inputs chosen by whoever applies the theorem.
- With the trivial choice $x_i \equiv 0$ and $B_{UV} \equiv 0$, which satisfies hypotheses 1–3, hypothesis 4 reduces to "$\mathrm{UniformLatticeGap}$ holds".
- So the theorem proves $\mathrm{TheoremA}$ only relative to the user-supplied implications 4 and 5. It contains no proof of either implication.

**Do the numeric hypotheses matter?**

- **In general, yes.** For a nonempty $\Theta$ and arbitrary sequences, the premise $G$ of GapCriterion is not available from hypotheses 4 and 5 alone. The numeric hypotheses 1–3 are what yield $G$, via the `below_threshold` result applied to each $\theta$. The entry bound $w_D(0) \le \tfrac1{160}$ follows from hypothesis 2 together with $B_{UV}(\theta) \ge 0$.
- **Exception: empty $\Theta$.** If $\Theta$ is empty, $G$ is vacuously true. $\mathrm{TheoremA}$ then follows from GapCriterion and Continuum alone, and hypotheses 1–3 are vacuous.
- **Inconsistent hypotheses.** If hypotheses 4 and 5 were jointly inconsistent with hypotheses 1–3 (for example, $\mathrm{TheoremA} = \mathrm{False}$ with $\Theta$ nonempty), the theorem would hold vacuously.

The uniformity in $\theta$ is exactly the conjunction over $\theta$ of the per-$\theta$ conclusion of `below_threshold` at index $j = 2$. No other uniformity, such as in $j$ or in a limit, is stated.
