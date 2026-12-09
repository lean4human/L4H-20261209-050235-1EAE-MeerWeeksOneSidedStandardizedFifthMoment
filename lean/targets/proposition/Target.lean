import Mathlib.Probability.Moments.Basic

open MeasureTheory ProbabilityTheory

/-- Meer–Weeks's fifth central moment expression for a two-point distribution. -/
noncomputable def meerWeeksFifthBound (z : ℝ) : ℝ :=
  z ^ 3 - z + z⁻¹ - z⁻¹ ^ 3

/-- The lower bound and its reflected upper bound for real probability laws. -/
def wishpool_target_prop : Prop :=
  ∀ (μ : Measure ℝ) [IsProbabilityMeasure μ],
    Integrable (fun x : ℝ => |x| ^ 5) μ →
    let mean := ∫ x : ℝ, x ∂μ
    let v := centralMoment id 2 μ
    let σ := Real.sqrt v
    let d₅ := centralMoment id 5 μ / σ ^ 5
    0 < v →
      (∀ L : ℝ, (∀ᵐ x ∂μ, L ≤ x) → meerWeeksFifthBound (σ / (mean - L)) ≤ d₅) ∧
      (∀ U : ℝ, (∀ᵐ x ∂μ, x ≤ U) → d₅ ≤ -meerWeeksFifthBound (σ / (U - mean)))
