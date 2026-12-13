# Yang–Mills as a Mathematical Witness: State-Space Completeness, Quantum Barriers, and Transverse Reconstruction

**YM-001 | Working manuscript v0.2 | 3 December 2026**

> **Status:** research draft; not a solution claim, not submitted, not externally peer reviewed.

## Abstract

We investigate the distinction between an energy barrier of a mathematical
representation and a physical mass gap of the complete quantum theory. The
program combines a state-space audit, exact algebraic reconstruction,
finite-volume gauge theory, non-Abelian zero-mode quantization, and transverse
fluctuation calculations. Explicit examples demonstrate that reductions may
create artificial gaps and that positive excitation energies in restricted
models need not persist in infinite volume. For spatially constant modes of a
compact simple Lie algebra, a confining operator lower bound follows from
transverse quantum oscillators. We then separate the constant-mode contribution
from the one-loop potential on an SU(2) vacuum valley, estimate relative kinetic
corrections, and derive cubic and quartic contributions in a Gaussian reference
system. A new calculation expresses the cubic interaction tensor in an actual
transverse mode basis and proves the absence of its one-particle Wick term when
only nonzero Fourier momenta are retained. We also derive local inverse-energy
estimates, a dense time-difference family, and an exact finite-dimensional
energy-minimizing reconstruction from four continuum energy moments, with a
gapless Maxwell control. The remaining problem is nonperturbative, renormalized
reconstruction with uniform control of all physical states. **Neither the
four-dimensional Yang–Mills mass gap nor its negation is established here.**

## 1. Target and scope

Jaffe and Witten [1, §4] require, for every compact simple gauge group $G$, a
nontrivial quantum Yang–Mills theory on $\mathbb R^4$ satisfying the specified
axiomatic and short-distance requirements, with a strictly positive finite mass
threshold. In spectral terms, with the vacuum energy normalized to zero,

$$0<m_G=\inf(\sigma(H_G)\setminus\{0\})<\infty.$$

Section 6.6 of [1] discusses nonclassical changes of variables, duality, the
quartic interaction and quantum binding in classically flat directions as
possible approaches. None is imposed as the unique mechanism.

We use Yang–Mills as a **mathematical witness**: an explicitly specified theory
whose dynamics and observables may reveal an energetic mechanism. The word
witness does not imply that Yang–Mills has been disproved, or that it is already
known to be physically incomplete. The mathematical Clay question and the
independent question of physical model adequacy must not be conflated.

**Notation.** $L$ is the physical spatial side length, $a$ the lattice spacing,
$N=L/a$ the number of sites per direction, $g$ a dimensionless coupling, and $M$
or $\Lambda$ a mode or momentum cutoff. Numerical coefficients below use their
stated operator normalization; distinct conventions must not be identified by
numerical similarity alone.

## 2. State-space and form audit

The following inventory consolidates the 16 audit findings reported in the
supplied research record. It is an index of mathematical issues and comparison
constructions, not a list of defects established in the complete Wilson theory.

| No. | Audit finding | Required control |
|-----|---------------|------------------|
| 1 | Adjoint observables lose center information | Fundamental representations and residual sectors |
| 2 | Representation labels do not determine all intertwiners | Full invariant tensor spaces |
| 3 | Equal probability distributions need not determine quantum phases | Coherent states and off-diagonal matrix elements |
| 4 | Singular gauge orbits change horizontal directions | Stabilizers and domains near singular strata |
| 5 | Local classical equations need not fix global quantization | Global sectors and boundary conditions |
| 6 | Local plaquettes need not determine global holonomy | Holonomy observables and reconstruction |
| 7 | Hidden information need not define an invariant dynamical sector | Actual commutation with the evolution |
| 8 | Discontinuous Boolean changes may have infinite kinetic energy | Quadratic-form domains |
| 9 | Small unnormalized norms may hide normalized low-energy states | Norm-sensitive convergence |
| 10 | Centerless non-Abelian groups are not Maxwell controls | Separate center and Lie-algebra properties |
| 11 | Curvature can fail to identify a gauge potential globally | Wu–Yang ambiguity and gauge-orbit data |
| 12 | Local potential expansions need not determine the global spectrum | Complete operator, domain and boundary conditions |
| 13 | Quantum fluctuations can confine classically flat valleys | Transverse kinetic and potential energy |
| 14 | Reduction and quantization need not commute | Reconstruction of eliminated modes |
| 15 | The same vacuum distribution may support different dynamics | Kinetic operator and transition laws |
| 16 | State data without transition laws do not determine energy | Full dynamical reconstruction |

### 2.1 Artificial gaps

For the SU(2) Kogut–Susskind Hamiltonian in the recorded normalization,

$$H=\kappa\sum_e C_e+\gamma\sum_p(1-W_p),$$

let $P$ average independent link-center signs. On ordinary simple plaquettes
$PW_pP=0$. Thus the compression on $\operatorname{Ran}P$ retains the electric
term and a constant magnetic energy, but not the nonconstant magnetic dynamics.
The reported gauge-invariant compressed gap is $g^2\ell_{\min}/a$, with shortest
admissible loop length $\ell_{\min}$ (four on the ordinary cubic lattices under
discussion). **It is not a gap bound for the original Hamiltonian.** This result
is recorded in T073–T074; its graph hypotheses and normalization must be
retained when importing the proof.

### 2.2 Exact contraction and reconstruction

For an operator compression $C$ and a dynamical map $D$, the reduced map $M$
satisfying $CD=MC$ on the range of $C$ exists precisely if
$\ker C\subseteq\ker(CD)$. A quotient with this property need not, by itself,
preserve the complete spectrum. The complement must also be controlled.

For a self-adjoint operator $H-E_0$ written in blocks

$$H-E_0=\begin{pmatrix}A&B\\B^*&D\end{pmatrix},$$

the energy-dependent Schur complement is

$$S(z)=A-zI-B(D-zI)^{-1}B^*.$$

Where $D$ is invertible, the reconstruction map of an eigenvector at $z$ is
$u\mapsto(u,-(D-zI)^{-1}B^*u)$. The resolvent identity yields

