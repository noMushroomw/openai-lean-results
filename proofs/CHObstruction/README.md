# Two models at the Hanf number, one isomorphism type in the tail

[All guides](../../README.md) · [Original Lean file](Main.lean#L233-L240) · [Mermaid graph](narrative.mmd)

Assume the continuum hypothesis. The construction gives an abstract elementary class in a countable relational language with Löwenheim–Skolem number $\aleph_0$. At $E=\beth_{\omega_2}$, the stipulated Hanf number, two models of size $E$ are nonisomorphic. At every cardinal at least $\beth_{\operatorname{ord}((2^{\aleph_1})^+)}$ a model exists and all models of that size are isomorphic.

```mermaid
flowchart TD
    A["Arrays of bits over an ordered base"]
    B["Finite translations and strong embeddings"]
    C["Small strong submodels and unions"]
    D["An abstract elementary class with countable LS number"]
    E["Two different base sizes at the endpoint"]
    F["Homogeneous finite samples at the tail"]
    G["Collapse rules out uncountable bases"]
    H["Align two countable bases and cancel bit differences"]
    I["Two models at the endpoint and categoricity in the tail"]
    A -->|compare presentations| B
    B -->|close supports| C
    C -->|verify axioms| D
    A -->|code diagrams| E
    A -->|color tuples| F
    F -->|compatible diagrams| G
    G -->|back to countable orders| H
    D -->|class| I
    E -->|nonuniqueness| I
    H -->|uniqueness and existence| I
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class I result
```

## The base carries the obstruction

A matrix for each nonempty finite tuple of distinct indices records a bit for each row and base point. Changing origins alters entries by finite translations. Relations record the sorts, projections and bit readings. The arities and countable parameters keep the language countable. Closing the supports of a set and adjoining the exceptional base points for its finite tuples gives a small strong submodel. Along chains, differences in the same fiber cancel the choice of origin, allowing a coherent union.

At the endpoint, a countable base with zero matrices gives one model. For another, the construction codes membership on the hierarchy at $\omega_2$ by compatible diagrams with only countably many failures per tuple. Under CH the index set has size $E$. The second base is uncountable. The base sort is definable, so an isomorphism cannot identify the two models.

## Why the distinction disappears

Above the stated threshold, including the threshold itself, an uncountable base would yield a coherent sequence of colors realized on homogeneous finite samples. Avoiding the countably many exceptional sets gives a point where all these diagrams pass their tests. Compatibility lets the proof assemble diagrams along arbitrarily large orders. Well-founded extensional collapse then forces too many distinct elements into a fixed hierarchy.

The base must therefore be countable. Match the index sets and the countable dense orders. Number the base points injectively by $i(b)$. Resolve the difference in entry $(n,b)$ by a row translation when $i(b)\le n$ and a column translation otherwise. Each individual row or column translation has finite support. These translations give the isomorphism. Zero matrices on a countable base provide existence at each required size.

## Formal statement

[`OAI.CHObstruction.main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/Main.lean#L233-L240) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/CHObstruction.json)

```lean
theorem main (hCH : CH.{u}) :
    ∃ (L : ℕ → Type), Countable (Σ n, L n) ∧
      ∃ K : ClassData.{u} L, K.IsAEC ∧ K.HasLSNumber ℵ₀ ∧
        endpoint = hanf (ℵ₀ : Cardinal.{u}) ∧ K.TwoModels endpoint ∧
        ∀ μ, tailThreshold ≤ μ → K.Categorical μ
```

<details>
<summary>Follow all 15 project modules in dependency order</summary>

1. [`OAI.ModelTheory.Categoricity.Model`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/Model.lean)
2. [`OAI.ModelTheory.Categoricity.Collapse`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/Collapse.lean)
3. [`OAI.ModelTheory.Categoricity.Diagrams`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/Diagrams.lean)
4. [`OAI.ModelTheory.Categoricity.Partition`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/Partition.lean)
5. [`OAI.ModelTheory.Categoricity.Colors`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/Colors.lean)
6. [`OAI.ModelTheory.Categoricity.EndpointDiagrams`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/EndpointDiagrams.lean)
7. [`OAI.ModelTheory.Categoricity.TailBound`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/TailBound.lean)
8. [`OAI.ModelTheory.Categoricity.Arrays`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/Arrays.lean)
9. [`OAI.ModelTheory.Categoricity.ArrayMaps`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/ArrayMaps.lean)
10. [`OAI.ModelTheory.Categoricity.ArrayEmbeddings`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/ArrayEmbeddings.lean)
11. [`OAI.ModelTheory.Categoricity.Subarrays`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/Subarrays.lean)
12. [`OAI.ModelTheory.Categoricity.ArrayIsomorphisms`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/ArrayIsomorphisms.lean)
13. [`OAI.ModelTheory.Categoricity.DirectedLimits`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/DirectedLimits.lean)
14. [`OAI.ModelTheory.Categoricity.AEC`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/AEC.lean)
15. [`OAI.ModelTheory.Categoricity.Main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/ModelTheory/Categoricity/Main.lean)

</details>
