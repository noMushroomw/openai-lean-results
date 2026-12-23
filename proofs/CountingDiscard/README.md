# From a global square integral to a local integral

[All proofs](../../README.md) · [Lean source](CountingDiscard.lean) · [Graph file](narrative.mmd)

On a set A of finite measure, the norm of P is integrable and its integral is at most the global L² norm times √μ(A).

```mermaid
flowchart TD
    A["Restrict the measure to A"]
    B["The constant 1 lies in L²"]
    C["The restricted norm lies in L²"]
    D["Local integrability"]
    E["Cauchy–Schwarz on A"]
    F["Use the global square integral"]
    G["Both conclusions"]
    A -->|finite measure| B
    A -->|restrict| C
    C -->|finite measure| D
    B -->|second factor| E
    C -->|first factor| E
    E -->|monotonicity| F
    D -->|first claim| G
    F -->|second claim| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Restrict the measure to A. The constant function 1 has L² norm √μ(A), and the norm of P is still square integrable. Cauchy–Schwarz controls their product. Enlarging the domain in the integral of the nonnegative square gives the global bound.

## Read the proof in Lean

- [`OAI.LipschitzHilbert.integral_norm_on_set_le_l2`](CountingDiscard.lean#L26-L46) · [OpenAI Math, lines 26–46](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/LipschitzHilbert/Estimates/CountingDiscard.lean#L26-L46)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem integral_norm_on_set_le_l2 (μ : Measure X) (P : X → V)
    (hP : MemLp P 2 μ) {A : Set X} (hA : μ A ≠ ∞) :
    IntegrableOn (fun x => ‖P x‖) A μ ∧
      (∫ x in A, ‖P x‖ ∂μ) ≤
        Real.sqrt (∫ x, ‖P x‖ ^ 2 ∂μ) * Real.sqrt (μ.real A)
```

</details>
