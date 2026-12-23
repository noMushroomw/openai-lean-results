# Where to split a sum of growing and decaying powers

[All proofs](../../README.md) · [Lean source](Summation.lean) · [Graph file](narrative.mmd)

For positive a, b and r, the sum of min((2ᵏr)ᵃ,(2ᵏr)⁻ᵇ) over any finite set of integers is at most 1/(1−2⁻ᵃ) + 2ᵇ/(1−2⁻ᵇ).

```mermaid
flowchart TD
    A["Choose j with 2ʲr above 1/2 and at most 1"]
    B["Use power a on the low side"]
    C["Use power −b on the high side"]
    D["Geometric ratio 2⁻ᵃ"]
    E["Geometric ratio 2⁻ᵇ with factor 2ᵇ"]
    F["Add the two geometric bounds"]
    A -->|upper bound| B
    A -->|lower bound| C
    B -->|step left| D
    C -->|reverse inequality| E
    D -->|sum| F
    E -->|sum| F
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class F result
```

Choose j with 1/2 < 2ʲr ≤ 1. For k ≤ j, the positive power is at most (2⁻ᵃ)ʲ⁻ᵏ. For k > j, we have 2ᵏr > 2ᵏ⁻ʲ/2. Raising this lower bound to the negative power −b reverses the inequality, giving an upper bound of 2ᵇ(2⁻ᵇ)ᵏ⁻ʲ. Sum each geometric series from distance zero. The factor 2ᵇ comes from the lower bound of 1/2 at j.

## Read the proof in Lean

- [`OAI.Analysis.Fourier.Radial.finite_dyadic_min_sum`](Summation.lean#L22-L72) · [OpenAI Math, lines 22–72](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/Fourier/Radial/Summation.lean#L22-L72)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem finite_dyadic_min_sum {a b r : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hr : 0 < r) (s : Finset ℤ) :
    ∑ k ∈ s, min (((2 : ℝ) ^ k * r) ^ a) (((2 : ℝ) ^ k * r) ^ (-b)) ≤
      (1 - (2 : ℝ) ^ (-a))⁻¹ +
        (2 : ℝ) ^ b * (1 - (2 : ℝ) ^ (-b))⁻¹
```

</details>
