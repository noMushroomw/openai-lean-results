# A nonzero operator with vanishing power growth and a transitive commutant

[All guides](../../README.md) · [Original Lean file](AlgebraCorollary.lean#L78-L80) · [Mermaid graph](narrative.mmd)

The forward shift rapidly shrinks long products. A second shift moves backward while changing the base point. Together with scalar multipliers, it leaves no room for a nontrivial closed subspace invariant under the whole commutant.

```mermaid
flowchart TD
    A["Addition on the 2-adic integers"]
    B["Two sequences of convex weights"]
    C["A nonzero forward shift"]
    D["Vanishing roots of power norms"]
    E["Backward shift across fibers"]
    F["Vanishing correlations"]
    G["Contact points of convex envelopes"]
    H["Strict order of fiber supports"]
    I["An ergodic intersection"]
    J["Transitivity on the model space"]
    K["One operator on the prescribed Hilbert space"]
    A -->|encode residues| B
    B -->|take successive ratios| C
    C -->|multiply consecutive coefficients| D
    A -->|translate the base| E
    B -->|normalize an intertwiner| E
    C -->|test powers against orthogonal vectors| F
    B -->|dominate both tails| G
    F -->|rule out an isolated nonzero term| H
    G -->|prevent cancellation| H
    A -->|brings positive sets together| I
    E -->|lowers a coordinate| I
    H -->|requires strict order| J
    I -->|violates that order| J
    D -->|preserves decay| K
    J -->|pull invariant subspaces back| K
    C -->|rules out the zero operator| K
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class K result
```

## One operator must do all the work

For every separable infinite-dimensional complex Hilbert space $H$, the goal is a nonzero bounded complex-linear $T$ with $\|T^n\|^{1/n}\to0$. Its commutant must be proper, strongly closed and transitive. Transitivity here means that the only closed subspaces invariant under every commuting operator are zero and $H$.

Use the model $\mathcal H=L^2(X,\mu;\ell^2(\mathbb Z;\mathbb C))$ on the 2-adic integers with completed Haar probability. The translation $\theta x=x+1$ is ergodic since the integers are dense. Completion changes sets only modulo null sets. The inverse $\tau$ is also measure preserving and ergodic.

## Encoding a base point in two tails

Let $r_m$ be the least nonnegative residue modulo $2^m$. Use $t_m^+=r_m$ and $t_m^-=2^m-1-r_m$. On each side define
$$
E(k)=10(k+1)+R(k),\quad F(n)=\sum_{k<n}E(k).
$$
Put $R(0)=0$. For $k>0$ take $m=1+\lfloor\log_8 k\rfloor$ and $R(k)=100(2^m-2+t_m)$. Doubling the modulus at a block boundary makes the correction nondecreasing. Since $2^{2m}\le4k$, it is bounded by $400\sqrt k$. Thus both $F$ are discretely convex and $F(n)/n^2\to5$.

Set $w_x(n)=e^{-F_+(n)}$, $w_x(-n)=e^{F_-(n)}$ for $n\ge0$. The forward shift sends coordinate $j$ to $j+1$ with coefficient $\beta_x(j)=w_x(j+1)/w_x(j)$. These measurable coefficients are bounded by $e^{-10}$, attained at zero. Coordinate truncations establish strong measurability, giving a nonzero bounded operator $S$ on sections. The negative log of a coefficient is at least $10\max(j+1,-j)$. The sum of these maxima over $n$ consecutive indices is at least $\lfloor(n+1)^2/4\rfloor$ by peeling off the two endpoints. Multiplying coefficients thus gives $\|S^n\|\le e^{-n^2}$ for $n\ge2$.

## A commuting motion in the opposite direction

Send coordinate $j$ over $x$ to $j-1$ over $\theta x$. The raw coefficient
$$
u_x(j)=w_{\theta x}(j-1)/(e^{10}w_x(j))
$$
satisfies $u_x(j+1)\beta_x(j)=u_x(j)\beta_{\theta x}(j-1)$. Outside the null set of ordinary integers, addition by one eventually causes no wrap at the residue boundary. The two $E$ sequences change by $+100$ and $-100$ respectively, so their partial sums change by $\pm100n+O(1)$. This dominates the single-step cost $10n+O(\sqrt n)$ in both log tails of $u$. Both tails tend to zero.

Divide by the measurable supremum over $j$, at least $u_x(0)=1$, and put zero on the exceptional set. The resulting backward shift $V$ uses the preceding fiber at $\tau x$. It is contractive, almost everywhere strictly positive in its coefficients, and commutes with $S$ by the displayed recurrence. Bounded scalar multipliers also commute with $S$.

## How orthogonality orders the supports

In one fiber suppose $z$ is orthogonal to $S_x^r v$ for all $r\ge0$. Telescoping the ratios and rescaling $\overline{z_k}w(k)$ and $v_k/w(k)$ by positive constants gives sequences $b,c$ with
$$
|b(k)|\le w(k),\quad |c(k)|w(k)\le1,\quad \sum_k b(k)c(k-r)=0.
$$
We need every nonzero coordinate of $z$ strictly to the left of every nonzero coordinate of $v$. Assume both sequences are nonzero.

For an unbounded right tail $d(n)=b(n)$ or $c(-n)$, take the greatest discrete convex function $F$ vanishing at zero and lying below $-\log|d(n)|$ at positive nonzero coefficients. The original log weight gives a lower bound. A secant to a farther nonzero coefficient gives a finite upper bound at each point. The pointwise supremum retains convexity. At any positive jump of slope the envelope touches the coefficient constraint, since otherwise raising that one value slightly would preserve convexity. For any $\log3<\lambda<5$ there are arbitrarily late jumps larger than $2\lambda$, or two summations would contradict the quadratic lower growth.

If $c$ has a left endpoint $h$ and $b$ is unbounded to the right, align a late contact $p$ of the envelope $B$ of $b$ with $h$ by taking $r=p-h$. Earlier terms vanish. Relative to $e^{-B(p)}$ the remaining tail is bounded by the sum of $e^{B(p)-B(p+l)}|c(h+l)|$ for $l>0$. The increasing slopes force these bounds to zero, dominated from a fixed starting point by a constant times the summable ratios $w(h+l+1)/w(h+l)$. They cannot cancel the contact term.

If both outward tails are unbounded, let $A$ be the envelope of $c(-n)$. Choose a late jump at $m$ larger than $2\lambda$, then the first $p$ with $\Delta B(p)>\Delta A(m-1)+\lambda$. Both are contact points. In the correlation with $r=m+p$, the central term has modulus $e^{-A(m)-B(p)}$. Between the two indices where the arguments cross zero, the slope gaps bound the relative terms by $e^{-\lambda|i|}$ at offset $i$. Beyond them the two relative tails are bounded by
$$
e^{F(l)+F(r)-F(r+l)},\quad l\ge1,\quad F=A,B.
$$
These tend to zero termwise and are dominated by $e^{F(1)-\Delta F(l)}$, summable by quadratic growth and convexity. Cancellation would require $1\le2/(e^\lambda-1)+o(1)$, impossible.

Thus $b$ has a last index. Reflect indices, invert the weight and interchange the sequences to obtain a first index for $c$. If the last index of $b$ were at least the first of $c$, their difference would give a nonnegative shift with one nonzero term. The zero shift is essential to exclude equality.

## Returning to the requested space

If a nonzero proper closed subspace $L$ is invariant under the commutant, choose nonzero $f\in L,z\in L^\perp$. Testing $S^r u$ for $u\in L$ after multiplication by every measurable indicator gives fiberwise orthogonality almost everywhere, simultaneously for the countable powers. Pick coordinates $j,i$ where $f_j,z_i$ respectively have supports of positive measure. Ergodicity makes the union of all sufficiently late inverse translates of the first set conull. Some $n\ge\max(j-i,0)$ gives positive overlap with the second. There $V^n f$ has a nonzero coordinate $j-n\le i$, contradicting strict order.

The model is separable by the countable base and separable fiber. Residue-class indicators in one coordinate give arbitrarily large orthogonal families. Match countable orthonormal bases to obtain a surjective isometry $J:\mathcal H\to H$. Set $T=JSJ^{-1}$. This preserves power norms and nonvanishing. A closed invariant subspace for the commutant of $T$ pulls back under $J$ to one invariant under every operator commuting with $S$, proving transitivity. A full commutant would force $T$ to be scalar, and power decay would force that scalar to vanish. Finally each equation $A(Ty)=T(Ay)$ is strongly closed by boundedness of $T$. Their intersection is the required proper strongly closed algebra.

## Formal statement

[`OAI.BackwardIntertwiners.direct_algebra_corollary`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/AlgebraCorollary.lean#L78-L80) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/BackwardIntertwiners.json)

```lean
theorem direct_algebra_corollary (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] [TopologicalSpace.SeparableSpace H] (hInf : ¬FiniteDimensional ℂ H) :
    Hyperinvariant233.FullClaim (H:=H)
```

<details>
<summary>Follow all 23 project modules in dependency order</summary>

1. [`OAI.Analysis.BackwardIntertwiners.ConvexEnvelope`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/ConvexEnvelope.lean)
2. [`OAI.Analysis.BackwardIntertwiners.ConvolutionBounds`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/ConvolutionBounds.lean)
3. [`OAI.Analysis.BackwardIntertwiners.CoefficientSupport`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/CoefficientSupport.lean)
4. [`OAI.Analysis.BackwardIntertwiners.WeightSeparation`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/WeightSeparation.lean)
5. [`OAI.Analysis.BackwardIntertwiners.FiberTails`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/FiberTails.lean)
6. [`OAI.Analysis.BackwardIntertwiners.ExplicitWeights`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/ExplicitWeights.lean)
7. [`OAI.Analysis.BackwardIntertwiners.HaarBase`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/HaarBase.lean)
8. [`OAI.Analysis.BackwardIntertwiners.FiberMaps`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/FiberMaps.lean)
9. [`OAI.Analysis.BackwardIntertwiners.BackwardWeights`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/BackwardWeights.lean)
10. [`OAI.Analysis.BackwardIntertwiners.GlobalOperators`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/GlobalOperators.lean)
11. [`OAI.Analysis.BackwardIntertwiners.ErgodicTransitivity`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/ErgodicTransitivity.lean)
12. [`OAI.Analysis.BackwardIntertwiners.OrdinaryStructure`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/OrdinaryStructure.lean)
13. [`OAI.Analysis.BackwardIntertwiners.DiagonalSymbols`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/DiagonalSymbols.lean)
14. [`OAI.Analysis.BackwardIntertwiners.StrongClosure`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/StrongClosure.lean)
15. [`OAI.Analysis.BackwardIntertwiners.PolarDiagonals`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/PolarDiagonals.lean)
16. [`OAI.Analysis.BackwardIntertwiners.SpectralProjections`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/SpectralProjections.lean)
17. [`OAI.Analysis.BackwardIntertwiners.PolarFactors`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/PolarFactors.lean)
18. [`OAI.Analysis.BackwardIntertwiners.AtomicAlgebras`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/AtomicAlgebras.lean)
19. [`OAI.Analysis.BackwardIntertwiners.ProductSymbols`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/ProductSymbols.lean)
20. [`OAI.Analysis.BackwardIntertwiners.ModelProperties`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/ModelProperties.lean)
21. [`OAI.Analysis.BackwardIntertwiners.HilbertClassification`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/HilbertClassification.lean)
22. [`OAI.Analysis.BackwardIntertwiners.OperatorTransport`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/OperatorTransport.lean)
23. [`OAI.Analysis.BackwardIntertwiners.AlgebraCorollary`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/BackwardIntertwiners/AlgebraCorollary.lean)

</details>
