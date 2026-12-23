# One dyadic level works for the entire interval

[All proofs](../../README.md) · [Lean source](DyadicPartition.lean) · [Graph file](narrative.mmd)

If an open set V contains the closed interval [a,b], there is a dyadic level n at which every cell meeting [a,b] lies entirely in V.

```mermaid
flowchart TD
    A["Compact interval inside V"]
    B["Uniform neighborhood of radius δ"]
    C["Cell widths 2⁻ⁿ tend to zero"]
    D["Fix a level with width below δ"]
    E["Pick s where the cell meets the interval"]
    F["Every point of the cell is within δ of s"]
    G["The entire cell lies in V"]
    A -->|compactness| B
    B -->|target width| D
    C -->|choose level| D
    D -->|choose cell| E
    D -->|diameter| F
    E -->|reference point| F
    B -->|uniform radius| F
    F -->|inclusion| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,C given
    class G result
```

Compactness gives a single δ > 0 such that the δ-neighborhood of the interval lies in V. Choose n with 2⁻ⁿ < δ. For any cell at this level meeting the interval, pick a point s in the intersection. Every point t in the cell is at most one cell width from s, so t belongs to that neighborhood. The intersection point can vary from cell to cell while n stays fixed.

## Read the proof in Lean

- [`OAI.CircleDomainRigidity.exists_dyadic_cells_inside`](DyadicPartition.lean#L66-L82) · [OpenAI Math, lines 66–82](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/Selection/DyadicPartition.lean#L66-L82)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem exists_dyadic_cells_inside {V : Set PathTime} (hV : IsOpen V)
    {a b : PathTime} (hab : Icc a b ⊆ V) :
    ∃ n : ℕ, ∀ i : Fin (2 ^ n),
      (Icc (dyadicLeft n i) (dyadicRight n i) ∩ Icc a b).Nonempty →
      Icc (dyadicLeft n i) (dyadicRight n i) ⊆ V
```

</details>
