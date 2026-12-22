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
  letI : Fintype Y := Fintype.ofFinite Y
  have split (x : X) : (𝔼 y, ‖p x - q x y‖ ^ 2) =
      ‖p x - mean (q x)‖ ^ 2 + meanSq (fun y => mean (q x) - q x y) := by
    let a := p x - mean (q x)
    let f := fun y => mean (q x) - q x y
    have hf : (𝔼 y, f y) = 0 := by
      dsimp [f]
      rw [Finset.expect_sub_distrib, Fintype.expect_const, ← mean_eq, sub_self]
    have hi : (𝔼 y, ⟪a, f y⟫) = ⟪a, (𝔼 y, f y)⟫ :=
      (map_expect ((innerₛₗ ℝ a).restrictScalars NNRat) f _).symm
    rw [hf, inner_zero_right] at hi
    have he (y : Y) : p x - q x y = a + f y :=
      (sub_add_sub_cancel (p x) (mean (q x)) (q x y)).symm
    rw [meanSq_eq]
    change (𝔼 y, ‖p x - q x y‖ ^ 2) = ‖a‖ ^ 2 + (𝔼 y, ‖f y‖ ^ 2)
    simp only [he, norm_add_sq_real, Finset.expect_add_distrib, ← Finset.mul_expect,
      hi, Fintype.expect_const, mul_zero, add_zero]
  rw [meanSq_eq, ← Finset.univ_product_univ, Finset.expect_product, meanSq_eq]
  simp only [split, Finset.expect_add_distrib]

#print axioms test
