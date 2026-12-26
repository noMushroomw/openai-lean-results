# Covering the exceptions to Talagrand’s discrete convexity theorem

[All guides](../../README.md) · [Original Lean file](Main.lean#L61-L64) · [Mermaid graph](narrative.mmd)

A family contains almost every random set. Some sets might still escape every union of a prescribed length. The proof buys one collection of witnesses that catches all these exceptions at total cost at most one half.

```mermaid
flowchart TD
    A["A family of density at least one minus two to the minus 75"]
    B["Coupled rows with correct marginals"]
    C["A union equal to the whole ground set"]
    D["A denser union law at parameter q"]
    E["Squared coefficients"]
    F["Global weighted mass at most one"]
    G["Local mass inside each exception"]
    H["Buckets of uniform sets"]
    I["Remove high-degree subsets"]
    J["Sample pairs and cover missed tuples"]
    K["Affordable cover at the original parameter"]
    L["One cover for every exceptional set"]
    A -->|bound the chance of a bad row| B
    B -->|designate one row when Lp is large| C
    B -->|choose at most one row when Lp is small| D
    D -->|use the family of unions| E
    E -->|expand a diagonal identity| F
    E -->|sum over arrays of 32 rows| G
    F -->|bound the number of edges| H
    H -->|pay for heavy generators| I
    I -->|bound the cost of extensions| J
    G -->|forces a heavy set or dense bucket| K
    J -->|supplies generators| K
    C -->|allows the empty cover| L
    K -->|flatten the unions| L
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class L result
```

## What counts as an exception?

Let $V=\mathrm{Fin}\,N$, $N\ge1$, and include each coordinate independently with probability $0<p<1$. Write $\mu_p$ for this law. Suppose $\mu_p(D)\ge1-2^{-75}$. Write $\mathcal U_k(D)$ for unions of **exactly** $k$ members, with repetition allowed. A set in $E_k(D)$ is contained in none of these unions.

We seek a family $G$ such that every $S\in E_{2^{75}}(D)$ contains some $I\in G$ and $\sum_{I\in G}p^{|I|}\le1/2$. The same $G$ must handle every $S$. No monotonicity of $D$ is assumed.

## Raising the parameter without losing the density

Put $L=2^{70}$. Generate independent columns of $L$ bits, giving every entry marginal $p$. Each row then has law $\mu_p$. By the union bound all rows lie in $D$ with probability at least $1-L2^{-75}=31/32$, even though the rows can be dependent.

If $Lp\ge1$, designate a uniform row in each column and also mark each row independently with probability $(p-1/L)/(1-1/L)$. A designated or marked position is one. The marginals are correct even at equality and the union is $V$. Some successful array exists. Repeating it 32 times leaves no exceptions, so the empty family suffices.

Otherwise put $q=Lp$. In each column select no row with probability $1-q$, or one particular row with probability $p$ for each row. The union has law $\mu_q$, so $F=\mathcal U_L(D)$ has $\mu_q(F)\ge31/32$. It suffices to cover $E_{32}(F)$ whenever $\mu_q(F)\ge1/2$ at cost parameter $\rho=q/2^{70}$.

## Two inequalities from the same coefficients

For $f=1_F$ let $d=(1-q,q)$ and $a=(1-q,-(1-q))$, indexed by bits. Put
$$
K_U(x)=\prod_{i\in U}a(x_i)\prod_{i\notin U}d(x_i),\qquad b_U=\sum_x f(x)K_U(x),\qquad W_U=b_U^2.
$$
With $\lambda=q/(1-q)$, the identity $d(s)d(t)+\lambda a(s)a(t)=1_{s=t}d(s)$ kills every off-diagonal pair when multiplied across coordinates. Expand and sum against $f(x)f(y)$ to get
$$
\sum_U q^{|U|}W_U\le\sum_U\lambda^{|U|}W_U=\mathbb E_q f^2\le1.
$$

Fix an exceptional $S$. Weight each array of 32 rows by the product of its row indicators and the column factors
$$
\prod_j d(X_{ji})-1_{i\in S}\prod_j a(X_{ji}).
$$
A bad row kills the product. If every row lies in $F$, some column in $S$ is all zero, so its two terms cancel. Now sum over all arrays, expanding by the subset of columns where the second term was chosen. Each row contributes $b_U$, so $0=\sum_{U\subseteq S}(-1)^{|U|}b_U^{32}$. The empty term is at least $2^{-32}$. Thus $\sum_{\varnothing\ne U\subseteq S}W_U^{16}\ge2^{-32}$.

## Turning local mass into inexpensive generators

For $r=|U|\ge1$ buy $U$ directly if $W_U\ge2^{-64r}$. The global bound pays for all these at cost at most $1/64$. Ignore zero weights. Group the rest into buckets $H$ by $r$ and $2^{-h-1}<W_U\le2^{-h}$ with $h\ge64r$. Then $|H|\rho^r\le2^{h+1}$. A set containing fewer than $m=2^{12h}$ edges of this bucket contributes at most $2^{-4h}$ to the local sum.

Here is how to cover sets containing at least $m$ edges. Set $T=2^{4h}$. Buy every $I$ of size at most $r$ with
$$
D_H(I)=|\{e\in H:I\subseteq e\}|\rho^{r-|I|}>T.
$$
Counting all $2^r$ subsets per edge bounds their total cost by $2^r|H|\rho^r/T\le2^{1-2h}$. Remove the edges they cover to obtain $K$. Grouping the remaining edges by intersection with any $B$ gives
$$
R(B)=\sum_{e\in K}\rho^{|e\setminus B|}\le T\sum_{i=0}^r\binom{|B|}{i}\le T(1+|B|)^r.
$$
Indeed every intersection contained in a surviving edge has weighted degree at most $T$.

Sample each ordered pair in $K^2$ independently with probability $\theta=2^{-8h}$, including diagonal pairs. Buy each sampled union. For every ordered tuple of $m$ distinct surviving edges missed on all its internal pairs, buy the whole union too. Any dense set contains a previously purchased generator, a sampled pair, or a missed tuple.

The expected pair cost is at most $\theta |H|\rho^r2^r T\le2^{1-2h}$ by applying $R$ to the first edge. A distinct tuple misses $m^2$ independent trials. Bound the sum of tuple costs by allowing repeats after extracting the common miss probability. Each extra edge costs a factor at most $T(1+rm)^r\le2^A$ with $A=4h+13rh$. Since $A+1\le\theta m$, the expected missed cost is at most $[2^A(1-\theta)^m]^m\le2^{-m}$. Some sample therefore covers the bucket for at most $3\cdot2^{-h}$.

## One family at the original cost

Index the buckets by $(r-1,h-r-63)$, a pair of nonnegative integers summing to $h-64$. Two geometric sums give $\sum_{r,h}u^h\le4u^{64}$ for $0\le u\le1/2$. Total cost is at most $1/64+12\cdot2^{-64}<1/2$. A missed exception would have local sum at most $4\cdot2^{-256}<2^{-32}$, impossible.

Finally $\rho=Lp/2^{70}=p$. Flatten 32 unions of $L$ members, or group $32L$ members back into rows. Both preserve the total union, so $E_{32}(F)=E_{2^{75}}(D)$. This returns the single cover at precisely the required parameter and length.

## Formal statement

[`OAI.TalagrandDiscreteConvexity.talagrand_discrete_convexity`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/Main.lean#L61-L64) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/TalagrandDiscreteConvexity.json)

```lean
theorem talagrand_discrete_convexity (N : ℕ) (_hN : 1 ≤ N)
    (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) (D : Family (Fin N))
    (hD : 1 - 1 / (2 : ℝ) ^ 75 ≤ familyMeasure p D) :
    Small p (exceptional ((2 : ℕ) ^ 75) D)
```

<details>
<summary>Follow all 36 project modules in dependency order</summary>

1. [`OAI.Combinatorics.DiscreteConvexity.Model`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/Model.lean)
2. [`OAI.Combinatorics.DiscreteConvexity.Basic`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/Basic.lean)
3. [`OAI.Combinatorics.DiscreteConvexity.DyadicBins`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/DyadicBins.lean)
4. [`OAI.Combinatorics.DiscreteConvexity.FiniteFibers`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/FiniteFibers.lean)
5. [`OAI.Combinatorics.DiscreteConvexity.BinNumerics`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/BinNumerics.lean)
6. [`OAI.Combinatorics.DiscreteConvexity.Bins`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/Bins.lean)
7. [`OAI.Combinatorics.DiscreteConvexity.CoveringBasic`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/CoveringBasic.lean)
8. [`OAI.Combinatorics.DiscreteConvexity.CoveringBinomialBounds`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/CoveringBinomialBounds.lean)
9. [`OAI.Combinatorics.DiscreteConvexity.CoveringRegularization`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/CoveringRegularization.lean)
10. [`OAI.Combinatorics.DiscreteConvexity.CoveringSampledFamilies`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/CoveringSampledFamilies.lean)
11. [`OAI.Combinatorics.DiscreteConvexity.FiniteProbability`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/FiniteProbability.lean)
12. [`OAI.Combinatorics.DiscreteConvexity.Bernoulli`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/Bernoulli.lean)
13. [`OAI.Combinatorics.DiscreteConvexity.CoveringPairCost`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/CoveringPairCost.lean)
14. [`OAI.Combinatorics.DiscreteConvexity.CoveringResidualProbability`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/CoveringResidualProbability.lean)
15. [`OAI.Combinatorics.DiscreteConvexity.CoveringResidualTuples`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/CoveringResidualTuples.lean)
16. [`OAI.Combinatorics.DiscreteConvexity.CoveringNumericalBounds`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/CoveringNumericalBounds.lean)
17. [`OAI.Combinatorics.DiscreteConvexity.CoveringResidualCost`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/CoveringResidualCost.lean)
18. [`OAI.Combinatorics.DiscreteConvexity.ProbabilisticExistence`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/ProbabilisticExistence.lean)
19. [`OAI.Combinatorics.DiscreteConvexity.ElementaryCovering`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/ElementaryCovering.lean)
20. [`OAI.Combinatorics.DiscreteConvexity.WeightedCover`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/WeightedCover.lean)
21. [`OAI.Combinatorics.DiscreteConvexity.FourierWeights`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/FourierWeights.lean)
22. [`OAI.Combinatorics.DiscreteConvexity.FourierProductKernel`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/FourierProductKernel.lean)
23. [`OAI.Combinatorics.DiscreteConvexity.FiniteParseval`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/FiniteParseval.lean)
24. [`OAI.Combinatorics.DiscreteConvexity.FourierGlobalBound`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/FourierGlobalBound.lean)
25. [`OAI.Combinatorics.DiscreteConvexity.ColumnExpansion`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/ColumnExpansion.lean)
26. [`OAI.Combinatorics.DiscreteConvexity.ExceptionalWeightBound`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/ExceptionalWeightBound.lean)
27. [`OAI.Combinatorics.DiscreteConvexity.SignedArrays`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/SignedArrays.lean)
28. [`OAI.Combinatorics.DiscreteConvexity.HalfDensity`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/HalfDensity.lean)
29. [`OAI.Combinatorics.DiscreteConvexity.DensityConstants`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/DensityConstants.lean)
30. [`OAI.Combinatorics.DiscreteConvexity.ProductProbability`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/ProductProbability.lean)
31. [`OAI.Combinatorics.DiscreteConvexity.CoordinateObservations`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/CoordinateObservations.lean)
32. [`OAI.Combinatorics.DiscreteConvexity.UnionBound`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/UnionBound.lean)
33. [`OAI.Combinatorics.DiscreteConvexity.LabelCoupling`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/LabelCoupling.lean)
34. [`OAI.Combinatorics.DiscreteConvexity.MandatoryCoupling`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/MandatoryCoupling.lean)
35. [`OAI.Combinatorics.DiscreteConvexity.UnionTuples`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/UnionTuples.lean)
36. [`OAI.Combinatorics.DiscreteConvexity.Main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/DiscreteConvexity/Main.lean)

</details>
