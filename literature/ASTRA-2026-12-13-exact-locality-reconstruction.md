# Astra: Exact locality reconstruction theorem for Gaussian corrections (2026-12-13)

Status: EXTERN (fremdes Ergebnis). Vom Owner am 2026-12-13 in die Sitzung eingefügt, hier wortgetreu abgelegt.
Antwort auf D239. Prüfvermerke und Anwendung auf A_Y: protocol/RESEARCH-LOG.md, Eintrag D240.

---

Exact locality reconstruction theorem for Gaussian corrections

1. Main result

The proposed reconstruction is false under uniform coercivity and elementary locality alone.

There are three independent obstructions.

1. Uniform coercivity provides only a finite exponential decay rate. An arbitrarily prescribed support weight can exceed that rate.
2. Finite-range matrix entries can depend on field variables throughout the entire volume.
3. The unrestricted exponential density G contains disconnected contributions whose additive anchored norm generally diverges with volume.

The reconstruction becomes valid after introducing quantitative control of complete dependency supports, a sufficiently strong contraction relative to the geometric support cost, and a connected expansion of the exponential density.

The distinction between microscopic interaction range and interaction range proportional to B is decisive.

I will derive the reconstruction and its quantitative conditions below.

⸻

2. First obstruction — a decisive spectral counterexample

Consider the four-dimensional periodic lattice

\Lambda_L=(\mathbf Z/L\mathbf Z)^4.

Let S denote translation by one lattice spacing in the first coordinate direction.

Choose 0<a<1, and define

H=\frac{a}{1+a^2}(S+S^{-1}),
\qquad A=I+H.

Since

\|H\|=\frac{2a}{1+a^2}<1,

we have uniform coercivity

A\geq \frac{(1-a)^2}{1+a^2}I.

Take the legitimate finite-window Neumann approximation

\Gamma=I-H.

Then

R=A\Gamma-I=-H^2.

Both A and \Gamma are positive, uniformly coercive, and have microscopic interaction range one.

Nevertheless,

\Gamma
=
\frac{(I-aS)(I-aS^{-1})}{1+a^2}.

On the infinite lattice,

(\Gamma^{-1})_{0,ne_1}
=
\frac{1+a^2}{1-a^2}a^{|n|}.

For n\geq2,

K_{0,ne_1}
=
\frac{1+a^2}{1-a^2}a^n.

Suppose that an exact reconstruction exists with connected supports and

\sup_x
\sum_{P\ni x}
e^{w|P|}
\|K_P\|
\leq C.

Every connected contribution joining 0 to ne_1 requires at least n+1 sites. Consequently,

|K_{0,ne_1}|
\leq Ce^{-w(n+1)}.

This contradicts the exact expression whenever

\boxed{w>-\log a.}

The same contradiction follows on growing periodic volumes by taking L>2n.

The determinant exhibits the same obstruction

The exact determinant is

\det\Gamma
=
\frac{(1-a^L)^{2L^3}}
{(1+a^2)^{L^4}}.

Therefore,

\frac{F_L}{L^4}
=
-\frac12\log(1+a^2)
+
\frac1L\log(1-a^L).

The periodic correction has leading behavior

-\frac{a^L}{L}.

Its exponential rate is finite and cannot be improved through a different exact expansion.

Conclusion. No regrouping, cumulant expansion, Gaussian integration or combinatorial argument can produce arbitrarily strong exponential locality from fixed coercivity alone.

This obstruction already exists in a completely field-independent Gaussian system.

⸻

3. Second obstruction — matrix locality versus dependency locality

Introduce an underlying field U=(U_x), and let

m(U)=\frac1{|\Lambda|}
\sum_{x\in\Lambda}U_x,
\qquad |U_x|\leq1.

Define

A(U)=I,
\qquad
\Gamma(U)=(1+t\,m(U))I,

with 0<t<1/2.

Then

\Gamma(U)^{-1}
=
\frac1{1+t\,m(U)}I.

