# Why a geodesic variation gives a derivative of e/2

[All proofs](../../README.md) · [Lean source](GlobalGauss.lean) · [Graph file](narrative.mmd)

Suppose the derivative of the squared initial speed with respect to s is e at the chosen parameter. Holding s fixed, the time derivative of the inner product of velocity and the variation field is e/2 at every t.

```mermaid
flowchart TD
    A["Vary time and initial data"]
    B["Position and velocity in one chart"]
    C["Coordinate equations of motion"]
    D["Initial squared speed has derivative e"]
    E["Coordinate pairing has derivative e/2"]
    F["Chart differential agrees with the slice derivative"]
    G["Recover the intrinsic pairing"]
    A -->|local coordinates| B
    B -->|time derivative| C
    B -->|energy conservation| D
    C -->|evolution| E
    D -->|parameter derivative| E
    B -->|chain rule| F
    E -->|local equality| G
    F -->|identify vectors| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Write F(t,s) for the geodesic flow starting at ν(s). In one tangent bundle chart, write A for position and V for velocity. Time differentiation gives their equations of motion. Conservation of energy makes the parameter derivative of squared speed at each fixed time equal to its initial value e. The coordinate formula for the pairing then gives e/2. To identify the variation field, differentiate the fixed-time slice in the chart. The chain rule and uniqueness of the derivative identify the chart differential with the coordinate derivative in s. Identifying the flow velocity in the same chart shows that the coordinate pairing equals the intrinsic inner product throughout a neighborhood of t.

## Read the proof in Lean

- [`OAI.WeakMTWTransport.spray_variation_pairing_hasDerivAt`](GlobalGauss.lean#L136-L207) · [OpenAI Math, lines 136–207](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BiholderTransport/Geodesics/GlobalGauss.lean#L136-L207)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma spray_variation_pairing_hasDerivAt
    {ν : ℝ → TangentBundle 𝓘(ℝ,E) M}
    (hν : ContMDiff 𝓘(ℝ,ℝ) (𝓘(ℝ,E).prod 𝓘(ℝ,E)) ∞ ν)
    {s e : ℝ} (he : HasDerivAt (fun r => ‖(ν r).2‖^2) e s) (t : ℝ) :
    HasDerivAt (fun r => inner ℝ (sprayFlow r (ν s)).2
      (mfderiv 𝓘(ℝ,ℝ) 𝓘(ℝ,E) (fun k => (sprayFlow r (ν k)).1) s 1)) (e/2) t
```

</details>
