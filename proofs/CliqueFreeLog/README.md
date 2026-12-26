# Why forbidding a clique gives a logarithmic gain in independence

[All guides](../../README.md) · [Original Lean file](Main.lean#L22-L27) · [Mermaid graph](narrative.mmd)

Choosing a vertex for an independent set costs its entire closed neighborhood. A weighted potential makes the average cost depend on triangles. The hard part is bounding their weight by a constant times the edge weight.

```mermaid
flowchart TD
    A["Finite graph without a clique of size r"]
    B["Optimal vertex weights"]
    C["Sparse random multiplier"]
    D["Cross-edge bound"]
    E["Delete edges with little triangle support"]
    F["Entropy of a walk on directed edges"]
    G["Coupled labels and vertex copies"]
    H["Uniform triangle bound"]
    I["Cheap closed neighborhood"]
    J["Independent set at bounded maximum degree"]
    K["Logarithmic bound at average degree"]
    A -->|maximize a potential| B
    A -->|recurse on a neighborhood| C
    B -->|compare perturbed weights| D
    C -->|control internal edges| D
    D -->|retain the bound| E
    D -->|controls exceptional rows| F
    E -->|bounds transition densities| F
    F -->|choose one low-error time| G
    G -->|iterate a reduction in scale| H
    B -->|compute deletion cost| I
    H -->|control the triangle term| I
    I -->|recurse on the remaining graph| J
    J -->|restrict to low-degree vertices| K
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class K result
```

## The quantity to pay for a vertex

Fix $r\ge4$. For a finite simple graph with no $K_r$, $n$ vertices and average degree $d\ge2$, the target is $\alpha(G)\ge c_r n\log(d)/d$. All logarithms are natural. Give vertices nonnegative weights $w_v$. Write $m(A)$ for total weight, $s_v=m(N_v)$, $h_{uv}=m(N_u\cap N_v)$, and $M,T$ for sums of products of weights over unordered edges and triangles. Let $L(A,B)$ count weighted edges oriented from $A$ to $B$. Reversing edges makes the pairing symmetric.

Maximize
$$
\Phi(w)=\sum_v w_v(1-\log w_v)-M(w).
$$
The summand extends continuously by zero. Truncating above one improves or preserves the vertex terms and cannot increase the edge penalty, so a compact cube suffices. Replacing just one weight by $a=e^{-s_v}$ forces $w_v>0$ and $a/w_v\le1+\log(a/w_v)$, hence $w_v=a$. Expanding the edge pairing at this optimum gives
$$
\Phi(w)-\Phi(q)=\sum_v[q_v\log(q_v/w_v)-q_v+w_v]+M(q-w)\ge0.
$$
The last term permits signed weights. Zeroing the closed neighborhood costs
$D_v=w_v+s_v+w_vs_v+L(N_v,N_v)/2$. Weighting by $w_v$ and summing counts each triangle six times before the factor of one half, giving $\sum w_v D_v\le m(V)+4M+3T$. We need $T\le BM$ with $B$ depending only on $r$.

## Turning a forbidden clique into a bound on edges

Put $k=r-2$. On a $K_{k+2}$-free set $A$ of mass $s$, construct a random multiplier $z$ supported there with mean $\mathbf1_A$, upper bound $2^{(k+2)k}\varepsilon^{-k}$ and expected $M(wz)\le\varepsilon s^2$ for $0<\varepsilon\le1/2$. The edgeless case takes the indicator. In the induction step remove successive neighborhoods of mass $a>\varepsilon s/4$. Each excludes a clique one smaller. Mix its inductive distribution at tolerance $\varepsilon/4$ with probability $a/(2s)$, dividing its multiplier by that probability to preserve the mean. On the sparse remainder use twice its indicator with probability one half. Fill unused probability with zero. Only one block is sampled, so there is no cross penalty.

For disjoint $A,B$ of masses $s,t\le e^x$, $x\ge1$, put $q=w+\lambda wz-w_B$ with $\lambda=e^{4x}$ and $\varepsilon=e^{-8x}$. Here $w_B$ is the restriction extended by zero. The expected mixed term is $-\lambda L(A,B)$. Writing $b$ for the multiplier bound gives
$$
\lambda L(A,B)\le\lambda^2\varepsilon s^2+t^2/2+t+\lambda s\log(1+\lambda b).
$$
For $s\ge e^{-x}$ this yields $4(k+2)^2xs$ after division. For smaller positive mass increase the scale to $-\log s$. To allow overlap, average over random two-colorings and retain opposite prescribed colors on the two sets. Each oriented edge survives with probability $1/4$. Monotonicity of $g_x(s)=s(x+\max(0,-\log s))$, extended by zero, now gives
$$
L(A,B)\le Cg_x(s),\qquad C=16(k+2)^2.
$$

## Trading large neighborhoods for small ones

Suppose $x\ge32$ and $s_v\le e^x$. Choose a subgraph $H$ maximizing $T_H-M_H/x$. Removing an edge tests its common-neighbor mass, so every retained edge has $h_{uv}\ge1/x$ and $T_H\ge T-M/x$. If there are no edges we are done with this reduction.

Use a directed edge $i=(u,v)$ as a state. Keep $u$ fixed and move to $(u,z)$ for a common neighbor with probability $w_z/h_{uv}$. Call this kernel $P$. The mass $\mu_i=w_uw_vh_{uv}/(6T_H)$ makes one step a weighted ordered triangle. Swapping the last two vertices proves reversibility. Use $Q=(I+P)/2$, $K_l=PQ^l$ and $\rho_i=w_v$. The density bound $K_l(i,j)\le x\rho_j$ persists under averaging.

The mean row entropy $H_l$ averages $\sum p_j\log(\rho_j/p_j)$ under $\mu$. For $l\le2x$ it lies between $-\log x$ and $E\log x$, with $E$ depending only on $C$. The lower bound uses the density bound. For the upper bound start at $N_v$ and repeatedly add vertices with at least $e^{-x}/x^6$ weight of neighbors already inside. The enlarged set has mass at most $e^{20x^2}$. The two transition density bounds limit leakage by $l/x^4$. Applying the cross-edge estimate first at scale $20x^2$ and then at $x$ bounds the probability that the enlarged set meets $N_u$ in mass above $x^8$ by $(42C^2+2C)/x^4$. Split the other rows into the small inside and the leaking outside. A block of probability $a$ and reference mass at most $b$ contributes at most $a\log(b/a)$ by the logarithm inequality. This gives the stated logarithmic bound.

## Choosing labels without losing many triangles

The entropy gain in $QK_l$ is the mean relative entropy of a contributing row against its mixture. Squared total variation is bounded by relative entropy by factoring the difference of probabilities through square roots and applying Cauchy–Schwarz. Insert the mixture between two neighboring rows. The half holding probability of $Q$ gives
$$
d_l^2\le4(H_{l+1}-H_l),\qquad
d_l=\mathbb E_{\mu_iP_{ij}}\mathrm{TV}(K_l(i),K_l(j)).
$$
Telescope to find $l<\lceil x\rceil$ with $d_l=O_C(\sqrt{\log x/x})$. At that same time reversibility and the entropy bound give probability $\delta=O_C(\log x/\sqrt x)$ of a sampled label $y$ having $K_l(y,i)<\rho_i e^{-\sqrt x}$.

Couple all rows by shared threshold trials. A label and threshold hit rows whose probability for the label exceeds the threshold. Sample among trials hitting an unassigned row and assign that label to every newly hit row. The marginals are the rows. For two rows at distance $b$ the weights of hitting exactly one and at least one are $2b$ and $1+b$, so disagreement costs at most $2b$.

Make labels copies of their initial vertex. Join the labels of opposite orientations if both pass the reverse-probability test. Distinct directed edges project injectively, preserving the cross bound and never increasing $M$. Summing $\rho_i\le e^{\sqrt x}K_l(y,i)$ bounds each new neighborhood by $e^{\sqrt x}$. A triangle survives if all three corners agree and six orientations pass. A union bound loses at most $6d_l+6\delta$ in expectation. Some realization therefore has
$$
T_{\rm new}\ge(1-O_C(\log x/\sqrt x))T-M/x.
$$
Start at a large fixed $X$ where $T\le e^X M/3$ for neighborhoods bounded by $e^X$. At scales $X,X^2,X^4,\ldots$ the two errors decrease at least geometrically, while a reduction returns to the preceding scale. Choosing the first relative error at most $1/4$, induction bounds the ratio at level $j$ by $(1+e^X/3)(2-2^{-j})$. These scales cover every finite graph.

## Spending the resulting budget

For maximum degree at most $\Delta\ge3$ put $W=m(V)$. Jensen's inequality gives $\log(n/W)\le\Delta W/n$, hence $W\ge n/\Delta$. Applying it with probabilities $w_v/W$ to the reciprocals gives $2M/W\le\log(n/W)\le\log\Delta$. The average deletion cost is now at most $D\log\Delta$, $D=3+3B/2$. Choose a vertex at most this expensive, delete its closed neighborhood and recurse. On the remaining graph the new optimum dominates the restriction of the old weights. Thus the selected independent set has size at least $\Phi(w)/(D\log\Delta)$.

Testing constant weight $\log\Delta/\Delta$ gives $\Phi(w)\ge n(\log\Delta)^2/(4\Delta)$. At least half the vertices of the original graph have degree at most $2d$. Apply the bound to their induced graph with $\Delta=2d$ and carry the independent set back. We obtain $c_r=1/(16D)>0$, fixed before choosing the graph.

## Formal statement

[`OAI.CliqueFreeLog.logarithmic_independence_bound`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Main.lean#L22-L27) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/CliqueFreeLog.json)

```lean
theorem logarithmic_independence_bound (r : ℕ) (hr : 4 ≤ r) :
    ∃ c : ℝ, 0 < c ∧
      ∀ {V : Type} [Fintype V] (G : SimpleGraph V),
        G.CliqueFree r → 2 ≤ averageDegree G →
        c * (Fintype.card V : ℝ) * Real.log (averageDegree G) / averageDegree G ≤
          (G.indepNum : ℝ)
```

<details>
<summary>Follow all 31 project modules in dependency order</summary>

1. [`OAI.Combinatorics.CliqueFree.Model`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Model.lean)
2. [`OAI.Combinatorics.CliqueFree.Numerical`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Numerical.lean)
3. [`OAI.Combinatorics.CliqueFree.WeightedGraph`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/WeightedGraph.lean)
4. [`OAI.Combinatorics.CliqueFree.Optimizer`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Optimizer.lean)
5. [`OAI.Combinatorics.CliqueFree.OptimizerBounds`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/OptimizerBounds.lean)
6. [`OAI.Combinatorics.CliqueFree.Lottery`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Lottery.lean)
7. [`OAI.Combinatorics.CliqueFree.MultiplierLaw`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/MultiplierLaw.lean)
8. [`OAI.Combinatorics.CliqueFree.Deletion`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Deletion.lean)
9. [`OAI.Combinatorics.CliqueFree.FiniteEntropy`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/FiniteEntropy.lean)
10. [`OAI.Combinatorics.CliqueFree.EdgeState`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/EdgeState.lean)
11. [`OAI.Combinatorics.CliqueFree.Packing`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Packing.lean)
12. [`OAI.Combinatorics.CliqueFree.SparseMultipliers`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/SparseMultipliers.lean)
13. [`OAI.Combinatorics.CliqueFree.VariationalCross`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/VariationalCross.lean)
14. [`OAI.Combinatorics.CliqueFree.DisjointCross`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/DisjointCross.lean)
15. [`OAI.Combinatorics.CliqueFree.CrossBound`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/CrossBound.lean)
16. [`OAI.Combinatorics.CliqueFree.TriangleState`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/TriangleState.lean)
17. [`OAI.Combinatorics.CliqueFree.Projection`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Projection.lean)
18. [`OAI.Combinatorics.CliqueFree.Splitting`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Splitting.lean)
19. [`OAI.Combinatorics.CliqueFree.Reach`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Reach.lean)
20. [`OAI.Combinatorics.CliqueFree.FiniteKernel`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/FiniteKernel.lean)
21. [`OAI.Combinatorics.CliqueFree.LocalWalk`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/LocalWalk.lean)
22. [`OAI.Combinatorics.CliqueFree.WalkEntropy`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/WalkEntropy.lean)
23. [`OAI.Combinatorics.CliqueFree.WalkCoupling`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/WalkCoupling.lean)
24. [`OAI.Combinatorics.CliqueFree.FiniteCoupling`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/FiniteCoupling.lean)
25. [`OAI.Combinatorics.CliqueFree.SplittingLoss`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/SplittingLoss.lean)
26. [`OAI.Combinatorics.CliqueFree.VertexSplitting`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/VertexSplitting.lean)
27. [`OAI.Combinatorics.CliqueFree.Peeling`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Peeling.lean)
28. [`OAI.Combinatorics.CliqueFree.TriangleBound`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/TriangleBound.lean)
29. [`OAI.Combinatorics.CliqueFree.IndependentSet`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/IndependentSet.lean)
30. [`OAI.Combinatorics.CliqueFree.MaxDegree`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/MaxDegree.lean)
31. [`OAI.Combinatorics.CliqueFree.Main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/CliqueFree/Main.lean)

</details>
