# Three moments for a squared difference on an antidiagonal

[All proofs](../../README.md) · [Lean source](Binomial.lean) · [Graph file](narrative.mmd)

On i+j = n, assign weight wᵢⱼ = binom(Q,i)binom(Q,j). Swapping i and j preserves both the weights and the summation range.

```mermaid
flowchart TD
    A["Swap coordinates on the antidiagonal"]
    B["First moments agree"]
    C["Second factorial moments agree"]
    D["Expand the squared difference"]
    E["Group matching weighted sums"]
    F["Two single-variable moments minus the mixed term"]
    A -->|reindex| B
    A -->|reindex| C
    B -->|substitute| E
    C -->|substitute| E
    D -->|distribute| E
    E -->|combine| F
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,D given
    class F result
```

In the real numbers, (i−j)² = i(i−1)+i+j(j−1)+j−2ij. Working over the reals keeps subtraction from truncating at zero. Multiply by w = wᵢⱼ and sum. Swapping coordinates in the whole sum replaces the first moment of j by that of i and the moment of j(j−1) by that of i(i−1). The result is 2∑i(i−1)w + 2∑iw − 2∑ijw.

## Read the proof in Lean

- [`OAI.Laughlin.PairNormalization.difference_decomposition`](Binomial.lean#L109-L158) · [OpenAI Math, lines 109–158](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/Laughlin/Pair/Binomial.lean#L109-L158)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem difference_decomposition (Q n : ℕ) :
    (∑ ij ∈ antidiagonal n, ((ij.1 : ℝ)-(ij.2 : ℝ))^2 *
      (Q.choose ij.1 : ℝ) * (Q.choose ij.2 : ℝ)) =
    2 * (∑ ij ∈ antidiagonal n, (ij.1 : ℝ) * ((ij.1 : ℝ)-1) *
      (Q.choose ij.1 : ℝ) * (Q.choose ij.2 : ℝ)) +
    2 * (∑ ij ∈ antidiagonal n, (ij.1 : ℝ) *
      (Q.choose ij.1 : ℝ) * (Q.choose ij.2 : ℝ)) -
    2 * (∑ ij ∈ antidiagonal n, (ij.1 : ℝ) * (ij.2 : ℝ) *
      (Q.choose ij.1 : ℝ) * (Q.choose ij.2 : ℝ))
```

</details>
