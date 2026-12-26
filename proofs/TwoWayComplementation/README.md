# The cost of complementing a two-way nondeterministic automaton

[All guides](../../README.md) · [Original Lean file](Main.lean#L31-L35) · [Mermaid graph](narrative.mmd)

The small machine guesses a path through a word of relations. Its complement must recognize when every such path fails. A single extra edge then costs the complement machine a number of recurrent classes that doubles for every 127 additional labels.

```mermaid
flowchart TD
    A["Words of relations"]
    B["A machine guessing a path"]
    C["A proposed complement machine"]
    D["Four boundary relations per word"]
    E["Order-reversing map onto relations"]
    F["Minimal idempotent lifts"]
    G["Recurrent classes and rectangles"]
    H["Cost of adding one edge"]
    I["Bound across nested diagrams"]
    J["A chain of 4096 edges"]
    K["Smaller relation problem in a corner"]
    L["Exponential lower bound for all finite state sets"]
    A -->|read one edge at a time| B
    C -->|append an accepting sweep| D
    B -->|test a pair of endpoints| E
    D -->|compare diagrams| E
    E -->|recover invertible permutations| F
    D -->|factor idempotent crossings| G
    E -->|excludes zero cost| H
    G -->|counts lost classes| H
    G -->|protect surviving classes| I
    F -->|move endpoints through a hub| J
    H -->|bound each generator| J
    I -->|sum losses| J
    J -->|isolate one new edge| K
    K -->|double the induction bound| L
    G -->|at most twice the boundary size| L
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,C given
    class L result
```

## A language with a short positive witness

Fix $n\ge4$ and $H=\mathrm{Fin}(n-2)$. Each letter is a binary relation on $H$. Compose in path order, writing $P(w)$ for the product of a word and $I$ for the empty product. A machine accepts if some finite legal run from the initial state on the left marker reaches an accepting state at any position. A step can move one cell either way or stay, within the markers.

Use $n$ states. From a new start state guess a label on the left marker. Read each relation by choosing an outgoing edge, updating the label and moving right. At the right marker enter a new accepting state. Reading forward follows any witnessing path. Reading an accepting run backward reconstructs one, starting from the identity at the empty suffix. This fixed machine $A$ accepts exactly when $P(w)$ is nonempty.

## Turning complement runs into a finite product

Number the states of a proposed complement by $\mathrm{Fin}(s)$. Add a state that can be entered from acceptance and sweeps right to a new exit. Its first entry witnesses an original accepting run. With $m=s+1$ labels, summarize each block by forward and backward crossings $F,B$ and returns to the left and right $L,R$.

Write $+$ for union and star for finite path closure including the empty path. For adjacent blocks set $S=(L_bR_a)^*$ and $T=(R_aL_b)^*$. Their product is
$$
(F_aSF_b,\ B_bTB_a,\ L_a+F_aSL_bB_a,\ R_b+B_bR_aSF_b).
$$
A crossing may bounce at the seam arbitrarily many times. A return may stay within one block. In a single cell, close the stationary moves before the exit step. Connecting neighboring exits to entrances recovers precisely the allowed configurations and steps. Rebracketing alternating paths gives $X(YX)^*=(XY)^*X$. Cutting at each $Y$ gives $(X+Y)^*=X^*(YX^*)^*$. These identities regroup walks across two seams, yielding associativity. The product is monotone componentwise and has identity $(I,I,\varnothing,\varnothing)$.

Let $\tau(w)$ be the word diagram. With both marker diagrams attached, acceptance tests one fixed forward edge. Add singleton identities at the ends of $w$ to test any particular $pP(w)q$. If $\tau(u)\le\tau(v)$, a pair present only in $P(v)$ would make the tested $u$ accepted by the complement and, by monotonicity, the tested $v$ too. Hence $P(v)\subseteq P(u)$. Equal diagrams have equal products. This defines an order-reversing surjective homomorphism onto all relations, already represented by single letters.

## Measuring the cost of a single edge

For an idempotent $e$, its corner consists of $exe$ and has identity $e$. A nonempty finite semigroup contains an idempotent, in particular among the positive powers of any element. Over a target idempotent choose a lifting idempotent with smallest corner. A second idempotent in that corner over the same target must coincide with the first by minimality. The corner maps onto the target corner by sandwiching preimages. If the image of a lift is invertible, its idempotent power must therefore be the corner identity. Thus permutations admit invertible lifts in the corner over $I$.

For each orientation of an idempotent diagram take $(T,K)=(F,(LR)^*)$ or $(B,(RL)^*)$. Then $TKT=T$ and $N=KTK$ is idempotent. Group looped labels by mutual $N$-reachability, keeping orientations separate. There are at most $2m$ classes. A corner element $z$ loses a class if $KT_zK$ has no loop there. Multiplication preserves any loop surviving both factors, since the intervening closure contains $K$. A product therefore loses at most the union of the losses, and powers incur no extra losses.

Each looped label $p$ gives a rectangle of crossings $u(TK)p(KT)v$. These rectangles cover $T$. Indeed $T=TNT$, and iterating an idempotent middle relation through a finite set produces a repeated label. A surviving loop restores its entire rectangle by insertion. Return relations can only grow in the corner. Losing no classes would therefore make the identity diagram contained in the lift, incompatible with order reversal for $I$ plus a new off-diagonal edge. Its cost $c$ is at least one.

## Why the losses cannot be charged repeatedly

Two counting facts drive the induction.

1. **Fixed context.** If sources lose only classes in $J$, sandwiching them between fixed diagrams $u,v$ can affect at most $2|J|$ target classes when both corners are defined. A missing loop must use a lost crossing rectangle. Two loops in the same orientation using the same rectangle can exchange endpoints there. The crossed paths make their labels mutually reachable, so at most one target class per orientation is charged.
2. **Nested corners.** For successive idempotents satisfying $ed=de=d$, old return closures lie in the new ones. Expanding the two products and regrouping seam paths lets the new recurrent relation absorb the old crossings on either side. Factoring a new loop through old rectangles then places two old representatives in its class. If they are in the same old class, closing the intervening path gives a surviving loop. Thus each new class contains a survivor or two distinct old classes. Protect one representative in each initial class outside the common loss set $J$. If $t_j$ classes remain unprotected and $\delta_j$ are lost in the next step, count lost classes once and survivors twice. Old classes cannot feed two new classes, so $2t_{j+1}+\delta_j\le2t_j$. Summing gives $\sum\delta_j\le2|J|$.

## Doubling every 127 labels

For $h=|H|\ge129$ take disjoint sets $U,V$ of 64 labels and an outside hub $z$. Conjugate one lifted extra edge by lifted permutations to obtain 128 edges from $U$ to $z$ and from $z$ to $V$. Each costs at most $2c$. Sandwich the pairs by a minimal lift of the partial identity excluding $z$. Only the composite extra edge remains. The common loss set now has size at most $512c$ by the context bound.

Add all $64^2$ edges in sequence, sandwiching each generator by the current idempotent and taking an idempotent positive power. Extra edges cannot concatenate since $U,V$ are disjoint. This nested chain has $\sum\delta_j\le1024c$.

At each step retain the new endpoints and all labels outside $U,V,\{z\}$. This leaves $h-127$ labels. Plain restriction could discard intermediate witnesses of composition. Instead let $i$ be the partial identity of the retained labels and $P$ the old image. Since $iPi=i$, the corner at $PiP$ restricts isomorphically to all relations on the retained labels, with inverse $R\mapsto PRP$. The middle $iPi$ proves multiplicativity. A minimal idempotent lift inside the old corner restores the induction hypotheses. Sandwich the next element and take an idempotent power. Its cost is at most $2\delta_j$ and it adds exactly the chosen edge.

For $D(h)=2^{\lfloor(h-2)/127\rfloor}$ the base $2\le h\le128$ follows from positive cost. Strong induction gives $4096D(h-127)\le2\sum\delta_j\le2048c$, hence $c\ge D(h)$. Since $D(n-2)\le2(s+1)$ and relabeling states preserves runs in both directions, every finite state type $Q$ recognizing the complement of this same $A$ satisfies
$$
|Q|\ge\tfrac12\,2^{\lfloor(n-4)/127\rfloor}-1.
$$

## Formal statement

[`OAI.TwoWayComplementation.complementation_lower_bound_finite`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Main.lean#L31-L35) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/TwoWayComplementation.json)

```lean
theorem complementation_lower_bound_finite (n : ℕ) (hn : 4 ≤ n) :
    ∃ A : TwoNFA (SetRel (Fin (n - 2)) (Fin (n - 2))) (Fin n),
      ∀ (Q : Type*) [Fintype Q], ∀ B : TwoNFA (SetRel (Fin (n - 2)) (Fin (n - 2))) Q,
        B.language = A.languageᶜ →
          (1 / 2 : ℝ) * 2 ^ ((n - 4) / 127) - 1 ≤ (Fintype.card Q : ℝ)
```

<details>
<summary>Follow all 19 project modules in dependency order</summary>

1. [`OAI.Combinatorics.TwoWayAutomata.Model`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Model.lean)
2. [`OAI.Combinatorics.TwoWayAutomata.Relations`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Relations.lean)
3. [`OAI.Combinatorics.TwoWayAutomata.Diagram`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Diagram.lean)
4. [`OAI.Combinatorics.TwoWayAutomata.Classes`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Classes.lean)
5. [`OAI.Combinatorics.TwoWayAutomata.Transport`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Transport.lean)
6. [`OAI.Combinatorics.TwoWayAutomata.Nesting`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Nesting.lean)
7. [`OAI.Combinatorics.TwoWayAutomata.Corners`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Corners.lean)
8. [`OAI.Combinatorics.TwoWayAutomata.RelationMonoid`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/RelationMonoid.lean)
9. [`OAI.Combinatorics.TwoWayAutomata.Amplification`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Amplification.lean)
10. [`OAI.Combinatorics.TwoWayAutomata.Retained`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Retained.lean)
11. [`OAI.Combinatorics.TwoWayAutomata.ImageBound`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/ImageBound.lean)
12. [`OAI.Combinatorics.TwoWayAutomata.Normalization`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Normalization.lean)
13. [`OAI.Combinatorics.TwoWayAutomata.Source`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Source.lean)
14. [`OAI.Combinatorics.TwoWayAutomata.Recognition`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Recognition.lean)
15. [`OAI.Combinatorics.TwoWayAutomata.Network`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Network.lean)
16. [`OAI.Combinatorics.TwoWayAutomata.Chain`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Chain.lean)
17. [`OAI.Combinatorics.TwoWayAutomata.Tape`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Tape.lean)
18. [`OAI.Combinatorics.TwoWayAutomata.Representation`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Representation.lean)
19. [`OAI.Combinatorics.TwoWayAutomata.Main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/TwoWayAutomata/Main.lean)

</details>
