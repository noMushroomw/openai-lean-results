# Bounding the average sensitivity of a polynomial threshold

[All guides](../../README.md) · [Original Lean file](Main.lean#L123-L125) · [Mermaid graph](narrative.mmd)

For $1\le d\le n$, a real multilinear polynomial of degree at most $d$ on the Boolean cube defines a sign function with average sensitivity at most $8d\sqrt n$. The convention at a zero is a positive sign.

```mermaid
flowchart TD
    A["Perturb the polynomial without changing its signs"]
    B["Multiply the sign by parity"]
    C["Grade the weighted Walsh spaces"]
    D["Coordinate multiplication changes degree by at most one"]
    E["Count sensitive edges by an anticommutator"]
    F["Low degree forces blocks to vanish"]
    G["Couple two binomial variables"]
    H["Bound their squared displacement"]
    I["Average sensitivity at most eight times d times square root of n"]
    A -->|signs| B
    A -->|positive weights| C
    C -->|adjacent blocks| D
    B -->|same-sign edges| E
    D -->|commutator estimates| E
    B -->|parity| F
    C -->|pair the spaces| F
    F -->|one-sided bound| G
    G -->|potential function| H
    E -->|factor two| I
    H -->|factor four| I
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class I result
```

Shift the polynomial up by a sufficiently small positive constant. Finiteness of the cube preserves all strict signs and turns zeros positive. Call the shifted polynomial $q$. Multiply its sign by the parity character, giving $h$. Since parity changes along every edge, sensitive directed edges are exactly those on which $h$ agrees. Write $S$ for this set and $N=2^n$.

## Putting the two estimates on one scale

Multiply the Walsh spaces of degree at most $k$ by $\sqrt{|q|}$ and take successive orthogonal differences. Their projections $P_k$ have ranks $\binom nk$. Let $M=\sum_k(k-n/2)P_k$, let $H$ multiply by $h$, and put $T=\|MH+HM\|_{\rm HS}^2$.

Coordinate multiplication moves at most one layer. The resulting commutator bounds control the Hamming-distance-weighted sum of $a_{xy}=|M_{xy}|^2$ by the total mass $nN/4$. Conjugating by the unitary with phase $i^k$ on layer $k$ also gives $a_{xy}\le1/4$ off the diagonal. Thus the edge deficits $1/4-a_{xy}$ are nonnegative. Counting distances zero, one and at least two bounds their sum by twice the diagonal mass. Restricting to $S$, the diagonal and the selected edges both contribute $4a_{xy}$ to $T$. This gives $|S|\le2T$.

## The degree bound enters through a coupling

In a pairing of layers $r,s$, the two weights and $h$ combine into parity times $q$. Walsh orthogonality forces the block to vanish for $r+s<n-d$. The squared block norms divided by $N$ give a probability distribution with binomial marginals. Set $U=s$ and $V=n-r$. These have the same distribution, $V-U\le d$, and $T/N=\mathbb E[(U-V)^2]$.

For $m=n/2$ use $\Phi(t)=(t-m)|t-m|/2$. The difference $Z=\Phi(V)-\Phi(U)$ has mean zero and $(U-V)^2\le4|Z|$. Only the positive part needs the one-sided bound. It is at most $d(|U-m|+|V-m|)/2$. Each mean absolute deviation is at most $\sqrt n/2$. Hence $T/N\le4d\sqrt n$. Combining this with the edge count gives the claimed factor eight.

## Formal statement

[`OAI.LeanBlast.GotsmanLinial.gotsmanLinialStatement`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/Main.lean#L123-L125) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/GotsmanLinial.json)

```lean
theorem gotsmanLinialStatement : GotsmanLinialStatement
```

The following definitions give the scope of the statement.

```lean
def GotsmanLinialStatement : Prop :=
  ∀ (n d : ℕ), 1 ≤ n → 1 ≤ d → d ≤ n →
    ∀ p : MvPolynomial (Fin n) ℝ,
      IsMultilinear p → p.totalDegree ≤ d →
        averageSensitivity (polynomialThreshold p) ≤ 8 * (d : ℝ) * Real.sqrt (n : ℝ)
```

<details>
<summary>Follow all 22 project modules in dependency order</summary>

1. [`OAI.Combinatorics.GotsmanLinial.Model`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/Model.lean)
2. [`OAI.Combinatorics.GotsmanLinial.Statement`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/Statement.lean)
3. [`OAI.Combinatorics.GotsmanLinial.BinomialMoments`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/BinomialMoments.lean)
4. [`OAI.Combinatorics.GotsmanLinial.ScalarIncrements`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/ScalarIncrements.lean)
5. [`OAI.Combinatorics.GotsmanLinial.FiniteCoupling`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/FiniteCoupling.lean)
6. [`OAI.Combinatorics.GotsmanLinial.HilbertSchmidt`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/HilbertSchmidt.lean)
7. [`OAI.Combinatorics.GotsmanLinial.ProjectionBlocks`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/ProjectionBlocks.lean)
8. [`OAI.Combinatorics.GotsmanLinial.BlockCoupling`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/BlockCoupling.lean)
9. [`OAI.Combinatorics.GotsmanLinial.Commutator`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/Commutator.lean)
10. [`OAI.Combinatorics.GotsmanLinial.CoordinateMultipliers`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/CoordinateMultipliers.lean)
11. [`OAI.Combinatorics.GotsmanLinial.CubeOperators`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/CubeOperators.lean)
12. [`OAI.Combinatorics.GotsmanLinial.Walsh`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/Walsh.lean)
13. [`OAI.Combinatorics.GotsmanLinial.PolynomialDegree`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/PolynomialDegree.lean)
14. [`OAI.Combinatorics.GotsmanLinial.SignParity`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/SignParity.lean)
15. [`OAI.Combinatorics.GotsmanLinial.EdgeRecovery`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/EdgeRecovery.lean)
16. [`OAI.Combinatorics.GotsmanLinial.ProjectionTrace`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/ProjectionTrace.lean)
17. [`OAI.Combinatorics.GotsmanLinial.WalshDimensions`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/WalshDimensions.lean)
18. [`OAI.Combinatorics.GotsmanLinial.WeightedGrading`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/WeightedGrading.lean)
19. [`OAI.Combinatorics.GotsmanLinial.CoordinateDegree`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/CoordinateDegree.lean)
20. [`OAI.Combinatorics.GotsmanLinial.GradingShift`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/GradingShift.lean)
21. [`OAI.Combinatorics.GotsmanLinial.BlockVanishing`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/BlockVanishing.lean)
22. [`OAI.Combinatorics.GotsmanLinial.Main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/GotsmanLinial/Main.lean)

</details>
