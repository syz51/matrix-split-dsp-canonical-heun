# 1-to-1 Theorem Index (Printed PDF ↔ Lean 4 Declarations)

Every numbered proposition, theorem, and corollary in [`paper/matrix-split-dsp-canonical-heun.pdf`](../paper/matrix-split-dsp-canonical-heun.pdf) maps directly to comparator-verified Lean 4 declarations below (`15` comparator-checked declarations in [`Statement.lean`](Statement.lean) / [`comparator.json`](comparator.json) plus `4` raw-Mathlib flagship theorems in [`Headline.lean`](Headline.lean)). All `19` declarations are checked in [`MatrixSplitDSP/VerifyAxioms.lean`](MatrixSplitDSP/VerifyAxioms.lean) to depend strictly on `[propext, Classical.choice, Quot.sound]`.

## Comparator-Verified Specification (`comparator.json`, 15 theorems)

| Printed PDF Result | Lean 4 Declaration (`MatrixSplitDSP.*`) | Spec File | Proof Module |
| :--- | :--- | :--- | :--- |
| **Proposition 1(1)** (Local Lyapunov commutator iff) | `local_lyapunov_commutator_obstruction` | `Statement.lean` | `Core/MatrixSplitDualSoninPolya.lean` |
| **Proposition 1(2)** (Naive symmetrization failure) | `naive_symmetrized_offdiag_obstruction` | `Statement.lean` | `Core/MatrixSplitDualSoninPolya.lean` |
| **Proposition 1(3)** (PSD congruence trace dominance) | `posSemidef_congruence_trace_bound` | `Statement.lean` | `Core/MatrixSplitDualSoninPolya.lean` |
| **Theorem 2(1)** (Primal canonical det Split-DSP) | `matrix_sdsp_determinant_monotonicity_unconditional` | `Statement.lean` | `Closure/MatrixCanonicalClosure.lean` |
| **Theorem 2(2)** (Dual canonical det Split-DSP) | `matrix_sdsp_dual_det_monotonicity_unconditional` | `Statement.lean` | `Closure/MatrixCanonicalClosure.lean` |
| **Theorem 2(3)** (Primal eigenvalue-product bound) | `matrix_sdsp_primal_det_eigenvalue_bound` | `Statement.lean` | `Closure/MatrixCanonicalClosure.lean` |
| **Corollary 3(1)** (Weighted matrix SL, $A' \succeq 0$) | `weighted_sl_primal_monotonicity_A_nondecreasing` | `Statement.lean` | `Closure/MatrixCanonicalClosure.lean` |
| **Corollary 3(2)** (Weighted matrix SL, $A' \preceq 0$) | `weighted_sl_primal_monotonicity_A_nonincreasing` | `Statement.lean` | `Closure/MatrixCanonicalClosure.lean` |
| **Theorem 4(1) proof eq. (13)** (Schur-complement dominance) | `psd_mul_inv_mul_le_self` | `Statement.lean` | `Closure/MatrixHeunStage1Closure.lean` |
| **Theorem 4(1)** (Strict positivity $Q(t) \succ 0$ for $t > 1$) | `matrix_heun_Q_posDef` | `Statement.lean` | `Closure/MatrixHeunStage1Closure.lean` |
| **Theorem 4(1)** (Matrix Confluent Heun-Type Frobenius limit) | `matrix_heun_frobenius_E0_limit` | `Statement.lean` | `Closure/MatrixHeunStage1Closure.lean` |
| **Theorem 4(1)** (Matrix Confluent Heun-Type Stage-1 bound) | `matrix_heun_stage1_E0_le` | `Statement.lean` | `Closure/MatrixHeunStage1Closure.lean` |
| **Theorem 4(2)** (Dimension-free Matrix Confluent Heun-Type decay) | `matrix_heun_sdsp_exterior_decay_c2` | `Statement.lean` | `Closure/MatrixHeunDecayClosure.lean` |
| **Theorem 5(1)** (Matrix Schrödinger scalar-envelope Jost bound) | `matrix_schrodinger_jost_envelope_bound_c2` | `Statement.lean` | `Closure/MatrixSchrodingerClosure.lean` |
| **Theorem 5(2)** (Matrix Schrödinger determinant Jost bound) | `matrix_schrodinger_jost_det_bound_c2` | `Statement.lean` | `Closure/MatrixSchrodingerClosure.lean` |

## Five-Minute Raw-Mathlib Showcase (`Headline.lean`, 4 theorems)

| Printed PDF Result | Raw-Mathlib Declaration (`MatrixSplitDSP.Headline.*`) | Zero Custom Defs? |
| :--- | :--- | :---: |
| **Theorem 2(1)** (Primal Matrix Canonical Determinant Split-DSP) | `elementary_matrix_canonical_det_sdsp` | Yes |
| **Theorem 2(2)** (Dual Matrix Canonical Determinant Split-DSP) | `elementary_matrix_canonical_dual_det_sdsp` | Yes |
| **Theorem 4(2)** (Dimension-Free Matrix Confluent Heun-Type Decay) | `elementary_matrix_heun_type_exterior_decay` | Yes |
| **Theorem 5(2)** (Matrix Schrödinger Determinant Jost Bound) | `elementary_matrix_schrodinger_jost_det_bound` | Yes |