$$S(z)=S(0)-z[I+BD^{-1}(D-zI)^{-1}B^*].$$

A useful rigorous sufficient estimate on a vacuum-orthogonal decomposition is as
follows. Suppose $D\ge dI>0$, $S(0)\ge sI>0$, $r=\|D^{-1}B^*\|<\infty$, and the
block quadratic forms and factorizations are defined on compatible domains. Then
for $0\le z\le d/2$, $S(z)\ge [s-z(1+2r^2)]I$. Positivity of the block
factorization gives

$$\inf\sigma(H-E_0)\big|_{\Omega^\perp}\ge\min\{d/2,\ s/(1+2r^2)\}.$$

This statement uses the vacuum-orthogonal space, not an unrestricted block
decomposition with an unaccounted zero mode. A Born–Oppenheimer potential is not
automatically the exact Schur complement. An energy-dependent inverse and its
norm are necessary for the full dynamical argument.

## 3. Classical vacuum valley and harmonic witness

On a periodic cubic spatial lattice, take

$$U_1(x)=e^{i\theta\sigma_3/N},\qquad U_2(x)=U_3(x)=I.$$

Every plaquette equals the identity; the classical magnetic barrier is zero. The
isolated tangential kinetic operator in the recorded normalization is
$-g^2\partial_\theta^2/(8L)$. The non-Abelian charged harmonic eigenvalues are

$$\lambda_\pm(n,\theta)=4\left[\sin^2\frac{\pi n_1\pm\theta}{N}+\sin^2\frac{\pi n_2}{N}+\sin^2\frac{\pi n_3}{N}\right].$$

The reported frequency sum at $\theta=\pi/2$ gives:

| $N$ | $L\times$ harmonic barrier (recorded KS convention) |
|-----|------|
| 4 | 2.443024 |
| 8 | 2.300651 |
| 16 | 2.277092 |
| 32 | 2.271853 |
| 64 | 2.270576 |
| 128 | 2.270259 |

The data support a harmonic $1/L$ scale. They are numerical results reported in
the research conversation, **not a rigorous infinite-volume extrapolation**. A
global torus valley is not automatically a local excitation in the
infinite-volume vacuum representation.

## 4. Nonlinear spatially constant modes

For three variables $X_i$ in the Lie algebra, define the reduced operator

$$H_{\rm null}= -\frac{g^2}{2L}\sum_i\Delta_{X_i}+\frac{1}{4g^2L}\sum_{i<j}\|[X_i,X_j]\|^2.$$

The unitary dilation $X_i=g^{2/3}x_i$ gives $H_{\rm null}=g^{2/3}h_G/L$, where

$$h_G=-\frac12\sum_i\Delta_{x_i}+\frac14\sum_{i<j}\|[x_i,x_j]\|^2.$$

### 4.1 Confining lower bound

For each ordered pair $i\ne j$, assign kinetic energy $-\Delta_{x_j}/8$ and
potential $\|[x_i,x_j]\|^2/8$. The remaining kinetic energy is
$-\sum_j\Delta_{x_j}/4$. For fixed $x_i$, the transverse oscillator lower bound
for each ordered pair is $\|\operatorname{ad}_{x_i}\|_1/8$, including
zero-frequency directions by nonnegativity. Summing gives

$$h_G\ge -\frac14\sum_i\Delta_{x_i}+\frac14\sum_i\|\operatorname{ad}_{x_i}\|_1.$$

For a compact simple Lie algebra, the adjoint map is injective; compactness of
the unit sphere gives $\|\operatorname{ad}_x\|_1\ge c_G\|x\|$ with $c_G>0$. This
implies compact resolvent for the reduced Friedrichs operator. The positive heat
semigroup of this scalar Schrödinger operator implies a simple positive ground
state; by symmetry it is invariant under the adjoint action. The invariant
subspace consequently has a positive first excitation gap. The argument does not
require a nontrivial group center. In the Abelian case the confining term
vanishes.

For SU(2) with the cross-product normalization,
$\|\operatorname{ad}_x\|_1=2\|x\|$, hence $h\ge-\sum_i\Delta_i/4+\sum_i\|x_i\|/2$.

The research record reports the following reduced SU(2) energy enclosures:

$$2.783636\le E_0\le3.375000,\qquad 3.478061\le E_1\le5.113174,$$

and therefore

$$0.103061\,g^{2/3}/L\le\Delta_{\rm null}\le2.329539\,g^{2/3}/L.$$

These numerical enclosures are retained as reported, pending import of the
detailed spectral certificates and their symmetry-sector analysis. The general
qualitative gap result above is independent of these decimals. **The reduced gap
goes to zero at fixed coupling as $L\to\infty$**; a multiplicative transfer alone
does not provide a positive physical mass.

## 5. Removal of double counting in the harmonic potential

Van Baal and Koller [2, Eqs. (4.4), (4.7), (4.8)] give, in their convention with
$C=2\theta$,

$$V_1(C)=\frac4{\pi^2L}\sum_{n\in\mathbb Z^3\setminus\{0\}}\frac{\sin^2(n_1C/2)}{|n|^4}.$$

The constant modes already quantized in Section 4 contribute $2|C|/L$ at
harmonic order. For $0\le C\le\pi$ the remaining one-loop contribution is

$$V_\perp(C)=V_1(C)-2C/L=-\frac{C^2}{\pi L}+\frac8{\pi L}\sum_{n\ge1}a_n\sin^2(nC/2),$$

where $0<a_n<5\pi^2 e^{-2\pi n}/n$. The factor $4/\pi$ in the resummed expression
for $V_1$ is **not** the prefactor of the original three-dimensional sum (both
$4/\pi^2$ in (4.4) and $4/\pi$ in the resummed (4.7) are correct in their own
conventions; the resummation changes the prefactor).

The inequality $\sin^2(nC/2)\le n^2C^2/4$ and the geometric sum give

$$-\frac{C^2}{\pi L}\le V_\perp(C)\le-\left(1-\frac{10\pi^2 e^{-2\pi}}{(1-e^{-2\pi})^2}\right)\frac{C^2}{\pi L}.$$

