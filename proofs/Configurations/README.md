# Choosing a configuration outside countably many closed sets

[All proofs](../../README.md) · [Lean source](Configurations.lean) · [Graph file](narrative.mmd)

Over an uncountable algebraically closed field F, let X be integral, separated and smooth of positive relative dimension. An ordered configuration of r distinct F-points can avoid any countable family of proper closed sets in configuration space, even for r = 0.

```mermaid
flowchart TD
    A["Topology induced by ι"]
    B["Lift forbidden sets to proper closed sets"]
    C["Pull back diagonals to detect collisions"]
    D["Distinct rational points show D is proper"]
    E["On a dense affine open choose aⱼ ≠ 0 in Iⱼ"]
    F["One map avoids every zero"]
    G["Project and reassemble the section"]
    H["Get distinct points avoiding every forbidden set"]
    A -->|lift| B
    A -->|collisions| C
    C -->|properness| D
    B -->|forbidden sets| E
    D -->|include diagonals| E
    E -->|simultaneous choice| F
    F -->|rational point| G
    G -->|distinct then avoid| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class H result
```

View an ordered tuple of sections as a single point of the fiber power Y via ι. The induced topology writes each forbidden set as ι⁻¹(Wₖ) with Wₖ proper and closed. Separatedness makes the pairwise diagonals closed, and on rational points they detect equality of sections. Their union D is proper because X has enough distinct rational points. On a dense affine open Spec A of the integral space Y, each of D and the Wₖ restricts to a proper closed set V(Iⱼ). Choose a nonzero aⱼ in each Iⱼ. Simultaneous avoidance gives one F-algebra map φ from A to F with every φ(aⱼ) nonzero. Projecting the resulting section and reassembling it recovers that section by the product property. Avoiding D makes the tuple a configuration, and avoiding all Wₖ excludes every forbidden set.

## Read the proof in Lean

- [`OAI.MaximalSeshadri.configuration_outside_countable_closed`](Configurations.lean#L448-L494) · [OpenAI Math, lines 448–494](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/Seshadri/Configurations/Configurations.lean#L448-L494)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem configuration_outside_countable_closed [IsAlgClosed F] [Uncountable F]
    (X : Over (Spec (CommRingCat.of F))) [IsIntegral X.left] [IsSeparated X.hom]
    (n : ℕ) (hn : 0 < n) [SmoothOfRelativeDimension n X.hom] (r : ℕ)
    (Z : ℕ → Set (SchemeConfiguration X r)) (hclosed : ∀ k, IsClosed (Z k))
    (hproper : ∀ k, Z k ≠ Set.univ) :
    ∃ p : SchemeConfiguration X r, ∀ k, p ∉ Z k
```

</details>
