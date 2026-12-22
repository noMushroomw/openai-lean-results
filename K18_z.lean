import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Tactic

theorem test {K : ℕ → ℝ} (hpos : ∀ j, 0 < K j)
    (hdouble : ∀ j, 2 * K j ≤ K (j + 2)) (j : ℕ) :
    Summable (fun n : ℕ => 1 / K (j + n)) ∧
      (∑' n : ℕ, 1 / K (j + n)) ≤ 2 / K j + 2 / K (j + 1) := by
  let f : ℕ → ℝ := fun n => 1 / K (j + n)
  have hf (n : ℕ) : 0 ≤ f n := div_nonneg zero_le_one (hpos _).le
  have hd (n : ℕ) : 2 * f (n + 2) ≤ f n := by
    dsimp [f]
    rw [← Nat.add_assoc, ← mul_div_assoc, mul_one]
    apply (div_le_div_iff₀ (hpos _) (hpos _)).2
    simpa using hdouble (j + n)
  let C := 2 * f 0 + 2 * f 1
  have hb (n : ℕ) : (∑ i ∈ Finset.range n, f i) + 2 * f n + 2 * f (n + 1) ≤ C := by
    induction n with
    | zero => simp [C]
    | succ n ih =>
      rw [Finset.sum_range_succ]
      change (∑ i ∈ Finset.range n, f i) + f n + 2 * f (n + 1) + 2 * f (n + 2) ≤ C
      linarith [hd n]
  have hs (n : ℕ) : (∑ i ∈ Finset.range n, f i) ≤ C := by
    linarith [hb n, hf n, hf (n + 1)]
  have hsum : Summable f := summable_of_sum_range_le hf hs
  have hlim : (∑' n, f n) ≤ C :=
    le_of_tendsto hsum.hasSum.tendsto_sum_nat (Filter.Eventually.of_forall hs)
  refine ⟨hsum, ?_⟩
  simpa [C, f, div_eq_mul_inv] using hlim

#print axioms test
