import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Tactic

theorem test {K H : ℕ → ℝ} {r : ℝ} (hr : 0 < r) (hlt : r < 1)
    (j : ℕ) (hpos : ∀ i, 0 < K i) (hH : ∀ i, 0 ≤ H i)
    (hg : ∀ i ≥ j, K i ≤ r * K (i+1))
    (hw : ∀ n : ℕ, H (j+n+1) / K (j+n+1) ≤ r ^ n) :
    Summable (fun i => (1 + H i) / K i) ∧
    (∑' n : ℕ, (1 + H (j+n+1)) / K (j+n+1)) ≤
        (1 / K (j+1) + 1) / (1 - r) := by
  let C := 1 / K (j+1)
  have hrec (n : ℕ) : 1 / K (j+n+1) ≤ C * r ^ n := by
    induction n with
    | zero => simp [C]
    | succ n ih =>
      have hs := one_div_le_one_div_of_le (hpos (j+n+1)) (hg (j+n+1) (by omega))
      rw [pow_succ, ← mul_assoc]
      calc
        1 / K (j+n+1+1) = 1 / (r * K (j+n+1+1)) * r := by
          have hk := hpos (j+n+1+1)
          field_simp
        _ ≤ 1 / K (j+n+1) * r := mul_le_mul_of_nonneg_right hs hr.le
        _ ≤ C * r ^ n * r := mul_le_mul_of_nonneg_right ih hr.le
  have hb (n : ℕ) : (1 + H (j+n+1)) / K (j+n+1) ≤ (C+1) * r ^ n := by
    rw [add_div, add_mul, one_mul]
    exact add_le_add (hrec n) (hw n)
  have hg' := (summable_geometric_of_lt_one hr.le hlt).mul_left (C+1)
  have hs : Summable (fun n : ℕ => (1 + H (j+n+1)) / K (j+n+1)) :=
    Summable.of_nonneg_of_le
      (fun n => div_nonneg (add_nonneg zero_le_one (hH _)) (hpos _).le) hb hg'
  constructor
  · apply (summable_nat_add_iff (j+1)).mp
    have he (n : ℕ) : n + (j+1) = j+n+1 := by omega
    simpa only [he] using hs
  · refine (hs.tsum_le_tsum hb hg').trans ?_
    rw [tsum_mul_left, tsum_geometric_of_lt_one hr.le hlt]
    exact le_of_eq (div_eq_mul_inv _ _).symm

#print axioms test
