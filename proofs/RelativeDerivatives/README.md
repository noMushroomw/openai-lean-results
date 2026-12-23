# A relative bound that holds even at zero defect

[All proofs](../../README.md) · [Lean source](RelativeDerivatives.lean) · [Graph file](narrative.mmd)

The sum E of squares of third derivatives is bounded pointwise by a constant times the defect D, even where D vanishes.

```mermaid
flowchart TD
    A["H ≤ (B+3)D"]
    B["Choose a and set d = D − H/a"]
    C["D/2 ≤ d ≤ D"]
    D["Set f = E/a"]
    E["Pair the drift inequalities"]
    F["Bound f by a multiple of d"]
    G["Recover the bound on E"]
    A -->|choose scale| B
    B -->|keep half| C
    B -->|same scale| D
    C -->|compare| E
    D -->|negative term| E
    E -->|global comparison| F
    F -->|rescale| G
    C -->|upper bound| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Let H be the sum of squares of second derivatives. Since H ≤ (B+3)D, choosing a = 2(B+3)+1 puts d = D − H/a between D/2 and D. Subtracting H/a introduces the term −2E/a in the upper bound for the drift Laplacian of d. With f = E/a the two inequalities become Ld ≤ cd − 2f and Lf ≥ −2S(f+d). Once the required regularity and bounds are checked, comparison on the whole space gives f ≤ (2S+c+1)d. Multiplying by a and using d ≤ D proves the estimate without dividing by D.

## Read the proof in Lean

- [`OAI.DeGiorgi.tensorDerivativeSquare_le_defect`](RelativeDerivatives.lean#L20-L71) · [OpenAI Math, lines 20–71](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/RelativeDerivatives.lean#L20-L71)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem tensorDerivativeSquare_le_defect {n : ℕ} {v : Space n → ℝ}
    (hv : ContDiff ℝ ∞ v) (hi : ∀ x, v x ∈ Set.Ioo (-1 : ℝ) 1) (hAC : AllenCahn v)
    (x : Space n) : tensorDerivativeSquare v x ≤ derivativeDefectConstant n * diffuseDefect v x
```

</details>
