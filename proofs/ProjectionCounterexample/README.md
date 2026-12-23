# Two ten-dimensional simplices beat one twenty-dimensional simplex

[All guides](../../README.md) · [Original Lean file](Counterexample.lean#L96-L99) · [Mermaid graph](narrative.mmd)

Imagine shining parallel rays through a solid and measuring the area of its shadow. Turn the light and the area changes. One way to combine all those measurements is to build a second solid, the **projection body**. Each shadow controls how far that body can extend in one direction.

In twenty dimensions, does the standard simplex give the largest projection body after adjusting for the original volume? A product of two ten-dimensional simplices gives a strictly larger ratio.

```mermaid
flowchart TD
    A["Two candidate bodies"]
    B["Simplex slice volumes"]
    C["Visible facets"]
    D["Facet coordinates"]
    E["Negligible overlaps"]
    F["Projected area factors"]
    G["Directional shadow volumes"]
    H["Cube and diagonal segment"]
    I["Projection body identities"]
    J["Volume by shearing"]
    K["Exact ratio comparison"]
    L["Failure of the universal bound"]
    A -->|sets the domains| B
    A -->|supplies inequalities| C
    A -->|determines facet types| D
    C -->|locates overlaps| E
    D -->|gives transverse equations| E
    D -->|supplies linear maps| F
    B -->|gives parameter volumes| G
    C -->|covers the shadow| G
    E -->|permits addition| G
    F -->|weights each facet| G
    G -->|gives directional bounds| I
    H -->|realizes the bounds| I
    H -->|supplies the shape| J
    B -->|gives original volumes| K
    I -->|identifies both shapes| K
    J -->|gives their volumes| K
    A -->|verifies the witness| L
    K -->|gives strict excess| L
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class L result
```

## What the ratio measures

For a unit vector $u$, write $q_u x=x-(u\cdot x)u$. The shadow volume $B_P(u)$ is the normalized Euclidean Hausdorff measure of dimension $d-1$ of $q_uP$. With $V$ denoting Lebesgue volume, set

$$
\Pi P=\{x: u\cdot x\le B_P(u)\text{ for every unit }u\},
\qquad R(P)=\frac{V(\Pi P)}{V(P)^{d-1}}.
$$

The standard simplex $T_d$ is the convex hull of the origin and the coordinate unit vectors. It is compact and convex, and its vertices affinely span the space, so its interior is nonempty. These properties pass to $K=T_{10}\times T_{10}$ in the first and last ten coordinates. Thus $K$ qualifies as a convex body.

The vertex weights $1-\sum x_i,x_1,\ldots,x_d$ describe $T_d$ by $x_i\ge0$ and $\sum x_i\le1$. Replace the upper bound by $r\ge0$. Starting with volume one in dimension zero, slice at first coordinate $t$. The remaining coordinates sum to at most $r-t$ on $[0,r]$, with empty slices outside. Integrating gives

$$
V_{n+1}(r)=\int_0^r\frac{(r-t)^n}{n!}\,dt=\frac{r^{n+1}}{(n+1)!}.
$$

Consequently $V(T_d)=1/d!$ and $V(K)=1/(10!)^2$.

## Which facets contribute to a shadow?

Write each block's constraints as $a_i(x)\le b_i$, using negative coordinates and the coordinate sum. For fixed unit $u$, the slopes $s_i=a_i(u)$ sum to zero in each block. Some slope is positive, since otherwise every coordinate of $u$ would be nonnegative with each block sum nonpositive.

From $y$ in the body, travel in direction $u$ for distance

$$
t=\min_{s_i>0}\frac{b_i-a_i(y)}{s_i}.
$$

All constraints still hold and a positive-slope facet is reached. The projected point stays fixed, so these visible facets cover the shadow. Two visible points with the same projection differ by $\lambda u$. Their active constraints force $\lambda\le0$ and $\lambda\ge0$, so the points coincide.

Parametrize a facet by inserting zero or completing the block sum to one. Deleting that coordinate reverses the construction. The parameter domains are $T_{19}$ for the simplex and $T_9\times T_{10}$ or $T_{10}\times T_9$ for the product. Their volumes are respectively $\alpha=1/19!$ and $\beta=1/(9!\,10!)$.

Each other facet equation remains nonconstant in these parameters, even across blocks. An overlap therefore comes from a proper affine hyperplane of zero volume. For any parameter set $D$, the projected area of $p+LD$ equals $J(q_uL)V(D)$, where $J$ is the linear area factor. Thus overlaps have zero area and the compact facet shadows can be added.

## Why the area factor is the absolute slope

Write a facet map as $p+Lz$, with $Lz=I_kz-(a\cdot z)e_k$. Here $I_k$ inserts zero, and $a=0$ for a coordinate facet. On a sum facet, $a$ has ones in the remaining positions of that block and zeros elsewhere. The normal is $w=I_ka+e_k$. The squared area factor is

$$
J(L)^2=\det(I+aa^\top)=1+\|a\|^2=\|w\|^2.
$$

Put $n=w/\|w\|$. For an orthonormal basis $f_j$ of $n^\perp$, set $v_j=u\cdot f_j$. The projected Gram matrix $I-vv^\top$ has determinant $1-\|v\|^2=(n\cdot u)^2$. The parameter space and $n^\perp$ both have dimension nineteen, so the factors multiply to give $J(q_uL)=|w\cdot u|=|s_i|$.

Each facet thus contributes its parameter volume times its slope when visible. Positive slopes sum to half the sum of absolute slopes. With $h(z)=(\sum |z_i|+|\sum z_i|)/2$ and $u=(u',u'')$ this gives

$$
B_{T_{20}}(u)=\alpha h(u),\qquad B_K(u)=\beta(h(u')+h(u'')).
$$

## Recovering the bodies and comparing volumes

Homogeneity extends the halfspace bounds to all directions, including zero. For $Q=[0,1]^d$, let $Z_d=Q+[0,1]\mathbf1-\mathbf1$. Maximizing $z\cdot(q+t\mathbf1-\mathbf1)$ by choosing each variable's endpoint according to its coefficient gives $h(z)$. Conversely, testing the bounds with $\pm e_i$ and $\pm(e_i-e_j)$ gives $|x_i|,|x_i-x_j|\le1$. Taking $t=\max(0,\max_i x_i)$ puts $x+(1-t)\mathbf1$ in $Q$.

These coordinate bounds make $Z_d$ compact and convex, and it contains the open cube $(-1/2,1/2)^d$. Adding the bounds for two blocks, then testing directions supported in just one block for the converse, yields $\Pi T_{20}=\alpha Z_{20}$ and $\Pi K=(\beta Z_{10})\times(\beta Z_{10})$.

Outside $Q$, group points of $Z_d+\mathbf1$ by a maximal coordinate $x_i$. Each piece, including its boundary, satisfies $1\le x_i\le2$ and $x_i-1\le x_j\le x_i$. It is the image of $Q$ under $x_i=1+y_i$, $x_j=y_j+y_i$ for $j\ne i$. The shear has determinant one and translation preserves volume. Overlaps lie on $x_i=1$ or $x_i=x_j$, so $V(Z_d)=d+1$.

Scaling and multiplying block volumes gives $V(\Pi T_{20})=21\alpha^{20}$ and $V(\Pi K)=11^2\beta^{20}$. Dividing by the nineteenth powers of the original volumes gives

$$
R(T_{20})=\frac{21\cdot20^{20}}{20!},\qquad
R(K)=\left(\frac{11\cdot10^{10}}{10!}\right)^2.
$$

Their quotient $R(K)/R(T_{20})=22355476/22020096$ exceeds one. Since $R(T_{20})>0$, the convex body $K$ disproves the proposed upper bound for all convex bodies in twenty dimensions.

## Formal statement

[`OAI.ProjectionCounterexample.universal_simplex_upper_bound_false`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/Counterexample.lean#L96-L99) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/ProjectionCounterexample.json)

```lean
theorem universal_simplex_upper_bound_false :
    ¬ (∀ P : Set (E 20), IsConvexBody P → ratio P ≤ ratio (simplex 20))
```

<details>
<summary>Follow all 41 project modules in dependency order</summary>

1. [`OAI.Geometry.ProjectionBody.GeometryDefinitions`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/GeometryDefinitions.lean)
2. [`OAI.Geometry.ProjectionBody.ConvexGeometry`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/ConvexGeometry.lean)
3. [`OAI.Geometry.ProjectionBody.FacetCover`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/FacetCover.lean)
4. [`OAI.Geometry.ProjectionBody.SimplexFacets`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/SimplexFacets.lean)
5. [`OAI.Geometry.ProjectionBody.ProductFacets`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/ProductFacets.lean)
6. [`OAI.Geometry.ProjectionBody.FacetCoordinates`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/FacetCoordinates.lean)
7. [`OAI.Geometry.ProjectionBody.GraphChart`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/GraphChart.lean)
8. [`OAI.Geometry.ProjectionBody.SimplexFacetCharts`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/SimplexFacetCharts.lean)
9. [`OAI.Geometry.Zonotope.Decomposition`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/Zonotope/Decomposition.lean)
10. [`OAI.Geometry.Zonotope.Support`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/Zonotope/Support.lean)
11. [`OAI.Geometry.Zonotope.Halfspaces`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/Zonotope/Halfspaces.lean)
12. [`OAI.Geometry.Zonotope.Scaling`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/Zonotope/Scaling.lean)
13. [`OAI.Geometry.Zonotope.Body`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/Zonotope/Body.lean)
14. [`OAI.Geometry.Zonotope.Euclidean`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/Zonotope/Euclidean.lean)
15. [`OAI.Geometry.Zonotope.Product`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/Zonotope/Product.lean)
16. [`OAI.Geometry.ProjectionBody.ProductFacetCharts`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/ProductFacetCharts.lean)
17. [`OAI.Geometry.ProjectionBody.ProductFacetIndices`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/ProductFacetIndices.lean)
18. [`OAI.Geometry.ProjectionBody.ProductFacetGraphs`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/ProductFacetGraphs.lean)
19. [`OAI.Geometry.ProjectionBody.GraphJacobian`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/GraphJacobian.lean)
20. [`OAI.Geometry.ProjectionBody.HyperplaneJacobian`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/HyperplaneJacobian.lean)
21. [`OAI.Geometry.ProjectionBody.Definitions`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/Definitions.lean)
22. [`OAI.Geometry.ProjectionBody.GraphProjection`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/GraphProjection.lean)
23. [`OAI.Geometry.ProjectionBody.ProductFacetProjection`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/ProductFacetProjection.lean)
24. [`OAI.Geometry.ProjectionBody.SimplexVolume`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/SimplexVolume.lean)
25. [`OAI.Geometry.ProjectionBody.NullHyperplane`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/NullHyperplane.lean)
26. [`OAI.Geometry.ProjectionBody.AffineChartMeasure`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/AffineChartMeasure.lean)
27. [`OAI.Geometry.ProjectionBody.FacetMeasure`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/FacetMeasure.lean)
28. [`OAI.Geometry.ProjectionBody.Arithmetic`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/Arithmetic.lean)
29. [`OAI.Geometry.ProjectionBody.BrightnessSum`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/BrightnessSum.lean)
30. [`OAI.Geometry.ProjectionBody.ProjectionKernel`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/ProjectionKernel.lean)
31. [`OAI.Geometry.ProjectionBody.SimplexBrightness`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/SimplexBrightness.lean)
32. [`OAI.Geometry.ProjectionBody.ProductVolumes`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/ProductVolumes.lean)
33. [`OAI.Geometry.ProjectionBody.ProductBrightness`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/ProductBrightness.lean)
34. [`OAI.Geometry.ProjectionBody.UnitSupport`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/UnitSupport.lean)
35. [`OAI.Geometry.ProjectionBody.ZonotopeBridge`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/ZonotopeBridge.lean)
36. [`OAI.Geometry.ProjectionBody.ProductZonotopeBridge`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/ProductZonotopeBridge.lean)
37. [`OAI.Geometry.Zonotope.Determinant`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/Zonotope/Determinant.lean)
38. [`OAI.Geometry.Zonotope.Shear`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/Zonotope/Shear.lean)
39. [`OAI.Geometry.Zonotope.Volume`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/Zonotope/Volume.lean)
40. [`OAI.Geometry.Zonotope.EuclideanVolume`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/Zonotope/EuclideanVolume.lean)
41. [`OAI.Geometry.ProjectionBody.Counterexample`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Geometry/ProjectionBody/Counterexample.lean)

</details>