The bracket is greater than 0.815. In this convention the reported endpoint
value is $LV_\perp(\pi)\simeq-3.072703$. This is a relative one-loop potential,
not a statement that the full energy operator is negative. The two harmonic
conventions used in Sections 3 and 5 have not been independently reconciled in
the supplied implementation records.

### 5.1 Harmonic UV remainder

Poisson summation of the heat trace with momenta $(2\pi n+Ce_1)/L$ cancels the
zero-winding term under subtraction at $C=0$. In the normalization of $V_1$, the
excluded proper-time interval $0<t<\Lambda^{-2}$ contributes

$$R_\Lambda(C)=\frac4{\pi^2L}\sum_{w\ne0}\frac{\sin^2(w_1C/2)}{|w|^4}(1+X_w)e^{-X_w},\qquad X_w=\Lambda^2L^2|w|^2/4.$$

Hence

$$0\le R_\Lambda(C)\le V_1(C)(1+\Lambda^2L^2/4)e^{-\Lambda^2L^2/4}.$$

This is an exact harmonic proper-time remainder, not a cancellation theorem for
interacting diagrams.

## 6. Kinetic and dynamical transverse terms

For a single oscillator with positive frequency $\omega(C)$, use the normalized
real vacuum $\chi_C(y)=(\omega/\pi)^{1/4}e^{-\omega y^2/2}$. Direct
differentiation gives

$$\partial_C\chi_C=-\frac{\omega'}{2\sqrt2\,\omega}|2_C\rangle,\qquad \|\partial_C\chi_C\|^2=\frac18(\omega'/\omega)^2.$$

For the slow kinetic operator $-g^2\partial_C^2/(2L)$, the off-diagonal block on
a slow amplitude $f$ is exactly

