# The reciprocal tail of a doubling sequence

[All proofs](../../README.md) · [Lean source](GeometricTails.lean) · [Graph file](narrative.mmd)

If every term of K is positive and each term is at least twice the preceding one, the reciprocal tail starting at j is at most 2/K(j).

```mermaid
flowchart TD
    A["Positive terms at least double"]
    B["Reciprocals drop by at least half"]
    C["Full series is summable"]
    D["Geometric bound from j"]
    E["Tail is summable"]
    F["Compare infinite sums"]
    G["Tail at most 2 divided by K of j"]
    A -->|invert| B
    B -->|compare| C
    B -->|iterate| D
    C -->|shift| E
    D -->|bound| F
    E -->|justify| F
    F -->|sum| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Taking reciprocals reverses the inequality. After n steps, 1/K(j+n) is at most 2⁻ⁿ/K(j). The proof first establishes summability and transfers it to the shifted series. This justifies comparing the two infinite sums. The geometric series starts at n = 0, so its sum is 2.

## Read the proof in Lean

- [`OAI.InvariantProjection.GeometricTails.tsum_reciprocal_add_le`](GeometricTails.lean#L38-L49) · [OpenAI Math, lines 38–49](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/IrrationalRotation/Analysis/GeometricTails.lean#L38-L49)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem tsum_reciprocal_add_le {K : ℕ → ℝ} (hpos : ∀ j, 0 < K j)
    (hdouble : ∀ j, 2 * K j ≤ K (j + 1)) (j : ℕ) :
    (∑' n : ℕ, 1 / K (j + n)) ≤ 2 / K j
```

</details>
