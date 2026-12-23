# A gradient bound uniform in the range of radii

[All proofs](../../README.md) · [Lean source](BandBounds.lean) · [Graph file](narrative.mmd)

For compactly supported C¹ functions g, the supremum of signed disk averages over radii from b to 2ᵐ⁺¹b has gradient integral bounded by a constant times A = ∫‖∇g‖, independently of b, m and g.

```mermaid
flowchart TD
    A["Positive radii and compact support"]
    B["Reverse the index with k = m−j"]
    C["H controls negative directional parts"]
    D["J bounds endpoint gradients and mean differences"]
    E["Sum by label over all levels"]
    F["Match each weight to m and k"]
    G["Combine with factors 12 and 48"]
    A -->|scales| B
    A -->|directions| C
    A -->|endpoints| D
    B -->|marginals| E
    B -->|weights| F
    C -->|interchange| E
    D -->|weighted bound| F
    E -->|first term| G
    F -->|second term| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Index the radii by rₖ = 2ᵐb/2ᵏ, so 2ʲb corresponds to k = m−j. The weight pointCost(m,k) uses 1 for its second boundary term at k = m and the next switching cost elsewhere. For each of q labels, H bounds the negative parts in two directions at a locally maximizing radius. The marginal probabilities are measurable and bounded, so integrability allows summation by label, giving qC₁A across all levels. A separate estimate uses Jⱼ to control endpoint gradients and differences of averages. The integral sum weighted by pointCost(m,m−j) is at most C₂A. Combining these bounds gives 12(qC₁+4C₂)A.

## Read the proof in Lean

- [`OAI.CommonPrices.patched_joint`](BandBounds.lean#L519-L578) · [OpenAI Math, lines 519–578](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/DiskMaximal/BandBounds.lean#L519-L578)
- [`OAI.SignedRuns.smooth_compact_dyadic_band`](BandBounds.lean#L673-L706) · [OpenAI Math, lines 673–706](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/DiskMaximal/BandBounds.lean#L673-L706)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem patched_joint : ∃ C : ℝ, 0 < C ∧
    ∀ {N : ℕ} {base R : ℝ} (hb : 0 < base) (hR : 0 ≤ R) (hN : R/base+1 ≤ (N:ℝ))
    {g : ℂ → ℝ}, ContDiff ℝ 1 g → Integrable (gradient g) →
    (∀ y, gradient g y ≠ 0 → ‖y‖ ≤ R) →
    (∃ D : ℝ, ∀ y, ‖fderiv ℝ g y‖ ≤ D) →
    ∃ J : ℕ → ℂ → ℝ,
      (∀ j x, 0 ≤ J j x) ∧ (∀ j, Integrable (J j)) ∧
      (∀ᵐ x, ∀ j t, PhysicalEndpointRadius g (scale base j) x t →
        ‖gradient (fun y => signedAverage g y t) x‖ ≤ J j x) ∧
      (∀ᵐ x, ∀ j t t', 0 < t → t ≤ 4*scale base j → 0 < t' → t' ≤ 4*scale base j →
        |signedAverage g x t-signedAverage g x t'| ≤ scale base j*J j x) ∧
      (∀ m, (∑ j ∈ range (m+1), ∫ x, pointCost (gradient g) (geometricRadii base m) x m (m-j)*J j x) ≤
        C*(∫ y, ‖gradient g y‖))
```

```lean
theorem smooth_compact_dyadic_band : ∃ C : ℝ, 0 < C ∧
    ∀ {g : ℂ → ℝ}, ContDiff ℝ 1 g → HasCompactSupport g →
    ∀ {base : ℝ}, 0 < base → ∀ m : ℕ,
    (∫ x, ‖gradient (runEnvelope g (geometricRadii base m) 0 m) x‖) ≤ C*(∫ x, ‖gradient g x‖)
```

</details>