Every off-diagonal matrix entry vanishes identically.

Nevertheless,

\frac{\partial K_{xx}}{\partial U_y}
=
-\frac{t}
{|\Lambda|(1+t\,m(U))^2}

for every y.

For points separated by a distance comparable with L, this derivative is of order

tL^{-4},

which is incompatible with a volume-uniform exponential support tail.

This example applies whenever finite-window locality is interpreted merely as sparsity of the resulting matrix. It is excluded if the actual construction of every window is required to read only local data.

That stronger requirement is essential.

⸻

4. Third obstruction — the unrestricted density cannot have the requested additive norm

Even the simplest independent Gaussian model defeats the literal assertion for G.

Take

A=\Gamma=I,\qquad K=0,
\qquad \eta_x=t.

Then

G(z)=\exp\left(t\sum_xz_x\right).

For independent standard Gaussians,

\|G\|_{L^q}
=
\exp\left(\frac{qt^2}{2}|\Lambda|\right).

If an additive decomposition satisfied

G=1+\sum_P W_P

and

\sup_x\sum_{P\ni x}
e^{ws_P}\|W_P\|_q\leq C,

the triangle inequality would imply

\|G\|_q\leq1+C|\Lambda|.

This contradicts exponential volume growth.

Therefore the correct exact representation is

\boxed{
G(z)=
\sum_{\mathcal C\text{ compatible}}
\prod_{P\in\mathcal C}W_P(z).
}

The anchored majorant applies to connected activities W_P. The complete density is recovered through the compatible-family sum.

For its logarithm, an additive connected representation is available.

This distinction is mathematically unavoidable.

⸻

5. Complete dependency supports

Partition the lattice into geometric blocks of side B.

Let \mathcal B denote the block lattice.

For every elementary contribution T_\alpha, record a connected set

D_\alpha\subset\mathcal B

containing:

* Both matrix endpoints.
* Every underlying field variable consulted.
* Every window and cutoff evaluation.
* Every chart, frame and allocation variable consulted.
* Every auxiliary variable used in selecting the contribution.
* Connecting blocks required to identify its geometric embedding.

Define its cost by

s_\alpha=|D_\alpha|.

For a product

T_{\alpha_1}\cdots T_{\alpha_n},

use

D=\bigcup_{j=1}^n D_{\alpha_j}.

Whenever consecutive matrix factors share an endpoint, this union is connected.

Moreover,

s_D\leq\sum_{j=1}^ns_{\alpha_j}.

This subadditivity is the basic mechanism permitting weighted reconstruction.

Exact periodic compatibility

Require that each elementary contribution is constructed by the same local rule on every periodic volume, including its boundary identifications.

If the complete decorated dependency supports agree under an embedding, require

T_\alpha^\Lambda(U)
=
T_\alpha^{\Lambda'}(U').

Products, contractions, finite sums and absolutely convergent regroupings then inherit this equality.

For wrapping contributions, the support must retain the lifted geometry or the winding information. Recording only the projected set of blocks can lose essential information.

⸻

6. The operator algebra that preserves derivative jets

Let q denote the required finite derivative order. Define

J_q(T)=
\sum_{j=0}^q
\frac{h^j}{j!}
\|D^jT\|.

The derivative norms are multilinear operator norms over the chosen normalized field directions.

Leibniz’s formula gives

J_q(TS)\leq J_q(T)J_q(S).

Write a block operator as a collection of explicitly supported atoms

T_{xy}=\sum_\alpha T_{xy,\alpha}.

Define the weighted row and column norm

\begin{aligned}
\mathcal N_v(T)=\max\Bigg\{&
\sup_x\sum_{y,\alpha}
e^{vs_\alpha}J_q(T_{xy,\alpha}),
\\
&
\sup_y\sum_{x,\alpha}
e^{vs_\alpha}J_q(T_{xy,\alpha})
\Bigg\}.
\end{aligned}

The atom decomposition is part of the construction.

The support-union inequality gives

