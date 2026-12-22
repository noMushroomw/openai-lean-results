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
  rw [meanSq_eq, ← Finset.univ_product_univ, Finset.expect_product]
  have h (x : X) : 𝔼 y, ‖p x + q x y‖ ^ 2 =
      ‖p x‖ ^ 2 + 2 * ⟪p x, mean (q x)⟫ + meanSq (q x) := by
    have hx : 𝔼 y, ⟪p x, q x y⟫ = ⟪p x, mean (q x)⟫ := by
      rw [mean_eq]
      exact (map_expect ((innerₛₗ ℝ (p x)).restrictScalars NNRat) (q x) _).symm
    rw [meanSq_eq]
    simp only [norm_add_sq_real, Finset.expect_add_distrib, ← Finset.mul_expect,
      hx, Fintype.expect_const]
  simp only [h, Finset.expect_add_distrib, ← Finset.mul_expect, meanSq_eq]

#print axioms test
