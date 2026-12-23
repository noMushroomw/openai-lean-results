# One exceptional set for every radius

[All proofs](../../README.md) · [Lean source](Scales.lean) · [Graph file](narrative.mmd)

Outside a single exceptional set of centers, the sum of the error integrals over the ball is controlled for every radius from 1 to 2 and every kernel sequence satisfying the cancellation conditions.

```mermaid
flowchart TD
    A["Halve the width at each scale"]
    B["Choose exceptional sets by scale"]
    C["Bound the measure of their union"]
    D["Fix a center outside the union"]
    E["Bound successive differences"]
    F["Smoothed integrals approach ball integrals"]
    G["Add the initial bound and all increments"]
    A -->|by scale| B
    B -->|subadditivity| C
    C -->|common set| D
    D -->|cancellation| E
    A -->|decay| E
    A -->|shrinking width| F
    E -->|sum| G
    F -->|limit| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

At each scale of width δₙ, choose a measurable exceptional set. The measure of their union is at most the sum of the individual bounds. This choice precedes the choice of radius or kernels, so every center outside the union satisfies all the scale estimates. Let Pₙ denote the sum of the smoothed integrals. The shell conditions bound each successive difference in norm by (16+4538Cₛ)tδₙ^(1/10). The widths halve at each step, so these bounds form a summable geometric sequence. Adding them to the initial bound and taking the limit gives the estimate for the ball.

## Read the proof in Lean

- [`OAI.LocalCancellation.size_sequence`](Scales.lean#L136-L227) · [OpenAI Math, lines 136–227](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/DiskMaximal/Scales.lean#L136-L227)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem size_sequence {Cs d t : ℝ} (b : ι → ErrorPiece Cs)
    (hCs : 0 ≤ Cs) (hd : 0 < d) (hdq : d ≤ 1/4)
    (hgeom : ∀ δ : ℝ, 0 < δ → δ ≤ d → δ ≤ (δ^(1/5 : ℝ))^2/1600)
    (ht : 0 < t) (hAt : errorPrice b (1/100) ≤ t) :
    ∃ E : Set ℂ, MeasurableSet E ∧
      volume E ≤ ∑' n : ℕ, (
        (ENNReal.ofReal (t*(width d n)^(1/10 : ℝ)))⁻¹ ^ 2 *
          (ENNReal.ofReal (156*width d n/(width d n)^(1/5 : ℝ))*
            ENNReal.ofReal (coarseMass b (width d n) univ)*ENNReal.ofReal (coarseMass b (width d n) univ)) +
        (ENNReal.ofReal (t*(width d n)^(1/10 : ℝ)))⁻¹ *
          ((ENNReal.ofReal (6*Real.pi)*ENNReal.ofReal (2*(200*width d n/((width d n)^(1/5 : ℝ))^2)))*
            ENNReal.ofReal (coarseMass b (width d n) univ))) ∧
      ∀ x ∉ E, ∀ r ∈ Icc (1 : ℝ) 2,
        ∀ k : ∀ n : ℕ, RadiusDensity (r-width d n) (r+width d n)
          ⟨216/width d n, div_nonneg (by norm_num) (width_pos hd n).le⟩,
        (∀ n, t*(width d n)^(1/10 : ℝ) ≤ coarseMass b (width d n) (thinShell x r (width d n)) →
          (∑ j, ∫ y, star (y-x)*((kernel (k (n+1)) x y : ℂ)-kernel (k n) x y)*(b j).density y) = 0) →
        ‖∑ j, ∫ y in Metric.ball x r, (b j).density y‖ ≤
          (1+216*Cs)/d^(1/100 : ℝ)*errorPrice b (1/100)+
          (16+4538*Cs)*t*d^(1/10 : ℝ)/(1-(1/2 : ℝ)^(1/10 : ℝ))
```

</details>
