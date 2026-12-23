# Why every prefix of the layer sequence stays balanced

[All proofs](../../README.md) · [Lean source](BalancedSchedule.lean) · [Graph file](narrative.mmd)

For k > 0, set ρ = k/(k+s). In every prefix, the number of V entries minus ρ times the number of U entries lies in [0,1+ρ).

```mermaid
flowchart TD
    A["Induct on the number of blocks"]
    B["Prefix ends in the old part"]
    C["Prefix enters the new block"]
    D["Add one then subtract ρ per U"]
    E["Previous endpoint discrepancy below ρ"]
    F["New endpoint discrepancy nonnegative"]
    G["Both bounds hold for every prefix"]
    A -->|case| B
    A -->|case| C
    C -->|block structure| D
    D -->|maximum| E
    D -->|minimum| F
    E -->|upper bound| G
    F -->|lower bound| G
    B -->|induction| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

After r complete blocks the discrepancy is (rs mod k)/(k+s), which lies in [0,ρ). Induct on the number of blocks. A prefix ending before the new block inherits the previous bounds. The new block starts with one V followed by U entries, so the discrepancy first increases by one and then decreases by ρ per U. Its maximum is below 1+ρ and its minimum occurs at the end of the block, where it is nonnegative. Capping the number of U entries at the available count also covers requests longer than the list.

## Read the proof in Lean

- [`OAI.Problem335.BalancedSchedule.take_wordPrefix_discrepancy_bounds`](BalancedSchedule.lean#L173-L195) · [OpenAI Math, lines 173–195](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Algebra/DepthFive/BalancedSchedule.lean#L173-L195)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma take_wordPrefix_discrepancy_bounds {k : ℕ} (hk : 0 < k) (s r p : ℕ) :
    0 ≤ discrepancy k s ((wordPrefix k s r).take p) ∧
      discrepancy k s ((wordPrefix k s r).take p) < 1 + rho k s
```

</details>
