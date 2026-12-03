# YM-T010 — Order-by-order localisation of the twist response in the reference model (OBL-9e)

Date: 2026-12-02. Owner derivation, checked. Reference model T_0(β) = K_3^{1/2} e^{W(β)} K_3^{1/2}, W(β) = Σ_p β_p W_p (decoupled chains, YM-T005 §5), R a half-chain rotation (YM-T006 Prop 3.1).

**Prop 1 (BEWIESEN).** Ω_0(0) = 1 and Ω_0'(0) = (1−K_3)^{-1} K_3^{1/2} P_⊥ W 1 = r_3/(1−r_3^2) · W, r_3 = e^{−γ_3}.
This holds when every W_p is a fundamental character in two K_3-variables, which is the case for W_{x,y} = Re χ(V_{x+1,y}V_{x,y}^{-1})/d.
Hence (R−I)Ω_0'(0) = r_3/(1−r_3^2) (RWR^*−W)1, supported on the ≤ 2 plaquettes cut by R.

**Prop 2 (BEWIESEN; finite lattice, β in a neighbourhood of 0).** Ω_0(β) > 0 (Perron–Frobenius) and analytic, since the top eigenvalue is simple. Write F_R = log(RΩ_0/Ω_0) = (R−I) log Ω_0 and let c_α be the Taylor coefficients of log Ω_0. Then:
(a) c_α depends only on the variables of supp α. With β supported on α, the rest of the operator is K_3, whose ground state is 1.
(b) c_α = 0 if supp α splits into two variable-disjoint parts, because the ground state then factorises and the log adds.
(c) (R−I)c_α = 0 if supp α does not meet the cut. Off the cut, R acts on all variables of α either trivially or as a simultaneous right/left translation. W_p (a class function of V_{x+1}V_x^{-1}) and K_3 (bi-invariant) are invariant under that translation, so the restricted ground state is too.
Consequently the order-n part of F_R depends only on the variables within n plaquettes of the cut. This is the linked-cluster property; it is not new technology.

**Lemma 3 (BEWIESEN, elementary).** If Σ_{|α|=n} ‖(R−I)c_α‖_∞ ≤ A B^n uniformly in volume, then
‖F_R − F_R^{(≤d)}‖_∞ ≤ A(B|β|)^{d+1}/(1−B|β|), and F_R^{(≤d)} is supported within distance d of the cut.

**OFFEN (OBL-9e-a).** The uniform bound A B^n. The proposed route is a space-time polymer expansion in β with K_3 kept exact. log Ω_0 is the log of a half-space partition function with boundary V; the time links carry k_3, and non-constant modes are damped by r_3 per step. The bound would be Kotecký–Preiss with activity ~ |β|/(1−r_3)^c. Same smallness regime as YM-T005 Thm 5.2.

**Scope.** Group-agnostic, and it holds equally for U(1) chains (1D, gapped). It therefore cannot be the non-abelian input. The input false for U(1) (YM-T009 OBL-1a(c)) must enter where the coupling γ_1 between the chains is switched on (OBL-9d), not here.
