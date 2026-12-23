# Local quadratic growth under the weak MTW condition

[All proofs](../../README.md) · [Lean source](FiniteActiveGrowth.lean) · [Graph file](narrative.mmd)

Let r = ∑wᵢpᵢ be the barycenter with positive weights. Under the stated geometric hypotheses, a positive b ensures that for every sufficiently small h, at least one difference of normalized cost increments is at least b‖h‖².

```mermaid
flowchart TD
    A["The barycenter lies in the convex hull"]
    B["Both sets of vectors lie in the injectivity domain"]
    C["Cost differences are twice continuously differentiable at zero"]
    D["Weighted first derivatives cancel"]
    E["Common kernel gives orthogonality"]
    F["Weak MTW gives a positive average second derivative"]
    G["Quadratic growth for the finite family"]
    A -->|check domain| B
    B -->|smoothness| C
    C -->|differentiate| D
    C -->|kernel directions| E
    E -->|strict estimate| F
    D -->|first order| G
    F -->|second order| G
    C -->|smoothness| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Choose t and s strictly between zero and one with t smaller than s. The convex hull assumption puts tr in the injectivity domain, and the minimizing property of each pᵢ does the same for spᵢ. Subtract the value at zero from each cost and divide the increments by t and s, respectively. Their difference is smooth near zero and vanishes there. Its derivative at zero pairs the direction with pᵢ−r, so the weighted derivatives cancel. Directions in their common kernel satisfy exactly the orthogonality needed for the strict estimate under the weak MTW condition. Thus the weighted second derivative is positive in every nonzero common kernel direction. The quadratic growth result for a finite family of smooth functions now applies.

## Read the proof in Lean

- [`OAI.WeakMTWTransport.WeakMTW.finite_active_cost_growth`](FiniteActiveGrowth.lean#L206-L277) · [OpenAI Math, lines 206–277](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BiholderTransport/Coordinates/FiniteActiveGrowth.lean#L206-L277)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma WeakMTW.finite_active_cost_growth (hmtw : WeakMTW (n := n) (M := M))
    {ι : Type*} [Fintype ι] [Nonempty ι] {x : M}
    (p : ι → TangentSpace 𝓘(ℝ,Model n) x) (w : ι → ℝ)
    (hw : ∀ i, 0<w i) (hsum : ∑ i, w i=1)
    (hmin : ∀ i, p i ∈ minimizingVectors x)
    {t s : ℝ} (ht : 0<t) (hts : t<s) (hs : s<1)
    (hID : ∀ q ∈ convexHull ℝ (range p), t • q ∈ injectivityDomain x) :
    ∃ b>0, ∀ᶠ h : TangentSpace 𝓘(ℝ,Model n) x in 𝓝 0, ∃ i,
      b*‖h‖^2≤
        (normalCost x (t • (∑ j, w j • p j)) h-normalCost x (t • (∑ j, w j • p j)) 0)/t-
        (normalCost x (s • p i) h-normalCost x (s • p i) 0)/s
```

</details>
