# A good-λ estimate for a finite family

[All proofs](../../README.md) · [Lean source](GoodLambda.lean) · [Graph file](narrative.mmd)

Suppose any two sets in a finite family are nested or disjoint. How large is the region E where the maximal mean exceeds β but the largest mean oscillation is at most γt? Under the stopping condition its measure is at most γ times the measure of the region above t.

```mermaid
flowchart TD
    A["Maximal sets above t"]
    B["A high witness meeting Q lies inside Q"]
    C["Stopping condition gives a mean gap"]
    D["Weak bound by the deviation integral"]
    E["One point of E controls oscillation on Q"]
    F["Local bound by γ times the measure of Q"]
    G["Sum over disjoint stopping sets"]
    A -->|nesting| B
    B -->|threshold| C
    C -->|apply gap| D
    D -->|compare| F
    E -->|bound integral| F
    F -->|cancel and sum| G
    A -->|disjoint cover| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,E given
    class G result
```

The maximal sets Q with mean above t are disjoint and cover E. Inside one Q that meets E, every witness R to the higher threshold lies in Q by nesting and maximality. Its mean exceeds the mean on Q by at least t. A weak estimate bounds t times the covered measure by the integral of the deviation from that mean. One point of E in Q bounds the mean oscillation on Q by γt. Cancel the positive finite t and sum over Q.

## Read the proof in Lean

- [`OAI.Analysis.Fourier.SquareFunction.finite_family_good_lambda`](GoodLambda.lean#L50-L127) · [OpenAI Math, lines 50–127](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/Fourier/SquareFunction/Dyadic/GoodLambda.lean#L50-L127)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem finite_family_good_lambda {X : Type*} [MeasurableSpace X]
    (μ : Measure X) (f : X → ℝ) (hfn : ∀ x, 0 ≤ f x)
    (s : Finset (Set X)) (hs : IsLaminar s)
    (hm : ∀ Q ∈ s, MeasurableSet Q) (hQ0 : ∀ Q ∈ s, μ Q ≠ 0)
    (hQtop : ∀ Q ∈ s, μ Q ≠ ∞)
    (hmean : ∀ Q ∈ s, positiveSetMean μ f Q ≠ ∞)
    {t β γ : ℝ≥0∞} (ht0 : t ≠ 0) (httop : t ≠ ∞) (htβ : t ≤ β)
    (hstop : ∀ Q ∈ maximalSets (s.filter (fun Q => t < positiveSetMean μ f Q)),
      positiveSetMean μ f Q + t ≤ β) :
    μ {x | β < familySup s (positiveSetMean μ f) x ∧
      familySup s (setOscillation μ f) x ≤ γ * t} ≤
        γ * μ {x | t < familySup s (positiveSetMean μ f) x}
```

</details>
