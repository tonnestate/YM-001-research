# Transitive Axiom-Audit 2026-12-18

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4

Clean rebuild of all 14 ledger-cited modules into a fresh directory (Lean 4.35.0, Mathlib /opt/lean-mathlib). Build status:
```
D271Budget exit=0 137s
ResidualCert exit=0 142s
WeightedGrover exit=0 225s
RelEntropy exit=0 91s
PhaseCollapse exit=0 98s
ReferenceTransfer exit=0 68s
D282Winding exit=0 60s
InterfaceEnergy exit=0 38s
Recombination exit=0 37s
FinalChain exit=0 114s
RGHistoryEntry exit=0 39s
TransferGap exit=0 66s
Continuum exit=0 125s
TheoremAChain exit=0 194s
DONE
```
Axiom lines (105 from the modules' own #print axioms + 4 from the extra file AxAudit.lean for PhaseCollapse/D282Winding, which contain no #print):
```
'YM001.Continuum.vacuum_correlation_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.zperp_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.thermal_suppression' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.torus_vacuum_compat' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.torus_vacuum_close' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.floor_mesh_tendsto' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.iterated_limit_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.iterated_limit_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.lemma53_error_vanishes' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.thermal_vanishes' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.laplace_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.proj_zero_of_dense_span' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.lognorm_step' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.density_mono_side' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.box_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.transferRep_of_family' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.dens_double' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.every_period' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.continuum_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.spectrum_of_family' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.half_period_thermal' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Continuum.bounded_connected_close' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.D271.D271_residual_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.D271.D271_total_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.D271.D271_positive_margin' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.D271.D271_strict_entry_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.two_scale_T046' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.bound_simplify' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.lemma53a' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.lemma53b' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.lemma53d' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.one_sub_pow_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.cover_pigeonhole' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.dispersion_076' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.kappa_0476' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.kappa_route' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.lemma53a_matrix' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.tv_tanh_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.tanh_quarter' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.dobrushin_threshold' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.trace_concentration' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.exp_sub_one_le_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.cex_R1' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.cex_R2' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.scale_transfer_closure' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.sq_const' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.rect_doubling_4d' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.defect_squaring' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.rect_iterate' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Final.vacuum_defect_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.InterfaceEnergy.interface_le_defect' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.InterfaceEnergy.entry_forces_interface' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Recombination.spectral_decay' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Recombination.eps_sum_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Recombination.recombination' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.Recombination.marked_not_from_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ReferenceTransfer.matching_forces_target' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ReferenceTransfer.scalar_realises' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ReferenceTransfer.maxwell_matching_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.RelEntropy.sandwich' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.RelEntropy.target_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.RelEntropy.r3_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.RelEntropy.maxwell_excludes' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.cs_dominance' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.q_le_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.zexc_le_cert' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.sandwich_tsum' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.q_le_max_tsum' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.eps_sup' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.rho_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.cert_small' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.multiplicities' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.gap_from_cert' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.gap_value' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.ResidualCert.two_steps' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.RGHistoryEntry.D265_inapplicable' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.RGHistoryEntry.exact_entry_of_histories' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TheoremAChain.theoremC_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TheoremAChain.entry_M1' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TheoremAChain.entry_D271' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TheoremAChain.below_threshold' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TheoremAChain.entry_is_needed' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TheoremAChain.uniform_physical_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TheoremAChain.theoremA_concrete' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TheoremAChain.theoremA_allperiods' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TheoremAChain.theoremA_bounded' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.purity_readout' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.root_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.defect_of_transfer' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.dyadic_transfer_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.ratio_exp' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.physical_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.satz25_tsum' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.one_direction_step' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.spectral_defect' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.rect_step_seq' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.chain_seq' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.uniform_gap_spectral' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.TransferGap.hypotheses_satisfiable' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.WeightedGrover.f_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.WeightedGrover.recursion' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.WeightedGrover.iterate' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.WeightedGrover.step_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.WeightedGrover.chain' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.WeightedGrover.r3_conditional' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.PhaseCollapse.collapse' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.D282.finite_cluster_tail' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.D282.winding_defect_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YM001.D282.winding_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
```
Result: 109/109 = [propext, Classical.choice, Quot.sound]; no 'declaration uses sorry'; no axiom/opaque/extern declarations in the 14 sources. Warnings: linter only (unused variables, tactic style).