$$B^*f=-\frac{g^2}{2L}(2f'\partial_C\chi_C+fQ\partial_C^2\chi_C)$$

in this harmonic moving-fiber model. The coupling is a differential operator; a
constant unit coupling cannot be substituted for it.

With $p_n=2\pi n+Ce_1$, the reported relative diagonal frequency correction with
fixed polarization basis satisfies

$$|\Delta V_{\rm kin}(C)|\le (3/\pi^2+1/60)g^2C^2/L\simeq0.320631\,g^2C^2/L.$$

The estimate follows from $|\partial_1^2(x_1^2/|x|^4)|\le6/|x|^4$, symmetric
momentum pairing and $\sum_{n\ne0}|n|^{-4}\le4\pi^2+\pi^4/45$. It does not
include derivatives of the polarization basis or the complete gauge constraints.

The frozen harmonic inverse for the coefficient of $|f'|^2$, per real oscillator
mode family, gives

$$\Sigma_\partial(C)=\frac{g^4}{16L}\sum_{n\ne0}\frac{p_{n,1}^2}{|p_n|^5},\qquad R_\partial(C)=\frac{g^4}{32}\sum_{n\ne0}\frac{p_{n,1}^2}{|p_n|^6}.$$

For a symmetric spherical mode cutoff $M$,

$$\Sigma_\partial(C)=\frac{g^4}{96\pi^2L}\log M+O(g^4/L),$$

while $R_\partial$ converges in the UV. These are frozen-inverse coefficients,
not bounds on the full operator norm of the reconstruction map. The logarithm
follows by comparison of the homogeneous summand with its radial integral, using
the spherical angular mean of the squared first coordinate, $1/3$.

## 7. A nonlinear transverse comparison operator

For two noncommuting transverse modes proportional to $\cos(2\pi x_1/L)$, the
recorded quantization gives

$$H_{\perp,2}=L^{-1}[-g^2(\partial_u^2+\partial_v^2)+\pi^2(u^2+v^2)/(2g^2)+3u^2v^2/(32g^2)].$$

Comparing with the unperturbed oscillator and using Gaussian trial states gives

$$\frac{\sqrt2\pi-3g^2/(64\pi^2)}L\le\Delta_{\perp,2}\le\frac{\sqrt2\pi+9g^2/(64\pi^2)}L.$$

For the upper bound, the even vacuum and odd one-quantum trial state have zero
off-diagonal matrix element by parity. Their quartic expectation corrections are
$3g^2/(64\pi^2)$ and $9g^2/(64\pi^2)$ respectively. The unperturbed gap is
$\sqrt2\pi/L$. The reported independent Rust calculation at $g=1$ gives
$L\Delta\simeq4.452382$. This is a comparison operator, not an invariant
physical subspace of the full field theory; its gap is not a lower bound for
that theory.

## 8. Collective quartic and cubic interactions

Let $A_i=C_i/L+b_i(x)$, with $b$ having zero spatial mean and commuting constant
background $C_i$. Then

$$F_{ij}=D_i^{(C)}b_j-D_j^{(C)}b_i+[b_i,b_j],\qquad D_i^{(C)}=\partial_i+L^{-1}\operatorname{ad}_{C_i}.$$

Using the common magnetic normalization $V=(4g^2)^{-1}\sum_{i<j}\int\|F_{ij}\|^2$,
define

$$V_3=\frac1{2g^2}\sum_{i<j}\int\langle D_i^{(C)}b_j-D_j^{(C)}b_i,[b_i,b_j]\rangle,\qquad V_4=\frac1{4g^2}\sum_{i<j}\int\|[b_i,b_j]\|^2.$$

### 8.1 Quartic reference expectation

At zero background in a rotationally and color-symmetric Gaussian reference
system with local covariance $\mathbb E\, b_i^a b_j^b=\sigma_\Lambda^2\delta_{ij}\delta^{ab}$,
Wick contraction gives

$$\mathbb E\,V_4=\frac{3C_A\dim G}{4g^2}L^3\sigma_\Lambda^4,$$

where $\sum_{cd}f_{acd}f_{bcd}=C_A\delta_{ab}$. In the same fixed Gaussian
reference, adding a classical field $h$ changes this expectation by

$$\frac{C_A\sigma_\Lambda^2}{2g^2}\int\sum_i\|h_i\|^2+\frac1{4g^2}\int\sum_{i<j}\|[h_i,h_j]\|^2.$$

For commuting $h_i=C_i/L$ and $\omega(k)=c|k|$, the first term is asymptotic to

$$\frac{C_A\Lambda^2 L}{24c\pi^2}\sum_i\|C_i\|^2.$$

It is a regulator-dependent local quadratic term, **not a physical mass**. A
complete gauge-consistent calculation must include all countervailing
contributions; its cancellation is not proved by the isolated Wick expectation.
At nonzero background the Gaussian covariance generally is not color-isotropic;
the preceding formula is not a substitute for the actual background-dependent
expectation.

### 8.2 Actual cubic tensor in a transverse mode basis (new derivation)

At finite mode cutoff choose a real orthonormal basis $u_\alpha$ of retained
transverse vector modes with strictly positive quadratic frequencies, normalized
in spatial $L^2$. For the harmonic normalization
$H_2=\sum_\alpha[-g^2\partial_{q_\alpha}^2/2+\omega_\alpha^2 q_\alpha^2/(2g^2)]$,
set

$$e_\alpha=\frac{g}{\sqrt{2\omega_\alpha}}u_\alpha,\qquad b_i(x)=\sum_\alpha e_{\alpha,i}(x)(a_\alpha+a_\alpha^*).$$

Inserting into $V_3$ and symmetrizing all three indices gives the exact magnetic
cubic tensor

$$\Gamma_{\alpha\beta\gamma}=\frac1{2g^2}\sum_{\pi\in S_3}\sum_{i<j}\int\left\langle D_i^{(C)} e_{\pi(\alpha),j}-D_j^{(C)} e_{\pi(\alpha),i},\,[e_{\pi(\beta),i},e_{\pi(\gamma),j}]\right\rangle d^3x.$$

Here $\pi$ permutes the three index slots, and
$V_3=(1/6)\sum\Gamma_{\alpha\beta\gamma}x_\alpha x_\beta x_\gamma$ with
$x_\alpha=a_\alpha+a_\alpha^*$. This expression is independent of any arbitrary
unit coupling and includes the actual Lie bracket and background covariant
derivative. It is the magnetic vertex only, not a claim that gauge fixing adds no
other terms.

**Lemma (absence of a one-particle Wick term in the nonzero-momentum sector).**
Assume a constant background, a translation-invariant Gaussian covariance and a
translation-invariant mode cutoff with zero ordinary spatial momentum excluded.
Then

$$\sum_\beta\Gamma_{\alpha\beta\beta}=0\quad\text{for every retained mode }\alpha.$$

*Proof.* Wick contractions of two fields at the same spatial point, including
those with a covariant derivative, are spatially constant by translation
invariance. The contracted cubic expression is therefore an integral of a
constant coefficient against the remaining nonzero-momentum field or its
covariant derivative. The field has zero spatial mean; periodic derivatives
integrate to zero, and the constant background bracket of its integral also
vanishes. Thus each linear Wick functional is zero. Equivalently, a contraction
pairs opposite momenta and translation invariance forces the external momentum to
be zero, which is not retained. The conclusion applies to this specified magnetic
interaction, not to an arbitrary field-dependent gauge measure. It also does not
exclude induced zero-mode terms in an enlarged calculation. $\square$

### 8.3 Second-order magnetic self-energy

The vacuum expectation of $V_3$ vanishes. Wick decomposition into the one- and
three-particle sectors gives

$$\Sigma_3=\frac16\sum_{\alpha\beta\gamma}\frac{|\Gamma_{\alpha\beta\gamma}|^2}{\omega_\alpha+\omega_\beta+\omega_\gamma}+\frac14\sum_\alpha\frac{|\sum_\beta\Gamma_{\alpha\beta\beta}|^2}{\omega_\alpha}.$$

The inverse is on the harmonic vacuum complement. Under the conditions of the
preceding lemma the second sum vanishes exactly. The second-order energy
coefficient is $-\Sigma_3$. Thus the magnetic correction at order $g^2$ is the
quartic reference expectation minus this three-particle sum, with both terms
evaluated at the same background. Gauge-measure, Coulomb/Gauss, kinetic and
counterterm contributions are not included here.

### 8.4 Finite-mode scaling (new derivation)

Fix a dimensionless set of Fourier indices and a constant dimensionless
background $C$. Under $x=Ly$ and $u_\alpha(x)=L^{-3/2}\widetilde u_\alpha(y)$,
$\omega_\alpha=L^{-1}\widetilde\omega_\alpha$ and $e_\alpha=gL^{-1}\widetilde e_\alpha$.
Consequently,

$$\Gamma_{\alpha\beta\gamma}=\frac gL\widetilde\Gamma_{\alpha\beta\gamma},\qquad \Sigma_3=\frac{g^2}L\widetilde\Sigma_3,\qquad \mathbb E\,V_4=\frac{g^2}L\widetilde V_4.$$

Therefore a fixed finite set of nonzero modes, even with its second-order
magnetic interactions, **cannot generate an $L$-independent energy scale at fixed
$g$.** This conclusion does not extend to an increasing physical momentum cutoff,
interacting running coupling, or the nonperturbative infinite-volume limit
without uniform estimates. The dimensionless coefficients depend on the cutoff,
background and group.

## 9. Low-energy counterprobe and scope controls

For a normalized local Wilson-loop trace $W_{C_i}$ on each of $M$ edge-disjoint
contractible loops, set $O_R=M^{-1}\sum_i W_{C_i}^2$. The prior SU(2)
ground-state transform and gradient estimate give, in the recorded KS convention
and geometric packing,

$$\psi_R=\frac{(O_R-\mathbb E_\nu O_R)\Omega}{\sqrt{\operatorname{Var}_\nu O_R}},\qquad \langle\psi_R,(H-E_0)\psi_R\rangle\le\frac{4g^2}{R\operatorname{Var}_\nu O_R}.$$

If $R\operatorname{Var}_\nu O_R/g^2\to\infty$ and a corresponding normalized
physical state sequence survives the continuum limit, it provides a counterprobe
to a positive gap, not a proof of one. **No gap or clustering hypothesis may be
used to dismiss this probe.** A distinct XOR parity covariance cannot be
identified with the Wilson variance without a quantitative bridge.
Nonsummability of a susceptibility alone does not imply the required growth rate.
Maxwell must remain gapless even when a chosen Wilson observable fails to detect
its soft modes. The centerless group $G_2$ checks independence from the group
center.

## 10. Exact reconstruction from continuum energy moments

This section adds the analytical developments following v0.1. We use the
continuum construction described in the external informalization [3] as a
reference mathematical witness, not as an assumption of external physical
completeness. The statements below are conditional on the specified reconstructed
theory and its domain and density properties. They do not identify the
finite-volume null-mode decomposition of Sections 3–8 with the continuum
decomposition constructed here.

### 10.1 Local infrared input and inverse energy forms

Fix a phase $\xi$ of the external construction and write $H=H_\xi\ge0$, with
$H\Omega=0$. Work on $\mathcal K=\Omega^\perp$. The source manuscript
[3, Lemma 17.9] states that for a finite linear combination of compactly smeared
field words $A$, and $v=(A-\langle\Omega,A\Omega\rangle I)\Omega$,

$$\mu_v((0,u])\le M_Au^2,\qquad 0<u\le1,$$

where $\mu_v$ is the energy spectral measure of $v$. The constant is uniform in
the phase for fixed $A$; it is not asserted to be uniform over all normalized
vectors. The same lemma identifies the kernel of $H$ within each phase with the
vacuum line. Lemma 17.8 identifies the OS and relativistic reconstructed spaces
by a unitary intertwining the heat semigroups. The local translation identity is
given in Eq. (17.13) and Lemma 17.11, subject to their support conditions. The
source has been checked at the level of the published informal manuscript, not by
compiling its Lean implementation. Energies in the estimates below are expressed
in the fixed reference units of the infrared estimate.

**Proposition 10.1 (finite inverse energy form).** For the above $v$,

$$\|H^{-1/2}v\|^2\le 2M_A+\|v\|^2.$$

*Proof.* Put $F(u)=\mu_v((0,u])$. Stieltjes integration by parts gives

$$\int_{(0,1]} E^{-1}\,d\mu_v(E)=F(1)+\int_0^1 F(u)u^{-2}\,du\le2M_A.$$

The boundary term at zero vanishes by $F(u)\le M_Au^2$. The remaining integral
over $(1,\infty)$ is at most $\|v\|^2$. All inverse powers are taken on
$\mathcal K$ through the spectral calculus. In particular, this is a form bound,
not an assertion that $v\in\operatorname{Dom}(H^{-1})$. $\square$

For $0<\varepsilon\le1$, splitting the spectral integrals at $\varepsilon$ and $1$
yields

$$0\le \int_{(0,\infty)}\frac{\varepsilon}{E(E+\varepsilon)}\,d\mu_v(E)\le\varepsilon\left[M_A\left(3+2\log\frac1\varepsilon\right)+\|v\|^2\right],$$

$$\|(H+\varepsilon I)^{-1}v\|^2\le M_A\left(2+2\log\frac1\varepsilon\right)+\|v\|^2.$$

For the first inequality the low-energy interval contributes at most
$2M_A\varepsilon$, the middle interval at most $\varepsilon M_A(1+2\log(1/\varepsilon))$,
and the high-energy interval at most $\varepsilon\|v\|^2$. For the second, the low
interval contributes at most $M_A$, the middle at most
$M_A(1+2\log(1/\varepsilon))$, and the high interval at most $\|v\|^2$. These
bounds follow by the same integration-by-parts argument. The logarithm is an
upper bound on the possible growth of the inverse second moment, not a proof of a
divergence.

Let $P$ project onto a fixed finite-dimensional subspace spanned by such vectors.
On $\operatorname{Ran}P$, let $R_\varepsilon=P(H+\varepsilon I)^{-1}P$ and define
$R_0$ by the inverse energy form. Since the finite-dimensional form is positive
definite, the estimates above imply

$$\|R_\varepsilon-R_0\|=O(\varepsilon\log(1/\varepsilon)),\qquad \|R_\varepsilon^{-1}-R_0^{-1}\|=O(\varepsilon\log(1/\varepsilon))$$

as $\varepsilon\downarrow0$, with constants depending on the chosen subspace.
Indeed a finite spanning family yields a common quadratic bound by
Cauchy–Schwarz, and inverse continuity follows from the positive smallest
eigenvalue of $R_0$. For $\varepsilon>0$ the exact constrained energy identity is

$$\langle f,R_\varepsilon^{-1}f\rangle=\inf_{P\psi=f}\left(\|H^{1/2}\psi\|^2+\varepsilon\|\psi\|^2\right),$$

where $f\in\operatorname{Ran}P$ and the infimum is over the form domain. Its
minimizer is $(H+\varepsilon I)^{-1}P R_\varepsilon^{-1}f$. The energy cross term
against every variation in $\ker P$ vanishes by the constraint. The convergence
of the compressed inverse form alone does not ensure convergence of the
minimizing vectors in Hilbert norm at $\varepsilon=0$.

### 10.2 Time differences: dense states with finite inverse second moment

For real $t$, define $w_t=(e^{itH}-I)v$. Translation covariance identifies this
with a difference of local smeared word states at finite time separation. The
spectral theorem gives

$$d\mu_{w_t}(E)=4\sin^2(tE/2)\,d\mu_v(E),$$

and hence

$$\mu_{w_t}((0,u])\le t^2M_Au^4,\qquad \|H^{-1}w_t\|\le |t|\,\|v\|.$$

The second bound uses $|e^{itE}-1|\le |tE|$ and does not require the infrared
bound of Lemma 17.9. The first uses that bound to obtain the improved power $4$.
Both estimates are exact spectral-calculus consequences.

If $\mathcal D_0\subset\mathcal K$ is the dense centered local word domain, then

$$\overline{\operatorname{span}\{(e^{itH}-I)v:v\in\mathcal D_0,\ t\in\mathbb R\}}=\mathcal K.$$

Indeed, a vector orthogonal to the span is fixed by all $e^{itH}$, so it belongs
to $\ker H\cap\mathcal K=\{0\}$. This establishes density, not uniform
conditioning of the time-difference map. In particular, replacing $\|v\|$ on the
right of the inverse estimate by a uniform constant times $\|w_t\|$ has not been
justified. No gap follows from density of the inverse-operator domain.

### 10.3 Exact moment reconstruction without a complementary gap

**Theorem 10.2 (finite-dimensional energy-minimizing lift).** Let $H$ be a
nonnegative self-adjoint operator on $\mathcal K$ with $\ker H=\{0\}$. Choose
linearly independent smooth centered local vectors
$v_1,\ldots,v_n\in\operatorname{Dom}(H^2)$. In the continuum word representation,
the needed regularity is obtained from smooth time translations and
differentiation of compact test functions; the domain hypothesis is explicitly
required for the theorem. Define

$$V:\mathbb C^n\to\mathcal K,\qquad Vc=\sum_{i=1}^n c_i v_i,\qquad M_k=V^*H^kV\quad(k=0,1,2,3).$$

Here $M_3$ denotes the quadratic-form moment $(H^{3/2}V)^*(H^{3/2}V)$, so no
$\operatorname{Dom}(H^3)$ assumption is needed. The matrices $M_0,M_1,M_2$ are
positive definite by independence and injectivity of $H$. Set

$$J=HV M_2^{-1/2},\qquad P=JJ^*,\qquad Q=I-P.$$

Then $J^*J=I$ and $P$ is the orthogonal projection onto $H\operatorname{Ran}V$.
For every $c\in\mathbb C^n$ the unique energy-minimizing lift with $P\psi=Jc$ is

$$\boxed{\Psi c=V M_1^{-1}M_2^{1/2}c.}$$

The exact contracted energy operator is

$$\boxed{S=M_2^{1/2}M_1^{-1}M_2^{1/2}.}$$

*Proof.* Direct multiplication gives

$$J^*\Psi=M_2^{-1/2}M_1M_1^{-1}M_2^{1/2}=I,\qquad H\Psi=J M_2^{1/2}M_1^{-1}M_2^{1/2}=JS.$$

Thus $QH\Psi=0$. Every admissible $\psi\in\operatorname{Dom}(H^{1/2})$ with
$P\psi=Jc$ has the form $\psi=\Psi c+\eta$ with $P\eta=0$. Since
$\Psi c\in\operatorname{Dom}(H)$, the cross term vanishes:

$$\|H^{1/2}\psi\|^2=\langle\Psi c,H\Psi c\rangle+\|H^{1/2}\eta\|^2=c^*Sc+\|H^{1/2}\eta\|^2.$$

The last term is nonnegative, and vanishes only for $\eta=0$. Consequently the
minimum is attained by the stated lift. This argument imposes no positive lower
spectral threshold on $QHQ$. $\square$

### 10.4 Self-energy and reconstruction norm

For the block decomposition induced by $J$ and $Q$, let $A=J^*HJ$ and
$B^*=QHJ$. Define $D$ as the self-adjoint operator associated with the
restriction of the closed energy form to $\operatorname{Ran}Q$. This form is
densely defined there since $\operatorname{Ran}P\subset\operatorname{Dom}(H)$. On
vectors in $\operatorname{Dom}(H)\cap\operatorname{Ran}Q$ it acts as $QH$. The
domain specification avoids assuming that an unbounded algebraic compression is
automatically self-adjoint.

The uncontracted energy matrix and the exact static reduction are

$$A=M_2^{-1/2}M_3M_2^{-1/2},$$

$$\boxed{\Sigma=A-S=M_2^{-1/2}M_3M_2^{-1/2}-M_2^{1/2}M_1^{-1}M_2^{1/2}\succeq0.}$$

The inequality follows because the trial lift $Jc$ is admissible and its energy
is at least the minimum. Since $\Psi=J+Q\Psi$ and $QH\Psi=0$,

$$D\, Q\Psi=-B^*,\qquad D^{-1}B^*=-Q\Psi.$$

The inverse here is the inverse on $\operatorname{Ran}D$: the displayed equation
proves that the columns of $B^*$ belong to that range, even if $0$ lies in the
continuous spectrum of $D$. Injectivity follows from the positive form on
$\mathcal K$. The operator $D^{-1}$ is not asserted to be bounded on arbitrary
complement vectors. Furthermore, $B\,Q\Psi=S-A$ and thus $BD^{-1}B^*=\Sigma$ on
the finite visible space.

The exact norm of the eliminated part is

$$\boxed{r^2=\|D^{-1}B^*\|^2=\|M_2^{1/2}M_1^{-1}M_0M_1^{-1}M_2^{1/2}-I\|.}$$

Indeed $\Psi^*\Psi=I+(Q\Psi)^*(Q\Psi)$, so this positive matrix difference gives
the squared norm. These formulas account for all energy-minimizing complement
directions for the chosen projection. They determine the static Schur form and
its lift, not the full energy-dependent self-energy $B(D-zI)^{-1}B^*$ at nonzero
$z$, nor the entire complement spectrum. This distinction is essential for the
state-space audit in Section 2.

### 10.5 Quantitative local control from the continuum infrared bound

For the finite family above assume $M_0\succeq\kappa I$ with $\kappa>0$, and
$\mu_{Vc}((0,u])\le M\|c\|^2u^2$ for $0<u\le1$. A fixed family admits such a
common $M$ by combining the individual bounds using the triangle inequality for
the spectral projection. The vacuum component has already been removed. Hence

$$c^*M_1c\ge u\,\mu_{Vc}((u,\infty))\ge u(\kappa-Mu^2)\|c\|^2.$$

If $M>0$, put $u_*=\min(1,\sqrt{\kappa/(2M)})$; if $M=0$, put $u_*=1$. Then

$$\boxed{M_1\succeq \frac{\kappa u_*}{2}I,\qquad 1+r^2\le \frac{4\|M_2\|\,\|M_0\|}{\kappa^2u_*^2}.}$$

The latter bound follows from submultiplicativity of the norm in Section 10.4.
For a fixed finite family it is finite. Uniformity over phases requires
phase-uniform nondegeneracy and moment bounds; uniformity over growing state
spaces is not established.

### 10.6 Extraction of energy moments from the reference theory

The moment matrices have a direct expression in the physical Euclidean time
pairings. For centered local states $v_i$ let

$$C_{ij}(t)=\langle v_i,e^{-tH}v_j\rangle,\qquad t\ge0.$$

By the spectral calculus, with the regularity hypotheses of Theorem 10.2,

$$(M_k)_{ij}=(-1)^k\left.\frac{d^k}{dt^k}C_{ij}(t)\right|_{t=0^+},\qquad k=0,1,2,3.$$

The external OS comparison permits calculation of the same matrices in either
reconstructed representation. Smooth translation derivatives can also be
evaluated on the smeared word states. This identifies the concrete correlation
data required for applying the reconstruction to Yang–Mills, but does not
calculate their non-Abelian values. No equality between these local energy
matrices and the earlier finite-volume null-mode matrices is asserted.

### 10.7 Maxwell control: exact gapless reconstruction

For a free Maxwell magnetic one-photon vector with a radial Gaussian momentum
profile (normalized energy density proportional to $E^3e^{-R^2E^2}$), its scalar
energy moments are

$$M_k=R^{-k}\frac{\Gamma((k+4)/2)}{\Gamma(2)}.$$

The Gaussian profile is a smooth rapidly decaying comparison state, not a
compactly supported test. In particular,

$$M_0=1,\quad M_1=\frac{3\sqrt\pi}{4R},\quad M_2=\frac2{R^2},\quad M_3=\frac{15\sqrt\pi}{8R^3}.$$

The formulas above give

$$\boxed{S_{\rm Maxwell}=\frac8{3\sqrt\pi R}\longrightarrow0,\qquad r_{\rm Maxwell}^2=\frac{32}{9\pi}-1\approx0.13177.}$$

Also $A_{\rm Maxwell}=15\sqrt\pi/(16R)$, and
$\Sigma_{\rm Maxwell}=(15\sqrt\pi/16-8/(3\sqrt\pi))/R\ge0$. This control preserves
the gapless behavior despite a bounded reconstruction norm. It also demonstrates
that even exact local reconstruction and good conditioning of an individual lift
do not imply a positive global threshold. The Maxwell example is not a
counterexample to the Clay statement, which concerns compact simple non-Abelian
groups.

### 10.8 Status and relation to the audit

The static energy form, its exact lift, and its eliminated-state norm are now
determined by four finite physical energy moments without assuming a
complementary gap. The time-difference construction provides a dense family with
finite inverse second moments. These are analytical additions, with the explicit
domain and phase hypotheses stated above, pending independent review. They do not
establish uniform control as the family grows or the regulator is removed. In
particular:

- A finite or dense collection of controlled lifts does not rule out a soft mode
  in its complement. Density in Hilbert norm alone does not imply uniform energy
  coercivity.
- The transformed visible space is a specific choice $H\operatorname{Ran}V$; its
  results cannot be transferred to an independently chosen physical block
  projection without proof.
- The local word norm and its spectral information are defined within the
  reference construction. Completeness relative to an independently specified
  physical theory, renormalized Wilson-loop states, and possible phase selection
  effects remain distinct audit questions.
- No mass-gap assumption, exponential clustering premise, or nonperturbative
  cancellation has been used or derived. The actual non-Abelian energy moments
  and the full energy-dependent complement dynamics remain to be controlled.

## 11. Remaining proof requirements

The current calculations control reduced, harmonic and perturbative
contributions. The principal missing estimate concerns the collective,
renormalized, nonperturbative transverse interaction in the complete physical
Hilbert space. The following steps are **not** supplied by the preceding results:

1. Evaluate the background-dependent cubic and quartic contributions, together
   with the gauge constraints, kinetic measure and all renormalization terms,
   within one consistent regulator. The perturbative cancellation of local
   gauge-forbidden artifacts must not be mistaken for a nonperturbative spectral
   estimate.
2. Extend the exact static reconstruction of Section 10 to growing physical
   state spaces, evaluate the actual non-Abelian energy moments, and control the
   eliminated spectrum and the energy-dependent dynamical reconstruction
   uniformly. Show an actual volume- and cutoff-uniform lower bound, or construct
   admissible low-energy states. A reformulation of the spectral gap is not a
   proof of the required bound.
3. Identify the same nontrivial four-dimensional continuum Yang–Mills theory and
   establish the axioms and required short-distance behavior. The external
   construction [3] is reported by its authors and an independent review group
   (10 November 2026; statement of 25 November 2026) to construct, for each
   compact simple gauge group, a relativistic four-dimensional quantum theory as
   a continuum limit of the Wilson lattice theory, satisfying the
   Osterwalder–Schrader axioms for the component theories with a Wightman
   reconstruction. Not established there are the uniqueness of the
   infinite-volume limit and the mass gap; the review group also records that the
   full proof has not yet been completely worked through. Use of [3] as a
   reference witness therefore does not presuppose its physical completeness, and
   the gap and uniqueness layers it leaves open are precisely the layers this
   program targets. If relying on the Lean implementation, pin its revision and
   independently audit the renormalized observable family, phase selection,
   null-space quotient and preservation of spectral information. No Lean
   compilation or revision-level audit is claimed in this draft.
4. Extend a positive result to every compact simple gauge group. For a negative
   result, distinguish a counterexample to one construction from a refutation of
   the full existential statement in [1].

**Clay scope.** The problem [1, §§4–5] requires the existence of a nontrivial
four-dimensional Yang–Mills quantum theory for each compact simple $G$ with
$0<m_G<\infty$ and sufficiently strong quantum field axioms. It does **not**
require uniqueness of all infinite-volume limits, Borel summability, a
confinement proof, the computation of all perturbative orders, or a specific
mass-generation mechanism. Demanding any of these as a precondition is stricter
than the stated problem.

The full state-space audit remains mandatory throughout. Neither a static
potential barrier, a gluon mass in a gauge-fixed propagator, a positive
finite-volume eigenvalue, nor a finite numerical calculation alone establishes
the target mass gap.

## 12. Conclusion

The program has separated several inequivalent barriers, obtained a
group-independent confinement mechanism for a reduced quantum operator, and
calculated explicit components of transverse reconstruction. The new cubic tensor
and the exact nonzero-momentum Wick cancellation remove one unnecessary term from
the finite-cutoff magnetic self-energy calculation. They do not determine the
finite interacting remainder or its infrared spectral effect. Section 10 supplies
exact local reconstruction and norm formulas and a Maxwell control, but leaves
uniform estimates on the actual non-Abelian moments and the complement open. **A
complete proof cannot yet be written; the present manuscript is a structured
record of the established scope and the remaining mathematical work.**

## References and provenance

[1] A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, official Clay problem
description, §§4–6.6.
<https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf>

[2] P. van Baal and J. Koller, *QCD on a Torus, and Electric Flux Energies from
Tunneling*, Annals of Physics 174 (1987), 299–371, especially p. 314,
Eqs. (4.4)–(4.8). <https://doi.org/10.1016/0003-4916(87)90032-7> ; author-hosted
PDF: <https://www.ilorentz.org/research/vanbaal/DECEASED/HOME/JOUR/APNY174_299.pdf>

[3] *The construction of four-dimensional quantum Yang–Mills theory*, Yang–Mills
informalization, draft of 13 November 2026, §§17.2–18, especially Lemmas
17.8–17.11 and Eq. (17.13).
<https://mgubi.org/yang-mills-informalization/manuscript/main.html> (accessed
3 December 2026). Source inspected at manuscript level; no independent Lean
compilation or revision-level verification is claimed.

