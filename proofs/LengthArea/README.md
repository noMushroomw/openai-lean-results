# How area and flux force the identity map

[All proofs](../../README.md) · [Lean source](LengthArea.lean) · [Graph file](narrative.mmd)

Two upper bounds on area and a lower bound on flux force f to be the identity and each pair of corresponding radii to agree.

```mermaid
flowchart TD
    A["Square-summable radii"]
    B["Summable products and expanded squares"]
    C["Area and flux bounds"]
    D["The sum of squared errors is nonpositive"]
    E["Corresponding radii agree"]
    F["Derivative has modulus one almost everywhere"]
    G["Modulus one throughout W forces f to be affine"]
    H["Normalization at infinity"]
    I["Identity map and equal radii"]
    A -->|control cross terms| B
    B -->|complete squares| D
    C -->|compare| D
    D -->|each term| E
    D -->|integral| F
    F -->|continuity and holomorphicity| G
    G -->|affine form| I
    H -->|fix coefficients| I
    E -->|retain equalities| I
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,C,H given
    class I result
```

Write u for the modulus of the derivative. Square summability of the radii makes their products summable. Adding the area bounds and subtracting the cross terms from the flux estimate gives ∫(u−1)² + π∑(rⱼ−sⱼ)² ≤ 0. Both terms are nonnegative, so rⱼ = sⱼ for every j and u = 1 almost everywhere. Continuity gives u = 1 throughout the nonempty open set W. Holomorphicity and connectedness then force f to be affine. Since D has bounded complement and f(z)−z tends to zero at infinity, the slope is one and the intercept is zero.

## Read the proof in Lean

