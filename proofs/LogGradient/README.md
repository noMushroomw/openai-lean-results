# A gradient bound independent of the initial estimate

[All proofs](../../README.md) · [Lean source](LogGradient.lean) · [Graph file](narrative.mmd)

Suppose ‖∇h‖ ≤ M. A comparison on the whole space gives the explicit bound ‖∇h‖² ≤ N(A+1), where N and A depend only on n, R, B and C.

```mermaid
flowchart TD
    A["Set w equal to the squared gradient norm"]
    B["M bounds w and the modified drift"]
    C["Equation and trace inequality"]
    D["Bochner lower bound"]
    E["Eliminate the Hessian term"]
    F["Compare on the whole space"]
    G["Bound independent of M"]
    A -->|initial bound| B
    A -->|square| C
    A -->|differentiate| D
    C -->|upper bound| E
    D -->|lower bound| E
    B -->|boundedness| F
    E -->|differential inequality| F
    F -->|substitute| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Set w = ‖∇h‖², N = 3(n+1) and let H be the sum of the squared Hessian entries. Writing w as a sum of three terms in the equation and applying the trace inequality gives w² ≤ 3R² + 3B²w + NH. Subtracting 2∇h from the drift gives a Bochner lower bound for the drift Laplacian of w containing 2H. Combining the bounds eliminates H. With A = 6R² + 6B² + Rn + 3R + 2Cn + 1, the constant and linear terms are bounded by AN² and ANw, respectively. The comparison gives w ≤ N(A+1). It uses M only to ensure that w and the modified drift are bounded.

## Read the proof in Lean

- [`OAI.DeGiorgi.bounded_log_gradient`](LogGradient.lean#L10-L87) · [OpenAI Math, lines 10–87](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/LogGradient.lean#L10-L87)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma bounded_log_gradient {n : ℕ} {v h r : Space n → ℝ}
    (hv : ContDiff ℝ ∞ v) (hi : ∀ x, v x ∈ Set.Ioo (-1 : ℝ) 1)
    (hh : ContDiff ℝ ∞ h) (hr : ContDiff ℝ ∞ r) {R C B M : ℝ}
    (hR : 0 ≤ R) (hC : 0 ≤ C) (hB : 0 ≤ B) (hM : 0 ≤ M)
    (heq : ∀ x, Laplacian.laplacian h x - fderiv ℝ h x (diffuseDrift v x) = r x - ‖gradient h x‖ ^ 2)
    (hrb : ∀ x, |r x| ≤ R)
    (hrdb : ∀ i x, |coordDeriv r i x| ≤ R * (1 + |coordDeriv h i x|))
    (hcb : ∀ i k x, |coordDeriv (driftCoeff v k) i x| ≤ C)
    (hbb : ∀ x, ‖diffuseDrift v x‖ ≤ B)
    (hgb : ∀ x, ‖gradient h x‖ ≤ M) :
    ∀ x, ‖gradient h x‖ ^ 2 ≤
      (3 * (n + 1)) * (6 * R ^ 2 + 6 * B ^ 2 + R * n + 3 * R + 2 * C * n + 2)
```

</details>