**Background references for the standard tools used above.** These are the
standard sources for the named constructions; they are not all cited inline. The
volume and page data are the commonly recorded ones and were not re-checked
against the originals in this session.

[4] K. G. Wilson, *Confinement of quarks*, Phys. Rev. D **10** (1974) 2445–2459.
(Wilson lattice gauge theory; §§2, 5.)

[5] J. Kogut and L. Susskind, *Hamiltonian formulation of Wilson's lattice gauge
theories*, Phys. Rev. D **11** (1975) 395–408. (KS Hamiltonian; §§2–4.)

[6] K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions*,
Comm. Math. Phys. **31** (1973) 83–112; **II**, Comm. Math. Phys. **42** (1975)
281–305. (OS axioms and reconstruction; §10.)

[7] R. F. Streater and A. S. Wightman, *PCT, Spin and Statistics, and All That*,
Benjamin, New York, 1964 (Princeton Landmarks reprint, 2000). (Wightman axioms;
§§1, 10.)

[8] M. Reed and B. Simon, *Methods of Modern Mathematical Physics*, vols. I
(Functional Analysis) and IV (Analysis of Operators), Academic Press, 1972–1978.
(Self-adjointness, quadratic forms, spectral calculus; §§2, 10.)

[9] J. Glimm and A. Jaffe, *Quantum Physics: A Functional Integral Point of
View*, 2nd ed., Springer, 1987. (Constructive QFT background; §10.)

