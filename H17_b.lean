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
  have hp : MemLp (fun x => ‖P x‖) 2 (μ.restrict A) := (hP.restrict A).norm
  have hg : MemLp (fun x => |G x|) 2 (μ.restrict A) := by
    simpa only [Real.norm_eq_abs] using hG.norm
  constructor
  · unfold IntegrableOn
    first
    | exact hp.integrable_mul hg
    | exact memLp_one_iff_integrable.mp (hg.mul hp)
    | exact memLp_one_iff_integrable.mp (hp.mul hg)
  have h : (∫ x in A, ‖P x‖ * |G x| ∂μ) ≤
      (∫ x in A, ‖P x‖ ^ (2 : ℝ) ∂μ) ^ (1 / (2 : ℝ)) *
      (∫ x in A, |G x| ^ (2 : ℝ) ∂μ) ^ (1 / (2 : ℝ)) := by
    apply integral_mul_le_Lp_mul_Lq_of_nonneg
    · exact Real.HolderConjugate.two_two
    · exact Filter.Eventually.of_forall fun x => norm_nonneg (P x)
    · exact Filter.Eventually.of_forall fun x => abs_nonneg (G x)
    · simpa using hp
    · simpa using hg
  have h' : (∫ x in A, ‖P x‖ * |G x| ∂μ) ≤
      Real.sqrt (∫ x in A, ‖P x‖ ^ 2 ∂μ) * Real.sqrt (∫ x in A, G x ^ 2 ∂μ) := by
    simpa only [← Real.sqrt_eq_rpow, Real.rpow_two, sq_abs] using h
  have hP' : (∫ x in A, ‖P x‖ ^ 2 ∂μ) ≤ ∫ x, ‖P x‖ ^ 2 ∂μ := by
    apply integral_mono_measure
    · apply Measure.restrict_le_self
    · exact Filter.Eventually.of_forall fun x => sq_nonneg ‖P x‖
    · exact hP.norm.integrable_sq
  have he : Real.exp (-J) = Real.exp (-J / 2) ^ 2 := by
    rw [sq, ← Real.exp_add, add_halves]
  have hb : Real.sqrt (B ^ 2 * Real.exp (-J)) = B * Real.exp (-J / 2) := by
    rw [he, ← mul_pow, Real.sqrt_sq (mul_nonneg hB (Real.exp_pos _).le)]
  rw [mul_assoc, ← hb]
  exact h'.trans (mul_le_mul (Real.sqrt_le_sqrt hP') (Real.sqrt_le_sqrt hs)
    (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))

#print axioms test
