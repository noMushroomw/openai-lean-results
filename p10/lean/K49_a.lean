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
  have hc : (Fintype.card Y : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hd : (Fintype.card Y : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have row (x : X) :
      (Fintype.card Y : ℝ)⁻¹ * (∑ y, ‖p x - q x y‖ ^ 2) =
      ‖p x - mean (q x)‖ ^ 2 +
      (Fintype.card Y : ℝ)⁻¹ * (∑ y, ‖mean (q x) - q x y‖ ^ 2) := by
    let u := p x - mean (q x)
    let v := fun y => mean (q x) - q x y
    have hz : ∑ y, v y = 0 := by
      dsimp [v]
      rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
        mean, Nat.card_eq_fintype_card, tsum_fintype, mul_inv_cancel_left₀ hd, sub_self]
    have h (y : Y) : ‖p x - q x y‖ ^ 2 =
        ‖u‖ ^ 2 + 2 * ⟪u, v y⟫ + ‖v y‖ ^ 2 := by
      rw [← norm_add_sq_real, show u + v y = p x - q x y from sub_add_sub_cancel _ _ _]
    simp_rw [h]
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_const,
      Finset.card_univ, nsmul_eq_mul, ← Finset.mul_sum, ← inner_sum, hz,
      inner_zero_right, mul_zero, add_zero, mul_add, inv_mul_cancel_left₀ hc]
    <;> rfl
  have he (f : X → ℝ) : (𝔼 x, f x) = (Fintype.card X : ℝ)⁻¹ * ∑ x, f x := by
    simp [Finset.expect, NNRat.smul_def]
  rw [he]
  simp only [meanSq, Nat.card_eq_fintype_card, tsum_fintype, Fintype.card_prod,
    Nat.cast_mul, Fintype.sum_prod_type]
  rw [← mul_add, ← Finset.sum_add_distrib]
  simp_rw [← row]
  rw [← Finset.mul_sum, ← mul_assoc, mul_inv_rev,
    mul_comm ((Fintype.card Y : ℝ)⁻¹) ((Fintype.card X : ℝ)⁻¹)]

#print axioms test
