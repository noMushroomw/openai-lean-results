# Small open neighborhoods with disjoint closures

[All proofs](../../README.md) · [Lean source](DustCover.lean) · [Graph file](narrative.mmd)

Given a compact totally disconnected subset B of a metric space and ε > 0, find a finite open cover in the ambient space whose closures are pairwise disjoint and have diameter less than ε.

```mermaid
flowchart TD
    A["Cover B by small relative balls"]
    B["Finite disjoint clopen partition"]
    C["Compact pieces in the ambient space"]
    D["Disjoint open neighborhoods"]
    E["A containing ball for each piece"]
    F["Shrink inside both open sets"]
    G["A cover with separated closures of diameter below ε"]
    A -->|refine| B
    B -->|include| C
    C -->|separate| D
    B -->|retain centers| E
    D -->|keep apart| F
    E -->|control size| F
    F -->|take closures| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Inside B, refine the cover by balls of radius ε/4 to a finite disjoint clopen partition. Its pieces are compact, so their images in the ambient space are closed and still disjoint. Choose disjoint open neighborhoods of the images. Intersect each neighborhood with the ball containing its piece and shrink it around that compact piece so that even the closure stays inside the intersection. The pieces still cover B, the closures stay separated, and each diameter is at most ε/2.

## Read the proof in Lean

- [`OAI.CircleDomainRigidity.exists_small_disjoint_open_cover_of_compact_dust`](DustCover.lean#L18-L71) · [OpenAI Math, lines 18–71](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/Selection/DustCover.lean#L18-L71)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem exists_small_disjoint_open_cover_of_compact_dust
    {X : Type*} [MetricSpace X] {B : Set X}
    (hB : IsCompact B) (hTD : IsTotallyDisconnected B)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (n : ℕ) (U : Fin n → Set X),
      (∀ i, IsOpen (U i)) ∧ B ⊆ ⋃ i, U i ∧
      Pairwise (Disjoint on fun i => closure (U i)) ∧
      ∀ i, diam (closure (U i)) < ε
```

</details>
