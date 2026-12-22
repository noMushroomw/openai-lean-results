import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Pow.Real



noncomputable section

open MeasureTheory
open scoped ENNReal



variable {X V : Type*} [MeasurableSpace X] [NormedAddCommGroup V]

theorem test (μ : Measure X) (P : X → V) (G : X → ℝ)
    (hP : MemLp P 2 μ) {A : Set X} (hG : MemLp G 2 (μ.restrict A))
    (hpos : ∀ᵐ x ∂μ.restrict A, 0 ≤ G x) :
    (∫ x in A, ‖P x‖ * G x ∂μ) ≤
        Real.sqrt (∫ x, ‖P x‖ ^ 2 ∂μ) * Real.sqrt (∫ x in A, G x ^ 2 ∂μ) := by
  have hle : (∫ x in A, ‖P x‖ ^ 2 ∂μ) ≤ ∫ x, ‖P x‖ ^ 2 ∂μ := by
    exact integral_mono_measure Measure.restrict_le_self
      (Filter.Eventually.of_forall fun x => sq_nonneg _) hP.norm.integrable_sq
  have hf : MemLp (fun x => ‖P x‖) (ENNReal.ofReal 2) (μ.restrict A) := by
    simpa using (hP.norm.mono_measure (Measure.restrict_le_self (s := A)))
  have hg : MemLp G (ENNReal.ofReal 2) (μ.restrict A) := by
    simpa using hG
  apply le_trans _ (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt hle) (Real.sqrt_nonneg _))
  simp only [Real.sqrt_eq_rpow, ← Real.rpow_two]
  apply integral_mul_le_Lp_mul_Lq_of_nonneg (p := 2) (q := 2)
  all_goals
    first
    | exact hf
    | exact hg
    | exact hpos
    | exact Filter.Eventually.of_forall (fun x => norm_nonneg (P x))
    | constructor <;> norm_num

#print axioms test
