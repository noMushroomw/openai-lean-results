# Why the pointwise sum belongs to L²

[All proofs](../../README.md) · [Lean source](L2Series.lean) · [Graph file](narrative.mmd)

If the L² norms of the functions gₙ have finite sum, their pointwise sum belongs to L² and its norm is at most the sum of those norms.

```mermaid
flowchart TD
    A["Take the L² classes Fₙ"]
    B["The norms of Fₙ are summable"]
    C["Bound the norm of the sum in L²"]
    D["All representatives agree with gₙ on one set of full measure"]
    E["The two sums agree almost everywhere"]
    F["Bound the norm of the pointwise sum"]
    A -->|preserve norms| B
    B -->|triangle inequality| C
    A -->|countable intersection| D
    B -->|summability| E
    D -->|replace terms| E
    C -->|norm bound| F
    E -->|transfer| F
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class F result
```

Pass from each gₙ to its equivalence class Fₙ in L². The norms are unchanged, so completeness gives a sum of the classes and the triangle inequality bounds its norm. Summability of the norms also lets us represent this sum almost everywhere by adding representatives. Each representative agrees with gₙ almost everywhere. Since there are only countably many terms, all these equalities hold on one set of full measure, giving the bound for the pointwise sum.

## Read the proof in Lean

- [`OAI.CircleDomainRigidity.l2_series_of_summable_norms`](L2Series.lean#L12-L36) · [OpenAI Math, lines 12–36](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/Sobolev/L2Series.lean#L12-L36)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
 theorem l2_series_of_summable_norms {X : Type*} [MeasurableSpace X] {μ : Measure X}
    (g : ℕ → X → ℝ)
    (hg : ∀ n, MemLp (g n) 2 μ)
    (hs : Summable (fun n => (eLpNorm (g n) 2 μ).toReal)) :
    MemLp (fun z => ∑' n, g n z) 2 μ ∧
      (eLpNorm (fun z => ∑' n, g n z) 2 μ).toReal ≤
        ∑' n, (eLpNorm (g n) 2 μ).toReal
```

</details>
