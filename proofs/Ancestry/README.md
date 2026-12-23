# Bounding a tail from a single test value

[All proofs](../../README.md) · [Lean source](Ancestry.lean) · [Graph file](narrative.mmd)

Let r be the value of x on the test vector p. The part of y outside the ancestor set H has norm at most 2√(R²−r²).

```mermaid
flowchart TD
    A["Scale p by r"]
    B["Sum over segments to get β"]
    C["Mean squared error η"]
    D["Mean remainder θ"]
    E["Mean cross product equals r²"]
    F["Bound both parts of the tail"]
    G["Combine the square roots"]
    A -->|segment sums| B
    B -->|error| C
    B -->|remainder| D
    B -->|atom average| E
    C -->|error bound| F
    D -->|reconstruction| F
    F -->|concavity| G
    E -->|total bound| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

For each atom, sum rp over its segments to get replacement coefficients β for the original coefficients a. Let η and θ be the weighted means of ∑(a−β)² and r²−∑β², respectively. The seminorm bound gives θ ≥ 0. The mean of ∑aβ is r² by the identity for the average of the atoms, so expanding the square yields η+θ ≤ R²−r². The error in the tail has norm at most √η. The ancestor and support conditions bound the reconstructed tail by √(η+2θ). Concavity of the square root bounds their sum by 2√(η+θ).

## Read the proof in Lean

- [`OAI.DiamondDistortion.Ancestry.pooled_tail_test`](Ancestry.lean#L949-L1069) · [OpenAI Math, lines 949–1069](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/DiamondDistortion/Ancestry.lean#L949-L1069)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma pooled_tail_test {Ω : Type*} [Fintype Ω] {H K : Finset ι}
    (hH : A.Ancestral (H : Set ι)) (hK : A.Ancestral (K : Set ι))
    {R : ℝ} {x y : A.segments.Dual} (law : A.segments.BipolarLaw Ω R x y)
    (hFK : ∀ ω i,(law.atom ω).family.seg i ⊆ K)
    (hx : ∀ v,v ∉ H → x (A.segments.unitVector v)=0)
    (p : ι →₀ ℝ) (hp : ∀ v,v ∉ H → p v=0) (hpn : A.segments.primalSeminorm p ≤ 1) :
    ‖A.segments.tailDual H y‖ ≤
      2*Real.sqrt (R^2 - (x (A.segments.finiteEmbedding p))^2)
```

</details>
