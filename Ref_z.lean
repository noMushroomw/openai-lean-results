import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Tactic

theorem test {K : ℕ → ℝ} (hpos : ∀ j, 0 < K j)
    (hdouble : ∀ j, 2 * K j ≤ K (j + 2)) (j : ℕ) :
    Summable (fun n : ℕ => 1 / K (j + n)) ∧
      (∑' n : ℕ, 1 / K (j + n)) ≤ 2 / K j + 2 / K (j + 1) := by
  have step (b : ℕ) : Summable (fun n : ℕ => 1 / K (b + 2*n)) ∧
      (∑' n : ℕ, 1 / K (b + 2*n)) ≤ 2 / K b := by
    have h (n : ℕ) : 1 / K (b + 2*n) ≤ 1 / K b * (1 / 2 : ℝ)^n := by
      induction n with
      | zero => simp
      | succ n ih =>
        rw [show b + 2 * n.succ = b + 2*n + 2 by omega]
        calc
          _ ≤ 1 / (2 * K (b + 2*n)) :=
            one_div_le_one_div_of_le (mul_pos (by norm_num) (hpos _)) (hdouble _)
          _ = (1 / 2 : ℝ) * (1 / K (b + 2*n)) := by ring
          _ ≤ (1 / 2 : ℝ) * (1 / K b * (1 / 2 : ℝ)^n) :=
            mul_le_mul_of_nonneg_left ih (by norm_num)
          _ = _ := by rw [pow_succ]; ring
    have hg := summable_geometric_two.mul_left (1 / K b)
    have hs := Summable.of_nonneg_of_le (fun n => (one_div_pos.mpr (hpos (b + 2*n))).le) h hg
    refine ⟨hs, (hs.tsum_le_tsum h hg).trans ?_⟩
    rw [tsum_mul_left, tsum_geometric_two]
    exact le_of_eq (by ring)
  obtain ⟨he,be⟩ := step j
  have ho : Summable (fun n : ℕ => 1 / K (j + (2*n+1))) ∧
      (∑' n : ℕ, 1 / K (j + (2*n+1))) ≤ 2 / K (j+1) := by
    simpa only [Nat.add_assoc, Nat.add_comm 1] using step (j+1)
  exact ⟨Summable.even_add_odd (f := fun n => 1 / K (j+n)) he ho.1,
    (tsum_even_add_odd (f := fun n => 1 / K (j+n)) he ho.1).symm.le.trans (add_le_add be ho.2)⟩

#print axioms test