\boxed{
\mathcal N_v(TS)
\leq\mathcal N_v(T)\mathcal N_v(S).
}

No inverse locality assumption has entered.

Conversion to the anchored majorant

Suppose v>w.

A connected support of size s containing a given block x can have its starting point only within distance s-1 of x.

In four dimensions this yields

\sup_x\sum_{\alpha:D_\alpha\ni x}
e^{ws_\alpha}J_q(T_\alpha)
\leq C_4(v-w)\mathcal N_v(T),

where one explicit constant is

\boxed{
C_4(\delta)=
\sum_{s\geq1}(2s+1)^4e^{-\delta s}.
}

The sum converges for every \delta>0.

Thus the endpoint algebra yields the desired complete-support estimate at the cost of an arbitrarily small reduction of the exponential weight.

⸻

7. Exact reconstruction of the inverse correction

The residual identity is

A\Gamma=I+R.

Consequently,

\Gamma^{-1}=(I+R)^{-1}A

and

K=-(I+R)^{-1}RA.

Assume initially that the actual finite-window construction provides

\mathcal N_v(A)\leq M,
\qquad
\mathcal N_v(R)\leq\rho<1.

Then

K=\sum_{n\geq1}(-1)^nR^nA.

Every term has an explicit connected dependency support, obtained by concatenating residual paths.

Absolute convergence follows from

\mathcal N_v(K)
\leq M\sum_{n\geq1}\rho^n.

Hence

\boxed{
\mathcal N_v(K)
\leq\frac{M\rho}{1-\rho}.
}

In particular, if

\rho\leq C_Rt,

then for C_Rt\leq1/2,

\boxed{
\mathcal N_v(K)\leq2MC_Rt.
}

This preserves the full linear perturbation factor.

It uses neither Cauchy–Schwarz nor a square-root loss.

The remaining task is to derive sufficient input bounds for \rho from ordinary finite-range operator data. That is addressed in Section 9.

⸻

8. Exact reconstruction of the fluctuation determinant

Since

\det\Gamma
=
\det(A)^{-1}\det(I+R),

we obtain

F=
-\frac12\operatorname{Tr}\log A
+
\frac12\operatorname{Tr}\log(I+R).

8.1 Residual determinant

The second contribution is

F_R=
\frac12\sum_{n\geq1}
\frac{(-1)^{n+1}}n
\operatorname{Tr}R^n.

Each trace is a sum over closed supported paths.

Suppose that the block fibre dimension is bounded by D. The anchored estimate becomes

\boxed{
\sup_x
\sum_{P\ni x}e^{ws_P}J_q(F_{R,P})
\leq
\frac{DC_4(v-w)}2
\log\frac1{1-\rho}.
}

For \rho\leq1/2,

\sup_x
\sum_{P\ni x}e^{ws_P}J_q(F_{R,P})
\leq DC_4(v-w)\rho.

Thus the residual determinant is also O(t).

8.2 Background determinant

Suppose

mI\leq A\leq MI.

Define

b=\frac{M+m}{2},
\qquad
H=I-\frac{A}{b}.

Then

\|H\|\leq
\theta=\frac{M-m}{M+m}<1.

The exact spectral expansion is

\operatorname{Tr}\log A
=
N\log b
-
\sum_{n\geq1}\frac1n\operatorname{Tr}H^n,

where N is the total dimension.

The issue is that

\|H\|<1

does not imply absolute summability of individually expanded microscopic paths.

Grouping is therefore necessary.

⸻

9. Grouped spectral reconstruction

This is the central repair mechanism.

Let H have field-local interaction range r, including the dependency radius of its coefficients.

Assume

\|H\|\leq\theta<1

and uniform derivative bounds up to order q.

Choose an integer grouping length m_0\geq1.

Define

J=H^{m_0}.

Then

\|J\|\leq\theta^{m_0}.

Keep the entire operator product inside each grouped block-to-block matrix element. Do not expand its internal microscopic paths.

For blocks X,Y, define

