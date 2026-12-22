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
  have hk (n : ℕ) : 1 / K (j+n+1) ≤ (1 / K (j+1)) * r ^ n := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ, ← mul_assoc]
      refine le_trans ?_ (mul_le_mul_of_nonneg_right ih hr.le)
      rw [div_mul_eq_mul_div, one_mul,
        div_le_div_iff₀ (hpos _) (hpos _), one_mul]
      exact hg (j+n+1) (by omega)
  have hm (n : ℕ) : (1 + H (j+n+1)) / K (j+n+1) ≤
      (1 / K (j+1) + 1) * r ^ n := by
    rw [add_div, add_mul, one_mul]
    exact add_le_add (hk n) (hw n)
  have hs := (hasSum_geometric_of_lt_one hr.le hlt).mul_left (1 / K (j+1) + 1)
  have ht : Summable (fun n : ℕ => (1 + H (j+n+1)) / K (j+n+1)) :=
    Summable.of_nonneg_of_le
      (fun n => div_nonneg (add_nonneg zero_le_one (hH _)) (hpos _).le) hm hs.summable
  constructor
  · rw [← summable_nat_add_iff (j+1)]
    simpa only [add_assoc, add_left_comm, add_comm] using ht
  · refine (ht.tsum_le_tsum hm hs.summable).trans_eq ?_
    rw [hs.tsum_eq, div_eq_mul_inv (1 / K (j+1) + 1)]

#print axioms test
