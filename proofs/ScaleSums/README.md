# Geometric sums on both sides of a scale

[All proofs](../../README.md) · [Lean source](ScaleSums.lean) · [Graph file](narrative.mmd)

For a finite set of integer scales, the scales k ≤ j−L and k ≥ j+L each contribute at most (4/3)·(2⁻ᴸ)² to the sum of squared weights (2^(−|k−j|))².

```mermaid
flowchart TD
    A["Low scales k ≤ j−L"]
    B["Distance j−L−k"]
    C["High scales k ≥ j+L"]
    D["Distance k−j−L"]
    E["Distinct natural numbers on each side"]
    F["Bound by a full geometric series"]
    G["At most 4/3 times the boundary weight per side"]
    A -->|count left| B
    C -->|count right| D
    B -->|injective| E
    D -->|injective| E
    E -->|fill gaps| F
    F -->|ratio one quarter| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,C given
    class G result
```

For k ≤ j−L, count steps to the left by j−L−k. For k ≥ j+L, count steps to the right by k−j−L. On each side these distances are nonnegative, so converting them to natural numbers preserves distinct indices. On each side the squared weight starts at (2⁻ᴸ)² and drops by a factor of four per step. Filling in any missing terms gives the full geometric series with multiplier 4/3.

## Read the proof in Lean

- [`OAI.Analysis.Fourier.SquareFunction.finite_geometric_lower`](ScaleSums.lean#L9-L27) · [OpenAI Math, lines 9–27](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/Fourier/SquareFunction/ScaleSums.lean#L9-L27)
- [`OAI.Analysis.Fourier.SquareFunction.finite_geometric_upper`](ScaleSums.lean#L29-L47) · [OpenAI Math, lines 29–47](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/Fourier/SquareFunction/ScaleSums.lean#L29-L47)
- [`OAI.Analysis.Fourier.SquareFunction.low_scale_square_sum`](ScaleSums.lean#L49-L64) · [OpenAI Math, lines 49–64](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/Fourier/SquareFunction/ScaleSums.lean#L49-L64)
- [`OAI.Analysis.Fourier.SquareFunction.high_scale_square_sum`](ScaleSums.lean#L66-L81) · [OpenAI Math, lines 66–81](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/Fourier/SquareFunction/ScaleSums.lean#L66-L81)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem finite_geometric_lower {s : Finset ℤ} {b : ℤ} {t : ℝ}
    (ht0 : 0 ≤ t) (ht1 : t < 1) (hb : ∀ k ∈ s, k ≤ b) :
    ∑ k ∈ s, t ^ (b - k) ≤ (1 - t)⁻¹
```

```lean
theorem finite_geometric_upper {s : Finset ℤ} {b : ℤ} {t : ℝ}
    (ht0 : 0 ≤ t) (ht1 : t < 1) (hb : ∀ k ∈ s, b ≤ k) :
    ∑ k ∈ s, t ^ (k - b) ≤ (1 - t)⁻¹
```

```lean
theorem low_scale_square_sum {s : Finset ℤ} {j L : ℤ}
    (hs : ∀ k ∈ s, k ≤ j - L) :
    ∑ k ∈ s, ((2 : ℝ) ^ (k - j)) ^ 2 ≤ (4 / 3 : ℝ) * ((2 : ℝ) ^ (-L)) ^ 2
```

```lean
theorem high_scale_square_sum {s : Finset ℤ} {j L : ℤ}
    (hs : ∀ k ∈ s, j + L ≤ k) :
    ∑ k ∈ s, ((2 : ℝ) ^ (-(k - j))) ^ 2 ≤ (4 / 3 : ℝ) * ((2 : ℝ) ^ (-L)) ^ 2
```

</details>
