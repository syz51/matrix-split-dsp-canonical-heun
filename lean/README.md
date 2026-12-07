# Lean 4 Formalization Guide

This directory contains the complete, end-to-end Mathlib-closed Lean 4 formalization (`leanprover/lean4:v4.36.0`, pinned Mathlib `v4.36.0`) of **Commutativity-Free Determinant-Weighted Matrix Sonin–Pólya Bounds for Canonical Systems, Confluent Heun-Type Equations, and Schrödinger Jost Solutions**.

## Five-Minute Audit Entry Points

1. **[`Headline.lean`](Headline.lean)** — Four flagship theorems stated **directly in raw Mathlib primitives** (`ContDiffOn`, `derivWithin`, `HasDerivAt`, `Matrix.PosDef`, `Matrix.PosSemidef`, `Matrix.det`, `Real.sqrt`, `Complex.exp`, `Filter.Tendsto`) with **zero custom definitions** in their signatures.
2. **[`MatrixSplitDSP/Defs.lean`](MatrixSplitDSP/Defs.lean)** — Minimal, proof-free mathematical definitions (~75 lines) shared by `Statement.lean` and `Solution.lean`.
3. **[`Statement.lean`](Statement.lean)** — Proof-free specification (`by sorry`) of all 15 comparator-verified theorems matching the manuscript 1-to-1.
4. **[`INDEX.md`](INDEX.md)** — Complete 1-to-1 mapping from every printed PDF proposition, theorem, and corollary number (`1`–`5`) to its Lean 4 declaration.
5. **[`DEPARTURES.md`](DEPARTURES.md)** — Transparent log of every notational or modeling difference between the paper prose and the Lean 4 specification (Bucket B strictly empty).

## Module Tree (`MatrixSplitDSP/`)

- **`Defs.lean`**: Core definitions (`sdspQuadFormRe`, `lyapunovD`, `lyapunovM`, `heunLmax`, `matHeunAlpha`, `matHeunAlphaDeriv`, `matHeunQ`, `matHeunQDeriv`, `SolvesMatrixConfluentHeunODE`).
- **`Foundations/JacobiDetDeriv.lean`**: Pure-Mathlib adjugate Jacobi determinant-derivative formula (`hasDerivAt_det_adjugate`, `hasDerivAt_det_inv_trace`, `hasDerivAt_re_det_posDef`) and Liouville–Jacobi integral identities.
- **`Core/MatrixSplitDualSoninPolya.lean`**: Local Hermitian Lyapunov commutator obstruction (`local_lyapunov_commutator_obstruction`, `naive_symmetrized_offdiag_obstruction`), PSD congruence trace dominance (`posSemidef_congruence_trace_bound`), primal/dual canonical derivative identities, weighted matrix Sturm–Liouville canonical embedding, Matrix Confluent Heun-Type Loewner envelope factorization, $Q(t_0)$-eigenbasis matching, and concrete non-vacuity `example` witnesses.
- **`Closure/MatrixCanonicalClosure.lean`**: Pure-Mathlib matrix-inverse derivative (`hasDerivAt_matrix_inv_of_posDef`), unconditional primal and dual canonical determinant Split-DSP monotonicity, primal eigenvalue-product amplitude bound, and global weighted matrix Sturm–Liouville monotonicity (`A' ⪰ 0` and `A' ⪯ 0`).
- **`Closure/MatrixHeunStage1Closure.lean`**: Schur-complement dominance (`psd_mul_inv_mul_le_self`), strict positivity `Q(t) ≻ 0` (`matrix_heun_Q_posDef`), unified three-regime Matrix Confluent Heun-Type Frobenius limit (`matrix_heun_frobenius_E0_limit`), and Stage-1 Lyapunov bound (`matrix_heun_stage1_E0_le`).
- **`Closure/MatrixHeunDecayClosure.lean`**: Dimension-free Matrix Confluent Heun-Type exterior decay (`matrix_heun_sdsp_exterior_decay_c2`).
- **`Closure/MatrixSchrodingerClosure.lean`**: Matrix Schrödinger Jost scattering envelope and determinant bounds (`matrix_schrodinger_jost_envelope_bound_c2`, `matrix_schrodinger_jost_det_bound_c2`) directly from textbook Jost vector asymptotics.
- **`VerifyAxioms.lean`**: `#print axioms` verification confirming all 15 comparator theorems plus all 4 `Headline.lean` theorems depend strictly on `[propext, Classical.choice, Quot.sound]`.

## Local Reproduction

```bash
cd lean
lake exe cache get
lake build --wfail
lake env lean MatrixSplitDSP/VerifyAxioms.lean
lake env leanchecker Solution
lake env leanchecker Headline
```
