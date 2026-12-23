# A common bound for four terms in the Hessian equation

[All proofs](../../README.md) · [Lean source](TensorCalculus.lean) · [Graph file](narrative.mmd)

Let D be the defect and S the square root of the sum of squared Hessian entries. The absolute value of the drift Laplacian of each Hessian entry is bounded by (2+4n+4nK)(D+S), where K = 12(2√2+1).

```mermaid
flowchart TD
    A["Expand the drift equation"]
    B["Zeroth order product at most S"]
    C["Defect term at most 2D"]
    D["Two defect derivative terms total at most 4nS"]
    E["Matrix product term at most 4nKS"]
    F["Apply the triangle inequality"]
    G["Bound by a multiple of D + S"]
    A -->|estimate| B
    A -->|estimate| C
    A -->|expand derivatives| D
    A -->|sum indices| E
    B -->|add| F
    C -->|add| F
    D -->|add| F
    E -->|add| F
    F -->|nonnegativity| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

The defect and the weight have absolute value at most 1, and each Hessian entry has absolute value at most S. This bounds the first two terms by S and 2D, respectively. Differentiating the defect introduces Hessian entries, giving at most 4nS for the two directions together. The matrix product sums n products. Bounding one factor by K and the other by S gives 4nKS for this term and keeps the bound small when S is small. Add the four bounds and use the nonnegativity of D and S to obtain the common coefficient.

## Read the proof in Lean

- [`OAI.DeGiorgi.inverseHessian_drift_abs_bound`](TensorCalculus.lean#L9-L99) · [OpenAI Math, lines 9–99](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/TensorCalculus.lean#L9-L99)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma inverseHessian_drift_abs_bound {n : ℕ} {v : Space n → ℝ}
    (hv : ContDiff ℝ ∞ v) (hi : ∀ x, v x ∈ Set.Ioo (-1 : ℝ) 1) (hAC : AllenCahn v)
    (i j : Fin n) (x : Space n) :
    |Laplacian.laplacian (inverseHessian v i j) x -
      fderiv ℝ (inverseHessian v i j) x (diffuseDrift v x)| ≤
      (2 + 4 * n + 4 * n * (12 * (2 * Real.sqrt 2 + 1))) *
        (diffuseDefect v x + Real.sqrt (hessianSquare v x))
```

</details>
