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
  have h (x : X) : (𝔼 y, ‖p x - q x y‖ ^ 2) =
      ‖p x - mean (q x)‖ ^ 2 + meanSq (fun y => mean (q x) - q x y) := by
    have hz : (𝔼 y, (mean (q x) - q x y)) = 0 := by
      rw [Finset.expect_sub_distrib, Fintype.expect_const, ← mean_eq, sub_self]
    have hi : (𝔼 y, ⟪p x - mean (q x), mean (q x) - q x y⟫) = 0 := by
      calc
        _ = ⟪p x - mean (q x), (𝔼 y, (mean (q x) - q x y))⟫ :=
          (map_expect ((innerₛₗ ℝ (p x - mean (q x))).restrictScalars NNRat)
            (fun y => mean (q x) - q x y) _).symm
        _ = 0 := by rw [hz, inner_zero_right]
    have hd (y : Y) : p x - q x y = p x - mean (q x) + (mean (q x) - q x y) :=
      (sub_add_sub_cancel _ _ _).symm
    simp_rw [hd, norm_add_sq_real, Finset.expect_add_distrib]
    rw [Fintype.expect_const, ← Finset.mul_expect, hi, mul_zero, add_zero, meanSq_eq]
  rw [meanSq_eq, ← Finset.univ_product_univ, Finset.expect_product]
  change (𝔼 x, 𝔼 y, ‖p x - q x y‖ ^ 2) = _
  simp_rw [h]
  rw [Finset.expect_add_distrib, meanSq_eq (fun x => p x - mean (q x))]

#print axioms test
