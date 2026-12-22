import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Pow.Real



noncomputable section

open MeasureTheory
open scoped ENNReal



variable {X V : Type*} [MeasurableSpace X] [NormedAddCommGroup V]

theorem test (μ : Measure X) (P Q : X → V) (A : Set X)
    (hP : MemLp P 2 μ) (hQ : MemLp Q 2 μ) :
    IntegrableOn (fun x => ‖P x‖ * ‖Q x‖) A μ ∧
    (∫ x in A, ‖P x‖ * ‖Q x‖ ∂μ) ≤
      Real.sqrt (∫ x, ‖P x‖ ^ 2 ∂μ) * Real.sqrt (∫ x, ‖Q x‖ ^ 2 ∂μ) := by
  have hi : Integrable (fun x => ‖P x‖ * ‖Q x‖) μ := by
    refine (hP.norm.integrable_sq.add hQ.norm.integrable_sq).mono'
      (hP.norm.aestronglyMeasurable.mul hQ.norm.aestronglyMeasurable) ?_
    refine Filter.Eventually.of_forall fun x => ?_
    change ‖‖P x‖ * ‖Q x‖‖ ≤ ‖P x‖ ^ 2 + ‖Q x‖ ^ 2
    have hn := mul_nonneg (norm_nonneg (P x)) (norm_nonneg (Q x))
    rw [Real.norm_of_nonneg hn]
    nlinarith [sq_nonneg (‖P x‖ - ‖Q x‖)]
  refine ⟨hi.integrableOn, ?_⟩
  refine (integral_mono_measure Measure.restrict_le_self ?_ hi).trans ?_
  · exact Filter.Eventually.of_forall fun x => mul_nonneg (norm_nonneg (P x)) (norm_nonneg (Q x))
  have hh := integral_mul_le_Lp_mul_Lq_of_nonneg (μ := μ)
    (f := fun x => ‖P x‖) (g := fun x => ‖Q x‖) Real.HolderConjugate.two_two
    (Filter.Eventually.of_forall fun x => norm_nonneg (P x))
    (Filter.Eventually.of_forall fun x => norm_nonneg (Q x))
    (by simpa using hP.norm) (by simpa using hQ.norm)
  simpa only [Real.rpow_two, ← Real.sqrt_eq_rpow] using hh

#print axioms test
