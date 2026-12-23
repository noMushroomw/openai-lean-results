# Why vanishing defect leads to harmonic functions

[All proofs](../../README.md) · [Lean source](DefectLimits.lean) · [Graph file](narrative.mmd)

Under the assumed convergence of the normalized tensors, if the defect at the origin tends to zero, every component of the limit is harmonic.

```mermaid
flowchart TD
    A["Defect at the origin tends to zero"]
    B["D controls second derivatives of vD"]
    C["Dividing by √D at the origin gives a vanishing limit"]
    D["Inverse profile equation"]
    E["Normalized Laplacian identity for the tensor"]
    F["Tensor second derivatives converge"]
    G["Each limiting component is harmonic"]
    A -->|choose weight| B
    A -->|scale| C
    B -->|vanish| C
    D -->|commute derivatives| E
    C -->|right hand side| E
    E -->|take limit| G
    F -->|finite sum| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,D,F given
    class G result
```

Write D for the defect. The weighted second derivative bounds control the mixed second derivatives of vD by D. With the full convergence assumptions, these derivatives tend to zero after division by √D at the origin. The value of D at one point alone would give no such derivative estimate. Differentiating the inverse profile equation expresses the normalized Laplacian of each Hessian component as −√2 times the corresponding normalized mixed derivative. Meanwhile, convergence of the second derivatives lets us sum over the coordinates to obtain the Laplacian of the limiting component. Both calculations give the limit of the same sequence, so that Laplacian is zero.

## Read the proof in Lean

- [`OAI.DeGiorgi.SmallDefectConverges.tensor_harmonic`](DefectLimits.lean#L173-L206) · [OpenAI Math, lines 173–206](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/DefectLimits.lean#L173-L206)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem SmallDefectConverges.tensor_harmonic {n : ℕ} {v : ℕ → Space n → ℝ}
    {g : SmallDefectIndex n → Space n → ℝ} (hg : SmallDefectConverges v g)
    (hv : ∀ j, v j ∈ positiveDefectClass n)
    (he : Tendsto (fun j => diffuseDefect (v j) 0) atTop (𝓝 0))
    (a b : Fin n) (x : Space n) :
    Laplacian.laplacian (g (some (some (a,b)))) x = 0
```

</details>
