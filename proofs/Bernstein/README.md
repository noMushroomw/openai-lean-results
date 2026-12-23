# A lower bound for the drift Laplacian of the squared third derivatives

[All proofs](../../README.md) · [Lean source](Bernstein.lean) · [Graph file](narrative.mmd)

Let E and H be the sums of squares of the third and second derivatives, respectively, and D the defect. With L equal to the Laplacian minus the derivative along the drift, the bound is LE ≥ −S(E+D).

```mermaid
flowchart TD
    A["Choose one third derivative a"]
    B["Expand the drift Laplacian of its square"]
    C["A nonnegative square bounds the mixed term"]
    D["Use the component bound on La"]
    E["Sum over n³ ordered triples"]
    F["Use the defect to eliminate H"]
    G["Obtain the uniform lower bound"]
    A -->|expand| B
    B -->|complete square| C
    A -->|component bound| D
    C -->|sum| E
    D -->|substitute| E
    E -->|compare| F
    F -->|combine| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

For a single third derivative a, expand L(a²) = 2aLa + 2‖∇a‖². Drop the nonnegative gradient term and use (a+La)² ≥ 0 to bound 2aLa below by −a²−(La)². Bounding the absolute value of La by C(D+√H+√E) gives (La)² ≤ 3C²(D²+H+E). Sum over the n³ ordered index triples. The inequalities D² ≤ D and H ≤ (B+3)D absorb the second derivatives into the defect term, giving LE ≥ −S(E+D) with the stated constant S.

## Read the proof in Lean

- [`OAI.DeGiorgi.tensorDerivativeSquare_drift_lower`](Bernstein.lean#L124-L180) · [OpenAI Math, lines 124–180](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/Bernstein.lean#L124-L180)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma tensorDerivativeSquare_drift_lower {n : ℕ} {v : Space n → ℝ}
    (hv : ContDiff ℝ ∞ v) (hi : ∀ x, v x ∈ Set.Ioo (-1 : ℝ) 1) (hAC : AllenCahn v)
    (x : Space n) :
    -tensorSecondBernsteinConstant n * (tensorDerivativeSquare v x + diffuseDefect v x) ≤
      Laplacian.laplacian (tensorDerivativeSquare v) x -
        fderiv ℝ (tensorDerivativeSquare v) x (diffuseDrift v x)
```

</details>
