# 1-to-1 Theorem Index (Printed PDF ↔ Lean 4 Declarations)

Every original numbered proposition, theorem, and corollary in [`paper/matrix-split-dsp-canonical-heun.pdf`](../paper/matrix-split-dsp-canonical-heun.pdf) maps 1-to-1 to comparator-verified Lean 4 declarations in **Table A** below (`9` comparator-checked declarations in [`Statement.lean`](Statement.lean) / [`comparator.json`](comparator.json) plus `4` raw-Mathlib flagship theorems in [`Headline.lean`](Headline.lean)). All Table-A declarations (and the Table-B internal helpers) are checked in [`MatrixSplitDSP/VerifyAxioms.lean`](MatrixSplitDSP/VerifyAxioms.lean) to depend strictly on `[propext, Classical.choice, Quot.sound]`.

Known classical prerequisites formalized from Mathlib for completeness and auxiliary Remark / internal helper declarations are listed separately in **Table B** and excluded from Table A novelty counts, [`Statement.lean`](Statement.lean), and [`comparator.json`](comparator.json).

---

## Table A — Original Main Results & Substantive Propositions (9 Comparator-Verified Declarations)

### Comparator-Verified Specification (`comparator.json`, 9 declarations)

| Printed PDF Result | Lean 4 Declaration (`MatrixSplitDSP.*`) | Spec File | Proof Module |
| :--- | :--- | :--- | :--- |
| **Proposition 1** (Local Hermitian Lyapunov commutator iff) | `local_lyapunov_commutator_obstruction` | `Statement.lean` | `Core/MatrixSplitDualSoninPolya.lean` |
| **Theorem 2(1)** (Primal canonical determinant Split-DSP) | `matrix_sdsp_determinant_monotonicity_unconditional` | `Statement.lean` | `Closure/MatrixCanonicalClosure.lean` |
| **Theorem 2(2)** (Dual canonical determinant Split-DSP) | `matrix_sdsp_dual_det_monotonicity_unconditional` | `Statement.lean` | `Closure/MatrixCanonicalClosure.lean` |
| **Corollary 3(1)** (Weighted matrix SL, $`A' \succeq 0`$) | `weighted_sl_primal_monotonicity_A_nondecreasing` | `Statement.lean` | `Closure/MatrixCanonicalClosure.lean` |
| **Corollary 3(2)** (Weighted matrix SL, $`A' \preceq 0`$) | `weighted_sl_primal_monotonicity_A_nonincreasing` | `Statement.lean` | `Closure/MatrixCanonicalClosure.lean` |
| **Theorem 4(1)** (Matrix Confluent Heun-Type $`Q(t) \succ 0`$, Frobenius limit, & Stage-1 $`E_0 \le \lVert\Psi(1)\rVert^2`$) | `matrix_heun_stage1_frobenius_and_monotonicity` | `Statement.lean` | `Closure/MatrixHeunStage1Closure.lean` |
| **Theorem 4(2)** (Dimension-free Matrix Confluent Heun-Type exterior decay) | `matrix_heun_sdsp_exterior_decay_c2` | `Statement.lean` | `Closure/MatrixHeunDecayClosure.lean` |
| **Theorem 5** (Matrix Schrödinger scalar-envelope Jost bound) | `matrix_schrodinger_jost_envelope_bound_c2` | `Statement.lean` | `Closure/MatrixSchrodingerClosure.lean` |
| **Corollary 6** (Matrix Schrödinger determinant Jost bound) | `matrix_schrodinger_jost_det_bound_c2` | `Statement.lean` | `Closure/MatrixSchrodingerClosure.lean` |

### Five-Minute Raw-Mathlib Flagship Showcase (`Headline.lean`, 4 theorems)

| Printed PDF Result | Raw-Mathlib Declaration (`MatrixSplitDSP.Headline.*`) | Zero Custom Defs? |
| :--- | :--- | :---: |
| **Theorem 2(1)** (Primal Matrix Canonical Determinant Split-DSP) | `elementary_matrix_canonical_det_sdsp` | Yes |
| **Theorem 2(2)** (Dual Matrix Canonical Determinant Split-DSP) | `elementary_matrix_canonical_dual_det_sdsp` | Yes |
| **Theorem 4(2)** (Dimension-Free Matrix Confluent Heun-Type Exterior Decay) | `elementary_matrix_heun_type_exterior_decay` | Yes |
| **Corollary 6** (Matrix Schrödinger Determinant Jost Bound) | `elementary_matrix_schrodinger_jost_det_bound` | Yes |

---

## Table B — Known / Classical Prerequisites & Auxiliary Remarks Formalized for Completeness

*(Excluded from Table A novel counts, `Statement.lean`, and `comparator.json`.)*

### Classical Prerequisites Formalized from Mathlib for Completeness

| Classical Result & Attribution | Lean 4 Declaration (`MatrixSplitDSP.*`) | Proof Module |
| :--- | :--- | :--- |
| Jacobi's determinant-derivative formula $`(\det G)' = \mathrm{tr}(\mathrm{adj}(G) G')`$ & $`\det(G)\mathrm{tr}(G^{-1} G')`$ (Known; Jacobi, 1841; formalized for completeness) | `hasDerivAt_det_adjugate`, `hasDerivAt_det_inv_trace`, `hasDerivAt_re_det_posDef` | `Foundations/JacobiDetDeriv.lean` |
| Matrix-inverse derivative $`(H^{-1})' = -H^{-1} H' H^{-1}`$ (Known; formalized for completeness) | `hasDerivAt_matrix_inv_of_det_ne_zero`, `hasDerivAt_matrix_inv_of_posDef` | `Closure/MatrixCanonicalClosure.lean` |
| PSD congruence trace dominance $`H \preceq \mathrm{Re}\,\mathrm{tr}(G^{-1} H)\,G`$ (Known; standard spectral/Loewner inequality; formalized for completeness) | `posSemidef_le_trace_smul_one`, `posSemidef_congruence_trace_bound` | `Core/MatrixSplitDualSoninPolya.lean` |
| Schur-complement dominance $`0 \preceq \Delta \preceq Q, Q \succ 0 \implies \Delta Q^{-1} \Delta \preceq \Delta`$ (Known; standard Schur-complement inequality; formalized for completeness) | `psd_mul_inv_mul_le_self` | `Closure/MatrixHeunStage1Closure.lean` |

### Auxiliary Remarks & Internal Component Helpers (Verified Internally, Excluded from Table A Counts)

| Printed PDF Reference | Lean 4 Declaration (`MatrixSplitDSP.*`) | Proof Module |
| :--- | :--- | :--- |
| **Remark 1** (2-line failure of naive symmetrization $`Q = \frac{1}{2}(PR+RP)`$) | `naive_symmetrized_offdiag_obstruction` | `Core/MatrixSplitDualSoninPolya.lean` |
| **Remark 2** (3-line primal eigenvalue-product amplitude extraction) | `matrix_sdsp_primal_det_eigenvalue_bound` | `Closure/MatrixCanonicalClosure.lean` |
| **Theorem 4(1) internal components** (bundled into `matrix_heun_stage1_frobenius_and_monotonicity` above) | `matrix_heun_Q_posDef`, `matrix_heun_frobenius_E0_limit`, `matrix_heun_stage1_E0_le` | `Closure/MatrixHeunStage1Closure.lean` |
