# Simulating a time-capped single tape in two-fifths power space

[All guides](../../README.md) · [Original Lean file](Main.lean#L39-L43) · [Mermaid graph](narrative.mmd)

A simulator can check a proposed history by replaying one block at a time. Its real space problem is the pile of histories saved by recursive calls. Extracting one coefficient lets all calls share three vector slots.

```mermaid
flowchart TD
    A["A capped run and its access promise"]
    B["A partition with few crossings"]
    C["A bounded number of visits"]
    D["A unique valid history"]
    E["Local equations for bits of that history"]
    F["Homogeneous extension of word functions"]
    G["Three shared vector slots"]
    H["A bound on suspended frames"]
    I["A uniform stack implementation"]
    J["One simulator for every promised input"]
    A -->|count each step over all offsets| B
    B -->|charge unfinished visits to crossings| C
    C -->|replay each block| D
    D -->|sum over candidate suffixes| E
    E -->|multiply local factors| G
    F -->|extract the leading coefficient| G
    G -->|distinguish the two kinds of calls| H
    A -->|simulate legal queries| I
    H -->|bound the live storage| I
    I -->|compile stacks to tapes| J
    B -->|scan the offsets| J
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,F given
    class J result
```

## The promise and the output

Fix a finite alphabet $X$, a machine $M$ with one writable tape and finitely many read-only heads, an access machine $A$ and real $p,q\ge1$. The access promise supplies the initial symbol of the writable tape or the symbol in any read-only source at positions from $-T$ to $T$. Given $x,T$, a source tag, a sign and a magnitude, $A$ answers within $pL^q$ space for $L=\log_2(T+2)$.

For every promised input with $T\ge2$ we must output the exact state **and its halting bit** after $T$ steps. A halted configuration stays put. The simulator has read-only $x$ and a low-bit-first binary time bound. Space counts the interval of positions visited on each work tape, including the origin and final head, weighted by the symbol width. The machine, exponent and multiplicative constant must all be fixed before the input.

## Why some alignment needs few visits

Let $|T|$ denote bit length. Put $J=|T|+1$, $k=2^{\lfloor(|T|+4)/5\rfloor}$, $B=k^2$, $E=k+1$. Translate the accessible positions into $[0,2T]$. For offset $0\le a<B$ divide each shifted address $a+u$ by $B$ to get its block and slot. Pad out-of-range slots with zero. Pack the clock, state and addresses into $\ell=O(J)$ bits and use base $m=2^\ell$ for the control words and block digits.

A visit fixes the block containing the writable head at entry. For $T$ rounds, execute the actual step while still there and below the cap, otherwise wait. Only the selected block changes. Every unfinished visit has crossed a boundary. A unit move between $u,u+1$ crosses only when $B$ divides $a+u+1$, for at most one offset. Summing crossings over all offsets costs at most $T<k^5<B\cdot EB$. Thus some offset finishes in $EB$ visits. Every offset that reaches the cap gives the correct result.

## Reconstructing the history from local tests

Arrange these visits in $E$ rows of $B$ visits. A block node stores its row-entry contents. A history $H_{d,j}$ stores the control words through $jk$ visits of row $d$, including the first word. The common bit width is $W=\ell(B+1)$. The target is digit $B$ of the last complete history.

Replay a candidate from one block's entry contents. Whenever a control word selects this block, run its visit and check the following word, retaining a failure flag. If the first word is correct and all blocks pass, induction forces every next word. Its selected block has already been reconstructed by its own prefix. Thus there is a unique passing continuation.

Write $V(u)$ for the $W$ bits of $u$ followed by one. A parent bit satisfies
$$
V(u)_z=\sum_{y<2^g}G_z(y,h)\prod_{i<n}F_{zi}(y,h,a_i),
$$
where $h$ is the main child and $a_i$ are ordinary children. To extend a history, guess $k$ more words in $g=\ell k$ bits. Append them to the known prefix. The first factor gives the desired candidate bit, and each block contributes its replay flag. Only the true suffix survives. Across a row boundary there is no guess. Replay the previous complete history on one block to get its new contents, or extract the last control word to start the next row. Initial values are direct queries.

## Why old contents of scratch slots do no harm

Choose by trial division a prime $D+1<P\le2(D+1)$ for $D=(n+1)W$. Bertrand's theorem supplies it. Over $\mathbb F_P$ extend a word function by
$$
\widehat f(v)=\sum_{u<2^W}f(u)\prod_{j<W}\begin{cases}v_j&u_j=1,\\v_W-v_j&u_j=0.\end{cases}
$$
At $V(b)$ exactly the term $b$ survives. Along $v+tV(b)$, the degree-$W$ coefficient is $f(b)$ whatever was stored in $v$. The appended one makes this work for zero bits too. Extend two arguments separately.

For degree at most $l\le D$, sum evaluations at field elements $t$ with weights $-t^{P-1-l}$. Lower-degree terms vanish by the power sums in the multiplicative group. At degree $l$ the nonzero elements sum to $-1$ before negation. This extracts the desired coefficient.

A request adds $\lambda V(u)$ to one slot from arbitrary initial contents and restores both other slots. For a leaf add directly. Otherwise, for each $s$ recursively add $sV(h)$ to the first scratch slot. For each bit and guess, extract each ordinary factor by adding $tV(a_i)$ to the other scratch slot, evaluating, and undoing by a call with $-t$. Multiply the factors and the main term, weight by $\lambda(-s^{P-1-D})$, and accumulate in the target coordinate. Undo the main child with $-s$. The product has $n+1$ factors of degree at most $W$ in $s$. Only their top coefficients can supply degree $D$. The outer extraction therefore gives precisely the local equation, with no saved copy of a scratch vector.

## What still occupies the stack

Encode a pair by doubling each bit of the first component as $0b$, appending a one, then the second component. Zero denotes an empty stack. Each continuation stores a request, phase, loop counters and field accumulators. A suspended main-child call has cleared its guess and costs $l=O(J)$ bits. An ordinary-child call can retain the guess and costs $h'=O(kJ)$.

Give a row-$d$ block budget $dF$ and history $H_{d,j}$ budget $dF+h'+(j+1)l$, where $F=h'+(k+2)l$. Moving to an earlier history frees $l$, moving to a block frees at least $h'$, and the previous row's last history has budget $dF-l$. Each child plus continuation fits its parent and the child budget strictly decreases. This proves termination and bounds the suspended stack by $EF=O(BJ)$. Each of three vector slots uses $O(BJ^2)$ bits because field digits have $O(J)$ bits.

## One fixed program

Choose an integer $d_0>q$ and use scale $S=BJ^{d_0+2}$. This also dominates the space for symbol access. Fixed stack routines implement pairing, counters, modular arithmetic and bounded loops. Even trial words have their clock and addresses clipped and finite indices reduced before queries. Encode signed positions and the source tag for $A$. Simulate each tape using the current symbol and two stacks for its sides. Restore the common input head and empty auxiliary stacks after a query. The visited interval bounds each side stack.

The program evaluates the last history from zero slots for each offset, retains one reaching the cap, recomputes it with reused storage and decodes the outcome. Implement each binary stack by a work tape with blank and two bit symbols, pushing by moving and writing and popping by erasing and retreating. Counting intermediate positions gives a fixed bound $u(S+1)$ on the weighted work windows. Finally $J\le3L$ and $k^5\le32T$ give $B\le32T^{2/5}$. Taking $e=d_0+2$ and $c=2(u+1)32\cdot3^e$ yields $b\le cT^{2/5}L^e$ for the same simulator on every promised input. No time bound on the simulator is claimed.

## Formal statement

[`OAI.Fifths.Single.capped`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Main.lean#L39-L43) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/OneTapeSpace.json)

```lean
theorem capped [Fintype X] (A : M.Sym) (p q : ℝ) (hp : 1 ≤ p) (_hq : 1 ≤ q) :
    ∃ (N : TM X Unit M.Outcome) (e : ℕ) (c : ℝ), 0 < c ∧
      ∀ (x : List X) (T : ℕ), 2 ≤ T → M.Access A p q x T →
        ∃ b : ℕ, N.Within (binaryIn x (fun _ => T)) (M.outcome x T) b ∧
          (b:ℝ) ≤ c*(T:ℝ)^exponent*(Log T)^e
```

<details>
<summary>Follow all 49 project modules in dependency order</summary>

1. [`OAI.Computability.SpaceSimulation.Machine`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Machine.lean)
2. [`OAI.Computability.SpaceSimulation.OneTape.Single`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/OneTape/Single.lean)
3. [`OAI.Computability.SpaceSimulation.Binary`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Binary.lean)
4. [`OAI.Computability.SpaceSimulation.Register.Scale`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/Scale.lean)
5. [`OAI.Computability.SpaceSimulation.StackMachine`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/StackMachine.lean)
6. [`OAI.Computability.SpaceSimulation.Stack.Comp`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Stack/Comp.lean)
7. [`OAI.Computability.SpaceSimulation.Stack.Edit`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Stack/Edit.lean)
8. [`OAI.Computability.SpaceSimulation.Stack.Lift`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Stack/Lift.lean)
9. [`OAI.Computability.SpaceSimulation.Register.Ports`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/Ports.lean)
10. [`OAI.Computability.SpaceSimulation.Stack.Duo`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Stack/Duo.lean)
11. [`OAI.Computability.SpaceSimulation.Register.Comp`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/Comp.lean)
12. [`OAI.Computability.SpaceSimulation.Register.Loop`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/Loop.lean)
13. [`OAI.Computability.SpaceSimulation.Stack.Count`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Stack/Count.lean)
14. [`OAI.Computability.SpaceSimulation.Register.Fold`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/Fold.lean)
15. [`OAI.Computability.SpaceSimulation.Register.Arithmetic`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/Arithmetic.lean)
16. [`OAI.Computability.SpaceSimulation.Register.Digits`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/Digits.lean)
17. [`OAI.Computability.SpaceSimulation.OneTape.Layout`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/OneTape/Layout.lean)
18. [`OAI.Computability.SpaceSimulation.Epoch.Core`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Epoch/Core.lean)
19. [`OAI.Computability.SpaceSimulation.OneTape.Wander`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/OneTape/Wander.lean)
20. [`OAI.Computability.SpaceSimulation.Register.Search`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/Search.lean)
21. [`OAI.Computability.SpaceSimulation.Evaluation.Field`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Evaluation/Field.lean)
22. [`OAI.Computability.SpaceSimulation.Evaluation.Interpolation`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Evaluation/Interpolation.lean)
23. [`OAI.Computability.SpaceSimulation.Evaluation.Local`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Evaluation/Local.lean)
24. [`OAI.Computability.SpaceSimulation.Register.Flow`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/Flow.lean)
25. [`OAI.Computability.SpaceSimulation.Evaluation.Circuit`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Evaluation/Circuit.lean)
26. [`OAI.Computability.SpaceSimulation.Epoch.Nodes`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Epoch/Nodes.lean)
27. [`OAI.Computability.SpaceSimulation.Register.Static`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/Static.lean)
28. [`OAI.Computability.SpaceSimulation.Evaluation.Ready`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Evaluation/Ready.lean)
29. [`OAI.Computability.SpaceSimulation.Epoch.Uniform`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Epoch/Uniform.lean)
30. [`OAI.Computability.SpaceSimulation.Stack.PortIO`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Stack/PortIO.lean)
31. [`OAI.Computability.SpaceSimulation.Stack.ToTM`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Stack/ToTM.lean)
32. [`OAI.Computability.SpaceSimulation.Register.Output`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/Output.lean)
33. [`OAI.Computability.SpaceSimulation.Stack.Views`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Stack/Views.lean)
34. [`OAI.Computability.SpaceSimulation.Stack.FromTM`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Stack/FromTM.lean)
35. [`OAI.Computability.SpaceSimulation.Register.External`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Register/External.lean)
36. [`OAI.Computability.SpaceSimulation.OneTape.Supply`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/OneTape/Supply.lean)
37. [`OAI.Computability.SpaceSimulation.OneTape.Control`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/OneTape/Control.lean)
38. [`OAI.Computability.SpaceSimulation.OneTape.Sweeps`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/OneTape/Sweeps.lean)
39. [`OAI.Computability.SpaceSimulation.Evaluation.Next`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Evaluation/Next.lean)
40. [`OAI.Computability.SpaceSimulation.Evaluation.Schedule`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Evaluation/Schedule.lean)
41. [`OAI.Computability.SpaceSimulation.Evaluation.Evaluate`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Evaluation/Evaluate.lean)
42. [`OAI.Computability.SpaceSimulation.Epoch.Agrees`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Epoch/Agrees.lean)
43. [`OAI.Computability.SpaceSimulation.Epoch.Meter`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Epoch/Meter.lean)
44. [`OAI.Computability.SpaceSimulation.Epoch.Theorem`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Epoch/Theorem.lean)
45. [`OAI.Computability.SpaceSimulation.OneTape.Trial`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/OneTape/Trial.lean)
46. [`OAI.Computability.SpaceSimulation.OneTape.Sizes`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/OneTape/Sizes.lean)
47. [`OAI.Computability.SpaceSimulation.OneTape.Caps`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/OneTape/Caps.lean)
48. [`OAI.Computability.SpaceSimulation.OneTape.Growth`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/OneTape/Growth.lean)
49. [`OAI.Computability.SpaceSimulation.Main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Computability/SpaceSimulation/Main.lean)

</details>