J_{XY}=P_XH^{m_0}P_Y,

with P_X the block projection.

Its complete dependency support is contained in the m_0r-neighborhood of X.

If

m_0r\leq B,

then, using the block \ell^\infty neighborhood,

D_{XY}\subseteq N_1(X).

In four dimensions,

|N_1(X)|\leq3^4=81.

There are at most 81 possible terminal blocks.

Consequently,

\mathcal N_v(J)
\leq81e^{81v}J_q(H^{m_0}).

Derivative control

Suppose

\frac{h^j}{j!}\|D^jH\|\leq L_j
\qquad (1\leq j\leq q).

The normalized product rule gives

J_q(H^{m_0})
\leq
\sum_{j=0}^q
[u^j]
\left(\theta+\sum_{k=1}^qL_ku^k\right)^{m_0}.

For 0<\theta<1, this is bounded by

C_q(1+m_0)^q\theta^{m_0},

where C_q depends on the derivative bounds and \theta.

We obtain the explicit contraction inequality

\boxed{
81C_q(1+m_0)^q
e^{81v}\theta^{m_0}<1.
}
\tag{GL}

This condition is derived from finite-range geometry, ordinary spectral contraction and elementary derivative bounds.

It does not assume the desired weighted majorant for the inverse.

Exact reconstruction after grouping

Write

n=km_0+j,
\qquad 0\leq j<m_0.

Then

H^n=J^kH^j.

Consequently,

(I-H)^{-1}
=
\sum_{j=0}^{m_0-1}
\sum_{k\geq0}J^kH^j.

Set

a=\mathcal N_v(J)<1,
\qquad
L=\sum_{j=0}^{m_0-1}\mathcal N_v(H^j).

The reconstructed inverse obeys

\boxed{
\mathcal N_v((I-H)^{-1})
\leq\frac{L}{1-a}.
}

Similarly,

\log(I-H)=
-\sum_{\substack{k\geq0,\;0\leq j<m_0\\km_0+j>0}}
\frac{J^kH^j}{km_0+j}.

Absolute convergence follows from the same contraction.

This proves exact grouped reconstruction of the background determinant and inverse.

⸻

10. Microscopic interaction range versus block-scale interaction range

The logarithmic form of (GL) is

m_0|\log\theta|
>
81v+\log(81C_q)+q\log(1+m_0).

The geometric constraint is

m_0\leq\frac Br.

Case A — microscopic range

If

r=O(1)

and \theta<1 is uniformly separated from one, choose

m_0=\left\lfloor\frac Br\right\rfloor.

Then

m_0|\log\theta|\longrightarrow\infty

as B\to\infty.

Therefore, for every prescribed finite weight w, one can first choose v>w and then choose B sufficiently large to satisfy (GL).

\boxed{
r=O(1),\quad B\to\infty
\quad\Longrightarrow\quad
\text{every fixed finite block weight is attainable.}
}

This conclusion concerns support measured in coarse blocks. It does not imply arbitrary exponential decay in microscopic distance.

Case B — interaction range proportional to B

Suppose

r=\alpha B,
\qquad \alpha>0.

Then

m_0\leq\frac1\alpha.

Increasing B no longer improves the available contraction relative to the support cost.

For example, replace S in the earlier counterexample by S^B. The resulting operator has the same spectral bounds and exponential rate a^n across n blocks, independently of B.

Thus

\boxed{
r=\Theta(B)
\quad\Longrightarrow\quad
\text{uniform coercivity cannot yield arbitrary block weights.}
}

One now requires an additional quantitative contraction.

For instance, if

\theta_B\leq e^{-\kappa B},

the contraction can again dominate any fixed finite weight, provided the derivative prefactors remain subexponential in B.

A sufficiently small residual of order t can serve the same purpose.

⸻

11. Finite-window residuals — the crucial improvement

Suppose the finite-window covariance is constructed by the truncated spectral series

\Gamma_N=
\frac1b\sum_{j=0}^{N-1}H^j.

