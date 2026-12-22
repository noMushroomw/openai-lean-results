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

variable [Fintype X] [Fintype Y] [Nonempty X] [Nonempty Y]

theorem test (p : X → ℂ) (q : X → Y → ℂ) :
    meanSq (fun xy : X × Y => p xy.1 + q xy.1 xy.2) =
      meanSq p + 2 * (𝔼 x, ⟪p x, mean (q x)⟫) + (𝔼 x, meanSq (q x)) := by
  classical
  have ex (f : X → ℝ) : (𝔼 x, f x) = (Fintype.card X : ℝ)⁻¹ * ∑ x, f x := by
    simp [Finset.expect, NNRat.smul_def]
  have row (x : X) :
      (Fintype.card Y : ℝ)⁻¹ * (∑ y, ‖p x + q x y‖ ^ 2) =
        ‖p x‖ ^ 2 + 2 * ⟪p x, mean (q x)⟫ + meanSq (q x) := by
    have hc : (Fintype.card Y : ℝ) ≠ 0 := by
      exact_mod_cast (Fintype.card_ne_zero : Fintype.card Y ≠ 0)
    have hm : mean (q x) = (Fintype.card Y : ℝ)⁻¹ • ∑ y, q x y := by
      simp [mean, tsum_fintype, Nat.card_eq_fintype_card, Complex.real_smul]
    rw [hm, real_inner_smul_right, inner_sum]
    simp only [meanSq, tsum_fintype, Nat.card_eq_fintype_card, norm_add_sq_real,
      Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
      ← Finset.mul_sum]
    rw [mul_add, mul_add, ← mul_assoc, inv_mul_cancel₀ hc, one_mul]
    <;> ring
  have hp : meanSq (fun xy : X × Y => p xy.1 + q xy.1 xy.2) =
      (Fintype.card X : ℝ)⁻¹ * ∑ x, (Fintype.card Y : ℝ)⁻¹ * ∑ y, ‖p x + q x y‖ ^ 2 := by
    simp [meanSq, tsum_fintype, Nat.card_eq_fintype_card, Fintype.sum_prod_type,
      ← Finset.mul_sum, mul_assoc, mul_left_comm, mul_comm]
  rw [hp, meanSq_eq p]
  simp only [row, ex, Finset.sum_add_distrib, ← Finset.mul_sum]
  <;> ring

#print axioms test
