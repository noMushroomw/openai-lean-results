# Two kinds of convexity in the dual of a forest space

[All guides](../../README.md) · [Original Lean file](Main.lean#L16-L27) · [Mermaid graph](narrative.mmd)

From a point on the unit sphere, take equal steps in opposite directions. Here finitely many linear constraints on the direction force the average distance from the origin to increase. No equivalent norm guarantees uniform gains on both sides.

```mermaid
flowchart TD
    A["Forest segment norm"]
    B["Full continuous dual"]
    C["Reflexive tree components"]
    D["Reflexive forest completion"]
    E["Coordinate density and projections"]
    F["Unit paths with weakly null increments"]
    G["Failure of asymptotic uniform convexity"]
    H["Shared correction at the boundary"]
    I["Signed average estimate"]
    J["Average modulus bound"]
    K["Separated midpoints"]
    L["Diamond graph distances"]
    M["Distortion bound"]
    N["Full dual theorem"]
    A -->|defines| B
    A -->|bounds segment lengths| C
    A -->|splits tests| D
    C -->|supplies reflexivity| D
    B -->|supplies coordinates| E
    D -->|represents functionals| E
    B -->|gives path vectors| F
    F -->|forces repeated gains| G
    A -->|controls disjoint segments| H
    H -->|cancels in pairs| I
    B -->|supplies dual tests| I
    E -->|approximates unit vectors| J
    I -->|bounds averages| J
    E -->|isolates a tail| K
    I -->|controls separation| K
    K -->|bounds parent edges| M
    L -->|fixes the scale| M
    B -->|gives infinite dimension| N
    D -->|gives dual reflexivity| N
    E -->|gives separability| N
    G -->|rules out renorming| N
    J -->|gives the modulus| N
    M -->|bounds distortion| N
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class N result
```

## A norm built from paths

For each integer $h\ge1$, order all strings of natural numbers of length at most $h$ by prefix, keeping different trees separate. A segment is a finite order-convex chain. For finitely supported real vectors on this forest set
$$
u(S)=\sum_{v\in S}u_v,\qquad
\rho(u)^2=\sup_{(S_i)}\sum_i u(S_i)^2
$$
over finite families of disjoint segments. Singleton tests and disjointness give $\|u\|_2\le\rho(u)\le\|u\|_1$. Each test obeys the Euclidean triangle inequality. Complete this normed space to $J$ and take its full continuous dual $E=J^*$.

On tree $h$, Cauchy–Schwarz gives $\rho_h(u)\le\sqrt{h+1}\|u\|_2$, since segments have at most $h+1$ points. Each completion $J_h$ is therefore isomorphic to a Hilbert space. Segments stay within trees. Combining tests attaining at least half the supremum of squared sums in each active tree gives
$$
\rho(u)^2\le\sum_h\rho_h(u_h)^2\le2\rho(u)^2.
$$
Tree restriction extends onto the $\ell^2$ sum of the $J_h$ by density of finite vectors and closedness of the range. Applying $\ell^2$ duality twice gives the sum of the component biduals. Hence $J$ and $E$ are reflexive.

Biorthogonality of unit vectors $e_v$ and coordinates $e_v^*$ makes $E$ infinite dimensional. Cutting at a finite ancestor-closed set preserves disjoint segments on each side. Both truncations are contractions, and finite heads approximate every vector of $J$. By reflexivity every functional on $E$ annihilating the coordinates evaluates at a vector with zero finite heads, hence vanishes. Hahn–Banach gives dense coordinate span, hence separability. Consequently the adjoint head projections $P$ approximate every $x\in E$ in norm, with $Q=I-P$ also contractive.

## Why one direction can fail

For $t>0$ and any norm $N$ satisfying $\alpha\|\cdot\|\le N\le\beta\|\cdot\|$ with $0<\alpha\le\beta$, form
$$
\inf_{N(x)=1}\sup_F\inf_{y\in F,\ N(y)=1}G(x,y),
$$
where $F$ ranges over closed finite-codimensional subspaces. The one-sided modulus uses $G=N(x+ty)-1$. Asymptotic uniform convexity requires positivity for every $t>0$.

Each ancestral sum $p_v=\sum_{w\le v}e_w^*$ has norm one by a single segment test and evaluation at $e_v$. Child increments are distinct unit coordinates. They converge weakly to zero because singleton tests bound the norm of their finite combinations by the coefficient $\ell^2$ norm, making every functional's values square summable.

Suppose the modulus at $t_0=\alpha/(2\beta)$ were $2\gamma>0$. At $u=p_v$, normalization and convexity give some $F$ with
$$
N(u+w)\ge(1+\gamma)N(u)
\quad(w\in F,\ N(w)\ge t_0N(u)).
$$
In the finite-dimensional quotient the increments tend to zero. Approximate one by $w\in F$ within $\min(\alpha/2,\gamma\alpha/2)$ in $N$. Then $N(w)\ge\alpha/2\ge t_0N(u)$, so the child gains at least $\gamma\alpha/2$. Height $h>2\beta/(\gamma\alpha)$ contradicts the bound $\beta$. Every equivalent norm fails.

## One correction for both signs

Take finitely supported tests $f,q$ of norm at most one on opposite sides of an ancestor-closed head, with $f$ inside. Work in their finite ancestral closure. Each crossing segment meets a unique minimal outside vertex $g$. Put $m_g=\max_{w\ge g}|q([g,w])|$. Maximizing segments are disjoint, so $\sum_gm_g^2\le1$.

For $s>0$ choose the shortest suffix before $g$ whose $f$ sum $r$ satisfies $|r|\ge2sm_g$, using the empty suffix if necessary. Put $c_g=\pm m_g$ opposite to $r$, choosing either sign at zero, and set $c$ zero elsewhere. For crossing $S$ write $A=f(S)$ and $B=(c\pm q)(S)$. Thus $rB\le0$ and $|B|\le2m_g$. Heads with $|A|\le2sm_g$ cost at most $8s^2m_g^2$ in the cross term. Otherwise, if $AB>0$, the head contains the suffix and
$$
2sAB\le2|A||r|\le(A-r)^2+r^2-A^2.
$$
Splitting these heads preserves disjointness. Head squares sum to at most one and $\rho(c\pm q)\le2$, giving $\rho(f+s(c\pm q))^2\le1+12s^2$.

Pairing with $a\pm b$ for $a=Pa,b=Qb$ and adding cancels the correction. Approximating both dual norms and optimizing at $s=\|b\|/(12\|a\|)$ gives
$$
\frac{\|a+b\|+\|a-b\|}{2}
\ge\frac{\|a\|+s\|b\|}{\sqrt{1+12s^2}}
=\sqrt{\|a\|^2+\|b\|^2/12}
$$
for nonzero inputs. Zero cases follow directly. Approximate unit $x$ by $Px$ and take $b=ty$ for unit $y\in\ker P$. This kernel has finite codimension. Letting the error vanish with $N=\|\cdot\|$ and $G=(\|x+ty\|+\|x-ty\|)/2-1$ gives an average modulus of at least $\sqrt{1+t^2/12}-1$.

## The cost of repeated diamonds

If $\|x\pm y_j\|\le R$ for infinitely many pairwise $\varepsilon$-separated vectors, take $Px$ close to $x$. Finite-dimensional compactness gives arbitrarily close $Py_i,Py_j$ with $i\ne j$. Then $z=(y_i-y_j)/2$ satisfies $\|z\|\ge\varepsilon/2$ and $\|x\pm z\|\le R$. Applying the estimate to $Px,Qz$ with both errors tending to zero gives $\|x\|^2+\varepsilon^2/48\le R^2$.

From one edge, repeatedly replace each edge by countably many two-edge paths with distinct midpoints. Lifting shortest paths at most doubles old distances. Twice the old distance from a fixed vertex, interpolated at midpoints, changes by at most one per edge and proves the reverse. Sibling midpoints share a neighbor and are nonadjacent, hence have distance two.

For graph distance $d$, suppose a map into $E$ satisfies $s d(u,v)\le\|f(u)-f(v)\|\le Cs d(u,v)$ for all pairs with fixed $s>0$. Rescale to $f/s$. After $n$ rounds each original edge with endpoint images $a,b$ satisfies
$$
(\|b-a\|/2^n)^2+n/12\le C^2.
$$
Start at $n=0$. For $n+1$ rounds set $\ell=2^n$. Induction bounds both child image lengths by $\ell\sqrt{C^2-n/12}$. Noncontraction separates midpoint images $w_j$ by at least $2\ell$. Substitute $x=(b-a)/(2\ell)$ and $y_j=(w_j-(a+b)/2)/\ell$ into the separation bound to gain $1/12$. At level $k$ the endpoint images are at least $2^k$ apart, so $C\ge\sqrt{1+k/12}$.

## Formal statement

[`OAI.ForestSpace.main_theorem`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Main.lean#L16-L27) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/ForestSpace.json)

```lean
theorem main_theorem :
    (¬FiniteDimensional ℝ (FullDual Vertex)) ∧
    TopologicalSpace.SeparableSpace (FullDual Vertex) ∧
    Reflexive (FullDual Vertex) ∧
    (∀ (α β : ℝ) (R : EquivalentNorm (FullDual Vertex) α β), ¬IsAUC R.N) ∧
    (∀ t : ℝ, 0 < t →
      Real.sqrt (1+t^2/12)-1 ≤ averageModulus (FullDual Vertex) norm t) ∧
    (∀ (k : ℕ) (f : (Diamond.diamond k).V → FullDual Vertex) (C : ℝ),
      Diamond.EmbeddingBound k f C → Real.sqrt (1+(k:ℝ)/12) ≤ C)
```

<details>
<summary>Follow all 20 project modules in dependency order</summary>

1. [`OAI.Analysis.ForestSpace.Moduli`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Moduli.lean)
2. [`OAI.Analysis.ForestSpace.Segments`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Segments.lean)
3. [`OAI.Analysis.ForestSpace.FiniteGeometry`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/FiniteGeometry.lean)
4. [`OAI.Analysis.ForestSpace.Paired`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Paired.lean)
5. [`OAI.Analysis.ForestSpace.Norm`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Norm.lean)
6. [`OAI.Analysis.ForestSpace.Completion`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Completion.lean)
7. [`OAI.Analysis.ForestSpace.Polar`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Polar.lean)
8. [`OAI.Analysis.ForestSpace.Projections`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Projections.lean)
9. [`OAI.Analysis.ForestSpace.ModulusProofs`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/ModulusProofs.lean)
10. [`OAI.Analysis.ForestSpace.Renorming`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Renorming.lean)
11. [`OAI.Analysis.ForestSpace.Coordinates`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Coordinates.lean)
12. [`OAI.Analysis.ForestSpace.Trees`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Trees.lean)
13. [`OAI.Analysis.ForestSpace.Reflexivity`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Reflexivity.lean)
14. [`OAI.Analysis.ForestSpace.Components`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Components.lean)
15. [`OAI.Analysis.ForestSpace.FullDual`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/FullDual.lean)
16. [`OAI.Analysis.ForestSpace.Lens`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Lens.lean)
17. [`OAI.Analysis.ForestSpace.Diamonds`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Diamonds.lean)
18. [`OAI.Analysis.ForestSpace.Distortion`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Distortion.lean)
19. [`OAI.Analysis.ForestSpace.Exhaustions`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Exhaustions.lean)
20. [`OAI.Analysis.ForestSpace.Main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ForestSpace/Main.lean)

</details>
