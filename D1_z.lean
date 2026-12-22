import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Tactic

theorem test {K : ℕ → ℝ} (hpos : ∀ j, 0 < K j)
    (hdouble : ∀ j, 2 * K j ≤ K (j + 1)) (j : ℕ) :
    (∑' n : ℕ, 1 / K (j + n)) ≤ 2 / K j := by
  have bound (n : ℕ) : 1 / K (j + n) ≤ 1 / K j * (1 / 2) ^ n := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [← Nat.add_assoc, pow_succ]
      calc
        1 / K (j + n + 1) ≤ 1 / (2 * K (j + n)) :=
          one_div_le_one_div_of_le (mul_pos (by norm_num) (hpos (j + n))) (hdouble (j + n))
        _ = 1 / K (j + n) * (1 / 2) := by ring
        _ ≤ (1 / K j * (1 / 2) ^ n) * (1 / 2) :=
          mul_le_mul_of_nonneg_right ih (by norm_num)
        _ = _ := by ring
  have hg : Summable (fun n : ℕ => 1 / K j * (1 / 2) ^ n) :=
    summable_geometric_two.mul_left (1 / K j)
  have hs : Summable (fun n : ℕ => 1 / K (j + n)) :=
    Summable.of_nonneg_of_le (fun n => (one_div_pos.mpr (hpos (j + n))).le) bound hg
  calc
    _ ≤ ∑' n : ℕ, 1 / K j * (1 / 2) ^ n := hs.tsum_le_tsum bound hg
    _ = 2 / K j := by
      rw [tsum_mul_left, tsum_geometric_two]
      ring

#print axioms test
