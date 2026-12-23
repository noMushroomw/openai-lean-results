# Recovering a weak gradient after excluding singular mass

[All proofs](../../README.md) · [Lean source](AbsoluteContinuity.lean) · [Graph file](narrative.mmd)

If a real function f on the complex plane and its weak gradient g are integrable, its maximal function is locally integrable and has a weak gradient G with ∫‖G‖ ≤ C∫‖g‖ for a universal C.

```mermaid
flowchart TD
    A["Fix a compact null set and r"]
    B["Choose an open neighborhood of small area"]
    C["Take the limit in n then shrink area then r"]
    D["Exclude singular mass"]
    E["Approximate by finite ranges of radii"]
    F["Use one ultrafilter for three directions"]
    G["Subtract the common density in each coordinate"]
    H["Extend by linearity and obtain 8C₀"]
    A -->|neighborhood| B
    B -->|split| C
    C -->|absolute continuity| D
    D -->|densities| F
    E -->|same sequence| F
    F -->|cancel common term| G
    G -->|combine| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,E given
    class H result
```

Use compactly supported C¹ approximations whose gradients converge to g in L¹. Write qₙ for the weak gradient of the nth approximation’s maximal function over radii in [2⁻ⁿ,2ⁿ⁺¹]. For nonnegative densities controlled by ‖qₙ‖ with uniformly bounded mass, fix a compact null set and r = 2^(1−L). For an open neighborhood U, the local estimate uses the gradient integral on a thickening of U, and the global term carries the factor area(U)/(πr²). First let n tend to infinity, then shrink U and finally r. The limit gives the null set zero mass. The same approximations recover the supremum of disk averages of |f| over positive rational radii. Along one ultrafilter, the test integrals of ‖qₙ‖+⟨qₙ,v⟩ yield densities for v = 0, 1 and i. Subtract the first density from each of the other two to recover both weak derivatives. Real linearity gives all directions, and four contributions of 2C₀ give the final constant 8C₀.

## Read the proof in Lean

- [`OAI.NullLocalization.diagonal_density_limit_ac`](AbsoluteContinuity.lean#L214-L265) · [OpenAI Math, lines 214–265](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/DiskMaximal/AbsoluteContinuity.lean#L214-L265)
- [`OAI.SobolevBand.complex_endpoint`](AbsoluteContinuity.lean#L453-L498) · [OpenAI Math, lines 453–498](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/DiskMaximal/AbsoluteContinuity.lean#L453-L498)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma diagonal_density_limit_ac {u : ℕ → ℂ → ℝ} {g : ℂ → ℂ}
    (hu : ∀ n, ContDiff ℝ 1 (u n) ∧ HasCompactSupport (u n)) (hg : Integrable g)
    (ht : Tendsto (fun n => ∫ x,‖gradient (u n) x-g x‖) atTop (𝓝 0))
    (w : ℕ → ℂ → ℝ) (hw : ∀ n, Integrable (w n)) (h0 : ∀ n,∀ᵐ x,0≤w n x)
    {B A : ℝ} (hb : ∀ n,(∫ x,w n x)≤B) (hA : 0≤A)
    (hdom : ∀ n,∀ᵐ x,w n x≤A*‖gradient (band (u n) (low n) (high n)) x‖) :
    WeakCompact.densityLimit w hw h0 hb ≪ volume
```

```lean
lemma complex_endpoint : ∃ C : ℝ, 0<C ∧ ∀ (f : ℂ → ℝ) (g : ℂ → ℂ),
    Integrable f → Integrable g → HasGradient (μ := volume) f g →
    LocallyIntegrable (maximalComplexReal f) ∧ ∃ G : ℂ → ℂ,
      Integrable G ∧ HasGradient (μ := volume) (maximalComplexReal f) G ∧
        (∫ x,‖G x‖)≤C*(∫ x,‖g x‖)
```

</details>
