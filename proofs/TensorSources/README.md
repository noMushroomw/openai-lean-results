# From five coefficient bounds to a derivative bound for the source

[All proofs](../../README.md) · [Lean source](TensorSources.lean) · [Graph file](narrative.mmd)

Bounding five groups of coefficients and their first partial derivatives gives a first derivative estimate for the tensor source with dimension factor 1+5n.

```mermaid
flowchart TD
    A["Uniform C¹ bounds on the basic quantities"]
    B["Product rule bounds five coefficient groups"]
    C["Coefficient times Hessian"]
    D["Coefficient times defect"]
    E["Three sums of n terms each"]
    F["Add the absolute derivative bounds"]
    G["Common constant times (1+5n)(D+S+Q)"]
    A -->|two terms| B
    B -->|one product| C
    B -->|one product| D
    B -->|three sums| E
    C -->|add| F
    D -->|add| F
    E -->|add| F
    F -->|factor| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

If two functions and their first derivatives are bounded by A and B, respectively, the two terms in the product rule give a derivative bound of 2AB. Repeated application gives one constant C for all five groups of coefficients, two of which share the same estimate. Write D for the defect and S and Q for the square roots of the sums of squares of the second and third derivatives, respectively. Differentiating the Hessian product gives a bound of C(S+Q), and the defect product gives C(D+2nS). Each of the three remaining sums contributes at most nC(S+Q). Together these give C(1+5n)(D+S+Q).

## Read the proof in Lean

- [`OAI.DeGiorgi.tensorCoeff_C1Bound`](TensorSources.lean#L104-L169) · [OpenAI Math, lines 104–169](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/TensorSources.lean#L104-L169)
- [`OAI.DeGiorgi.tensorSource_coord_bound`](TensorSources.lean#L268-L327) · [OpenAI Math, lines 268–327](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/TensorSources.lean#L268-L327)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma tensorCoeff_C1Bound {n : ℕ} {v : Space n → ℝ}
    (hv : ContDiff ℝ ∞ v) (hi : ∀ x, v x ∈ Set.Ioo (-1 : ℝ) 1) (hAC : AllenCahn v) :
    C1Bound (tensorCoeffZero v) (tensorCoeffConstant n) ∧
    (∀ i j, C1Bound (tensorCoeffSource v i j) (tensorCoeffConstant n)) ∧
    (∀ i k, C1Bound (tensorCoeffFirst v i k) (tensorCoeffConstant n)) ∧
    (∀ i k, C1Bound (tensorCoeffSecond v i k) (tensorCoeffConstant n)) ∧
    (∀ k, C1Bound (driftCoeff v k) (tensorCoeffConstant n))
```

```lean
lemma tensorSource_coord_bound {n : ℕ} {v : Space n → ℝ}
    (hv : ContDiff ℝ ∞ v) (hi : ∀ x, v x ∈ Set.Ioo (-1 : ℝ) 1) (hAC : AllenCahn v)
    (i j k : Fin n) (x : Space n) :
    |coordDeriv (tensorSource v i j) k x| ≤ tensorCoeffConstant n * (1 + 5 * n) *
      (diffuseDefect v x + Real.sqrt (hessianSquare v x) + Real.sqrt (tensorDerivativeSquare v x))
```

</details>
