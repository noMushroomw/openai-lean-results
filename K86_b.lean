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
  have hp : MemLp (fun x => ‖P x‖) 2 (μ.restrict A) := hP.norm.mono_measure Measure.restrict_le_self
  have hg : MemLp (fun x => |G x|) 2 (μ.restrict A) := by
    simpa only [Real.norm_eq_abs] using hG.norm
  refine ⟨hp.integrable_mul hg, ?_⟩
  have hi (f g : X → ℝ) (hf : MemLp f 2 (μ.restrict A)) (hg' : MemLp g 2 (μ.restrict A)) :
      @inner ℝ _ _ (hf.toLp f) (hg'.toLp g) = ∫ x in A, f x * g x ∂μ := by
    rw [L2.inner_def]
    apply integral_congr_ae
    filter_upwards [hf.coeFn_toLp, hg'.coeFn_toLp] with x hx hy
    rw [hx, hy]
    exact mul_comm (g x) (f x)
  have hpn : ‖hp.toLp _‖ ≤ Real.sqrt (∫ x, ‖P x‖ ^ 2 ∂μ) := by
    rw [← Real.sqrt_sq (norm_nonneg (hp.toLp _)), ← real_inner_self_eq_norm_sq, hi]
    simp only [pow_two]
    apply Real.sqrt_le_sqrt
    have hint : Integrable (fun x => ‖P x‖ * ‖P x‖) μ := hP.norm.integrable_mul hP.norm
    exact setIntegral_le_integral hint (Filter.Eventually.of_forall fun x => mul_self_nonneg _)
  have hgn : ‖hg.toLp _‖ ≤ B * Real.exp (-J / 2) := by
    refine le_of_sq_le_sq ?_ (mul_nonneg hB (Real.exp_pos _).le)
    have he : Real.exp (-J / 2) ^ 2 = Real.exp (-J) := by
      rw [pow_two, ← Real.exp_add, add_halves]
    rw [← real_inner_self_eq_norm_sq, hi, mul_pow, he]
    simpa only [← pow_two, sq_abs] using hs
  rw [← hi _ _ hp hg, mul_assoc]
  exact (real_inner_le_norm _ _).trans (mul_le_mul hpn hgn (norm_nonneg _) (Real.sqrt_nonneg _))

#print axioms test
