# Why one subdivision threshold works in the quotient

[All proofs](../../README.md) · [Lean source](Singular.lean) · [Graph file](narrative.mmd)

If open sets U and V cover X, every normalized 2-chain c admits a threshold N such that for all n ≥ N its nth subdivision is a sum of classes from U and V.

```mermaid
flowchart TD
    A["Quotient map q is onto"]
    B["Choose a representative a"]
    C["Pull the cover back to each compact square"]
    D["Halve until below the Lebesgue number"]
    E["Take one threshold for the finite support"]
    F["Group subdivided pieces by open set"]
    G["Subdivision descends through q"]
    H["Use the same subdivided chain as a preimage"]
    A -->|lift| B
    B -->|each square| C
    C -->|diameter| D
    D -->|maximum| E
    E -->|group| F
    B -->|quotient| G
    F -->|linearity| H
    G -->|check preimage| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class H result
```

Choose an ordinary chain a with q(a) = c, where q sends squares depending on at most one coordinate to zero. Pull the cover back along each continuous square in the finite support of a. After n halvings in each coordinate, the small squares have diameter at most 2⁻ⁿ in the maximum metric. Once this is below the Lebesgue number, each square maps into U or V. Take the largest threshold over the support, or zero for the zero chain. Assign each piece with its coefficient to one side, even if it fits both. Subdivision preserves degeneracies, so q(S₂ⁿa) = SN₂ⁿc. Applying q to the two groups gives the required decomposition.

## Read the proof in Lean

- [`OAI.EilenbergGanea.CubicalSingular.SN₂_eventually_small`](Singular.lean#L1338-L1344) · [OpenAI Math, lines 1338–1344](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicTopology/Cubical/Singular.lean#L1338-L1344)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem SN₂_eventually_small (U V : Set X) (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    (c : N₂ X) : ∃ N : ℕ, ∀ n, N ≤ n → (SN₂^[n]) c ∈ L₂ U ⊔ L₂ V
```

</details>
