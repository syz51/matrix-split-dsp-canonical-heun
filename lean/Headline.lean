/-
Copyright (c) 2026 Yizhe Sun. All rights reserved.
Released under MIT license as described in the file LICENSE.
SPDX-License-Identifier: MIT
-/
import Solution

/-!
# Headline Five-Minute Referee Showcase (`Headline.lean`)

Four flagship theorems stated **directly in raw Mathlib primitives**
(`ContDiffOn`, `derivWithin`, `HasDerivAt`, `Matrix.PosDef`, `Matrix.PosSemidef`,
`Matrix.det`, `Real.sqrt`, `Complex.exp`, `Filter.Tendsto`) with **zero custom definitions**
in their statements, so any external auditor can verify the paper's main claims in five
minutes without even opening `MatrixSplitDSP/Defs.lean`.
-/

set_option autoImplicit false

open scoped Matrix ComplexOrder
open Set Filter Topology

namespace MatrixSplitDSP.Headline

/-- **Headline Theorem 1 (Primal Commutativity-Free Matrix Canonical Determinant Split-DSP — Theorem 2(1)):**
For ANY `m × m` canonical Hamiltonian system `J y' = -(H₋ + H₊) y` (`Jᴴ = -J`) on `[t₀, t]` with
Hermitian `H₋, H₊`, `H₋' ⪯ 0 ⪯ H₊'`, `H₋ ⪰ Λ₋`, and `H₊ + Λ₋ ≻ 0` (zero commutativity):
`(det(H₊(t₀) + Λ₋).re / det(H₊(t) + Λ₋).re) Re(y(t)ᴴ (H₋(t) + H₊(t)) y(t)) ≤ Re(y(t₀)ᴴ (H₋(t₀) + H₊(t₀)) y(t₀))`. -/
theorem elementary_matrix_canonical_det_sdsp
    {m : Type*} [Fintype m] [DecidableEq m]
    (J Λm : Matrix m m ℂ) (hJ : Jᴴ = -J)
    (Hm Hp Hm' Hp' : ℝ → Matrix m m ℂ) (y y' : ℝ → m → ℂ)
    (t₀ t : ℝ) (ht₀_le : t₀ ≤ t)
    (hHm_h : ∀ s ∈ Icc t₀ t, (Hm s).IsHermitian)
    (hHp_h : ∀ s ∈ Icc t₀ t, (Hp s).IsHermitian)
    (hGp_pd : ∀ s ∈ Icc t₀ t, (Hp s + Λm).PosDef)
    (hHm_d : ∀ s ∈ Icc t₀ t, ∀ i j, HasDerivAt (fun u => Hm u i j) (Hm' s i j) s)
    (hHp_d : ∀ s ∈ Icc t₀ t, ∀ i j, HasDerivAt (fun u => Hp u i j) (Hp' s i j) s)
    (hy_d : ∀ s ∈ Icc t₀ t, ∀ i, HasDerivAt (fun u => y u i) (y' s i) s)
    (hode : ∀ s ∈ Icc t₀ t, J *ᵥ y' s = -((Hm s + Hp s) *ᵥ y s))
    (hHm'_le : ∀ s ∈ Icc t₀ t, (-(Hm' s)).PosSemidef)
    (hHp'_ge : ∀ s ∈ Icc t₀ t, (Hp' s).PosSemidef)
    (hHm_ge : ∀ s ∈ Icc t₀ t, (Hm s - Λm).PosSemidef) :
    (((Hp t₀ + Λm).det).re / ((Hp t + Λm).det).re) * (star (y t) ⬝ᵥ (Hm t + Hp t) *ᵥ y t).re ≤
      (star (y t₀) ⬝ᵥ (Hm t₀ + Hp t₀) *ᵥ y t₀).re :=
  matrix_sdsp_determinant_monotonicity_unconditional J Λm hJ Hm Hp Hm' Hp' y y' t₀ t ht₀_le
    hHm_h hHp_h hGp_pd hHm_d hHp_d hy_d hode hHm'_le hHp'_ge hHm_ge

/-- **Headline Theorem 2 (Dual Commutativity-Free Matrix Canonical Determinant Split-DSP — Theorem 2(2)):**
For ANY `m × m` canonical Hamiltonian system `J y' = -(H₋ + H₊) y` (`Jᴴ = -J`) on `[t₀, t]` with
`H₋ + H₊ ≻ 0`, `H₋ + Λ₊ ≻ 0`, `H₋' ⪯ 0 ⪯ H₊'`, and `H₊ ⪰ Λ₊` (zero commutativity):
`(det(H₋(t) + Λ₊).re / det(H₋(t₀) + Λ₊).re) Re(y(t)ᴴ Jᴴ (H₋(t) + H₊(t))⁻¹ J y(t)) ≤ ...`. -/
theorem elementary_matrix_canonical_dual_det_sdsp
    {m : Type*} [Fintype m] [DecidableEq m]
    (J Λp : Matrix m m ℂ) (hJ : Jᴴ = -J)
    (Hm Hp Hm' Hp' : ℝ → Matrix m m ℂ) (y y' : ℝ → m → ℂ)
    (t₀ t : ℝ) (ht₀_le : t₀ ≤ t)
    (hH_pd : ∀ s ∈ Icc t₀ t, (Hm s + Hp s).PosDef)
    (hGm_pd : ∀ s ∈ Icc t₀ t, (Hm s + Λp).PosDef)
    (hHm_d : ∀ s ∈ Icc t₀ t, ∀ i j, HasDerivAt (fun u => Hm u i j) (Hm' s i j) s)
    (hHp_d : ∀ s ∈ Icc t₀ t, ∀ i j, HasDerivAt (fun u => Hp u i j) (Hp' s i j) s)
    (hy_d : ∀ s ∈ Icc t₀ t, ∀ i, HasDerivAt (fun u => y u i) (y' s i) s)
    (hode : ∀ s ∈ Icc t₀ t, J *ᵥ y' s = -((Hm s + Hp s) *ᵥ y s))
    (hHm'_le : ∀ s ∈ Icc t₀ t, (-(Hm' s)).PosSemidef)
    (hHp'_ge : ∀ s ∈ Icc t₀ t, (Hp' s).PosSemidef)
    (hHp_ge : ∀ s ∈ Icc t₀ t, (Hp s - Λp).PosSemidef) :
    (((Hm t + Λp).det).re / ((Hm t₀ + Λp).det).re) *
        (star (y t) ⬝ᵥ (Jᴴ * (Hm t + Hp t)⁻¹ * J) *ᵥ y t).re ≤
      (star (y t₀) ⬝ᵥ (Jᴴ * (Hm t₀ + Hp t₀)⁻¹ * J) *ᵥ y t₀).re :=
  matrix_sdsp_dual_det_monotonicity_unconditional J Λp hJ Hm Hp Hm' Hp' y y' t₀ t ht₀_le
    hH_pd hGm_pd hHm_d hHp_d hy_d hode hHm'_le hHp'_ge hHp_ge

/-- **Headline Theorem 3 (Dimension-Free Matrix Confluent Heun-Type Exterior Decay — Theorem 4(2)):**
For ANY `C²([1, ∞))` solution `Ψ` of the `n`-channel confluent Heun-type equation
`((t² - 1) Ψ')' + (t² C² + t (Γ₊ - Γ₋) - X + t⁻² (K₊ - K₋)) Ψ = 0` on `[1, ∞)` with
`C² ⪰ cmin² I`, `Δ = Q(1) ⪰ 0`, `Γ₊, K₊, K₋ ⪰ 0`, `Γ₋ ⪯ 2 β_Γ C²`, `K₊ ⪯ β_K C²`,
`1 - β_Γ - β_K ≥ 0`, and `Q(t₀) ⪯ qmax I` (zero commutativity), every `t > 1` obeys the
dimension-free exterior decay bound `‖Ψ(t)‖² ≤ (λ_max(t₀² - 1, qmax) / (α(t₀) cmin²)) / (t² - 1) · ‖Ψ(1)‖²`. -/
theorem elementary_matrix_heun_type_exterior_decay
    {n : Type*} [Fintype n] [DecidableEq n]
    {C X Γp Γm Kp Km : Matrix n n ℂ} {cmin βΓ βK t₀ qmax t : ℝ} {Ψ : ℝ → n → ℂ}
    (hcmin : 0 < cmin) (hC_lb : (C * C - (cmin ^ 2) • (1 : Matrix n n ℂ)).PosSemidef)
    (hβΓ : 0 ≤ βΓ) (hβK : 0 ≤ βK) (hσ : 0 ≤ 1 - βΓ - βK)
    (hΔ : (C * C + (Γp - Γm) - X + (Kp - Km)).PosSemidef)
    (hΓp : Γp.PosSemidef) (hKp : Kp.PosSemidef) (hKm : Km.PosSemidef)
    (hΓm_ub : ((2 * βΓ) • (C * C) - Γm).PosSemidef)
    (hKp_ub : (βK • (C * C) - Kp).PosSemidef)
    (ht₀ : 1 < t₀) (ht : 1 < t)
    (hΨ_c2 : ∀ i : n, ContDiffOn ℝ 2 (fun s => Ψ s i) (Set.Ici (1 : ℝ)))
    (hode : ∀ s ∈ Set.Ici (1 : ℝ),
      let Ψ' : ℝ → n → ℂ := fun r i => derivWithin (fun u => Ψ u i) (Set.Ici 1) r
      let Ψ'' : ℝ → n → ℂ := fun r i => derivWithin (fun u => Ψ' u i) (Set.Ici 1) r
      (s ^ 2 - 1 : ℝ) • Ψ'' s + (2 * s : ℝ) • Ψ' s +
        ((s ^ 2 : ℝ) • (C * C) + s • (Γp - Γm) - X + (1 / s ^ 2 : ℝ) • (Kp - Km)) *ᵥ Ψ s = 0)
    (hqmax_psd : (qmax • (1 : Matrix n n ℂ) -
      ((t₀ ^ 2 : ℝ) • (C * C) + t₀ • (Γp - Γm) - X + (1 / t₀ ^ 2 : ℝ) • (Kp - Km))).PosSemidef) :
    (star (Ψ t) ⬝ᵥ (1 : Matrix n n ℂ) *ᵥ Ψ t).re ≤
      ((qmax + (1 + 2 / (t₀ ^ 2 - 1) +
        Real.sqrt ((1 + 2 / (t₀ ^ 2 - 1)) ^ 2 + 4 * (1 + 1 / (t₀ ^ 2 - 1)) * qmax)) / 2) /
        ((1 - 2 * βΓ / (t₀ + 1) - βK / t₀ ^ 2) * cmin ^ 2)) / (t ^ 2 - 1) *
        (star (Ψ 1) ⬝ᵥ (1 : Matrix n n ℂ) *ᵥ Ψ 1).re :=
  matrix_heun_sdsp_exterior_decay_c2 hcmin hC_lb hβΓ hβK hσ hΔ hΓp hKp hKm hΓm_ub hKp_ub
    ht₀ ht ⟨hΨ_c2, hode⟩ hqmax_psd

/-- **Headline Theorem 4 (Commutativity-Free Matrix Schrödinger Jost Scattering Bound — Theorem 5(2)):**
For ANY `C²([x₀, ∞))` solution `w` of `-w'' + (V_att + V_rep) w = k² w` (`k > 0`) with
`V_att ⪯ 0`, `V_att' ⪰ 0`, `V_rep' ⪯ 0`, `k² I - V_rep ≻ 0` (zero commutativity),
decaying potentials `V_att(s) → 0`, `V_rep(s) → 0`, and textbook Jost vector asymptotics
`w(s) - exp(i k s) v → 0`, `w'(s) - i k exp(i k s) v → 0` as `s → +∞`, every `x ≥ x₀` obeys
`‖w(x)‖² ≤ 2 k^{2n} / (det(k² I - V_rep(x))).re · ‖v‖²`. -/
theorem elementary_matrix_schrodinger_jost_det_bound
    {n : Type*} [Fintype n] [DecidableEq n]
    {Vatt Vatt' Vrep Vrep' : ℝ → Matrix n n ℂ} {w w' : ℝ → n → ℂ} {v : n → ℂ} {k x₀ x : ℝ}
    (hk : 0 < k) (hx : x₀ ≤ x)
    (hVatt_neg : ∀ s ∈ Set.Ici x₀, (-(Vatt s)).PosSemidef)
    (hVatt'_ge : ∀ s ∈ Set.Ici x₀, (Vatt' s).PosSemidef)
    (hVrep'_le : ∀ s ∈ Set.Ici x₀, (-(Vrep' s)).PosSemidef)
    (hGrep_pd : ∀ s ∈ Set.Ici x₀, ((k ^ 2) • (1 : Matrix n n ℂ) - Vrep s).PosDef)
    (hVatt_d : ∀ s ∈ Set.Ici x₀, ∀ i j, HasDerivAt (fun u => Vatt u i j) (Vatt' s i j) s)
    (hVrep_d : ∀ s ∈ Set.Ici x₀, ∀ i j, HasDerivAt (fun u => Vrep u i j) (Vrep' s i j) s)
    (hVatt_lim : ∀ i j : n, Tendsto (fun s : ℝ => Vatt s i j) atTop (𝓝 0))
    (hVrep_lim : ∀ i j : n, Tendsto (fun s : ℝ => Vrep s i j) atTop (𝓝 0))
    (hw_d : ∀ s ∈ Set.Ici x₀, ∀ i, HasDerivAt (fun u => w u i) (w' s i) s)
    (hw'_d : ∀ s ∈ Set.Ici x₀, ∀ i,
      HasDerivAt (fun u => w' u i)
        ((-(((k ^ 2) • (1 : Matrix n n ℂ) - Vatt s - Vrep s) *ᵥ w s)) i) s)
    (hw_jost : ∀ i : n, Tendsto (fun s : ℝ =>
      w s i - Complex.exp (Complex.I * (k : ℂ) * (s : ℂ)) * v i) atTop (𝓝 0))
    (hw'_jost : ∀ i : n, Tendsto (fun s : ℝ =>
      w' s i - Complex.I * (k : ℂ) * Complex.exp (Complex.I * (k : ℂ) * (s : ℂ)) * v i)
      atTop (𝓝 0)) :
    (star (w x) ⬝ᵥ (1 : Matrix n n ℂ) *ᵥ w x).re ≤
      2 * k ^ (2 * Fintype.card n) / ((((k ^ 2) • (1 : Matrix n n ℂ) - Vrep x).det).re) *
        (star v ⬝ᵥ (1 : Matrix n n ℂ) *ᵥ v).re :=
  matrix_schrodinger_jost_det_bound_c2 hk hx hVatt_neg hVatt'_ge hVrep'_le hGrep_pd
    hVatt_d hVrep_d hVatt_lim hVrep_lim hw_d hw'_d hw_jost hw'_jost

end MatrixSplitDSP.Headline
