# One compact doubling set that defeats every finite-dimensional target

[All guides](../../README.md) · [Original Lean file](CompactBanach.lean#L20-L24) · [Mermaid graph](narrative.mmd)

Build a finite obstruction for every dimension and distortion budget. Place shrinking copies of all of them in a given Banach space. Only after fixing the compact set does the proof learn which obstruction it needs.

```mermaid
flowchart TD
    A["Colored strips at arbitrarily fine scales"]
    B["Sheets in Hilbert space"]
    C["Uniform covering estimate"]
    D["A proposed Euclidean embedding"]
    E["Two derivative bounds on the same sheets"]
    F["One low-energy periodic block"]
    G["Too many separated points in a compact ball"]
    H["Finite witnesses for every budget"]
    I["Uniform placement in a Banach space"]
    J["One compact doubling union"]
    K["No finite-dimensional target works"]
    A -->|specify allowed coordinates| B
    B -->|encode the relevant scale| C
    B -->|differentiate locally| E
    D -->|normalize distances| E
    E -->|control both directions| F
    F -->|compare colors at crossings| G
    G -->|use compactness of a product| H
    H -->|use only finitely many coordinates| I
    C -->|cover the preimages| J
    I -->|shrink and separate clusters| J
    H -->|select the forbidden budget| K
    J -->|restrict a proposed embedding| K
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,D given
    class K result
```

## Two requirements on one set

There is a single natural number $\Lambda$ such that every infinite-dimensional real Banach space $B$ contains a compact set $K$ with two properties. Each relative open ball of radius $s>0$ can be covered by at most $\Lambda$ relative balls of radius $s/2$ centered in $K$. For every finite-dimensional real normed space $E$ there is no map $f:K\to E$ with $a d(x,y)\le d(fx,fy)\le Da d(x,y)$ for all pairs, any scale $a>0$ and finite distortion $D\ge1$.

## A source whose geometry repeats

Work first in real $\ell^2$. At scale $r_j=1000^{-j-1}$ allocate positive integers $N,W$ so that every pair occurs arbitrarily far out, using an extra repetition index in a pairing of naturals. Color open horizontal strips of width $r_j$ and vertical strips of width $Wr_j$ periodically with $N$ colors. A point in the plane may keep zero displacement at that level or move by $r_j$ in a coordinate unique to its level and one color allowed by either strip. Only finitely many levels move. Each fixed label sequence defines a sheet over an open planar domain. Take their union $S$.

In a ball of radius $s$, labels at scales at least $s$ are fixed. At most one scale lies in $(s/64,s]$. At that scale each strip number is within 65 of the central one, giving at most 300 choices including zero. Divide each base interval into 16 bins. Points of the same code have squared distance at most $2(s/8)^2+4(s/64)^2<(s/2)^2$, using the geometric tail and two coordinates per differing level. Choosing an actual center from each occupied code gives $16^2\cdot300=76800$ centers.

## Why finitely many dimensions cannot hold the colors

Suppose $S$ embeds into a finite-dimensional real inner product space. Divide out the scale to make the map noncontracting and $D$-Lipschitz. On each sheet take differentiability points at which the two derivative columns also have vanishing local mean square oscillation. Rademacher's theorem and differentiation of bounded fields give these almost everywhere.

Take the compact closure of all pairs $(a,b)$ of squared column norms. Maximize $a$ to obtain $P$, then maximize $b$ on that fiber to obtain $Q$. On the compact part where $b\ge Q+\varepsilon$, the first coordinate must stay a positive distance below $P$. Boundedness of $b$ thus yields a finite $C$ with
$$
a\le P,\qquad b\le Q+\varepsilon+C(P-a).
$$
This gap allows one choice of sheet to control both columns.

Choose a good point with derivative columns $u,v$ and squared norms within $t$ of the two extreme values. In a small square the mean square errors are below $t^2/4$. Choose an unused fine layer with the desired $N,W$. Crop to whole periods, retaining at least half of each side and a quarter of the area. The errors remain at most $t^2$.

Extend the maps coordinatewise. Write $F$ for the original and $G_i$ for the sheet with color $i$ added. Where allowed, $h_i=G_i-F$ has norm at most $Dr$ with $r=r_j$. Select the horizontal derivative $H$ by horizontal color and the two columns $X,Y$ by vertical color. Absolute continuity on almost every axis line turns integrals into endpoint differences. For $H,Y$ each line keeps its color. For $X$ the color changes across vertical strips. Extend the offset bound to the two ends of each open strip by continuity before integrating over its width $Wr$. This gives
$$
\|\bar H-u\|,\|\bar Y-v\|\le(2D+1)t,\qquad\|\bar X-u\|\le2D/W+t.
$$
Expand mean squared differences. The upper bound $P$ controls $H$. Nonnegative variance and the mean of $X$ give $P-\overline{\|X\|^2}\le t+4D(2D/W+t)$. Since $X,Y$ come from the same sheet, the affine estimate now controls $Y$. The average of
$$
W^2\|H-F_x\|^2+\|Y-F_y\|^2
$$
is at most $2\varepsilon+16CD^2/W+O_{D,C,W}(t)$. Choose $\varepsilon$ small, then $W$ large, then $t$ small. Some full period block has mean $m<1/(64N^3)$.

Each color occupies $1/N$ of the block in each direction. Choose one line per colored strip with mean at most $Nm$ by Fubini. The horizontal weight $W^2$ offsets the longer line of length $NWr$. Integrating in either direction bounds oscillation of each $h_i$ on its lines by $r/8$. At a crossing of distinct colors the two offsets are at least $\sqrt2r$ apart by orthogonality and noncontraction. Moving each back to its own same-color crossing costs at most $r/4$ together. Divide by $r$. We have $N$ points in the closed $D$-ball with mutual distances at least one. Compactness rules this out for arbitrary $N$.

## Getting all the obstructions into the host

Fix a dimension $k$ and budget $n+1$. If every finite subset embedded, fix an origin $o\in S$. Use the product of Euclidean closed balls of radii $(n+1)d(o,x)$ over $x\in S$. The normalized pairwise constraints are closed. Every finite list is feasible by embedding its points together with $o$, translating the origin to zero and filling the other coordinates with zero. Compactness would embed all of $S$. Thus there is a finite witness $X_j$ for every index $j$ pairing $k,n$.

For its finitely many coordinates choose vectors in the closed unit ball of a subspace of $B$ maximizing the absolute determinant. Replacing one column shows each coordinate functional has norm at most one. Replace the witness axes by these vectors. Each differing level has a coordinate difference exactly equal in magnitude to that scale. Both the old and new distances therefore bound every relevant scale and both base-coordinate differences. The triangle inequality and geometric tail bound either distance by six times the other. This gives distortion at most 36 independent of witness size.

Shrink and translate each image into a cluster within $s_j/100$ of $s_j v$, where $s_j=2^{-j-1}$ and $v$ is a fixed unit vector. Add zero. The tail tends to zero and every cluster is finite, so the union $K$ is compact.

## A uniform cover and a final choice

Pull a cluster ball back to $S$ and halve its radius eight times. Choose a representative from each nonempty intersection with the preimage. Because $36\cdot2/256<1/2$, mapping back produces a half-radius cover of size at most $L=76800^8$.

For a radius-$s$ ball, a single half-radius ball at zero handles $s_j\le s/4$. Of the other intersected clusters there are at most five. Indeed if $i$ is the earliest and $j>i$ another, their points are at least $97s_i/200$ apart but less than $2s$ apart. Beyond four further indices the scale has dropped below $s/4$. Cover each remaining intersection from one of its points at radius $2s$ and halve twice. Thus $\Lambda=1+5L^2$ works for every host.

Only now suppose $K$ embeds into a finite-dimensional normed space. Composing with a linear isomorphism to Euclidean space of dimension $k$ gives some finite distortion $A$. Choose $n>36A$ and the corresponding already placed cluster. The scales multiply to a positive number and total distortion is at most $36A\le n+1$. This contradicts the defining property of that witness.

## Formal statement

[`OAI.CompactBanach.main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/CompactBanach.lean#L20-L24) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/CompactBanach.json)

```lean
theorem main : ∃ Λ : ℕ, ∀ (B : Type u) [NormedAddCommGroup B] [NormedSpace ℝ B]
    [CompleteSpace B], ¬ FiniteDimensional ℝ B →
    ∃ K : Set B, IsCompact K ∧ DoublingAtMost K Λ ∧
      ∀ (E : Type v) [NormedAddCommGroup E] [NormedSpace ℝ E]
        [FiniteDimensional ℝ E], ¬ AdmitsBiLipschitzEmbedding K E
```

<details>
<summary>Follow all 28 project modules in dependency order</summary>

1. [`OAI.Geometry.DoublingHilbert.CompactModel`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/CompactModel.lean)
2. [`OAI.Geometry.DoublingHilbert.FiniteCompactness`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/FiniteCompactness.lean)
3. [`OAI.Geometry.DoublingHilbert.Model`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Model.lean)
4. [`OAI.Geometry.DoublingHilbert.Construction`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Construction.lean)
5. [`OAI.Geometry.DoublingHilbert.Derivatives`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Derivatives.lean)
6. [`OAI.Geometry.DoublingHilbert.Integration`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Integration.lean)
7. [`OAI.Geometry.DoublingHilbert.Rectangles`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Rectangles.lean)
8. [`OAI.Geometry.DoublingHilbert.Grids`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Grids.lean)
9. [`OAI.Geometry.DoublingHilbert.SelectedSheets`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/SelectedSheets.lean)
10. [`OAI.Geometry.DoublingHilbert.Extremal`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Extremal.lean)
11. [`OAI.Geometry.DoublingHilbert.Energy`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Energy.lean)
12. [`OAI.Geometry.DoublingHilbert.Crossings`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Crossings.lean)
13. [`OAI.Geometry.DoublingHilbert.Doubling`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Doubling.lean)
14. [`OAI.Geometry.DoublingHilbert.Main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Main.lean)
15. [`OAI.Geometry.DoublingHilbert.FiniteWitness`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/FiniteWitness.lean)
16. [`OAI.Geometry.DoublingHilbert.Auerbach`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/Auerbach.lean)
17. [`OAI.Geometry.DoublingHilbert.SparseCoordinates`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/SparseCoordinates.lean)
18. [`OAI.Geometry.DoublingHilbert.CoordinateSupport`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/CoordinateSupport.lean)
19. [`OAI.Geometry.DoublingHilbert.CoordinateMap`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/CoordinateMap.lean)
20. [`OAI.Geometry.DoublingHilbert.FinitePlacement`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/FinitePlacement.lean)
21. [`OAI.Geometry.DoublingHilbert.IntrinsicCovers`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/IntrinsicCovers.lean)
22. [`OAI.Geometry.DoublingHilbert.CoverTransfer`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/CoverTransfer.lean)
23. [`OAI.Geometry.DoublingHilbert.ClusterPlacement`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/ClusterPlacement.lean)
24. [`OAI.Geometry.DoublingHilbert.CompactUnion`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/CompactUnion.lean)
25. [`OAI.Geometry.DoublingHilbert.ClusterScales`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/ClusterScales.lean)
26. [`OAI.Geometry.DoublingHilbert.ClusterCover`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/ClusterCover.lean)
27. [`OAI.Geometry.DoublingHilbert.FiniteTargets`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/FiniteTargets.lean)
28. [`OAI.Geometry.DoublingHilbert.CompactBanach`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/DoublingHilbert/CompactBanach.lean)

</details>
