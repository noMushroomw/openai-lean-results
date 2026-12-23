# One L² bound for a sequence of selected terms

[All proofs](../../README.md) · [Lean source](L2DominatingSubsequence.lean) · [Graph file](narrative.mmd)

If fₙ converges to g in L², we can choose indices σ(n) tending to infinity and a nonnegative measurable P in L² such that |fσ(n)| ≤ P for all n on one set of full measure.

```mermaid
flowchart TD
    A["L² errors tend to zero"]
    B["Choose σ(n) ≥ n with error at most 2⁻ⁿ"]
    C["The sum of absolute errors lies in L²"]
    D["Absolute errors are summable almost everywhere"]
    E["Add the absolute value of g"]
    F["Take a nonnegative measurable representative"]
    G["One bound for every n almost everywhere"]
    A -->|choose indices| B
    B -->|sum norms| C
    B -->|pointwise convergence| D
    C -->|construct bound| E
    E -->|take representative| F
    F -->|substitute| G
    D -->|bound each term| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Choose σ(n) ≥ n so that eₙ = fσ(n)−g has L² norm at most 2⁻ⁿ. These norms have finite sum, so the series of absolute errors converges almost everywhere and its sum belongs to L². Take a measurable representative of Q = |g| + ∑|eₙ| and let P be its maximum with zero. Wherever the series converges and the representative agrees with Q, the triangle inequality gives |fσ(n)| ≤ |g| + |eₙ| ≤ P for every n.

## Read the proof in Lean

- [`OAI.CircleDomainRigidity.exists_L2_dominating_subsequence`](L2DominatingSubsequence.lean#L13-L61) · [OpenAI Math, lines 13–61](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/Sobolev/L2DominatingSubsequence.lean#L13-L61)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
 theorem exists_L2_dominating_subsequence {X : Type*} [MeasurableSpace X] {μ : Measure X}
    {f : ℕ → X → ℝ} {g : X → ℝ} (hf : ∀ n, MemLp (f n) 2 μ) (hg : MemLp g 2 μ)
    (hlim : Tendsto (fun n => eLpNorm (fun x => f n x-g x) 2 μ) atTop (𝓝 0)) :
    ∃ (σ : ℕ → ℕ) (P : X → ℝ), Tendsto σ atTop atTop ∧ Measurable P ∧
      (∀ x, 0 ≤ P x) ∧ MemLp P 2 μ ∧ (∀ᵐ x ∂μ, ∀ n, |f (σ n) x| ≤ P x)
```

</details>
