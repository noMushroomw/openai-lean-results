# Why a two-way deterministic machine still needs many states

[All guides](../../README.md) · [Original Lean file](Main.lean#L10-L16) · [Mermaid graph](narrative.mmd)

A letter is a binary relation on $h$ points. A word is live when its relational product is nonempty. For $h\ge2$ the same nondeterministic machine with $h+3$ states recognizes liveness without moving left under either acceptance convention. Every deterministic two-way recognizer with $s$ states satisfies

$$2^{\lfloor(h-2)/31\rfloor}\le 4(s+\delta)^2,$$

where $\delta=2$ when acceptance requires a positive number of steps, and $\delta=1$ when zero steps are allowed.

```mermaid
flowchart TD
    A["Nonempty relational product"]
    B["Guess a path through the letters"]
    C["One machine with h + 3 states"]
    D["Reduce deterministic acceptance to reachability"]
    E["Encode cells by port pairings"]
    F["Recover all relations from contexts"]
    G["Bound the total rank drop"]
    H["Force a drop at every new edge"]
    I["Exponential lower bound on ports"]
    J["Both state bounds for both conventions"]
    A -->|witness| B
    B -->|track the current point| C
    A -->|test a recognizer| D
    D -->|tours| E
    E -->|compose| F
    F -->|common support| G
    F -->|smaller instance| H
    G -->|sum| I
    H -->|sum| I
    C -->|upper bound| J
    I -->|count ports| J
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class J result
```

A live word supplies a path through its successive relations. The nondeterministic machine guesses the first point at the left marker, follows the path and accepts at the right marker. An empty word still uses the two marker steps.

For positive-step acceptance add a fresh nonaccepting initial state that copies the original first transitions. Under both conventions a rightward sweep then carries each accepting run to a designated endpoint. Local wiring encodes this normalized machine with $4(s+\delta)^2$ ports per side. The tour and coloring test detects reachability even in the presence of loops. Pairings compose across cells. Placing singleton relations on either side of a word tests individual entries of its product, so the pairing representation must distinguish every relation.

## How the rank argument works

Write $L(h)=2^{\lfloor(h-2)/31\rfloor}$. First compress at a minimum-rank idempotent lift of the identity relation. In this smaller representation, permutations lift to units, so conjugation preserves rank. Take an idempotent lift of the identity plus one off-diagonal edge, with rank deficit $c$. A full-rank idempotent would be the identity, so $c\ge1$. This proves the base cases below 33.

For larger $h$, route edges from 16 left points through one middle point to 16 right points. Conjugation gives 32 lifts of the same rank. Each can affect at most $2c$ labels. Filtering out the middle point gives 256 possible edges sharing a support bound of $64c$. This bounds their total rank drop.

Now isolate a single added edge. Discard the middle point and the other 30 endpoints. On the remaining $h-31$ points only that new edge survives beyond the identity. Compress first at the old lift, then at a minimum-rank lift of the local restriction. A step with rank drop $d$ can affect at most $2d$ labels, so induction gives $L(h-31)\le2d$. Adding the 256 steps yields $256L(h-31)\le128c$. Thus $c\ge L(h)$, and the available port count bounds $c$ from above.

## Formal statement

[`OAI.OneWayLiveness.main_theorem`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Main.lean#L10-L16) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/OneWayLiveness.json)

```lean
theorem main_theorem (h : ℕ) (hh : 2 ≤ h) :
    (∃ N : NMachine (Alphabet h) (h + 3), N.NoLeft ∧
      ∀ positive : Bool, N.Recognizes positive (OWL h)) ∧
    (∀ (positive : Bool) (s : ℕ) (D : DMachine (Alphabet h) s),
      D.Recognizes positive (OWL h) →
      2 ^ ((h - 2) / 31) ≤ 4 * (s + if positive then 2 else 1) ^ 2)
```

<details>
<summary>Follow all 16 project modules in dependency order</summary>

1. [`OAI.Combinatorics.Automata.Model`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Model.lean)
2. [`OAI.Combinatorics.Automata.Wiring`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Wiring.lean)
3. [`OAI.Combinatorics.Automata.Cells`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Cells.lean)
4. [`OAI.Combinatorics.Automata.Tours`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Tours.lean)
5. [`OAI.Combinatorics.Automata.Normalization`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Normalization.lean)
6. [`OAI.Combinatorics.Automata.Network`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Network.lean)
7. [`OAI.Combinatorics.Automata.Rank`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Rank.lean)
8. [`OAI.Combinatorics.Automata.Diagram`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Diagram.lean)
9. [`OAI.Combinatorics.Automata.Diagrams`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Diagrams.lean)
10. [`OAI.Combinatorics.Automata.Corners`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Corners.lean)
11. [`OAI.Combinatorics.Automata.Relations`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Relations.lean)
12. [`OAI.Combinatorics.Automata.RankLoss`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/RankLoss.lean)
13. [`OAI.Combinatorics.Automata.Syntactic`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Syntactic.lean)
14. [`OAI.Combinatorics.Automata.Recognition`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Recognition.lean)
15. [`OAI.Combinatorics.Automata.PathNFA`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/PathNFA.lean)
16. [`OAI.Combinatorics.Automata.Main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/Automata/Main.lean)

</details>