- [`OAI.CircleDomainRigidity.LengthArea.summable_mul_of_squares`](LengthArea.lean#L77-L84) · [OpenAI Math, lines 77–84](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/LengthArea.lean#L77-L84)
- [`OAI.CircleDomainRigidity.LengthArea.hasSum_square_discrepancy`](LengthArea.lean#L86-L93) · [OpenAI Math, lines 86–93](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/LengthArea.lean#L86-L93)
- [`OAI.CircleDomainRigidity.LengthArea.discrepancy_nonpos`](LengthArea.lean#L95-L112) · [OpenAI Math, lines 95–112](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/LengthArea.lean#L95-L112)
- [`OAI.CircleDomainRigidity.LengthArea.equality_of_estimates`](LengthArea.lean#L114-L143) · [OpenAI Math, lines 114–143](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/LengthArea.lean#L114-L143)
- [`OAI.CircleDomainRigidity.LengthArea.norm_deriv_eq_one_of_ae`](LengthArea.lean#L145-L150) · [OpenAI Math, lines 145–150](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/LengthArea.lean#L145-L150)
- [`OAI.CircleDomainRigidity.LengthArea.affine_of_unit_derivative_on_open`](LengthArea.lean#L152-L174) · [OpenAI Math, lines 152–174](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/LengthArea.lean#L152-L174)
- [`OAI.CircleDomainRigidity.LengthArea.affine_coefficients_of_principal_normalization`](LengthArea.lean#L176-L196) · [OpenAI Math, lines 176–196](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/LengthArea.lean#L176-L196)
- [`OAI.CircleDomainRigidity.LengthArea.eq_id_of_affine_and_principal_normalization`](LengthArea.lean#L198-L210) · [OpenAI Math, lines 198–210](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/LengthArea.lean#L198-L210)
- [`OAI.CircleDomainRigidity.LengthArea.affine_of_length_area_estimates`](LengthArea.lean#L212-L228) · [OpenAI Math, lines 212–228](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/LengthArea.lean#L212-L228)
- [`OAI.CircleDomainRigidity.LengthArea.identity_of_length_area_estimates`](LengthArea.lean#L230-L247) · [OpenAI Math, lines 230–247](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/LengthArea.lean#L230-L247)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem summable_mul_of_squares {ι : Type*} {r s : ι → ℝ}
    (hr : Summable (fun j ↦ r j ^ 2)) (hs : Summable (fun j ↦ s j ^ 2)) :
    Summable (fun j ↦ r j * s j)
```

```lean
theorem hasSum_square_discrepancy {ι : Type*} {r s : ι → ℝ}
    (hr : Summable (fun j ↦ r j ^ 2)) (hs : Summable (fun j ↦ s j ^ 2)) :
    HasSum (fun j ↦ (r j - s j) ^ 2)
      ((∑' j, r j ^ 2) - 2 * (∑' j, r j * s j) + (∑' j, s j ^ 2))
```

```lean
theorem discrepancy_nonpos {X ι : Type*} [MeasurableSpace X]
    {μ : Measure X} [IsFiniteMeasure μ]
    {u : X → ℝ} {r s : ι → ℝ} {A : ℝ}
    (hu : Integrable u μ) (hu2 : Integrable (fun x ↦ u x ^ 2) μ)
    (hr : Summable (fun j ↦ r j ^ 2)) (hs : Summable (fun j ↦ s j ^ 2))
    (hsource : (∫ _, (1 : ℝ) ∂μ) + Real.pi * (∑' j, r j ^ 2) ≤ A)
    (htarget : (∫ x, u x ^ 2 ∂μ) + Real.pi * (∑' j, s j ^ 2) ≤ A)
    (hflux : 2 * A ≤ 2 * (∫ x, u x ∂μ) + 2 * Real.pi * (∑' j, r j * s j)) :
    (∫ x, (u x - 1) ^ 2 ∂μ) + Real.pi * (∑' j, (r j - s j) ^ 2) ≤ 0
```

```lean
theorem equality_of_estimates {X ι : Type*} [MeasurableSpace X]
    {μ : Measure X} [IsFiniteMeasure μ]
    {u : X → ℝ} {r s : ι → ℝ} {A : ℝ}
    (hu : Integrable u μ) (hu2 : Integrable (fun x ↦ u x ^ 2) μ)
    (hr : Summable (fun j ↦ r j ^ 2)) (hs : Summable (fun j ↦ s j ^ 2))
    (hsource : (∫ _, (1 : ℝ) ∂μ) + Real.pi * (∑' j, r j ^ 2) ≤ A)
    (htarget : (∫ x, u x ^ 2 ∂μ) + Real.pi * (∑' j, s j ^ 2) ≤ A)
    (hflux : 2 * A ≤ 2 * (∫ x, u x ∂μ) + 2 * Real.pi * (∑' j, r j * s j)) :
    (u =ᵐ[μ] fun _ ↦ 1) ∧ (∀ j, r j = s j)
```

```lean
theorem norm_deriv_eq_one_of_ae {f : ℂ → ℂ} {D W : Set ℂ}
    (hD : IsOpen D) (hf : DifferentiableOn ℂ f D)
    (hW : IsOpen W) (hWD : W ⊆ D)
    (hae : (fun z ↦ ‖deriv f z‖) =ᵐ[volume.restrict W] fun _ ↦ 1) :
    ∀ z ∈ W, ‖deriv f z‖ = 1
```

```lean
theorem affine_of_unit_derivative_on_open {f : ℂ → ℂ} {D W : Set ℂ}
    (hD : IsOpen D) (hc : IsPreconnected D) (hf : DifferentiableOn ℂ f D)
    (hW : IsOpen W) (hne : W.Nonempty) (hWD : W ⊆ D)
    (hnorm : ∀ z ∈ W, ‖deriv f z‖ = 1) :
    ∃ a b : ℂ, ‖a‖ = 1 ∧ ∀ z ∈ D, f z = a * z + b
```

```lean
theorem affine_coefficients_of_principal_normalization {a b : ℂ}
    (hlim : Tendsto (fun z : ℂ ↦ a * z + b - z) (cobounded ℂ) (𝓝 0)) :
    a = 1 ∧ b = 0
```

```lean
theorem eq_id_of_affine_and_principal_normalization {f : ℂ → ℂ}
    {D : Set ℂ} {a b : ℂ} (hD : IsBounded Dᶜ)
    (haffine : ∀ z ∈ D, f z = a * z + b)
    (hlim : Tendsto (fun z : ℂ ↦ f z - z) (cobounded ℂ) (𝓝 0)) :
    ∀ z ∈ D, f z = z
```

```lean
theorem affine_of_length_area_estimates {ι : Type*} {f : ℂ → ℂ} {D W : Set ℂ}
    {r s : ι → ℝ} {A : ℝ}
    (hD : IsOpen D) (hc : IsPreconnected D) (hf : DifferentiableOn ℂ f D)
    (hW : IsOpen W) (hne : W.Nonempty) (hbW : IsBounded W) (hWD : W ⊆ D)
    (hi : Integrable (fun z ↦ ‖deriv f z‖) (volume.restrict W))
    (hi2 : Integrable (fun z ↦ ‖deriv f z‖ ^ 2) (volume.restrict W))
    (hr : Summable (fun j ↦ r j ^ 2)) (hs : Summable (fun j ↦ s j ^ 2))
    (hsource : (∫ _ in W, (1 : ℝ)) + Real.pi * (∑' j, r j ^ 2) ≤ A)
    (htarget : (∫ z in W, ‖deriv f z‖ ^ 2) + Real.pi * (∑' j, s j ^ 2) ≤ A)
    (hflux : 2 * A ≤ 2 * (∫ z in W, ‖deriv f z‖) +
      2 * Real.pi * (∑' j, r j * s j)) :
    (∃ a b : ℂ, ‖a‖ = 1 ∧ ∀ z ∈ D, f z = a * z + b) ∧ (∀ j, r j = s j)
```

```lean
theorem identity_of_length_area_estimates {ι : Type*} {f : ℂ → ℂ} {D W : Set ℂ}
    {r s : ι → ℝ} {A : ℝ}
    (hD : IsOpen D) (hc : IsPreconnected D) (hf : DifferentiableOn ℂ f D)
    (hDinf : IsBounded Dᶜ)
    (hlim : Tendsto (fun z : ℂ ↦ f z - z) (cobounded ℂ) (𝓝 0))
    (hW : IsOpen W) (hne : W.Nonempty) (hbW : IsBounded W) (hWD : W ⊆ D)
    (hi : Integrable (fun z ↦ ‖deriv f z‖) (volume.restrict W))
    (hi2 : Integrable (fun z ↦ ‖deriv f z‖ ^ 2) (volume.restrict W))
    (hr : Summable (fun j ↦ r j ^ 2)) (hs : Summable (fun j ↦ s j ^ 2))
    (hsource : (∫ _ in W, (1 : ℝ)) + Real.pi * (∑' j, r j ^ 2) ≤ A)
    (htarget : (∫ z in W, ‖deriv f z‖ ^ 2) + Real.pi * (∑' j, s j ^ 2) ≤ A)
    (hflux : 2 * A ≤ 2 * (∫ z in W, ‖deriv f z‖) +
      2 * Real.pi * (∑' j, r j * s j)) :
    (∀ z ∈ D, f z = z) ∧ (∀ j, r j = s j)
```

</details>
