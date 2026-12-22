import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Pow.Real



noncomputable section

open MeasureTheory
open scoped ENNReal



variable {X V : Type*} [MeasurableSpace X] [NormedAddCommGroup V]

theorem test (μ : Measure X) (P : X → V) (G : X → ℝ) {A : Set X}
    (hP : MemLp P 2 μ) (hG : MemLp G 2 (μ.restrict A))
    {B J : ℝ} (hB : 0 ≤ B)
    (hs : (∫ x in A, G x ^ 2 ∂μ) ≤ B ^ 2 * Real.exp (-J)) :
    IntegrableOn (fun x => ‖P x‖ * |G x|) A μ ∧
    (∫ x in A, ‖P x‖ * |G x| ∂μ) ≤
        Real.sqrt (∫ x, ‖P x‖ ^ 2 ∂μ) * B * Real.exp (-J / 2) := by
  have hp := (hP.restrict A).norm
  have hg : MemLp (fun x => |G x|) 2 (μ.restrict A) := by
    simpa only [Real.norm_eq_abs] using hG.norm
  constructor
  · refine (hp.integrable_sq.add hg.integrable_sq).mono'
      (hp.aestronglyMeasurable.mul hg.aestronglyMeasurable) ?_
    refine Filter.Eventually.of_forall fun x => ?_
    change ‖‖P x‖ * |G x|‖ ≤ ‖P x‖ ^ 2 + |G x| ^ 2
    rw [Real.norm_of_nonneg (mul_nonneg (norm_nonneg _) (abs_nonneg _))]
    rcases le_total ‖P x‖ |G x| with h | h
    · refine (mul_le_mul_of_nonneg_right h (abs_nonneg _)).trans ?_
      rw [← sq]
      exact le_add_of_nonneg_left (sq_nonneg _)
    · refine (mul_le_mul_of_nonneg_left h (norm_nonneg _)).trans ?_
      rw [← sq]
      exact le_add_of_nonneg_right (sq_nonneg _)
  · have hh : (∫ x in A, ‖P x‖ * |G x| ∂μ) ≤
        Real.sqrt (∫ x in A, ‖P x‖ ^ 2 ∂μ) * Real.sqrt (∫ x in A, G x ^ 2 ∂μ) := by
      have h := integral_mul_le_Lp_mul_Lq_of_nonneg (μ := μ.restrict A)
        Real.HolderConjugate.two_two
        (Filter.Eventually.of_forall fun x => norm_nonneg (P x))
        (Filter.Eventually.of_forall fun x => abs_nonneg (G x))
        (by simpa using hp) (by simpa using hg)
      simpa only [Real.rpow_two, sq_abs, ← Real.sqrt_eq_rpow] using h
    have hm : (∫ x in A, ‖P x‖ ^ 2 ∂μ) ≤ ∫ x, ‖P x‖ ^ 2 ∂μ :=
      integral_mono_measure Measure.restrict_le_self
        (Filter.Eventually.of_forall fun x => sq_nonneg ‖P x‖) hP.norm.integrable_sq
    have he : Real.exp (-J) = Real.exp (-J / 2) ^ 2 := by
      rw [sq, ← Real.exp_add, add_halves]
    rw [he, ← mul_pow] at hs
    rw [mul_assoc]
    refine hh.trans (mul_le_mul (Real.sqrt_le_sqrt hm) ?_
      (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))
    exact (Real.sqrt_le_sqrt hs).trans_eq
      (Real.sqrt_sq (mul_nonneg hB (Real.exp_pos _).le))

#print axioms test
