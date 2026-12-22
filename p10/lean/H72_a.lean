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
  have aux (a : ℂ) (r : Y → ℂ) (hr : mean r = 0) :
      (𝔼 y, ‖a + r y‖ ^ 2) = ‖a‖ ^ 2 + meanSq r := by
    have hi : (𝔼 y, ⟪a, r y⟫) = ⟪a, mean r⟫ := by
      rw [mean_eq]
      exact (map_expect ((innerₛₗ ℝ a).restrictScalars NNRat) r _).symm
    simp only [norm_add_sq_real, Finset.expect_add_distrib, ← Finset.mul_expect,
      hi, hr, inner_zero_right, mul_zero, add_zero, Fintype.expect_const, meanSq_eq]
  have hx (x : X) : (𝔼 y, ‖p x - q x y‖ ^ 2) =
      ‖p x - mean (q x)‖ ^ 2 + meanSq (fun y => mean (q x) - q x y) := by
    have hz : mean (fun y => mean (q x) - q x y) = 0 := by
      rw [mean_eq, Finset.expect_sub_distrib, Fintype.expect_const, ← mean_eq, sub_self]
    simpa only [sub_add_sub_cancel] using
      aux (p x - mean (q x)) (fun y => mean (q x) - q x y) hz
  rw [meanSq_eq, ← Finset.univ_product_univ, Finset.expect_product]
  simp only [hx, Finset.expect_add_distrib, meanSq_eq]

#print axioms test
