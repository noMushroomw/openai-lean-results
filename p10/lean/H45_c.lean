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
  have hb (n : ℕ) : 1 / K (j+n+1) ≤ (1 / K (j+1)) * r ^ n := by
    induction n with
    | zero => simp
    | succ n ih =>
      refine (step (j+n+1) (by omega)).trans ?_
      refine (mul_le_mul_of_nonneg_left ih hr.le).trans_eq ?_
      rw [pow_succ]
      ring
  have hf (n : ℕ) : (1 + H (j+n+1)) / K (j+n+1) ≤
      (1 / K (j+1) + 1) * r ^ n := by
    rw [add_div, add_mul, one_mul]
    exact add_le_add (hb n) (hw n)
  have hgeo := (summable_geometric_of_lt_one hr.le hlt).mul_left (1 / K (j+1) + 1)
  have hs : Summable (fun n : ℕ => (1 + H (j+n+1)) / K (j+n+1)) :=
    Summable.of_nonneg_of_le
      (fun n => div_nonneg (add_nonneg zero_le_one (hH _)) (hpos _).le) hf hgeo
  constructor
  · refine (summable_nat_add_iff (j+1)).mp ?_
    have he : ∀ n : ℕ, j+n+1 = n+(j+1) := fun n => by omega
    simpa only [he] using hs
  · refine (hs.tsum_le_tsum hf hgeo).trans_eq ?_
    rw [tsum_mul_left, tsum_geometric_of_lt_one hr.le hlt]
    simp only [div_eq_mul_inv]

#print axioms test
