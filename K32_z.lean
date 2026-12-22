import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Tactic

theorem test {K : ℕ → ℝ} (hpos : ∀ j, 0 < K j)
    (hdouble : ∀ j, 2 * K j ≤ K (j + 2)) (j : ℕ) :
    Summable (fun n : ℕ => 1 / K (j + n)) ∧
      (∑' n : ℕ, 1 / K (j + n)) ≤ 2 / K j + 2 / K (j + 1) := by
  let f : ℕ → ℝ := fun n => 1 / K (j + n)
  let b : ℕ → ℝ := fun n => 2 / K (j + n) + 2 / K (j + n + 1)
  have step (n : ℕ) : f n + b (n + 1) ≤ b n := by
    have h : 2 / K (j + n + 2) ≤ 1 / K (j + n) := by
      rw [div_le_div_iff₀ (hpos _) (hpos _), one_mul]
      exact hdouble _
    change 1 / K (j + n) + (2 / K (j + n + 1) + 2 / K (j + n + 2)) ≤
      2 / K (j + n) + 2 / K (j + n + 1)
    simp only [div_eq_mul_inv] at h ⊢
    linarith
  have aux (n : ℕ) : (∑ i ∈ Finset.range n, f i) + b n ≤ b 0 := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ, add_assoc]
      exact le_trans (add_le_add le_rfl (step n)) ih
  have bound (n : ℕ) : (∑ i ∈ Finset.range n, f i) ≤ b 0 := by
    have hb : 0 ≤ b n :=
      add_nonneg (div_nonneg (by norm_num) (hpos _).le) (div_nonneg (by norm_num) (hpos _).le)
    exact (le_add_of_nonneg_right hb).trans (aux n)
  have hs : Summable f :=
    summable_of_sum_range_le (fun i => div_nonneg zero_le_one (hpos _).le) bound
  exact ⟨hs, le_of_tendsto hs.hasSum.tendsto_sum_nat (Filter.Eventually.of_forall bound)⟩

#print axioms test