Then the residual identity is exact:

R_N=-H^N.

This is where a large window can generate a small correction despite its large interaction range.

Assume

Nr\leq cB.

Let

D_c=(2\lceil c\rceil+1)^4.

The complete residual support is contained in at most D_c blocks around its starting block.

Consequently,

\boxed{
\mathcal N_v(R_N)
\leq
D_c C_q(1+N)^q
e^{vD_c}\theta^N.
}

This directly produces the required weighted residual contraction from microscopic input.

If

D_c C_q(1+N)^q
e^{vD_c}\theta^N
\leq C_Rt,

then

K=O(t),
\qquad F_R=O(t)

in their anchored supported norms.

This resolves an important apparent contradiction.

A correction can have interaction range of order B and still possess arbitrarily strong block locality when its amplitude was generated by sufficiently many microscopic contraction steps.

The relevant quantity is

\boxed{
\text{contraction accumulated during construction}
-
\text{complete geometric support cost}.
}

A generic block-range operator comes with no such guarantee.

⸻

12. Exact connected reconstruction of the exponential density

Write

V(z)=\langle\eta,z\rangle+
\frac12\langle z,Kz\rangle.

Suppose the preceding construction gives

V(z)=\sum_\alpha V_\alpha(z)

with connected dependency supports D_\alpha, and bounds

J_q(V_\alpha(z))
\leq
b_\alpha
\left(1+\sum_{x\in D_\alpha}|z_x|^2\right).

Assume

\epsilon_u=
\sup_x\sum_{\alpha:D_\alpha\ni x}
e^{u|D_\alpha|}b_\alpha
\leq Ct.

Here u is a stronger weight, to be fixed explicitly below. This input follows from the operator estimates for K and the analogous elementary bounds for \eta.

For each nonempty connected block set P, define

W_P(z)=
\sum_{n\geq1}\frac1{n!}
\sum_{\substack{\alpha_1,\ldots,\alpha_n\\
\cup_iD_{\alpha_i}=P\\
\text{overlap graph connected}}}
\prod_{i=1}^nV_{\alpha_i}(z).

This is an exact definition.

Partition every Taylor monomial into the connected components of its overlap graph. The exponential factorials yield

\boxed{
e^{V(z)}
=
\sum_{\mathcal C\text{ pairwise disjoint}}
\prod_{P\in\mathcal C}W_P(z).
}

Every W_P is an exactly supported contribution.

No approximate factorization has been used.

12.1 Pointwise majorant

For any connected P,

\sum_i|D_{\alpha_i}|\geq|P|.

Insert the weight e^{u|D_\alpha|} into every factor.

Dropping the connectivity and exact-union restrictions after extracting e^{-u|P|} gives

J_q(W_P(z))
\leq
e^{-u|P|}
\left[
\exp\left(
\sum_{D_\alpha\subseteq P}
e^{u|D_\alpha|}
J_q(V_\alpha(z))
\right)-1
\right].

By the definition of \epsilon_u,

\sum_{D_\alpha\subseteq P}
e^{u|D_\alpha|}J_q(V_\alpha(z))
\leq
\epsilon_u
\left(|P|+\sum_{x\in P}|z_x|^2\right).

Hence

\boxed{
J_q(W_P(z))
\leq
e^{-u|P|}
\left[
e^{\epsilon_u(|P|+\|z_P\|^2)}-1
\right].
}
\tag{E}

This estimate retains the complete perturbation factor.

⸻

13. Gaussian integrability without square-root loss

Let z be centered Gaussian with covariance C satisfying

0\leq C\leq\sigma^2I.

No exponential mixing hypothesis is required.

Suppose that each block contains at most D real Gaussian coordinates.

For p\geq1, the Gaussian determinant formula gives

\mathbf E e^{a\|z_P\|^2}
=
\det(I-2aC_P)^{-1/2}.

Consequently,

\mathbf E e^{a\|z_P\|^2}
\leq
(1-2a\sigma^2)^{-D|P|/2}.

