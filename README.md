# Commutativity-Free Determinant-Weighted Matrix Sonin–Pólya Bounds for Canonical Systems, Confluent Heun-Type Equations, and Schrödinger Jost Solutions

[![5-Kernel Verification](https://github.com/syz51/matrix-split-dsp-canonical-heun/actions/workflows/verify.yml/badge.svg)](https://github.com/syz51/matrix-split-dsp-canonical-heun/actions/workflows/verify.yml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24945853.svg)](https://doi.org/10.5281/zenodo.24945853)
[![License: MIT / CC-BY-4.0](https://img.shields.io/badge/License-MIT%20%2F%20CC--BY--4.0-blue.svg)](LICENSE)

**[Read the Paper (PDF)](paper/matrix-split-dsp-canonical-heun.pdf)** · **[Zenodo Preprint (`10.5281/zenodo.24945853`)](https://doi.org/10.5281/zenodo.24945853)** · [Yizhe Sun](https://orcid.org/0009-0005-6505-5461) (2026)

This repository contains the LaTeX source, end-to-end Mathlib-closed Lean 4 formalization (`leanprover/lean4:v4.36.0`, verified across five independent Lean kernels in three languages — start with [`lean/Headline.lean`](lean/Headline.lean) or [`lean/Statement.lean`](lean/Statement.lean)), and 60-digit FLINT / SymPy verification suite.

> **Archival Provenance:** This focused matrix-valued manuscript is developed from the matrix component of the earlier multi-part archival preprint [`10.5281/zenodo.24867611`](https://doi.org/10.5281/zenodo.24867611) ([`PALOMAR-2026-12-06-000071`](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-06-000071&version=1)), with the scalar confluent/general Heun, PSWF, and Gamow tunneling theory separated into its own companion paper (`syz51/scalar-split-dsp-heun-gamow`).

## Main Results

Classical Sonin–Pólya energy arguments break down for matrix-valued differential equations whenever coefficient matrices fail to commute. We establish an exact local commutator obstruction and bypass it via a quadrature-free algebraic integrating factor built from positive-semidefinite (PSD) congruence trace dominance and Jacobi's determinant derivative:

### 1. Local Hermitian Lyapunov Commutator Obstruction & PSD Trace Dominance (Proposition 1)

- **Exact commutator obstruction:** For $w'' + P w = 0$ with $P \succ 0$ and frozen Hermitian weights $Q, R$, the block dissipation matrix $\mathcal{D}(P, Q, S, R; 0, 0, 0)$ satisfies $-\mathcal{D} \succeq 0$ if and only if $S + S^{\ast} = 0$, $Q = P R$, $P R = R P$, and $P S = S P$.
- **Failure of naive symmetrization:** Whenever $P R \ne R P$, the symmetrized ansatz $Q = \frac{1}{2}(PR + RP)$, $S = 0$ fails $-\mathcal{D} \succeq 0$ (witnessed explicitly on $2 \times 2$ matrices with $y^{\ast} \mathcal{D} y = +\frac{1}{2} > 0$).
- **Noncommutative bypass:** For every $G \succ 0$ and $H \succeq 0$, PSD congruence trace dominance gives $H \preceq \mathrm{Re}\,\mathrm{tr}(G^{-1} H)\,G$ with zero commutativity assumptions.

### 2. Commutativity-Free Matrix Canonical Determinant Split-DSP & Weighted Matrix SL (Theorem 2, Corollary 3)

For any smooth non-degenerate $m \times m$ canonical Hamiltonian system $J y' = -(H_- + H_+) y$ ($J^{\ast} = -J$, $H_-' \preceq 0 \preceq H_+'$) with **zero commutativity assumptions**, combining PSD trace dominance with Jacobi's formula $(\log \det G)' = \mathrm{tr}(G^{-1} G')$ yields a quadrature-free algebraic integrating factor:

$$
\frac{\det G_+(t_0)}{\det G_+(t)} \langle y(t), H(t) y(t) \rangle \le \langle y(t_0), H(t_0) y(t_0) \rangle,
\qquad
\frac{\det G_-(t)}{\det G_-(t_0)} \langle y(t), J^{\ast} H(t)^{-1} J y(t) \rangle \le \langle y(t_0), J^{\ast} H(t_0)^{-1} J y(t_0) \rangle,
$$

where $G_+ = H_+ + \Lambda_- \succ 0$ and $G_- = H_- + \Lambda_+ \succ 0$. Theorem 2(3) extracts an explicit primal eigenvalue-product amplitude bound, and Corollary 3 specializes the mechanism to weighted matrix Sturm–Liouville equations $(A w')' + (P_- + P_+) w = 0$ for both $A' \succeq 0$ and $A' \preceq 0$. (Unlike general $`L^1_{\mathrm{loc}}`$ canonical systems with singular rank-1 Hamiltonians, this smooth theory targets non-degenerate $`\mathcal{H}_m^{++}`$ flows.)

### 3. Dimension-Free Matrix Confluent Heun-Type Exterior Decay (Theorem 4)

For coupled $n$-channel matrix confluent Heun-type equations $((t^2 - 1) \Psi')' + (t^2 C^2 + t(\Gamma_+ - \Gamma_-) - X + t^{-2}(K_+ - K_-))\Psi = 0$ on $[1, \infty)$ — standard matrix confluent Heun when $K = 0$, transforming via $u = t^2$ into a reduced matrix confluent Heun equation when $\Gamma = 0$, and a three-finite-regular-singular-point confluent Heun-type extension ($t = -1, 0, 1$ plus $\infty$) when both $\Gamma \ne 0$ and $K \ne 0$ — Schur-complement dominance ($\Delta - \Delta Q^{-1} \Delta \succeq 0$) establishes the unified three-regime Frobenius limit $\lim_{t \to 1^+} E_0(t) = \lVert \Psi(1) \rVert^2$, Stage-1 monotonicity $E_0(t) \le \lVert \Psi(1) \rVert^2$, and dimension-free exterior decay

$$
\lVert \Psi(t) \rVert^2 \le \frac{\lambda_{\max}(t_0^2 - 1, q_{\max})}{\alpha(t_0) c_{\min}^2} \frac{\lVert \Psi(1) \rVert^2}{t^2 - 1} \qquad (t > 1).
$$

### 4. Matrix Schrödinger Jost Scattering Bounds (Theorem 5)

For $n$-channel matrix Schrödinger solutions of $-w'' + (V_{\mathrm{att}} + V_{\mathrm{rep}}) w = k^2 w$ ($k > 0$) obeying textbook Jost asymptotics $w(s) - e^{iks} v \to 0$, $w'(s) - i k e^{iks} v \to 0$ as $s \to +\infty$ (requiring short-range integrability $V \in L^1$ for Jost existence), backward dual monotonicity proves:

- **Dimension-free scalar-envelope bound (Theorem 5(1)):** For $V_{\mathrm{rep}}(s) = \phi(s) B$ ($0 \preceq B \preceq I_n$, $\phi < k^2$, $\phi' \le 0$), $\lVert w(x) \rVert^2 \le \frac{2}{1 - \phi(x)/k^2} \lVert v \rVert^2$.
- **General commutativity-free determinant bound (Theorem 5(2)):** For general noncommuting $V_{\mathrm{rep}}' \preceq 0$ with $k^2 I_n - V_{\mathrm{rep}} \succ 0$, $\lVert w(x) \rVert^2 \le \frac{2 k^{2n}}{\det(k^2 I_n - V_{\mathrm{rep}}(x))} \lVert v \rVert^2$.

The manuscript explicitly documents both the permanent factor-of-2 free-wave kinetic-drop loss and the $O((1 - \varepsilon)^{-n})$ channel-dimension scaling of Theorem 5(2) versus the dimension-free attractive-only and Theorem 5(1) bounds.

## Five-Kernel, Three-Language Verification

Every numbered proposition, theorem, and corollary (15 comparator-checked declarations in [`lean/Statement.lean`](lean/Statement.lean) plus 4 raw-Mathlib flagship theorems in [`lean/Headline.lean`](lean/Headline.lean)) is proved end-to-end in Lean 4 directly from standard Mathlib definitions (`[propext, Classical.choice, Quot.sound]` only, zero `sorry`, zero custom axioms, zero axiomatic wrappers) and verified in clean CI (`.github/workflows/verify.yml`) by five independent Lean kernels in three programming languages:

1. **C++ official Lean kernel** (`bwrap`-sandboxed `lake comparator`, `lake build --wfail`, `leanchecker`, and `leanchecker-paranoid`).
2. **Rust `nanoda_bin`** (`ammkrn/nanoda_lib`) inside sandboxed `lake comparator`.
3. **Rust `con-ron --verified`** (Aeneas-verified checker on SHA-256-checked NDJSON proof exports).
4. **Lean `con-leche --verified`** (formally verified checker on the same exports).
5. **Lean `digama0/lean4lean --fresh`** (pure-Lean kernel replaying the full transitive closure of `Solution` and `Headline`).

## Repository Layout

```text
.
├── .github/workflows/verify.yml             # Unmodified upstream 5-kernel CI + FLINT + Tectonic
├── .zenodo.json                             # Zenodo preprint metadata (ORCID 0009-0005-6505-5461)
├── CITATION.cff                             # Citation metadata (MIT / ORCID)
├── LICENSE                                  # Dual license: MIT (code/Lean) & CC-BY-4.0 (paper)
├── REFERENCES.md                            # Primary-source verification log
├── paper/
│   ├── matrix-split-dsp-canonical-heun.tex  # amsart manuscript source
│   ├── references.bib                       # Verified primary bibliography
│   └── matrix-split-dsp-canonical-heun.pdf  # Zero-warning Tectonic-compiled PDF
├── lean/
│   ├── lean-toolchain                       # leanprover/lean4:v4.36.0
│   ├── lakefile.toml                        # autoImplicit = false, allowNonModules = true
│   ├── lake-manifest.json                   # Pinned Mathlib v4.36.0
│   ├── comparator.json                      # Sandboxed comparator config (15 theorems)
│   ├── Headline.lean                        # 5-minute raw-Mathlib audit showcase (4 theorems)
│   ├── Statement.lean                       # Proof-free theorem specification (15 theorems)
│   ├── Solution.lean                        # Zero-sorry proof export
│   ├── README.md                            # Plain-prose formalization guide
│   ├── INDEX.md                             # 1-to-1 PDF theorem number -> Lean declaration map
│   ├── DEPARTURES.md                        # Transparent paper-vs.-Lean modeling notes (Bucket B = 0)
│   └── MatrixSplitDSP/
│       ├── Defs.lean                        # Minimal proof-free shared definitions
│       ├── Foundations/JacobiDetDeriv.lean  # Adjugate Jacobi determinant derivative
│       ├── Core/MatrixSplitDualSoninPolya.lean
│       ├── Closure/                         # End-to-end C^2 canonical, Heun-type & Schrodinger closures
│       └── VerifyAxioms.lean                # #print axioms audit across all 19 declarations
└── scripts/
    ├── pyproject.toml                       # uv Python environment (python-flint, sympy)
    ├── uv.lock                              # Pinned Python dependencies
    └── verify_flint.py                      # 60-digit FLINT/Arb & exact SymPy cross-checks
```

## Quick Start

```bash
# 1. Verify all 19 theorem axiom closures and build with zero warnings
cd lean
lake exe cache get
lake build --wfail
lake env lean MatrixSplitDSP/VerifyAxioms.lean
lake env leanchecker Solution
lake env leanchecker Headline

# 2. Run independent 60-digit FLINT/Arb and exact SymPy cross-checks
cd ../scripts
uv run python verify_flint.py

# 3. Recompile the manuscript PDF with Tectonic
cd ../paper
tectonic -X compile matrix-split-dsp-canonical-heun.tex
```

## Transparency Disclosure

The author conceived the overarching research program, designed and engineered the automated research, formal-audit, and multi-kernel verification workflow, chose the research direction and publication scope, directed the AI agents, and takes responsibility for the release and its formal-verification pipeline. Large-language-model agents (Gemini 4 Neon via Antigravity) carried out the mathematical derivations, literature and primary-source checks, Lean 4 formalization, Python/FLINT verification scripts, LaTeX manuscript drafting, and isolated adversarial referee audits. The author did not independently hand-verify every mathematical proof step on paper; instead, mathematical soundness rests on end-to-end machine checking of every numbered result directly from standard Mathlib definitions across the five independent Lean 4 kernels listed above, whose exact theorem statements can be audited directly in [`lean/MatrixSplitDSP/Defs.lean`](lean/MatrixSplitDSP/Defs.lean), [`lean/Statement.lean`](lean/Statement.lean), and [`lean/Headline.lean`](lean/Headline.lean).