[10] B. Simon, *Functional Integration and Quantum Physics*, Academic Press,
1979 (AMS Chelsea reprint, 2005). (Positivity of the heat semigroup and
simplicity of the ground state; §4.1.)

[11] H. Feshbach, *Unified theory of nuclear reactions*, Ann. Phys. **5** (1958)
357–390; V. Bach, J. Fröhlich and I. M. Sigal, *Renormalization group analysis of
spectral problems in quantum field theory*, Adv. Math. **137** (1998) 205–298.
(Feshbach–Schur map and energy-dependent complement; §§2.2, 10.4.)

[12] M. Born and R. Oppenheimer, *Zur Quantentheorie der Molekeln*, Ann. Phys.
(Leipzig) **389** (1927) 457–484. (Born–Oppenheimer contraction; §§2.2, 6.)

[13] M. Lüscher, *Some analytic results concerning the mass spectrum of Yang–Mills
gauge theories on a torus*, Nucl. Phys. B **219** (1983) 233–261; M. Lüscher and
G. Münster, *Weak coupling expansion of the low-lying energy values in the SU(2)
gauge theory on a torus*, Nucl. Phys. B **232** (1984) 445–472. (Torus
weak-coupling spectrum and vacuum valley; §§3–5.)

[14] G. 't Hooft, *A property of electric and magnetic flux in non-Abelian gauge
theories*, Nucl. Phys. B **153** (1979) 141–160. (Twisted boundary conditions and
electric flux on the torus; §5.)

