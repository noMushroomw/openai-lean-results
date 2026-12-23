# A geometric action obstructed by three braid chains

[All guides](../../README.md) · [Original Lean file](Main.lean#L53-L61) · [Mermaid graph](narrative.mmd)

The theorem specifies a symmetric 116-by-116 matrix with diagonal 1 and off-diagonal entries in $\{2,3,\infty\}$. Its Artin group admits no geometric action in the stated CAT(0) sense on any nonempty proper metric space. The obstruction comes from two incompatible requirements on the same stable lengths.

```mermaid
flowchart TD
    A["Three chains and two extra generators"]
    B["The triangle Artin group is a common centralizer"]
    C["Assume a geometric action"]
    D["Restrict to a displacement sublevel set"]
    E["Stable lengths give a pairing"]
    F["All three braid ratios exceed one half"]
    G["Six sectors and two fillings of one boundary"]
    H["The inner winding count is one"]
    I["Folding and separation force zero"]
    J["The explicit matrix has no such action"]
    A -->|amalgam normal form| B
    B -->|identify the subgroup| D
    C -->|inherit the action| D
    C -->|compare orbit lengths| E
    A -->|forty strands| F
    E -->|bound the central twists| F
    D -->|same lengths| G
    F -->|strict ratios| G
    G -->|mirror coordinates| H
    G -->|cancel faces| I
    H -->|contradiction| J
    I -->|contradiction| J
    A -->|entry conditions| J
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class J result
```

## One action, three simultaneous inequalities

For $i=0,1,2$ start a chain with $i,(i+1)\bmod 3$ and append the 37 private letters from $5+37i$ through $41+37i$. Neighbors braid and distant letters in a chain commute. Letters 3 and 4 commute with all three corners. Other distinct pairs have no imposed relation. The private letters make the labeling unambiguous.

The corners generate a triangle Artin group in which each pair satisfies a three-term braid relation. To see exactly what commutes with both extra generators, glue a forty-strand braid group to each side along its three-strand subgroup. Tracking three selected strands proves injectivity on the braid side. A retraction proves it on the triangle side. The remaining piece is the triangle Artin group times a free group on the extra generators. The amalgam normal form excludes elements outside that piece, and the common centralizer of the two free generators is trivial in the free factor.

Assume a geometric action. A nonempty common displacement sublevel set for the extra generators inherits the comparison inequality and a geometric action of their centralizer. Restriction preserves stable lengths.

Polarizing squared stable length gives a pairing on commuting elements. A Busemann character makes the pairing with a fixed element additive across its centralizer. In each braid chain the 20 even-numbered generators bound the pairing of distant generators from below. Comparing the conjugate central twists from the first and last 19 generators supplies the other bound. Eliminating this pairing gives, for the first two generators of each chain,

$$\left(\frac{\ell((s_0s_1)^3)}{3\ell(s_0^2)}\right)^2 \ge \frac{143}{513}>\frac14.$$

The square of a generator has positive stable length because it has infinite order. All three ratios therefore exceed one half in the same triangle-group action.

## Two counts on the same filling

Alternate the three squared corner generators with the three central twists. Consecutive elements commute. Their normalized pairings give six sectors with a strict lower bound above one half. A large boundary loop has an inner grid filling and a second filling obtained by coning from far away. The strict bounds keep the second filling away from a chosen inner region.

The proof refines both fillings with finitely many short-word templates. In two mirror coordinates, the first sector crosses a shifted ray once in total. The other sectors contribute zero. Opposite edge traversals cancel, leaving inner winding number one.

Glue the two fillings with opposite orientations. The presentation allows oppositely oriented full faces to be paired off by folds, while degenerate faces contribute zero. Uniform refinement bounds and separation prevent the outer filling from supplying a matching nonzero contribution at the chosen location. The same inner count must be zero. This contradiction rules out the assumed action.

## Formal statement

[`OAI.ArtinCAT0.main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Main.lean#L53-L61) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/ArtinCAT0.json)

```lean
theorem main :
    (∀ s t : Letters, explicitMatrix s t = explicitMatrix t s) ∧
    (∀ s : Letters, explicitMatrix s s = 1) ∧
    (∀ s t : Letters, s ≠ t →
      explicitMatrix s t = 2 ∨ explicitMatrix s t = 3 ∨ explicitMatrix s t = ⊤) ∧
    (∀ (X : Type u) [MetricSpace X] [ProperSpace X] [Nonempty X]
      [MulAction (ArtinGroup explicitMatrix) X],
      ¬ GeometricAction (ArtinGroup explicitMatrix) X)
```

The following definitions give the scope of the statement.

```lean
noncomputable def explicitMatrix (s t : Letters) : Label := by
  classical
  exact if s = t then 1 else if Adjacent s t then 3
    else if Distant s t ∨ Sentinel s t then 2 else ⊤

def GeometricAction (G : Type uG) (X : Type uX) [Group G] [MetricSpace X] [MulAction G X] : Prop :=
  CAT0 X ∧
  (∀ g : G, Isometry (fun x : X => g • x)) ∧
  (∀ K : Set X, IsCompact K → {g : G | ((fun x : X => g • x) '' K ∩ K).Nonempty}.Finite) ∧
  ∃ K : Set X, IsCompact K ∧ ∀ x : X, ∃ g : G, ∃ k ∈ K, g • k = x
```

<details>
<summary>Follow all 20 project modules in dependency order</summary>

1. [`OAI.GroupTheory.ArtinCAT0.Model`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Model.lean)
2. [`OAI.GroupTheory.ArtinCAT0.StableLength`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/StableLength.lean)
3. [`OAI.GroupTheory.ArtinCAT0.Pairing`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Pairing.lean)
4. [`OAI.GroupTheory.ArtinCAT0.Braids`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Braids.lean)
5. [`OAI.GroupTheory.ArtinCAT0.Presentation`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Presentation.lean)
6. [`OAI.GroupTheory.ArtinCAT0.TriangleMesh`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/TriangleMesh.lean)
7. [`OAI.GroupTheory.ArtinCAT0.Centralizer`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Centralizer.lean)
8. [`OAI.GroupTheory.ArtinCAT0.Folding`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Folding.lean)
9. [`OAI.GroupTheory.ArtinCAT0.Mirrors`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Mirrors.lean)
10. [`OAI.GroupTheory.ArtinCAT0.Wires`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Wires.lean)
11. [`OAI.GroupTheory.ArtinCAT0.Winding`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Winding.lean)
12. [`OAI.GroupTheory.ArtinCAT0.Grid`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Grid.lean)
13. [`OAI.GroupTheory.ArtinCAT0.WordDiagram`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/WordDiagram.lean)
14. [`OAI.GroupTheory.ArtinCAT0.SectorMetric`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/SectorMetric.lean)
15. [`OAI.GroupTheory.ArtinCAT0.Refinement`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Refinement.lean)
16. [`OAI.GroupTheory.ArtinCAT0.SectorCharts`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/SectorCharts.lean)
17. [`OAI.GroupTheory.ArtinCAT0.Cap`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Cap.lean)
18. [`OAI.GroupTheory.ArtinCAT0.Detour`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Detour.lean)
19. [`OAI.GroupTheory.ArtinCAT0.Embeddings`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Embeddings.lean)
20. [`OAI.GroupTheory.ArtinCAT0.Main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/GroupTheory/ArtinCAT0/Main.lean)

</details>
