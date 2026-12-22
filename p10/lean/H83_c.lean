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
  have hstep (i : ℕ) (hi : j ≤ i) :
      1 / K (i+1) ≤ r * (1 / K i) := by
    rw [← mul_div_assoc, mul_one, div_le_div_iff₀ (hpos _) (hpos _), one_mul]
    exact hg i hi
  have hind (n : ℕ) : 1 / K (j+n+1) ≤ (1 / K (j+1)) * r ^ n := by
    induction n with
    | zero => simp
    | succ n ih =>
      calc
        _ ≤ r * (1 / K (j+n+1)) := hstep (j+n+1) (by omega)
        _ ≤ r * (1 / K (j+1) * r ^ n) := mul_le_mul_of_nonneg_left ih hr.le
        _ = _ := by rw [pow_succ]; ring
  have hb (n : ℕ) : (1 + H (j+n+1)) / K (j+n+1) ≤
      (1 / K (j+1) + 1) * r ^ n := by
    rw [add_div, add_mul, one_mul]
    exact add_le_add (hind n) (hw n)
  have hgeo := (summable_geometric_of_lt_one hr.le hlt).mul_left (1 / K (j+1) + 1)
  have hs : Summable (fun n : ℕ => (1 + H (j+n+1)) / K (j+n+1)) :=
    Summable.of_nonneg_of_le
      (fun n => div_nonneg (add_nonneg zero_le_one (hH _)) (hpos _).le) hb hgeo
  constructor
  · apply (summable_nat_add_iff (j+1)).mp
    simpa only [Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using hs
  · refine (hs.tsum_le_tsum hb hgeo).trans ?_
    rw [tsum_mul_left, tsum_geometric_of_lt_one hr.le hlt]
    simp only [div_eq_mul_inv, le_refl]

#print axioms test