[15] T. T. Wu and C. N. Yang, *Concept of nonintegrable phase factors and global
formulation of gauge fields*, Phys. Rev. D **12** (1975) 3845–3857. (Wu–Yang
ambiguity; audit item 11.)

**Internal provenance.** Supplied YM-001 research consolidation dated 3 December
2026 and subsequent conversation, including reported T073–T078 results, referee
corrections, Rust cross-checks and later analytical calculations. The internal
ledger and raw Rust outputs have not been independently fetched or executed in
the preparation of this draft. The new mode-tensor, Wick cancellation and
finite-mode scaling derivations in §§8.2–8.4 are analytical additions pending
independent review. The additional continuum reconstruction arguments in
Section 10 are analytical derivations pending independent review; they are not
reported as prior ledger-certified results. The algebraic and spectral identities
of §§10.1–10.5 and 10.7 were independently re-verified in this session, by hand
and by self-contained Rust checks (resolvent/inverse-moment bounds, the
time-difference bounds, and the moment-reconstruction identities
$J^*J=I$, $J^*\Psi=I$, $QH\Psi=0$, $S=\Psi^*H\Psi$, $\Sigma\succeq0$,
$r^2=\|\Psi^*\Psi-I\|$, and the Maxwell values $S=8/(3\sqrt\pi R)$,
$r^2=32/(9\pi)-1$), conditional on the external Lemma 17.9. This version does not
claim novelty relative to all prior literature, or external acceptance of the
recorded project results.
