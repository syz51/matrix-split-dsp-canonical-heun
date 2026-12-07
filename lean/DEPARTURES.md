# Paper-vs.-Lean Departures and Modeling Notes

This document logs every difference in notation, quantifier formulation, or mathematical encoding between the manuscript [`paper/matrix-split-dsp-canonical-heun.pdf`](../paper/matrix-split-dsp-canonical-heun.pdf) and the Lean 4 specification files ([`Statement.lean`](Statement.lean), [`Headline.lean`](Headline.lean)). Departures are classified into **Bucket A** (equivalent Mathlib representation choices or strictly weaker Lean hypotheses that do not weaken any claim) and **Bucket B** (avoidable statement weakenings or unexported bounds).

## Bucket A — Equivalent Mathlib Representation Choices and Strictly Weaker Lean Hypotheses

1. **Endpoint differentiability (`derivWithin` on `[1, ∞)` vs. `HasDerivAt` on `[t₀, t]` and `[x₀, ∞)`):**
   Where the manuscript writes $C^2([1, \infty); \mathbb{C}^n)$ for Matrix Confluent Heun-Type solutions (Theorem 4), `SolvesMatrixConfluentHeunODE` uses `ContDiffOn ℝ 2 (fun t => Ψ t i) (Set.Ici 1)` and `derivWithin ... (Set.Ici 1)`, which agrees identically with `deriv` on $(1, \infty)$ and captures the one-sided right derivative at $t = 1$ without requiring an extension to $(1 - \varepsilon, \infty)$. For finite-interval canonical and weighted Sturm–Liouville systems (Theorem 2, Corollary 3) and half-line Schrödinger systems (Theorem 5), differentiability is stated via entrywise `HasDerivAt` on `Icc t₀ t` and `Set.Ici x₀`, which requires two-sided differentiability at the endpoints $t_0, t, x_0$ (e.g., differentiability on an open neighborhood of the closed interval).

2. **Hermitian quadratic forms and real-part determinants:**
   For Hermitian $M \in M_n(\mathbb{C})$ and $v \in \mathbb{C}^n$, $v^{\ast} M v$ has zero imaginary part, and for positive-definite Hermitian $G$, $\det(G)$ is strictly positive real. Lean encodes $\langle v, M v \rangle$ as `sdspQuadFormRe M v := (star v ⬝ᵥ M *ᵥ v).re : ℝ` and $\det(G)$ as `(G.det).re : ℝ`. In [`Headline.lean`](Headline.lean), `sdspQuadFormRe` is unfolded inline into raw Mathlib `(star v ⬝ᵥ M *ᵥ v).re`.

3. **Modular algebraic factoring of Theorem 2(3) (`matrix_sdsp_primal_det_eigenvalue_bound`):**
   In [`Statement.lean`](Statement.lean), `matrix_sdsp_primal_det_eigenvalue_bound` is factored as a general algebraic post-processing theorem taking `hmono : (det0 / (Gp.det).re) * sdspQuadFormRe H y ≤ F0` and an index `j₀ : m` attaining the minimum eigenvalue of `Gp` (which requires `m` to be nonempty, matching $m \ge 1$ in the manuscript), rather than re-quantifying over the ODE trajectory. Composing it directly with `matrix_sdsp_determinant_monotonicity_unconditional` yields Theorem 2(3) verbatim.

4. **Matrix Confluent Heun-Type parameter decomposition and strictly weaker Lean hypotheses (Theorem 4):**
   In [`Statement.lean`](Statement.lean) and [`Headline.lean`](Headline.lean), Theorem 4 takes the decomposed pairs $(\Gamma_+, \Gamma_-)$ and $(K_+, K_-)$ directly ($\Gamma = \Gamma_+ - \Gamma_-$, $K = K_+ - K_-$). Moreover, Lean requires only `(C * C - (cmin ^ 2) • 1).PosSemidef`, `((2 * βΓ) • (C * C) - Γm).PosSemidef`, and `(C * C + (Γp - Γm) - X + (Kp - Km)).PosSemidef` (alongside `Γp, Kp, Km : PosSemidef`), without separately assuming `C.IsHermitian`, `X.IsHermitian`, or `Γm.PosSemidef`. Specifically, those positive-semidefiniteness hypotheses automatically imply Hermitianity of $C^2$, $\Gamma_-$, and $X$, while neither $C^{\ast} = C$ nor $\Gamma_- \succeq 0$ is used anywhere in the proof (only $C^2$ enters $Q(t)$ and the bounds). Thus the Lean theorem has strictly weaker hypotheses than the paper's presentation ($`C, X \in \mathcal{H}_n`$, $`\Gamma_- \in \mathcal{H}_n^+`$), so the paper's statement is strictly implied by the Lean theorem. Similarly, in Theorem 2(2), `matrix_sdsp_dual_det_monotonicity_unconditional` omits separate `IsHermitian` hypotheses on `Hm`, `Hp`, and `Λp`, since `(Hm + Hp).PosDef`, `(Hm + Λp).PosDef`, and `(Hp - Λp).PosSemidef` already supply all Hermitianity needed by the proof.

5. **Matrix Schrödinger Jost asymptotics as explicit hypotheses (Theorem 5):**
   `matrix_schrodinger_jost_envelope_bound_c2`, `matrix_schrodinger_jost_det_bound_c2`, and `Headline.elementary_matrix_schrodinger_jost_det_bound` start directly from the textbook Jost vector asymptotics $w(s) - e^{iks} v \to 0$, $w'(s) - i k e^{iks} v \to 0$, $V_{\mathrm{att}}(s) \to 0$, and $V_{\mathrm{rep}}(s) \to 0$ as $s \to +\infty$, deriving both $\det(k^2 I_n - V_{\mathrm{rep}}(s)) \to k^{2n}$ and the dual-energy limit $K(s) \to 2\lVert v \rVert^2$ internally in Lean. Existence of Jost solutions for short-range potentials ($V \in L^1([x_0, \infty))$) is a standard textbook prerequisite noted explicitly in Remark 3(1) of the manuscript rather than re-formalized here.

6. **Inline textbook matrix-inverse derivative:**
   The elementary identity $(H^{-1})' = -H^{-1} H' H^{-1}$ on $`\mathcal{H}_m^{++}`$ is folded inline into the proof of Theorem 2(2) in the manuscript (rather than numbered as a standalone lemma) and is proved directly from Mathlib's adjugate/determinant API as the internal helper `hasDerivAt_matrix_inv_of_posDef` in [`MatrixSplitDSP/Closure/MatrixCanonicalClosure.lean`](MatrixSplitDSP/Closure/MatrixCanonicalClosure.lean).

7. **Independent numerical cross-checks (`scripts/verify_flint.py`):**
   No Lean theorem depends on Python, FLINT, or SymPy. `scripts/verify_flint.py` is an independent 60-digit Arb / exact SymPy companion script reproducing Proposition 1(2)'s counterexample, the explicit $2 \times 2$ noncommuting examples of Remarks 1–2, and the Matrix Schrödinger Jost scaling table (Table 2).

## Bucket B — Avoidable Statement Weakenings or Unexported Bounds

None (Bucket B = 0).
