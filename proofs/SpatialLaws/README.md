# Counting direction changes along an active path

[All proofs](../../README.md) · [Lean source](SpatialLaws.lean) · [Graph file](narrative.mmd)

From level b onward, the switching cost is at most 2 plus twice the path’s marking cost plus 2,000,000 times its energy.

```mermaid
flowchart TD
    A["Active path with terminal cap nonzero at x"]
    B["Centers and scales of prefixes"]
    C["Check distances for direction comparison"]
    D["Marked or above the energy threshold"]
    E["Count bad levels using marks and energy"]
    F["Compare adjacent directions at good levels"]
    G["Include the start and combine"]
    A -->|locate prefixes| B
    B -->|distance bound| C
    B -->|threshold| D
    D -->|indicator bound| E
    C -->|compare| F
    E -->|sum| G
    F -->|switching cost| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

The terminal cap function is nonzero at x, so the same point x can be used at every prefix of the path. Record the center, scale and reference direction at each prefix. At an unmarked level with energy at most (1/1000)², the distance bound allows comparison of adjacent directions. At every level the indicator of a bad level is at most the mark plus 1,000,000 times the energy. Sum the switching estimate after b, insert this count and add the starting cost of at most one. The constant 2 covers the endpoint contributions.

## Read the proof in Lean

- [`OAI.ActualMarkTrees.path_switch_bound`](SpatialLaws.lean#L664-L748) · [OpenAI Math, lines 664–748](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/DiskMaximal/SpatialLaws.lean#L664-L748)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem path_switch_bound {N : ℕ} {r R : ℝ} (hr : 0 < r) (hR : 0 ≤ R)
    (hN : R/r+1 ≤ (N:ℝ)) {h : ℂ → ℂ} (hh : Integrable h)
    (hsupp : ∀ y, h y ≠ 0 → ‖y‖ ≤ R) (k : ℕ) (q : Grid N)
    {p : List (Grid N)} (hp : activePath (tree (fun q => vectorMass h r q) k 1 q) p)
    {b : ℕ} (hb : b ≤ p.length) {x : ℂ} (hx : hat r (lastVertex q p) x ≠ 0) :
    pathSwitches h r k x p b ≤ 2+
      2*pathCharge (rootMarkIndicator (1:ℂ) (1/800) (tree (fun q => vectorMass h r q) k 1 q)) p b+
      2000000*pathCharge (pathEnergy h r k q) p b
```

</details>
