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
  have hp : MemLp (fun x => ‖P x‖) 2 (μ.restrict A) :=
    hP.norm.mono_measure Measure.restrict_le_self
  have hg : MemLp (fun x => |G x|) 2 (μ.restrict A) := by
    simpa only [Real.norm_eq_abs] using hG.norm
  constructor
  · change Integrable (fun x => ‖P x‖ * |G x|) (μ.restrict A)
    first
    | exact hp.integrable_mul hg
    | exact memLp_one_iff_integrable.mp (hg.mul hp)
    | exact memLp_one_iff_integrable.mp (hp.mul hg)
  · have h₁ : (∫ x in A, ‖P x‖ ^ 2 ∂μ) ≤ ∫ x, ‖P x‖ ^ 2 ∂μ :=
      integral_mono_measure Measure.restrict_le_self
        (Filter.Eventually.of_forall fun x => sq_nonneg _) hP.norm.integrable_sq
    have h₂ : Real.sqrt (∫ x in A, G x ^ 2 ∂μ) ≤ B * Real.exp (-J / 2) := by
      refine (Real.sqrt_le_sqrt hs).trans_eq ?_
      rw [← Real.sqrt_sq (mul_nonneg hB (Real.exp_pos (-J / 2)).le),
        mul_pow, sq (Real.exp _), ← Real.exp_add, add_halves]
    have h := integral_mul_le_Lp_mul_Lq_of_nonneg (μ := μ.restrict A)
      (f := fun x => ‖P x‖) (g := fun x => |G x|)
      Real.HolderConjugate.two_two
      (Filter.Eventually.of_forall fun x => norm_nonneg (P x))
      (Filter.Eventually.of_forall fun x => abs_nonneg (G x))
      (by simpa using hp) (by simpa using hg)
    simp only [Real.rpow_two, sq_abs, ← one_div, ← Real.sqrt_eq_rpow] at h
    rw [mul_assoc]
    exact h.trans (mul_le_mul (Real.sqrt_le_sqrt h₁) h₂
      (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))

#print axioms test
