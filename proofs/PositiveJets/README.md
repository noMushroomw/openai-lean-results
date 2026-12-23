# Keeping four derivative estimates at every order

[All proofs](../../README.md) · [Lean source](PositiveJets.lean) · [Graph file](narrative.mmd)

For a solution v with positive defect D, the derivatives of v and of the first partials of the inverse profile have weight 1. The corresponding weights for D and the inverse profile Hessian T are D and √D.

```mermaid
flowchart TD
    A["Four estimates at order zero"]
    B["Assume all four at order k"]
    C["Form the drift and defect source"]
    D["Raise the order for D"]
    E["Two factors of √D give D"]
    F["Raise the order for T"]
    G["Use first derivatives for the other two bounds"]
    H["All four estimates at order k+1"]
    A -->|induction| B
    B -->|product rule| C
    C -->|equation| D
    B -->|weights| E
    E -->|source| F
    D -->|derivative bound| F
    B -->|expand derivatives| G
    D -->|combine| H
    F -->|combine| H
    G -->|combine| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class H result
```

Start with all four estimates at order zero. At order k, the product rule controls the drift and the source in the defect equation. Each factor of T carries a weight of √D, so a product of two such factors retains the full weight D. The drift equation first raises the estimate for D to order k+1. The source in the Hessian equation uses derivatives of D, so the new estimate lets us raise the order for T as well. The coordinate derivative formula for the inverse profile then gives the next bound for v, and T controls the derivatives of the first partials. All four estimates are ready for the next induction step.

## Read the proof in Lean

- [`OAI.DeGiorgi.positiveAC_all_jets`](PositiveJets.lean#L9-L161) · [OpenAI Math, lines 9–161](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/PositiveJets.lean#L9-L161)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem positiveAC_all_jets (n k : ℕ) :
    JetControl (positiveDefectClass n) (fun _ _ => 1) (fun v => v) k ∧
    (∀ i, JetControl (positiveDefectClass n) (fun _ _ => 1)
      (fun v => coordDeriv (inverseProfile v) i) k) ∧
    JetControl (positiveDefectClass n) diffuseDefect diffuseDefect k ∧
    ∀ i j, JetControl (positiveDefectClass n) defectRoot (fun v => inverseHessian v i j) k
```

</details>
