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
    let a := p x - mean (q x)
    let b := fun y => mean (q x) - q x y
    have hb : (𝔼 y, b y) = 0 := by
      dsimp [b]
      rw [Finset.expect_sub_distrib, Fintype.expect_const, ← mean_eq, sub_self]
    have hc : (𝔼 y, ⟪a, b y⟫) = 0 := by
      change (𝔼 y, ((innerₛₗ ℝ a).restrictScalars NNRat) (b y)) = 0
      rw [← map_expect, hb, map_zero]
    have he (y : Y) : p x - q x y = a + b y :=
      (sub_add_sub_cancel (p x) (mean (q x)) (q x y)).symm
    rw [meanSq_eq]
    simp only [he, norm_add_sq_real, Finset.expect_add_distrib, ← Finset.mul_expect,
      hc, Fintype.expect_const, mul_zero, add_zero]
    rfl
  rw [meanSq_eq, ← Finset.univ_product_univ, Finset.expect_product, meanSq_eq]
  simp only [h, Finset.expect_add_distrib]

#print axioms test
