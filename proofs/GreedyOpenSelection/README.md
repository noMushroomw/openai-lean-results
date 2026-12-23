# Why choosing at most one open set per step suffices

[All proofs](../../README.md) · [Lean source](GreedyOpenSelection.lean) · [Graph file](narrative.mmd)

In a second-countable space, choosing at most one eligible open set per basis element gives a countable family covering every candidate open set still eligible at the end.

```mermaid
flowchart TD
    A["Enumerate a countable basis"]
    B["Choose one eligible set covering Bₙ if possible"]
    C["Increasing finite families with countable union"]
    D["A point in an open set still eligible at the end"]
    E["Find Bₙ containing the point inside that set"]
    F["An eligible candidate covered Bₙ at step n"]
    G["The chosen open set contains the point"]
    A -->|schedule| B
    B -->|induction| C
    C -->|consider point| D
    D -->|openness| E
    E -->|inclusion| F
    C -->|restriction| F
    B -->|selection rule| F
    F -->|cover| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Enumerate the basis. At step n, add one eligible candidate covering Bₙ if one exists. The families grow by at most one member each time, so each stage is finite and their union is countable. For any c still eligible at the end and any x ∈ U(c), choose Bₙ with x ∈ Bₙ ⊆ U(c). The restriction hypothesis gives a candidate d eligible at step n with U(c) ⊆ U(d). This guarantees a choice at step n, and whichever candidate was chosen covers Bₙ and hence x.

## Read the proof in Lean

- [`OAI.CircleDomainRigidity.exists_countable_open_selection`](GreedyOpenSelection.lean#L62-L102) · [OpenAI Math, lines 62–102](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/CircleDomains/Topology/GreedyOpenSelection.lean#L62-L102)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem exists_countable_open_selection [TopologicalSpace X] [SecondCountableTopology X]
    (U : C → Set X) (hU : ∀ c, IsOpen (U c))
    (Allowed : Set C → C → Prop)
    (hrestrict : ∀ {A D : Set C}, A ⊆ D → ∀ c, Allowed D c →
      ∃ d, Allowed A d ∧ U c ⊆ U d) :
    ∃ A : ℕ → Set C,
      A 0 = ∅ ∧ (∀ n, (A n).Finite) ∧ Monotone A ∧
      (∀ n, (A (n + 1) \ A n).Subsingleton) ∧
      (∀ n c, c ∈ A (n + 1) \ A n → Allowed (A n) c) ∧
      (⋃ n, A n).Countable ∧
      ∀ c, Allowed (⋃ n, A n) c → U c ⊆ ⋃ d ∈ ⋃ n, A n, U d
```

</details>
