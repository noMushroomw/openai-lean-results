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
  have hn := (hP.restrict A).norm
  have ha : MemLp (fun x => |G x|) 2 (μ.restrict A) := by
    simpa only [Real.norm_eq_abs] using hG.norm
  constructor
  · refine (hn.integrable_sq.add ha.integrable_sq).mono' (hn.aestronglyMeasurable.mul ha.aestronglyMeasurable) ?_
    refine Filter.Eventually.of_forall fun x => ?_
    change ‖‖P x‖ * |G x|‖ ≤ ‖P x‖ ^ 2 + |G x| ^ 2
    have h := mul_nonneg (norm_nonneg (P x)) (abs_nonneg (G x))
    rw [Real.norm_eq_abs, abs_of_nonneg h]
    nlinarith [sq_nonneg (‖P x‖ - |G x|)]
  · have hh : (∫ x in A, ‖P x‖ * |G x| ∂μ) ≤
        Real.sqrt (∫ x in A, ‖P x‖ ^ 2 ∂μ) * Real.sqrt (∫ x in A, G x ^ 2 ∂μ) := by
      have h := integral_mul_le_Lp_mul_Lq_of_nonneg (μ := μ.restrict A)
        (f := fun x => ‖P x‖) (g := fun x => |G x|) Real.HolderConjugate.two_two
        (Filter.Eventually.of_forall fun x => norm_nonneg (P x))
        (Filter.Eventually.of_forall fun x => abs_nonneg (G x))
        (by simpa using hn) (by simpa using ha)
      simpa only [Real.rpow_two, ← Real.sqrt_eq_rpow, sq_abs] using h
    have hp : (∫ x in A, ‖P x‖ ^ 2 ∂μ) ≤ ∫ x, ‖P x‖ ^ 2 ∂μ :=
      integral_mono_measure Measure.restrict_le_self
        (Filter.Eventually.of_forall fun x => sq_nonneg (‖P x‖)) hP.norm.integrable_sq
    have hg : Real.sqrt (∫ x in A, G x ^ 2 ∂μ) ≤ B * Real.exp (-J / 2) := by
      refine Real.sqrt_le_iff.mpr ⟨mul_nonneg hB (Real.exp_pos _).le, hs.trans_eq ?_⟩
      rw [mul_pow, sq (Real.exp _), ← Real.exp_add, add_halves]
    rw [mul_assoc]
    exact hh.trans (mul_le_mul (Real.sqrt_le_sqrt hp) hg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))

#print axioms test
