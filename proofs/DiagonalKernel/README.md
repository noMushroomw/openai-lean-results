# How the endpoint differential controls the broken action

[All proofs](../../README.md) · [Lean source](DiagonalKernel.lean) · [Graph file](narrative.mmd)

If k lies in the kernel of the differential of Expₓ at p, the broken action at (p,v) has zero derivative along (k,0) for every v sufficiently close to p.

```mermaid
flowchart TD
    A["Both segments lie in injectivity domains"]
    B["Costs and action are differentiable nearby"]
    C["Fix v and vary w"]
    D["First cost stays constant"]
    E["Second cost factors through Expₓ"]
    F["Endpoint differential kills k"]
    G["Identify the derivative on the slice"]
    H["Derivative along (k,0) is zero"]
    A -->|local costs| B
    B -->|slice| C
    C -->|fixed point| D
    C -->|endpoint| E
    E -->|chain rule| F
    D -->|first term| G
    E -->|second term| G
    F -->|substitute| H
    G -->|full action| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class H result
```

Both segments lie in regions where the costs are differentiable. Fix v and vary only the first argument w. The intermediate point Expₓ(tv) stays fixed, so the first cost has zero derivative. The second cost depends on w through Expₓ(w). By the chain rule its derivative along k at p vanishes because dExpₓ(p) sends k to zero. The map w ↦ (w,v) sends the direction k to (k,0), so this same calculation gives the directional derivative of the full action.

## Read the proof in Lean

- [`OAI.WeakMTWTransport.diagonalSplitAction_endpoint_kernel`](DiagonalKernel.lean#L186-L233) · [OpenAI Math, lines 186–233](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BiholderTransport/Volume/DiagonalKernel.lean#L186-L233)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma diagonalSplitAction_endpoint_kernel {x : M} {p k : TangentSpace 𝓘(ℝ,Model n) x}
    {t : ℝ} (hleft : t • p ∈ injectivityDomain x)
    (hright : (1-t) • (sprayFlow t (⟨x,p⟩ : TangentBundle 𝓘(ℝ,Model n) M)).2 ∈
      injectivityDomain (sprayFlow t (⟨x,p⟩ : TangentBundle 𝓘(ℝ,Model n) M)).1)
    (hk : mfderiv 𝓘(ℝ,TangentSpace 𝓘(ℝ,Model n) x) 𝓘(ℝ,Model n) (riemannianExp x) p k=0) :
    ∀ᶠ v : TangentSpace 𝓘(ℝ,Model n) x in 𝓝 p,
      fderiv ℝ (diagonalSplitAction x t) (p,v) (k,0)=0
```

</details>
