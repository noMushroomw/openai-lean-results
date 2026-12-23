# From a sectorial resolvent bound to a vertical line estimate

[All proofs](../../README.md) · [Lean source](FiniteContour.lean) · [Graph file](narrative.mmd)

Given a strictly positive parameter a and M ≥ 0, one can choose T and B so that every finite family of nonnegative frequencies satisfying the sector estimate has exponential sum bounded by B at T+iτ for |τ| ≤ π.

```mermaid
flowchart TD
    A["Choose θ to fit the sector"]
    B["Set T cos θ = π+1"]
    C["Exponential decay on both rays"]
    D["Use M on the fixed arc"]
    E["Choose the outer radius for this family"]
    F["Both outer arcs together cost at most one"]
    G["Combine all five contour pieces"]
    A -->|set time| B
    B -->|absorb growth| C
    A -->|sector bound| D
    B -->|decay| E
    E -->|large radius| F
    C -->|rays| G
    D -->|fixed arc| G
    F -->|outer arcs| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Choose an angle θ inside the permitted sector and set T = (π+1)/cos θ. Decay from the real part then absorbs the growth from τ, so each ray contributes at most M. The fixed arc contributes at most 2πM exp(T+π). Once the frequencies and vectors are known, take the outer radius large enough to enclose all the frequencies and make the two outer arcs contribute at most one in total. Dividing the five contour contributions by 2π gives B = (2πM exp(T+π)+2M+1)/(2π), independent of the family.

## Read the proof in Lean

- [`OAI.finiteLaplaceSum_vertical_bound_of_sector_resolvent`](FiniteContour.lean#L364-L473) · [OpenAI Math, lines 364–473](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/Cotype/FiniteContour.lean#L364-L473)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem finiteLaplaceSum_vertical_bound_of_sector_resolvent
    {a M : ℝ} (ha : 0 < a) (hM : 0 ≤ M) :
    ∃ T B : ℝ, 0 < T ∧ 0 ≤ B ∧
      ∀ (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E]
        [CompleteSpace E] (ι : Type*) [Fintype ι]
        (lam : ι → ℝ) (v : ι → E),
        (∀ i, 0 ≤ lam i) →
        (∀ z : ℂ, z ≠ 0 → z.re ≤ a * |z.im| →
          ‖∑ i, (z - (lam i : ℂ))⁻¹ • v i‖ ≤ M / ‖z‖) →
        ∀ tau : ℝ, |tau| ≤ Real.pi →
          ‖∑ i, Complex.exp (-(((T : ℂ) + (tau : ℂ) * Complex.I) *
            (lam i : ℂ))) • v i‖ ≤ B
```

</details>
