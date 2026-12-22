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
  have hi (F H : X → ℝ) (hF : MemLp F 2 (μ.restrict A)) (hH : MemLp H 2 (μ.restrict A)) :
      inner ℝ (hF.toLp F) (hH.toLp H) = ∫ x in A, F x * H x ∂μ := by
    rw [L2.inner_def]
    apply integral_congr_ae
    filter_upwards [hF.coeFn_toLp, hH.coeFn_toLp] with x hx hy
    rw [hx, hy] <;> first | rfl | exact mul_comm (H x) (F x)
  have hn (F : X → ℝ) (hF : MemLp F 2 (μ.restrict A)) :
      ‖hF.toLp F‖ = Real.sqrt (∫ x in A, F x ^ 2 ∂μ) := by
    rw [← Real.sqrt_sq (norm_nonneg (hF.toLp F)), ← real_inner_self_eq_norm_sq,
      hi F F hF hF] <;> simp only [pow_two]
  have hF : MemLp (fun x => ‖P x‖) 2 (μ.restrict A) :=
    hP.norm.mono_measure Measure.restrict_le_self
  have hI : Integrable (fun x => ‖P x‖ ^ 2) μ := by
    first
    | exact hP.integrable_norm_sq
    | exact hP.norm.integrable_sq
    | simpa only [pow_two] using hP.norm.integrable_mul hP.norm
  have h := real_inner_le_norm (hF.toLp _) (hG.toLp _)
  rw [hi _ _ hF hG, hn _ hF, hn _ hG] at h
  refine h.trans (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt ?_) (Real.sqrt_nonneg _))
  exact integral_mono_measure Measure.restrict_le_self (ae_of_all _ fun x => sq_nonneg _) hI

#print axioms test
