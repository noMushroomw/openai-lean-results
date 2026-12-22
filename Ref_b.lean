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
  have hn : MemLp (fun x => ‖P x‖) 2 (μ.restrict A) := (hP.restrict A).norm
  have ha : MemLp (fun x => |G x|) 2 (μ.restrict A) := by simpa using hG.norm
  have hh := integral_mul_le_Lp_mul_Lq_of_nonneg (μ := μ.restrict A)
    Real.HolderConjugate.two_two (Filter.Eventually.of_forall fun x => norm_nonneg (P x))
    (Filter.Eventually.of_forall fun x => abs_nonneg (G x)) (by simpa using hn) (by simpa using ha)
  have hsq : (∫ x in A, ‖P x‖ ^ 2 ∂μ) ≤ ∫ x, ‖P x‖ ^ 2 ∂μ :=
    integral_mono_measure Measure.restrict_le_self
      (Filter.Eventually.of_forall fun _ => sq_nonneg _) hP.norm.integrable_sq
  refine ⟨hn.integrable_mul ha, ?_⟩
  have he : Real.sqrt (Real.exp (-J)) = Real.exp (-J / 2) := by
    rw [Real.sqrt_eq_rpow, ← Real.exp_mul]
    congr 1
    ring
  simp only [Real.rpow_two, ← Real.sqrt_eq_rpow, sq_abs] at hh
  refine hh.trans ((mul_le_mul (Real.sqrt_le_sqrt hsq) (Real.sqrt_le_sqrt hs)
    (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)).trans ?_)
  rw [Real.sqrt_mul (sq_nonneg B), Real.sqrt_sq hB, he, mul_assoc]

#print axioms test
