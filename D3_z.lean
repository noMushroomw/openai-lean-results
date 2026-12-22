import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Tactic

theorem test {K : ℕ → ℝ} (hpos : ∀ j, 0 < K j)
    (hdouble : ∀ j, 3 * K j ≤ K (j + 1)) (j : ℕ) :
    (∑' n : ℕ, 1 / K (j + n)) ≤ (3 / 2 : ℝ) / K j := by
  have step (i : ℕ) : 1 / K (i + 1) ≤ (1 / 3) * (1 / K i) := by
    calc
      _ ≤ 1 / (3 * K i) := one_div_le_one_div_of_le (mul_pos (by norm_num) (hpos i)) (hdouble i)
      _ = _ := by
        have hi := hpos i
        field_simp <;> ring
  have hr : (0 : ℝ) ≤ 1 / 3 := by norm_num
  have hl : (1 : ℝ) / 3 < 1 := by norm_num
  have bound (n : ℕ) : 1 / K (j + n) ≤ (1 / K j) * (1 / 3 : ℝ) ^ n := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.add_succ, pow_succ]
      calc
        _ ≤ (1 / 3) * (1 / K (j + n)) := step (j + n)
        _ ≤ (1 / 3) * ((1 / K j) * (1 / 3 : ℝ) ^ n) := mul_le_mul_of_nonneg_left ih hr
        _ = _ := by ring
  have hg := (summable_geometric_of_lt_one hr hl).mul_left (1 / K j)
  have hs : Summable (fun n : ℕ => 1 / K (j + n)) :=
    Summable.of_nonneg_of_le (fun n => (one_div_pos.mpr (hpos (j + n))).le) bound hg
  calc
    _ ≤ ∑' n : ℕ, (1 / K j) * (1 / 3 : ℝ) ^ n := hs.tsum_le_tsum bound hg
    _ = _ := by
      rw [tsum_mul_left, tsum_geometric_of_lt_one hr hl]
      ring

#print axioms test
