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
  have he (f : X → ℝ) : (𝔼 x, f x) = (Fintype.card X : ℝ)⁻¹ * ∑ x, f x := by
    simp [Finset.expect, NNRat.smul_def]
  rw [he]
  simp only [meanSq, Nat.card_eq_fintype_card, Fintype.card_prod, Nat.cast_mul, tsum_fintype, Fintype.sum_prod_type]
  rw [mul_comm (Fintype.card X : ℝ) (Fintype.card Y : ℝ), mul_inv_rev, mul_assoc, ← mul_add, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply congrArg ((Fintype.card X : ℝ)⁻¹ * ·)
  apply Finset.sum_congr rfl
  intro x _
  have hz : ∑ y, (mean (q x) - q x y) = 0 := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    simp only [mean, Nat.card_eq_fintype_card, tsum_fintype]
    rw [← mul_assoc, mul_inv_cancel₀ (Nat.cast_ne_zero.mpr Fintype.card_ne_zero), one_mul, sub_self]
  have hs (s : Finset Y) :
      (∑ y ∈ s, ⟪p x - mean (q x), mean (q x) - q x y⟫) =
      ⟪p x - mean (q x), ∑ y ∈ s, (mean (q x) - q x y)⟫ := by
    induction s using Finset.induction_on with
    | empty => simp
    | @insert y s hy ih => rw [Finset.sum_insert hy, Finset.sum_insert hy, ih, inner_add_right]
  have h (y : Y) : ‖p x - q x y‖ ^ 2 = ‖p x - mean (q x)‖ ^ 2 +
      2 * ⟪p x - mean (q x), mean (q x) - q x y⟫ + ‖mean (q x) - q x y‖ ^ 2 := by
    rw [← norm_add_sq_real, sub_add_sub_cancel]
  simp only [h, Finset.sum_add_distrib, ← Finset.mul_sum, hs, hz, inner_zero_right, mul_zero, add_zero, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  rw [mul_add, ← mul_assoc, inv_mul_cancel₀ (Nat.cast_ne_zero.mpr Fintype.card_ne_zero), one_mul]

#print axioms test
