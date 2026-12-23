# Canceling a common factor in a determinant comparison

[All proofs](../../README.md) · [Lean source](ExactScalarBounds.lean) · [Graph file](narrative.mmd)

Starting from co·mⁿ⁻¹·V ≤ cc·W, lowering the left side and raising the right side exposes a common positive factor.

```mermaid
flowchart TD
    A["μ ≤ m and V ≥ 0"]
    B["Lower the base of the power"]
    C["Use the lower bound for co"]
    D["Use the upper bound for cc and W ≥ 0"]
    E["Same positive factor on both sides"]
    F["Cancel the common factor"]
    A -->|monotonicity| B
    B -->|nonnegative multiplier| C
    C -->|left side| E
    D -->|right side| E
    E -->|preserve order| F
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,D given
    class F result
```

Since 0 < μ ≤ m, V ≥ 0 and n−1 is a natural exponent, μⁿ⁻¹V ≤ mⁿ⁻¹V. Use the lower bound Kb/(4D²) for co and the upper bound 2γ²b/D² for cc, with W ≥ 0. The new left side factors as (2γ²b/D²)·(μⁿ⁻¹K/(8γ²))·V. The common factor 2γ²b/D² is strictly positive because b, D and γ are positive. Canceling it gives (μⁿ⁻¹K/(8γ²))·V ≤ W.

## Read the proof in Lean

- [`OAI.WeakMTWTransport.scalar_determinant_gain`](ExactScalarBounds.lean#L112-L135) · [OpenAI Math, lines 112–135](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BiholderTransport/Calculus/ExactScalarBounds.lean#L112-L135)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma scalar_determinant_gain {n:ℕ} {mu m K gamma b D cc co V W:ℝ}
    (hmu:0 < mu) (hm:mu ≤ m) (hK:0 < K) (hgamma:0 < gamma)
    (hb:0 < b) (hD:0 < D) (hV:0 ≤ V) (hW:0 ≤ W)
    (hc:cc ≤ 2*gamma^2*b/D^2) (ho:K*b/(4*D^2) ≤ co)
    (hdet:co*m^(n-1)*V ≤ cc*W) :
    (mu^(n-1)*K/(8*gamma^2))*V ≤ W
```

</details>
