# A Lipschitz bound from a pair of points

[All proofs](../../README.md) · [Lean source](PoissonEstimates.lean) · [Graph file](narrative.mmd)

Set A = 2M + C + 3. Proving f(y) − f(x) ≤ 2A‖y−x‖ and interchanging x and y gives the Lipschitz bound with constant 2A.

```mermaid
flowchart TD
    A["Assume the difference is too large"]
    B["A small quadratic penalty preserves positivity"]
    C["A pair attains the positive maximum"]
    D["Distance strictly between zero and one"]
    E["Lower bound on the Laplacian difference"]
    F["Equation gives an upper bound at x and a lower bound at y"]
    G["The two bounds contradict each other"]
    H["Swap the points for the absolute value bound"]
    A -->|keep margin| B
    B -->|attainment| C
    C -->|penalty saturates| D
    D -->|differentiate| E
    C -->|apply equation| F
    E -->|lower bound| G
    F -->|upper bound| G
    G -->|contradiction| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class H result
```

If the inequality fails, the difference exceeds the distance penalty by a positive margin. Choose ε small enough to preserve this margin and control the dimension and gradient errors. Subtracting ε(‖x‖² + ‖y‖²) ensures that a positive maximum is attained. The points must be distinct, and at distances of at least 1 the penalty reaches A, which exceeds 2M. At this interior pair, the maximum gives a lower bound on Δf(x) − Δf(y). The equation gives an incompatible upper bound by estimating at x from above and at y from below. The drift has norm at most 1, so the two gradient norms control its contribution. This proves the inequality in one direction. Swapping the points gives the other.

## Read the proof in Lean

- [`OAI.PoissonSupport.DeGiorgi.bounded_unit_drift_lipschitz`](PoissonEstimates.lean#L238-L311) · [OpenAI Math, lines 238–311](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/PoissonEstimates.lean#L238-L311)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma bounded_unit_drift_lipschitz {n : ℕ} {f : Space n → ℝ}
    (hf : ContDiff ℝ 2 f) (b : Space n → Space n) {M C : ℝ}
    (hM : 0 ≤ M) (hC : 0 ≤ C) (hbound : ∀ x, |f x| ≤ M)
    (hb : ∀ x, ‖b x‖ ≤ 1)
    (hpde : ∀ x, |Laplacian.laplacian f x - fderiv ℝ f x (b x)| ≤ C) :
    ∀ x y, |f y - f x| ≤ 2 * (2 * M + C + 3) * ‖y - x‖
```

</details>
