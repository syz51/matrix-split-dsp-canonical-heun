/-
Copyright (c) 2026 Yizhe Sun. All rights reserved.
Released under MIT license as described in the file LICENSE.
SPDX-License-Identifier: MIT
-/
import Solution
import Headline

/-!
# Axiom Verification Target (`MatrixSplitDSP.VerifyAxioms`)

Prints the exact axiom dependencies of all 9 Table-A comparator-verified specification theorems,
all 4 raw-Mathlib flagship theorems in `Headline.lean`, and the Table-B classical prerequisites /
auxiliary Remark helpers. Every declaration must depend strictly on
`[propext, Classical.choice, Quot.sound]`.
-/

-- Table A: Original Main Results & Substantive Propositions (9 comparator-verified declarations)
#print axioms MatrixSplitDSP.local_lyapunov_commutator_obstruction
#print axioms MatrixSplitDSP.matrix_sdsp_determinant_monotonicity_unconditional
#print axioms MatrixSplitDSP.matrix_sdsp_dual_det_monotonicity_unconditional
#print axioms MatrixSplitDSP.weighted_sl_primal_monotonicity_A_nondecreasing
#print axioms MatrixSplitDSP.weighted_sl_primal_monotonicity_A_nonincreasing
#print axioms MatrixSplitDSP.matrix_heun_stage1_frobenius_and_monotonicity
#print axioms MatrixSplitDSP.matrix_heun_sdsp_exterior_decay_c2
#print axioms MatrixSplitDSP.matrix_schrodinger_jost_envelope_bound_c2
#print axioms MatrixSplitDSP.matrix_schrodinger_jost_det_bound_c2

-- Five-Minute Raw-Mathlib Flagship Showcase (Headline.lean, 4 theorems)
#print axioms MatrixSplitDSP.Headline.elementary_matrix_canonical_det_sdsp
#print axioms MatrixSplitDSP.Headline.elementary_matrix_canonical_dual_det_sdsp
#print axioms MatrixSplitDSP.Headline.elementary_matrix_heun_type_exterior_decay
#print axioms MatrixSplitDSP.Headline.elementary_matrix_schrodinger_jost_det_bound

-- Table B: Known Classical Prerequisites & Auxiliary Remarks (excluded from Table A / comparator.json)
#print axioms MatrixSplitDSP.hasDerivAt_det_adjugate
#print axioms MatrixSplitDSP.hasDerivAt_matrix_inv_of_posDef
#print axioms MatrixSplitDSP.posSemidef_congruence_trace_bound
#print axioms MatrixSplitDSP.psd_mul_inv_mul_le_self
#print axioms MatrixSplitDSP.naive_symmetrized_offdiag_obstruction
#print axioms MatrixSplitDSP.matrix_sdsp_primal_det_eigenvalue_bound
