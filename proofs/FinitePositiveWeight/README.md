# One quadratic bound with a different index at each point

[All proofs](../../README.md) · [Lean source](FinitePositiveWeight.lean) · [Graph file](narrative.mmd)

Suppose positive weights sum to 1, the weighted linear terms cancel identically and the weighted quadratic form is positive on every nonzero vector in the common kernel. Then a positive b works for all small h, with Lᵢ(h) + Bᵢ(h,h) ≥ b‖h‖² for at least one i.

```mermaid
flowchart TD
    A["Choose a unit direction"]
    B["Some linear term is positive"]
    C["No linear term is positive"]
    D["Positive weights and zero mean force all linear terms to vanish"]
    E["Positive minimum on unit directions in the common kernel"]
    F["The bound holds nearby"]
    G["Compactness gives one radius"]
    H["Scale back to h"]
    A -->|case| B
    A -->|case| C
    C -->|positive weights| D
    D -->|common kernel| E
    B -->|continuity| F
    E -->|weighted average| F
    F -->|finite cover| G
    G -->|rescale| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class H result
```

Write a nonzero h as ru with r = ‖h‖. It suffices to find an i with Lᵢ(u) + rBᵢ(u,u) ≥ rb. If any linear term is positive, continuity gives this bound for nearby directions and small r. Otherwise the positive weights and zero average force every linear term to vanish. On the unit directions in this common kernel, the weighted quadratic form has a positive minimum. Choose b below it so the weighted average still gives the bound nearby. If there are no such directions, any positive b works. A finite cover of the unit sphere gives one radius for all directions. The index can still depend on h, and the bound at zero is immediate.

## Read the proof in Lean

- [`OAI.WeakMTWTransport.finite_transverse_quadratic_growth`](FinitePositiveWeight.lean#L206-L289) · [OpenAI Math, lines 206–289](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BiholderTransport/LinearAlgebra/FinitePositiveWeight.lean#L206-L289)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma finite_transverse_quadratic_growth
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (L : ι → E →L[ℝ] ℝ) (B : ι → E →L[ℝ] E →L[ℝ] ℝ)
    (w : ι → ℝ) (hw : ∀ i, 0<w i) (hsum : ∑ i, w i=1)
    (hmean : ∀ v, ∑ i, w i*L i v=0)
    (hpos : ∀ v : E, v≠0 → (∀ i, L i v=0) → 0<∑ i, w i*B i v v) :
    ∃ b>0, ∀ᶠ h : E in 𝓝 0, ∃ i, b*‖h‖^2≤L i h+B i h h
```

</details>
