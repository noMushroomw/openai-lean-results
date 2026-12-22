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
  let f := fun n : ℕ => (1 + H (j+n+1)) / K (j+n+1)
  have hp (n : ℕ) : 1 / K (j+n+1) ≤ 1 / K (j+1) * r^n := by
    induction n with
    | zero => simp
    | succ n ih =>
      have hx : 1 / K (j+n+1+1) ≤ r * (1 / K (j+n+1)) := by
        rw [← mul_div_assoc, mul_one, div_le_div_iff₀ (hpos _) (hpos _), one_mul]
        exact hg (j+n+1) (by omega)
      rw [show j+n.succ+1 = j+n+1+1 by omega]
      exact hx.trans ((mul_le_mul_of_nonneg_left ih hr.le).trans_eq (by rw [pow_succ]; ring))
  have upper (n : ℕ) : f n ≤ (1 / K (j+1) + 1) * r ^ n := by
    dsimp [f]
    rw [add_div, add_mul, one_mul]
    exact add_le_add (hp n) (hw n)
  have hs := summable_geometric_of_lt_one hr.le hlt
  have hc := hs.mul_left (1 / K (j+1) + 1)
  have hf : Summable f := Summable.of_nonneg_of_le
    (fun n => div_nonneg (add_nonneg zero_le_one (hH _)) (hpos _).le) upper hc
  constructor
  · apply (summable_nat_add_iff (j+1)).mp
    simpa only [f, Nat.add_assoc, Nat.add_comm j, Nat.add_left_comm] using hf
  · refine (hf.tsum_le_tsum upper hc).trans_eq ?_
    rw [tsum_mul_left, tsum_geometric_of_lt_one hr.le hlt, div_eq_mul_inv] <;> ring

#print axioms test
