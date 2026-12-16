# Lean 4 Formalization Guide

This directory contains the complete, end-to-end Mathlib-closed Lean 4 formalization (`leanprover/lean4:v4.36.0`, pinned Mathlib `v4.36.0`) of **Commutativity-Free Determinant-Weighted Matrix Sonin–Pólya Bounds for Canonical Systems, Confluent Heun-Type Equations, and Schrödinger Jost Solutions**.

## Five-Minute Audit Entry Points

1. **[`Headline.lean`](Headline.lean)** — Four flagship theorems stated **directly in raw Mathlib primitives** (`ContDiffOn`, `derivWithin`, `HasDerivAt`, `Matrix.PosDef`, `Matrix.PosSemidef`, `Matrix.det`, `Real.sqrt`, `Complex.exp`, `Filter.Tendsto`) with **zero custom definitions** in their signatures.
2. **[`MatrixSplitDSP/Defs.lean`](MatrixSplitDSP/Defs.lean)** — Minimal, proof-free mathematical definitions (~80 lines) shared by `Statement.lean` and `Solution.lean`.
3. **[`Statement.lean`](Statement.lean)** — Proof-free specification (`by sorry`) of all 9 original Table-A comparator-verified theorems matching the numbered results of the manuscript 1-to-1.
4. **[`INDEX.md`](INDEX.md)** — Two-table 1-to-1 mapping separating **Table A** (9 original comparator-checked declarations + 4 raw-Mathlib flagship theorems) from **Table B** (known classical prerequisites and auxiliary Remark helpers formalized internally, excluded from comparator/novel counts).
5. **[`DEPARTURES.md`](DEPARTURES.md)** — Transparent log of every notational or modeling difference between the paper prose and the Lean 4 specification (Bucket B strictly empty).

## Module Tree (`MatrixSplitDSP/`)

- **`Defs.lean`**: Core definitions (`sdspQuadFormRe`, `lyapunovD`, `lyapunovM`, `heunLmax`, `matHeunAlpha`, `matHeunAlphaDeriv`, `matHeunQ`, `matHeunQDeriv`, `SolvesMatrixConfluentHeunODE`).
- **`Foundations/JacobiDetDeriv.lean`**: Pure-Mathlib adjugate Jacobi determinant-derivative formula (`hasDerivAt_det_adjugate`, `hasDerivAt_det_inv_trace`, `hasDerivAt_re_det_posDef`) and Liouville–Jacobi integral identities (Table B).
- **`Core/MatrixSplitDualSoninPolya.lean`**: Local Hermitian Lyapunov commutator obstruction (`local_lyapunov_commutator_obstruction`), Remark 1 naive-symmetrization helper (`naive_symmetrized_offdiag_obstruction`, Table B), PSD congruence trace dominance (`posSemidef_congruence_trace_bound`, Table B), primal/dual canonical derivative identities, weighted matrix Sturm–Liouville canonical embedding, Matrix Confluent Heun-Type Loewner envelope factorization, $Q(t_0)$-eigenbasis matching, and concrete non-vacuity `example` witnesses.
- **`Closure/MatrixCanonicalClosure.lean`**: Pure-Mathlib matrix-inverse derivative (`hasDerivAt_matrix_inv_of_posDef`, Table B), unconditional primal and dual canonical determinant Split-DSP monotonicity (Theorem 2(1)–(2)), Remark 2 eigenvalue-product extraction (`matrix_sdsp_primal_det_eigenvalue_bound`, Table B), and global weighted matrix Sturm–Liouville monotonicity (`A' ⪰ 0` and `A' ⪯ 0`, Corollary 3(1)–(2)).
- **`Closure/MatrixHeunStage1Closure.lean`**: Schur-complement dominance (`psd_mul_inv_mul_le_self`, Table B), strict positivity `Q(t) ≻ 0` (`matrix_heun_Q_posDef`), unified three-regime Matrix Confluent Heun-Type Frobenius limit (`matrix_heun_frobenius_E0_limit`), Stage-1 Lyapunov bound (`matrix_heun_stage1_E0_le`), and bundled Theorem 4(1) comparator target (`matrix_heun_stage1_frobenius_and_monotonicity`).
- **`Closure/MatrixHeunDecayClosure.lean`**: Dimension-free Matrix Confluent Heun-Type exterior decay (`matrix_heun_sdsp_exterior_decay_c2`, Theorem 4(2)).
- **`Closure/MatrixSchrodingerClosure.lean`**: Matrix Schrödinger Jost scattering scalar-envelope bound (`matrix_schrodinger_jost_envelope_bound_c2`, Theorem 5) and determinant bound (`matrix_schrodinger_jost_det_bound_c2`, Corollary 6) directly from textbook Jost vector asymptotics.
- **`VerifyAxioms.lean`**: `#print axioms` verification confirming all 9 Table-A comparator declarations, all 4 `Headline.lean` theorems, and Table-B prerequisites depend strictly on `[propext, Classical.choice, Quot.sound]`.

## Local Reproduction

```bash
cd lean
lake exe cache get
lake build --wfail
lake env lean MatrixSplitDSP/VerifyAxioms.lean
lake env leanchecker Solution
lake env leanchecker Headline
```