Use the exact identity

e^{\epsilon X}-1
=
\epsilon X\int_0^1e^{s\epsilon X}\,ds.

With

X=|P|+\|z_P\|^2,

this implies

\|e^{\epsilon X}-1\|_{L^p}
\leq
\epsilon\|X\|_{L^{2p}}
\|e^{\epsilon X}\|_{L^{2p}}.

For

4p\epsilon\sigma^2<1,

we obtain

\|e^{\epsilon X}-1\|_{L^p}
\leq
C_{p,D,\sigma}\epsilon |P|
e^{c_p(\epsilon)|P|},

where

c_p(\epsilon)=
\epsilon-
\frac{D}{4p}
\log(1-4p\epsilon\sigma^2).

Combining this with (E),

\boxed{
\|J_q(W_P)\|_{L^p}
\leq
C_{p,D,\sigma}\epsilon_u |P|
e^{-[u-c_p(\epsilon_u)]|P|}.
}

The crucial prefactor is

\epsilon_u=O(t).

Even though Hölder’s inequality is used, it is applied after extracting the explicit perturbation factor.

There is no O(\sqrt t) loss.

⸻

14. Explicit anchored majorant

The four-dimensional nearest-neighbor block graph has degree eight.

A crude upper bound on the number of connected sets of size n containing a fixed vertex is

64^{n-1}.

Indeed, a canonical spanning-tree traversal uses 2(n-1) nearest-neighbor steps.

For a different adjacency graph of maximum degree \Delta, replace 64 by \Delta^2.

Define

\delta=
u-w-c_p(\epsilon_u)-\log64.

Whenever

\boxed{
u>w+\log64+c_p(\epsilon_u),
}
\tag{GM}

the connected Gaussian activities satisfy

\begin{aligned}
\sup_x\sum_{P\ni x}
e^{w|P|}
\|J_q(W_P)\|_{L^p}
&\leq
\frac{C_{p,D,\sigma}\epsilon_u}{64}
\sum_{n\geq1}ne^{-\delta n}
\\
&=
\frac{C_{p,D,\sigma}\epsilon_u}{64}
\frac{e^{-\delta}}{(1-e^{-\delta})^2}.
\end{aligned}

Therefore,

\boxed{
\sup_x\sum_{P\ni x}
e^{ws_P}\|W_P\|_{q,p}
\leq
\frac{C_{p,D,\sigma}\epsilon_u}{64}
\frac{e^{-\delta}}{(1-e^{-\delta})^2}
=O(t).
}

This is an explicit anchored majorant for the complete dependency supports.

The constants are conservative. The proof makes no claim that the animal-counting constant is optimal.

For block variables whose dimension grows with B, the dependence on D must remain visible. In particular, uniformity in B requires sufficient smallness relative to the Gaussian dimension or a sharper trace-sensitive estimate.

⸻

15. Conditional Gaussian integration

The preceding argument proves integrability. Exact locality following conditional integration requires additional care because the conditional covariance itself can become globally dependent.

There is a direct algebraic solution.

Let the reference Gaussian precision be

Q=\Gamma^{-1}=A+K.

Partition the coordinates into eliminated coordinates D and retained coordinates E.

Write the retained field as y.

The conditional Gaussian density in the eliminated coordinates has precision Q_{DD} and linear term

b_0=-Q_{DE}y.

After multiplication by G, its precision becomes exactly

Q_{DD}-K_{DD}=A_{DD}.

Its linear term becomes

b_1=\eta_D-A_{DE}y.

Completing the square gives

\begin{aligned}
\log\mathbf E_\Gamma[G\mid z_E=y]
={}&
\langle\eta_E,y\rangle
+\frac12\langle y,K_{EE}y\rangle
\\
&+\frac12\log
\frac{\det Q_{DD}}{\det A_{DD}}
\\
&+\frac12b_1^\top A_{DD}^{-1}b_1
-\frac12b_0^\top Q_{DD}^{-1}b_0.
\end{aligned}

