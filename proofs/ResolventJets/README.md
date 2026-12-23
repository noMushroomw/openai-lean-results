# A symmetric solution below a given positive solution

[All proofs](../../README.md) · [Lean source](ResolventJets.lean) · [Graph file](narrative.mmd)

Suppose a positive solution F satisfies the stated growth and derivative bounds, and a linear isometry J preserves the potential V and source S. There is a smooth solution E with 0 ≤ E ≤ F and E(Jx) = E(x), even if F lacks this symmetry.

```mermaid
flowchart TD
    A["Truncate the source to fⱼ"]
    B["Iterate the resolvent to obtain uⱼ,ₖ"]
    C["Iterates increase and stay between zero and F"]
    D["Diagonal and next iterates have the same limit"]
    E["Local bounds yield a smooth limit"]
    F["Pass to the limit in the equation"]
    G["Each step preserves symmetry under J"]
    H["Obtain the required solution E"]
    A -->|construct| B
    B -->|compare| C
    C -->|squeeze| D
    B -->|compactness| E
    D -->|previous iterate| F
    E -->|next iterate| F
    B -->|isometry| G
    F -->|equation| H
    G -->|symmetry| H
    C -->|bounds| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class H result
```

Truncate the nonnegative source to fⱼ and iterate the resolvent using (2−Δ)uⱼ,ₖ₊₁ = fⱼ + V uⱼ,ₖ. The two sides involve successive iterates, so we need a common limit. Comparison keeps the iterates between 0 and F. Monotonicity in both indices places uⱼ,ⱼ₊₁ between consecutive diagonal terms, giving the same limit for both sequences. Local derivative bounds at every order yield a smoothly convergent subsequence. Passing to the limit in the Laplacian and in the preceding iterate gives −ΔE + (2−V)E = S. Each step preserves invariance under J, and the limit inherits it.

## Read the proof in Lean

- [`OAI.DeGiorgi.even_source_exhaustion`](ResolventJets.lean#L237-L312) · [OpenAI Math, lines 237–312](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/ResolventJets.lean#L237-L312)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem even_source_exhaustion {n : ℕ} {V S F : Space n → ℝ}
    (hV : V.HasTemperateGrowth) (hV0 : ∀ x, 0 ≤ V x)
    (hS : ContDiff ℝ ∞ S) (hS0 : ∀ x, 0 ≤ S x)
    (hF : ContDiff ℝ ∞ F) (hF0 : ∀ x, 0 < F x)
    (he : ∀ x, -Laplacian.laplacian F x+(2-V x)*F x=S x)
    {G W : ℝ} (hG : 0 ≤ G) (hW : 0 ≤ W)
    (hg : ∀ x, ‖gradient F x‖ ≤ G*F x)
    (hL : ∀ x, |Laplacian.laplacian F x| ≤ W*F x)
    (hJV : ∀ l, ∃ C : ℝ, 0 ≤ C ∧ ∀ x, |coordinateJet V l x| ≤ C)
    (hJS : ∀ l, ∃ C : ℝ, 0 ≤ C ∧ ∀ x, |coordinateJet S l x| ≤ C*F x)
    (J : Space n ≃ₗᵢ[ℝ] Space n) (hJV' : ∀ x, V (J x)=V x) (hJS' : ∀ x, S (J x)=S x) :
    ∃ E : Space n → ℝ, ContDiff ℝ ∞ E ∧ (∀ x, 0 ≤ E x) ∧ (∀ x, E x ≤ F x) ∧
      (∀ x, -Laplacian.laplacian E x+(2-V x)*E x=S x) ∧ (∀ x, E (J x)=E x)
```

</details>
