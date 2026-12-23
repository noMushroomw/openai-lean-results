# Why the infinite sums vanish as the mesh shrinks

[All proofs](../../README.md) · [Lean source](GridSummability.lean) · [Graph file](narrative.mmd)

As h tends to zero from above, sums of products of amplitudes capped at h tend to zero, as does the final bound.

```mermaid
flowchart TD
    A["Nonnegative square-summable sequences"]
    B["Products are summable"]
    C["Original products dominate capped products"]
    D["Each capped product tends to zero"]
    E["The infinite sum tends to zero"]
    F["Add over the finite set P"]
    G["The term h²·#F tends to zero"]
    H["The final bound tends to zero"]
    A -->|bound by squares| B
    A -->|cap amplitudes| C
    B -->|summable bound| C
    C -->|domination| E
    D -->|termwise limit| E
    E -->|finite sum| F
    F -->|add| H
    G -->|add| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,D,G given
    class H result
```

Fix an outer index p. Each product min(h,a)·min(h,b) tends to zero and lies between zero and ab. The two nonnegative amplitude sequences are square summable, so their products form a summable bound independent of h. Dominated convergence now gives the limit of the infinite sum. Adding over the finite set P preserves this limit, and the remaining term h²·#F tends to zero because F is finite.

## Read the proof in Lean

- [`OAI.CircleDomainRigidity.FiniteTransfer.min_mul_min_norm_le`](GridSummability.lean#L24-L30) · [OpenAI Math, lines 24–30](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/Transfer/GridSummability.lean#L24-L30)
- [`OAI.CircleDomainRigidity.FiniteTransfer.summable_min_mul_min`](GridSummability.lean#L33-L38) · [OpenAI Math, lines 33–38](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/Transfer/GridSummability.lean#L33-L38)
- [`OAI.CircleDomainRigidity.FiniteTransfer.tendsto_tsum_min_mul_min_zero`](GridSummability.lean#L42-L64) · [OpenAI Math, lines 42–64](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/Transfer/GridSummability.lean#L42-L64)
- [`OAI.CircleDomainRigidity.FiniteTransfer.terminal_mean_bound_tendsto_zero`](GridSummability.lean#L69-L82) · [OpenAI Math, lines 69–82](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/Transfer/GridSummability.lean#L69-L82)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem min_mul_min_norm_le {ι : Type*} {a b : ι → ℝ} {h : ℝ}
    (ha : ∀ s, 0 ≤ a s) (hb : ∀ s, 0 ≤ b s) (hh : 0 ≤ h) (s : ι) :
    ‖min h (a s) * min h (b s)‖ ≤ a s * b s
```

```lean
theorem summable_min_mul_min {ι : Type*} {a b : ι → ℝ} {h : ℝ}
    (ha : ∀ s, 0 ≤ a s) (hb : ∀ s, 0 ≤ b s)
    (ha2 : Summable (fun s => a s ^ 2)) (hb2 : Summable (fun s => b s ^ 2))
    (hh : 0 ≤ h) : Summable (fun s => min h (a s) * min h (b s))
```

```lean
theorem tendsto_tsum_min_mul_min_zero {ι : Type*} {a b : ι → ℝ}
    (ha : ∀ s, 0 ≤ a s) (hb : ∀ s, 0 ≤ b s)
    (ha2 : Summable (fun s => a s ^ 2)) (hb2 : Summable (fun s => b s ^ 2)) :
    Tendsto (fun h : ℝ => ∑' s, min h (a s) * min h (b s))
      (𝓝[>] 0) (𝓝 0)
```

```lean
theorem terminal_mean_bound_tendsto_zero {κ τ ι : Type*}
    (F : Finset κ) (P : Finset τ) (a b : τ → ι → ℝ)
    (ha : ∀ p ∈ P, ∀ s, 0 ≤ a p s) (hb : ∀ p ∈ P, ∀ s, 0 ≤ b p s)
    (ha2 : ∀ p ∈ P, Summable (fun s => a p s ^ 2))
    (hb2 : ∀ p ∈ P, Summable (fun s => b p s ^ 2)) :
    Tendsto (fun h : ℝ => h ^ 2 * (F.card : ℝ) +
      ∑ p ∈ P, ∑' s, min h (a p s) * min h (b p s)) (𝓝[>] 0) (𝓝 0)
```

</details>