This identity is exact.

Preserving perturbative smallness

Set

C_D=A_{DD}^{-1}.

The grouped spectral construction applies uniformly to principal restrictions because

mI_D\leq A_{DD}\leq MI_D.

This requires the decision of membership in D to be locally recorded in the complete support.

Now write

Q_{DD}^{-1}
=
(I+C_DK_{DD})^{-1}C_D.

If

\mathcal N_v(C_D)\mathcal N_v(K_{DD})<1,

then

Q_{DD}^{-1}-C_D
=
-\sum_{n\geq0}
(-C_DK_{DD})^nC_DK_{DD}C_D.

Every term contains at least one perturbative factor.

Similarly,

\log\frac{\det Q_{DD}}{\det A_{DD}}
=
\operatorname{Tr}\log(I+C_DK_{DD}).

Finally, write

b_1=b_0+\Delta b,
\qquad
\Delta b=\eta_D+K_{DE}y.

Then

\begin{aligned}
b_1^\top C_Db_1
-b_0^\top Q_{DD}^{-1}b_0
={}&
2\Delta b^\top C_Db_0
+\Delta b^\top C_D\Delta b
\\
&+
b_0^\top(C_D-Q_{DD}^{-1})b_0.
\end{aligned}

Every resulting summand has an explicit factor K or \eta.

Consequently, conditional integration preserves O(t) suppression in the reconstructed logarithmic density.

Exponentiating through Sections 12–14 reconstructs the corresponding connected activities.

This argument also avoids any assumption that conditional inverses are local.

⸻

16. Connected cumulants and rooted summation

When Gaussian integration is performed through connected diagram expansions, the appropriate contraction criterion can be derived directly through rooted summation.

Suppose the integrated elementary activities a(P) have been constructed with exact factorization for disjoint supports. This holds, for example, for independent integration variables after recording their complete dependencies.

Define

\beta=
\sup_x\sum_{P\ni x}
e^{(w+\lambda)|P|}|a(P)|.

Assume

\beta\leq\lambda.

For each root P,

\sum_{Q:Q\cap P\neq\varnothing}
e^{(w+\lambda)|Q|}|a(Q)|
\leq
|P|\beta.

The rooted-tree recursion is bounded by

T(P)
\leq
e^{w|P|}|a(P)|
\exp\left(
\sum_{Q:Q\cap P\neq\varnothing}T(Q)
\right).

Starting with the single-root contribution, induction gives

T(P)\leq
e^{(w+\lambda)|P|}|a(P)|.

The usual hard-core connected-graph tree bound then controls the connected logarithm by these rooted trees. The underlying abstract polymer criterion is the Kotecký–Preiss bound. 

The resulting anchored connected sum satisfies

\boxed{
\sup_x\sum_{\mathcal C:\,x\in\cup\mathcal C}
e^{w|\cup\mathcal C|}
|U(\mathcal C)|
\leq\beta.
}

If \beta=O(t), the connected logarithm remains O(t).

A correlated Gaussian cannot simply be treated as an independent product measure. Its correlations must first be included through the explicit conditional reconstruction above, through finite-range independent variables, or through explicitly supported covariance contractions.

Otherwise, the rooted expansion has an unrecorded dependency.

⸻

17. Exact equality between different periodic volumes

Consider two periodic volumes agreeing on a common lifted region around x.

Let L_* denote the minimum block-support cost required for a connected decorated contribution containing x to detect a difference between the two volumes.

For every contribution satisfying

s_P<L_*,

all elementary data, window evaluations, paths, contractions and derivative operations are identical under the prescribed embedding.

Consequently,

