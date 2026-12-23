# Why mean squares add on a product

[All proofs](../../README.md) · [Lean source](FiniteMean.lean) · [Graph file](narrative.mmd)

For independent coordinates x and y, suppose q(y) has mean zero. Then the mean square of p(x) + q(y) equals the sum of the two mean squares.

```mermaid
flowchart TD
    A["Fix x and average over y"]
    B["Expand the squared norm"]
    C["Mean of q is zero"]
    D["Mixed term vanishes"]
    E["Average over x"]
    F["Sum of the two mean squares"]
    A -->|expand| B
    B -->|average| D
    C -->|cancel| D
    D -->|remaining terms| E
    E -->|constant term| F
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,C given
    class F result
```

Fix x and expand the squared norm. The mixed term averages to twice the real inner product of p(x) with the mean of q, so it vanishes. The mean square of q is constant as x varies. Averaging over x gives the identity.

## Read the proof in Lean

- [`OAI.Analysis.FiniteMean.meanSq_prod_add`](FiniteMean.lean#L158-L166) · [OpenAI Math, lines 158–166](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/FiniteMean.lean#L158-L166)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem meanSq_prod_add (p : X → ℂ) {q : Y → ℂ} (h : mean q = 0) :
    meanSq (fun xy : X × Y => p xy.1 + q xy.2) = meanSq p + meanSq q
```

</details>
