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

theorem test (p : X → ℂ) (q : Y → ℂ) (h : mean q = 0) :
    meanSq (fun xy : X × Y => p xy.1 + q xy.2) = meanSq p + meanSq q := by
  have hshift (a : ℂ) : (𝔼 y, ‖a + q y‖ ^ 2) = ‖a‖ ^ 2 + meanSq q := by
    have hin : (𝔼 y, ⟪a, q y⟫) = ⟪a, mean q⟫ := by
      rw [mean_eq]
      exact (map_expect ((innerₛₗ ℝ a).restrictScalars NNRat) q _).symm
    rw [meanSq_eq]
    simp only [norm_add_sq_real, Finset.expect_add_distrib, ← Finset.mul_expect,
      Fintype.expect_const, hin, h, inner_zero_right, mul_zero, add_zero, zero_add]
  rw [meanSq_eq, ← Finset.univ_product_univ, Finset.expect_product]
  change (𝔼 x, 𝔼 y, ‖p x + q y‖ ^ 2) = meanSq p + meanSq q
  simp only [hshift, Finset.expect_add_distrib, Fintype.expect_const, meanSq_eq]

#print axioms test
