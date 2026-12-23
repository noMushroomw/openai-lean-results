# Why a minimizing geodesic has no interior conjugate point

[All proofs](../../README.md) · [Lean source](SprayNonconjugacy.lean) · [Graph file](narrative.mmd)

If a geodesic from x minimizes distance up to time T, then at every time strictly between 0 and T the differential of position with respect to initial velocity is injective.

```mermaid
flowchart TD
    A["Take short arcs on both sides of t"]
    B["Build the piecewise energy B"]
    C["The original path gives a local minimum"]
    D["Position Q and velocity V in one chart"]
    E["Stationarity and the covector relation along the graph"]
    F["The full flow has injective differential"]
    G["The position differential is injective"]
    A -->|join arcs| B
    B -->|minimality| C
    A -->|same chart| D
    B -->|differentiate| E
    D -->|identify velocity| E
    D -->|flow property| F
    C -->|second order condition| G
    E -->|graph relations| G
    F -->|exclude kernel| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Choose ε so that t−ε and t+ε both lie inside the minimizing segment. Form B(v,q) by adding the energy of the earlier segment to the sum of two short squared distances divided by 2ε. Write Q and V for position and velocity at time t. Minimality gives a local minimum of B at (p,Q(p)) for the original initial velocity p. Along q = Q(v), differentiation in v gives stationarity, and differentiation in q identifies the corresponding velocity covector. The generating graph lemma combines these relations with the second derivative condition at the minimum, positivity of the metric and injectivity of the differential of (Q,V). It follows that the differential of Q has trivial kernel. This argument uses the short minimizing segment beyond t.

## Read the proof in Lean

- [`OAI.WeakMTWTransport.sprayFlow_interior_nonconjugate`](SprayNonconjugacy.lean#L87-L202) · [OpenAI Math, lines 87–202](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BiholderTransport/Geodesics/SprayNonconjugacy.lean#L87-L202)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma sprayFlow_interior_nonconjugate (x : M) (p : TangentSpace 𝓘(ℝ,E) x)
    {t T : ℝ} (ht : 0<t) (hT : t<T)
    (hmin : dist x (sprayFlow T (⟨x,p⟩ : TangentBundle 𝓘(ℝ,E) M)).1 = T*‖p‖) :
    Function.Injective (fderiv ℝ
      (fun v : TangentSpace 𝓘(ℝ,E) x => extChartAt 𝓘(ℝ,E)
        (sprayFlow t (⟨x,p⟩ : TangentBundle 𝓘(ℝ,E) M)).1
        (sprayFlow t (⟨x,v⟩ : TangentBundle 𝓘(ℝ,E) M)).1) p)
```

</details>
