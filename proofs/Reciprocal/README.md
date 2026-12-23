# A single matrix for test points and samples

[All proofs](../../README.md) · [Lean source](Reciprocal.lean) · [Graph file](narrative.mmd)

Under the positivity, symmetry and row sum assumptions, the rescaled kernel is strictly positive on any finite test family and its entrywise reciprocal satisfies OnePositiveSquare.

```mermaid
flowchart TD
    A["Disjoint union of tests and samples"]
    B["Give test indices zero weight"]
    C["Write the integral as a matrix sum"]
    D["Weighted row sums are below one"]
    E["Obtain the finite resolvent"]
    F["Match columns to continuous solutions"]
    G["Restrict to the test submatrix"]
    A -->|keep indices| B
    B -->|sample weights| C
    C -->|row bound| D
    D -->|finite theorem| E
    D -->|uniqueness| F
    E -->|identify columns| F
    F -->|restrict| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Take the disjoint union of the test indices and the range of the sampling map. Give each test index weight zero and each sampled value the measure of its preimage. This keeps all test rows and columns while leaving the sampling integral unchanged. The positive function f gives a weighted row sum bound d strictly below one, so the finite matrix theorem supplies a positive resolvent. The scaled operator has norm below one, so uniqueness identifies each column with the corresponding solution of the continuous equation at these points. Restricting to the test indices preserves positivity and the reciprocal matrix property.

## Read the proof in Lean

- [`OAI.StrictHotSpots.CompactKernel.sampled_rescaled_reciprocal`](Reciprocal.lean#L1516-L1600) · [OpenAI Math, lines 1516–1600](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/HotSpots/Reciprocal.lean#L1516-L1600)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma sampled_rescaled_reciprocal (π : SimpleFunc X X) (C : C(X × X, ℝ))
    (hC : ∀ z x, 0 < C (z,x)) (hsym : ∀ x y, C (x,y) = C (y,x))
    (hP : ∀ (ι : Type) [Fintype ι] (s : ι → X),
      OnePositiveSquare (Matrix.of fun i j => (C (s i,s j))⁻¹))
    (f : C(X, ℝ)) (hf : ∀ x, 0 < f x)
    {d : ℝ} (hd : 0 ≤ d) (hd1 : d < 1)
    (hrow : ∀ x, sampleOp ν π (scaledKernel C f hf) 1 x ≤ d)
    {ι : Type} [Fintype ι] (s : ι → X) :
    (∀ i j, 0 < rescaledKernel C f hf (sampleOp ν π (scaledKernel C f hf)) (s i) (s j)) ∧
      OnePositiveSquare (Matrix.of fun i j =>
        (rescaledKernel C f hf (sampleOp ν π (scaledKernel C f hf)) (s i) (s j))⁻¹)
```

</details>
