import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Analysis.Analytic.Constructions


noncomputable section



open scoped BigOperators RealInnerProductSpace

variable {X Y : Type*}

def mean (q : X → ℂ) : ℂ :=
  (Nat.card X : ℂ)⁻¹ * ∑' x, q x

def meanSq (q : X → ℂ) : ℝ :=
  (Nat.card X : ℝ)⁻¹ * ∑' x, ‖q x‖ ^ 2

theorem mean_eq [Fintype X] (q : X → ℂ) :
    mean q = 𝔼 x, q x := by
  simp [mean, tsum_fintype, Finset.expect, NNRat.smul_def, Nat.card_eq_fintype_card]

theorem meanSq_eq [Fintype X] (q : X → ℂ) :
    meanSq q = 𝔼 x, ‖q x‖ ^ 2 := by
  simp [meanSq, tsum_fintype, Finset.expect, NNRat.smul_def, Nat.card_eq_fintype_card]

variable [Fintype X] [Finite Y] [Nonempty X] [Nonempty Y]

theorem test (p : X → ℂ) (q : X → Y → ℂ) :
    meanSq (fun xy : X × Y => p xy.1 - q xy.1 xy.2) =
      meanSq (fun x => p x - mean (q x)) +
      (𝔼 x, meanSq (fun y => mean (q x) - q x y)) := by
  letI := Fintype.ofFinite Y
  have hi (a : ℂ) (f : Y → ℂ) :
      (𝔼 y, ⟪a, f y⟫) = ⟪a, mean f⟫ := by
    rw [mean_eq]
    exact (map_expect ((innerₛₗ ℝ a).restrictScalars NNRat) f _).symm
  have ht (a : ℂ) (f : Y → ℂ) (hf : mean f = 0) :
      (𝔼 y, ‖a + f y‖ ^ 2) = ‖a‖ ^ 2 + meanSq f := by
    simp only [norm_add_sq_real, Finset.expect_add_distrib, ← Finset.mul_expect,
      hi, hf, inner_zero_right, mul_zero, add_zero, Fintype.expect_const, meanSq_eq]
  have hz (x : X) : mean (fun y => mean (q x) - q x y) = 0 := by
    rw [mean_eq, Finset.expect_sub_distrib, Fintype.expect_const, ← mean_eq, sub_self]
  rw [meanSq_eq, ← Finset.univ_product_univ, Finset.expect_product,
    meanSq_eq, ← Finset.expect_add_distrib]
  apply congrArg (fun f : X → ℝ => 𝔼 x, f x)
  funext x
  simpa only [← add_sub_assoc, sub_add_cancel] using
    ht (p x - mean (q x)) (fun y => mean (q x) - q x y) (hz x)

#print axioms test
