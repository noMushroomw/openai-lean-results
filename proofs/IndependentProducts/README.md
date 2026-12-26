# Why independent path products resist convex renorming

[All guides](../../README.md) · [Original Lean file](WeakNullity.lean#L203-L206) · [Mermaid graph](narrative.mmd)

Every vertex in this tree has norm one. A proposed convexity property would let us keep choosing children whose new norms grow by a fixed factor. Equivalent norms cannot disagree that much.

```mermaid
flowchart TD
    A["Independent coordinate on each edge"]
    B["Products along finite paths"]
    C["Unit vectors in the closed span"]
    D["Fixed positive step size"]
    E["Orthogonal sibling increments in L²"]
    F["Weakly null increments in the span"]
    G["Infinite dimension"]
    H["Approximation in finite codimension"]
    I["Growth along a selected direction"]
    J["A child with a uniform gain"]
    K["No equivalent AUC norm on this infinite space"]
    A -->|multiply distinct coordinates| B
    B -->|use positivity and mean one| C
    C -->|separate the new edge| D
    B -->|center the last factor| E
    E -->|extend the test functional| F
    D -->|excludes norm convergence| G
    F -->|gives weak convergence| G
    F -->|pass to the quotient| H
    D -->|controls the step| J
    H -->|approximates the increment| J
    I -->|supplies growth| J
    C -->|bounds every path| K
    G -->|gives infinite dimension| K
    J -->|iterate the gain| K
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,I given
    class K result
```

## The same step size everywhere

Take a probability measure $\mu$ on the real line. The identity variable $W$ is positive almost surely, has mean one and finite second moment, and is not concentrated at any one value. The vertices are finite strings of positive integers. Each nonempty string indexes its incoming edge. Give all edges independent coordinates with law $\mu$ on the product probability space.

Multiply the coordinates on the path to $v$ to obtain $P_v$, with empty product one. Write $x_v$ for its real $L^1$ class and $X$ for the closed linear span of all these classes. Distinct prefixes use distinct coordinates, so independence gives
$$
\mathbb E P_v=1,\qquad \mathbb E P_v^2=(\mathbb E W^2)^{|v|}.
$$
Positivity gives $\|x_v\|_1=1$. Appending $n+1$ uses a fresh edge $e_n$. The increment $D_n=x_{v_n}-x_v$ has representative $P_v(W_{e_n}-1)$ and
$$
\|D_n\|_1=\mathbb E P_v\,\mathbb E|W-1|=\rho>0.
$$
Zero would force $W=1$ almost surely. The value of $\rho$ is independent of the parent.

## Why every finite collection of tests loses sight of the steps

Fix the parent. In $L^2$ the same increments $u_n$ have common squared norm $\mathbb E P_v^2\,\mathbb E(W-1)^2$. For $m\ne n$, factor the expectation of $P_v^2(W_{e_n}-1)(W_{e_m}-1)$ at the last coordinate. Its mean-zero factor kills the inner product. Dividing by the common positive norm gives an orthonormal sequence. By Riesz representation and Bessel's inequality every continuous linear functional tends to zero on it.

The inclusion $J:L^2\to L^1$ is contractive on this probability space. Extend any functional on $X$ to $L^1$ by Hahn–Banach and compose with $J$. Its values on $u_n$ are the original values on $D_n$. Thus $D_n$ tends weakly to zero in $X$.

At the root this proves infinite dimension. In finite dimension each coordinate would tend to zero and the norms would follow, contradicting $\rho>0$. The same observation in $X/F$, for any closed finite-codimensional subspace $F$, gives $\|D_n+F\|\to0$. By the quotient norm some $D_n$ lies arbitrarily close to a vector in $F$.

## A gain that cannot persist

Consider any real seminorm $N$ with $a\|x\|_1\le N(x)\le b\|x\|_1$ for $0<a\le b$. Asymptotic uniform convexity would give, at $t=a\rho/(2b)$,
$$
\delta=\inf_{N(p)=1}\sup_F\inf_{y\in F,\ N(y)=1}\big(N(p+ty)-1\big)>0.
$$
For each unit center $p$ choose $F$ with inner infimum above $\delta/2$. For $r\ge t$, the point $p+ty$ lies on the segment from $p$ to $p+ry$ with coefficient $t/r$ on the latter. Convexity forces $N(p+ry)\ge1+\delta/2$. Scaling back to $x=x_v$ gives
$$
N(x+z)\ge(1+\delta/2)N(x)\quad(z\in F,\ N(z)\ge tN(x)).
$$

Choose a child and $z\in F$ with $\|D_n-z\|_1<\min(a\rho/(2b),\delta N(x)/(4b))$. The first bound gives $N(z)\ge a\rho/2\ge tN(x)$. The second loses less than $\delta N(x)/4$ in replacing $x+z$ by the actual child. Thus $N(x_{v_n})\ge(1+\delta/4)N(x_v)$.

Repeat from the root. A path of length $k$ reaches at least $a(1+\delta/4)^k$, yet every vertex has $N$-norm at most $b$. This excludes every equivalent asymptotically uniformly convex norm on the same infinite-dimensional span.

## Formal statement

[`OAI.IndependentProducts.main_general`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ProductSpaces/WeakNullity.lean#L203-L206) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/IndependentProducts.json)

```lean
theorem main_general (μ : Measure ℝ) (hμ : MultiplierHypotheses μ) :
    ¬ FiniteDimensional ℝ (productSpan μ) ∧
    ∀ N : Seminorm ℝ (productSpan μ),
      IsEquivalentNorm (productSpan μ) N → ¬ IsAUC (productSpan μ) N
```

<details>
<summary>Follow all 4 project modules in dependency order</summary>

1. [`OAI.Analysis.ProductSpaces.Model`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ProductSpaces/Model.lean)
2. [`OAI.Analysis.ProductSpaces.TreeObstruction`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ProductSpaces/TreeObstruction.lean)
3. [`OAI.Analysis.ProductSpaces.PathMoments`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ProductSpaces/PathMoments.lean)
4. [`OAI.Analysis.ProductSpaces.WeakNullity`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ProductSpaces/WeakNullity.lean)

</details>
