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
  classical
  letI := Fintype.ofFinite Y
  have aux (a : ℂ) (f : Y → ℂ) (hf : (𝔼 y, f y) = 0) :
      (𝔼 y, ‖a + f y‖ ^ 2) = ‖a‖ ^ 2 + (𝔼 y, ‖f y‖ ^ 2) := by
    have hi : (𝔼 y, inner ℝ a (f y)) = 0 := by
      change (𝔼 y, ((innerₛₗ ℝ a).restrictScalars NNRat) (f y)) = 0
      rw [← map_expect, hf, map_zero]
    simp only [norm_add_sq_real, Finset.expect_add_distrib, Fintype.expect_const,
      ← Finset.mul_expect, hi, mul_zero, add_zero, zero_add]
  rw [meanSq_eq, meanSq_eq, ← Finset.univ_product_univ, Finset.expect_product,
    ← Finset.expect_add_distrib]
  apply congrArg (fun f : X → ℝ => 𝔼 x, f x)
  funext x
  change (𝔼 y, ‖p x - q x y‖ ^ 2) =
    ‖p x - mean (q x)‖ ^ 2 + meanSq (fun y => mean (q x) - q x y)
  have he (y : Y) : p x - q x y = (p x - mean (q x)) + (mean (q x) - q x y) :=
    (sub_add_sub_cancel _ _ _).symm
  simp only [meanSq_eq, he]
  apply aux
  simp only [Finset.expect_sub_distrib, Fintype.expect_const, mean_eq, sub_self]

#print axioms test
