# Why two minimizing geodesics must agree

[All proofs](../../README.md) · [Lean source](SprayMinimizerUnique.lean) · [Graph file](narrative.mmd)

Two unit-speed geodesics start at the same point and meet again at time t. Both minimize up to t, and one continues to minimize up to T > t. The initial tangent states must coincide.

```mermaid
flowchart TD
    A["Choose ε within the local radii and time margins"]
    B["Go back on one path and forward on the other"]
    C["Upper bound via the meeting point"]
    D["Lower bound from the common start"]
    E["Exact distance of 2ε"]
    F["Opposite gradients give one forward endpoint"]
    G["Scale to time one"]
    H["A common terminal gradient determines both states"]
    I["Undo scaling and flow back"]
    A -->|choose points| B
    B -->|triangle| C
    B -->|minimizing prefixes| D
    C -->|upper| E
    D -->|lower| E
    E -->|local extension| F
    F -->|same minimizers| G
    G -->|local uniqueness| H
    H -->|injectivity| I
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class I result
```

Choose ε small enough for the two local lemmas and both time intervals. Go back ε along the second path and forward ε along the first. The new points are at most 2ε apart via the meeting point, and at least 2ε apart by their distances t−ε and t+ε from the start. Why does the second path continue to that endpoint? At the meeting point, the gradients of half the squared distances from the two new points are opposite. The incoming gradient is ε times the arriving velocity. Reversing the other gradient therefore sends the second path to the same forward endpoint. Scale both velocities by ε to get two short time-one minimizers in the uniqueness neighborhood. Both terminal velocities are given by the same gradient of half the squared distance from the meeting point. Flow back one unit to recover equal scaled states. Undo the scaling and flow back by t.

## Read the proof in Lean

- [`OAI.WeakMTWTransport.sprayFlow_unit_minimizer_unique`](SprayMinimizerUnique.lean#L151-L221) · [OpenAI Math, lines 151–221](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BiholderTransport/Geodesics/SprayMinimizerUnique.lean#L151-L221)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E]
  {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace E M]
  [IsManifold 𝓘(ℝ,E) ∞ M]
  [RiemannianBundle (fun x : M => TangentSpace 𝓘(ℝ,E) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ,E) ∞ E (fun x : M => TangentSpace 𝓘(ℝ,E) x)]
  [IsRiemannianManifold 𝓘(ℝ,E) M]

lemma sprayFlow_unit_minimizer_unique (z w : TangentBundle 𝓘(ℝ,E) M)
    (hbase : z.1=w.1) (hzn : ‖z.2‖=1) (hwn : ‖w.2‖=1)
    {t T : ℝ} (ht : 0<t) (htT : t<T)
    (hminz : dist z.1 (sprayFlow T z).1 = T)
    (hminw : dist w.1 (sprayFlow t w).1 = t)
    (hend : (sprayFlow t z).1=(sprayFlow t w).1) : z=w
```

</details>
