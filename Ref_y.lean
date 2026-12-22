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
  have hnorm : MemLp (fun x => ‖P x‖) 2 (μ.restrict A) := (hP.restrict A).norm
  have hh := integral_mul_le_Lp_mul_Lq_of_nonneg (μ := μ.restrict A)
    Real.HolderConjugate.two_two (Filter.Eventually.of_forall fun x => norm_nonneg (P x))
    hpos (by simpa using hnorm) (by simpa using hG)
  have hsq : (∫ x in A, ‖P x‖ ^ 2 ∂μ) ≤ ∫ x, ‖P x‖ ^ 2 ∂μ :=
    integral_mono_measure Measure.restrict_le_self
      (Filter.Eventually.of_forall fun _ => sq_nonneg _) hP.norm.integrable_sq
  apply le_trans _ (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt hsq) (Real.sqrt_nonneg _))
  simpa only [Real.rpow_two, ← Real.sqrt_eq_rpow] using hh

#print axioms test
