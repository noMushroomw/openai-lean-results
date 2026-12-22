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

theorem test (p : X → ℂ) (q : Y → ℂ) (a : ℂ) (h : mean q = a) :
    meanSq (fun xy : X × Y => p xy.1 + q xy.2) =
       meanSq p + 2 * ⟪mean p, a⟫ + meanSq q := by
  have hq (b : ℂ) : (𝔼 y, ⟪b, q y⟫) = ⟪b, a⟫ := by
    rw [← h, mean_eq]
    exact (map_expect ((innerₛₗ ℝ b).restrictScalars NNRat) q _).symm
  have hp : (𝔼 x, ⟪p x, a⟫) = ⟪mean p, a⟫ := by
    have hc (b : ℂ) : ⟪b, a⟫ = ⟪a, b⟫ := by rw [real_inner_comm]
    simp_rw [hc]
    rw [mean_eq]
    exact (map_expect ((innerₛₗ ℝ a).restrictScalars NNRat) p _).symm
  have hy (x : X) : (𝔼 y, ‖p x + q y‖ ^ 2) =
      ‖p x‖ ^ 2 + 2 * ⟪p x, a⟫ + meanSq q := by
    simp_rw [norm_add_sq_real, Finset.expect_add_distrib, ← Finset.mul_expect, hq,
      Fintype.expect_const, meanSq_eq]
  rw [meanSq_eq, ← Finset.univ_product_univ, Finset.expect_product]
  simp_rw [hy, Finset.expect_add_distrib, ← Finset.mul_expect, hp, Fintype.expect_const, meanSq_eq]

#print axioms test
