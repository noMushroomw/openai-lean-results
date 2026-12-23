# How a local distance formula determines a geodesic

[All proofs](../../README.md) · [Lean source](MetricCurveLocal.lean) · [Graph file](narrative.mmd)

Suppose the distance between any two points of a curve near time t equals k times the absolute time difference. Then near t the curve follows the geodesic flow with its position and velocity at t.

```mermaid
flowchart TD
    A["Choose a common normal neighborhood"]
    B["Invert the endpoint map to obtain f"]
    C["Distances to the center give a squared identity"]
    D["Pairwise distances control speed"]
    E["Radial rigidity forces f to be linear"]
    F["Identify the actual initial velocity"]
    G["Rescale the flow to recover the curve"]
    A -->|shrink interval| B
    B -->|fix center| C
    B -->|along curve| D
    C -->|radial length| E
    D -->|exclude turning| E
    E -->|differentiate| F
    F -->|reparametrize| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Use normal coordinates centered at γ(t) and invert the endpoint map for a fixed small time τ. The resulting curve f satisfies f(t) = 0. Distances to the center give τ²g(f(s),f(s)) = (s−t)²k². Distances between arbitrary nearby points also control the speed of the curve. Together with the radial identity for the endpoint map, this rules out motion across radial directions and gives f(s) = (s−t)f′(t). The velocity of γ at t is τ times the vector corresponding to f′(t). Rescaling time in the geodesic flow removes τ and recovers γ locally.

## Read the proof in Lean

- [`OAI.WeakMTWTransport.metric_curve_eq_spray_local`](MetricCurveLocal.lean#L82-L193) · [OpenAI Math, lines 82–193](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BiholderTransport/Geodesics/MetricCurveLocal.lean#L82-L193)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma metric_curve_eq_spray_local {γ : ℝ → M} {t k ε : ℝ}
    (hγ : ContMDiff 𝓘(ℝ,ℝ) 𝓘(ℝ,E) ∞ γ) (hε : 0 < ε)
    (hd : ∀ s u : ℝ, |s-t| < ε → |u-t| < ε → dist (γ s) (γ u) = |s-u| * k) :
    γ =ᶠ[𝓝 t] (fun s =>
      (sprayFlow (s-t) ⟨γ t,mfderiv 𝓘(ℝ,ℝ) 𝓘(ℝ,E) γ t (1:ℝ)⟩).1)
```

</details>
