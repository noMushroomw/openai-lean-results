import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Pow.Real



noncomputable section

open MeasureTheory
open scoped ENNReal



variable {X V : Type*} [MeasurableSpace X] [NormedAddCommGroup V]

theorem test (μ : Measure X) (P : X → V)
    (hP : MemLp P 2 μ) {A : Set X} (hA : μ A ≠ ∞) :
    (∫ x in A, ‖P x‖ ∂μ) ≤
        Real.sqrt (∫ x, ‖P x‖ ^ 2 ∂μ) * Real.sqrt (μ.real A) := by
  letI : IsFiniteMeasure (μ.restrict A) := isFiniteMeasure_restrict.mpr hA
  have hone : MemLp (fun _ : X => (1 : ℝ)) 2 (μ.restrict A) := memLp_const 1
  have hh : (∫ x in A, ‖P x‖ * 1 ∂μ) ≤
      (∫ x in A, ‖P x‖ ^ (2 : ℝ) ∂μ) ^ (1 / (2 : ℝ)) *
      (∫ _x in A, (1 : ℝ) ^ (2 : ℝ) ∂μ) ^ (1 / (2 : ℝ)) := by
    refine integral_mul_le_Lp_mul_Lq_of_nonneg (μ := μ.restrict A)
      Real.HolderConjugate.two_two ?_ ?_ ?_ ?_
    · exact Filter.Eventually.of_forall fun x => norm_nonneg (P x)
    · exact Filter.Eventually.of_forall fun _ => zero_le_one
    · simpa using (hP.restrict A).norm
    · simpa using hone
  have hs : (∫ x in A, ‖P x‖ ^ 2 ∂μ) ≤ ∫ x, ‖P x‖ ^ 2 ∂μ :=
    integral_mono_measure Measure.restrict_le_self
      (Filter.Eventually.of_forall fun x => sq_nonneg ‖P x‖) hP.norm.integrable_sq
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt hs) (Real.sqrt_nonneg (μ.real A)))
  simpa only [mul_one, Real.rpow_two, one_pow, integral_const, smul_eq_mul,
    measureReal_restrict_apply_univ, ← Real.sqrt_eq_rpow] using hh

#print axioms test
