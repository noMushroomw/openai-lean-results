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
  have step (i : ℕ) (hi : j ≤ i) : 1 / K (i+1) ≤ r * (1 / K i) := by
    rw [← mul_div_assoc, mul_one, div_le_div_iff₀ (hpos _) (hpos _), one_mul]
    exact hg i hi
  have hu (n : ℕ) : 1 / K (j+n+1) ≤ (1 / K (j+1)) * r ^ n := by
    induction n with
    | zero => simp
    | succ n ih =>
      calc
        _ ≤ r * (1 / K (j+n+1)) := step (j+n+1) (by omega)
        _ ≤ r * (1 / K (j+1) * r ^ n) := mul_le_mul_of_nonneg_left ih hr.le
        _ = _ := by rw [pow_succ]; ring
  let f := fun i : ℕ => (1 + H i) / K i
  let C := 1 / K (j+1) + 1
  have bd (n : ℕ) : f (j+n+1) ≤ C * r ^ n := by
    dsimp [f, C]
    rw [add_div, add_mul, one_mul]
    exact add_le_add (hu n) (hw n)
  have su : Summable (fun n : ℕ => C * r ^ n) :=
    (summable_geometric_of_lt_one hr.le hlt).mul_left C
  have st : Summable (fun n : ℕ => f (j+n+1)) :=
    Summable.of_nonneg_of_le
      (fun n => div_nonneg (add_nonneg zero_le_one (hH _)) (hpos _).le) bd su
  constructor
  · change Summable f
    apply (summable_nat_add_iff (j+1)).mp
    have he (n : ℕ) : n + (j+1) = j+n+1 := by omega
    simp_rw [he]
    exact st
  · change (∑' n : ℕ, f (j+n+1)) ≤ C / (1-r)
    refine (st.tsum_le_tsum bd su).trans_eq ?_
    rw [tsum_mul_left, tsum_geometric_of_lt_one hr.le hlt, div_eq_mul_inv]

#print axioms test
