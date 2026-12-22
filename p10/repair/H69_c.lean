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
  have hi (n : ℕ) : 1 / K (j+n+1) ≤ 1 / K (j+1) * r ^ n := by
    induction n with
    | zero => simp
    | succ n ih =>
      have hs := one_div_le_one_div_of_le (hpos (j+n+1)) (hg (j+n+1) (by omega))
      change 1 / K (j+n+1+1) ≤ 1 / K (j+1) * r ^ (n+1)
      calc
        _ = r * (1 / (r * K (j+n+1+1))) := by
          have hp := hpos (j+n+1+1)
          field_simp
        _ ≤ r * (1 / K (j+n+1)) := mul_le_mul_of_nonneg_left hs hr.le
        _ ≤ r * (1 / K (j+1) * r ^ n) := mul_le_mul_of_nonneg_left ih hr.le
        _ = _ := by rw [pow_succ]; ring
  let f : ℕ → ℝ := fun i => (1 + H i) / K i
  have hm (n : ℕ) : f (j+n+1) ≤ (1 / K (j+1) + 1) * r ^ n := by
    dsimp [f]
    rw [add_div, add_mul, one_mul]
    exact add_le_add (hi n) (hw n)
  have hgeo := (summable_geometric_of_lt_one hr.le hlt).mul_left (1 / K (j+1) + 1)
  have hs : Summable (fun n => f (j+n+1)) :=
    Summable.of_nonneg_of_le (fun n => div_nonneg (add_nonneg zero_le_one (hH _)) (hpos _).le) hm hgeo
  constructor
  · change Summable f
    apply (summable_nat_add_iff (j+1)).mp
    simpa only [Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using hs
  · simpa only [f, tsum_mul_left, tsum_geometric_of_lt_one hr.le hlt, div_eq_mul_inv] using hs.tsum_le_tsum hm hgeo

#print axioms test