W_P^\Lambda=W_P^{\Lambda'}.

This equality is exact.

Suppose that the reconstructed anchored majorant is

\sup_x\sum_{P\ni x}
e^{ws_P}\|W_P\|_q\leq C.

Then

\sum_{\substack{P\ni x\\s_P\geq L_*}}
\|W_P\|_q
\leq Ce^{-wL_*}.

Comparing the two volumes gives

\boxed{
\left\|
\sum_{P\ni x}
(W_P^\Lambda-W_P^{\Lambda'})
\right\|_q
\leq2Ce^{-wL_*}.
}

For perturbative corrections,

\boxed{
\text{periodic discrepancy}
\leq C'te^{-wL_*}.
}

For an extensive determinant, summation over all anchors introduces the expected volume factor.

For the full unnormalized exponential density, one must also account for the overall extensive normalization. An anchored connected estimate alone cannot bound the unrestricted global density difference uniformly.

⸻

18. The additional structural inequality

The proof above supplies a checkable family of sufficient inequalities.

Let a grouped operator have:

* Spectral contraction \theta^{m_0}.
* Complete support cost at most S(m_0,B).
* At most N(m_0,B) possible terminal blocks.
* Normalized derivative prefactor C_q(m_0).

The fundamental sufficient inequality is

\boxed{
N(m_0,B)\,
C_q(m_0)\,
e^{vS(m_0,B)}
\theta^{m_0}<1.
}

Equivalently,

\boxed{
m_0|\log\theta|
>
vS(m_0,B)
+\log N(m_0,B)
+\log C_q(m_0).
}
\tag{*}

For the perturbative residual, strengthen this to

\boxed{
N(m_0,B)\,
C_q(m_0)\,
e^{vS(m_0,B)}
\theta^{m_0}
\leq Ct.
}
\tag{**}

The weight v must include the margins consumed by anchoring, Gaussian integration and connected summation.

These inequalities are sufficient, not universally necessary. Particular operators can exhibit cancellations or admit more efficient polynomial approximations than the grouped power construction.

A weaker sufficient operator-algebra condition for a fixed supported expansion is

\limsup_{n\to\infty}
\mathcal N_v(H^n)^{1/n}<1,

with the powers grouped into explicitly identified local contributions. Inequality (*) is a concrete derivation of this contraction from elementary operator data.

The counterexample establishes the genuine necessary obstruction: the available exponential decay rate, measured per complete geometric support cost, must be at least as large as the requested weight.

There is no universal weakest numerical inequality depending only on coercivity and interaction range.

⸻

19. Final theorem status

Requirement	Result
Exact inverse reconstruction	Proved under grouped contraction
Exact fluctuation determinant	Proved under grouped contraction
Exact exponential reconstruction	Proved as a compatible-family expansion
Additive anchored expansion of unrestricted G	Disproved
Complete dependency locality	Proved with locally generated decorated supports
Normalized finite derivative jets	Preserved
Gaussian integrability	Proved with explicit smallness threshold
Conditional Gaussian integration	Proved through precision and resolvent identities
Linear O(t) suppression	Preserved
Exact agreement on common periodic supports	Proved
Exponentially suppressed mismatch tail	Proved
Arbitrary finite block weight for microscopic range	Achievable by sufficiently large coarse blocks under uniform spectral contraction
Arbitrary finite block weight for generic range \Theta(B)	Disproved
Physical mass-gap assumption	Unnecessary for this reconstruction

20. Consequence for the Yang–Mills reconstruction

The important result for the outstanding locality problem is the distinction between two types of large-range terms.

A large-range term produced by accumulated microscopic contraction can be reconstructed with arbitrarily strong fixed block weights.

A large-range term introduced directly at block scale requires its own quantitative suppression estimate.

For the actual fluctuation determinant and inverse-covariance correction, the decisive manuscript-level obligation is therefore to establish

\boxed{
\log\frac1{\text{residual amplitude}}
>
v\,(\text{complete support cost})
+
\log(\text{endpoint multiplicity})
+
\log(\text{jet prefactor}).
}

If the existing finite-window construction supplies this inequality, the reconstruction above gives a path to closing those locality obligations while preserving linear perturbation suppression.

The abstract reconstruction is resolved conditionally. The verification of this inequality for the actual Yang–Mills operators remains open.
