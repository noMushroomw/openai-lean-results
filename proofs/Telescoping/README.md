# Controlling the negative projection in one direction

[All proofs](../../README.md) · [Lean source](Telescoping.lean) · [Graph file](narrative.mmd)

The cone, cancellation and concentration conditions bound the negative part of the ball integral projected onto a fixed unit vector e.

```mermaid
flowchart TD
    A["Negative projection Nᵢ"]
    B["No earlier active scale"]
    C["Sum increments from the start"]
    D["Last earlier active scale j"]
    E["Use a shell concentration point"]
    F["One increment at j covers the gap"]
    G["Combine at the last active scale"]
    H["Pass to the ball integral"]
    A -->|initial case| B
    B -->|telescope| C
    A -->|later case| D
    D -->|cancellation| E
    E -->|bridge gap| F
    C -->|initial bound| G
    F -->|later bound| G
    G -->|limit| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class H result
```

Let Pᵢ be the sum of the kernel integrals of the main and error densities, and put Nᵢ = max(0,−⟨e,Pᵢ⟩). Before the first active scale, the cone condition bounds Nᵢ by the norm of the error. The initial bound and successive increments control this stretch. If j is the last active scale before n, use a point of concentration in the shell to correct the kernel difference. Cancellation at both endpoints gives Nₙ ≤ Nⱼ + incⱼ across the whole gap. Iterating this estimate and summing the tenth roots of the widths gives the bound in the limit as the kernels approach the ball.

## Read the proof in Lean

- [`OAI.LocalCancellation.direction_sequence_point`](Telescoping.lean#L396-L523) · [OpenAI Math, lines 396–523](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/DiskMaximal/Telescoping.lean#L396-L523)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma direction_sequence_point {Cs κ d t r : ℝ} {e : ℂ} (a : ConeDensity e κ)
    (b : ι → ErrorPiece Cs) (he : ‖e‖ = 1) (hκ : 0 < κ)
    (hCs : 0 ≤ Cs) (hd : 0 < d) (hdq : d ≤ 1/4) (hr : r ∈ Icc (1 : ℝ) 2)
    (hAt : errorPrice b (1/100) ≤ t)
    (k : ∀ n : ℕ, RadiusDensity (r-width d n) (r+width d n)
      ⟨216/width d n, div_nonneg (by norm_num) (width_pos hd n).le⟩) (x : ℂ)
    (hM : ∀ n, (∫ y, star (y-x)*(kernel (k n) x y : ℂ)*a.density y)+
      (∑ v, ∫ y, star (y-x)*(kernel (k n) x y : ℂ)*(b v).density y) = 0)
    (hcap : ∀ j, t*(width d j)^(1/10 : ℝ) ≤ coarseMass b (width d j) (thinShell x r (width d j)) →
      (∫ y in Metric.ball x (r-width d j), ‖a.density y‖) ≤
        (errorGapConstant Cs/κ)*t*(width d j)^(-(1/50 : ℝ)) →
      ∃ z ∈ thinShell x r (width d j),
        (∫ y in thinShell x r (width d j) \ Metric.ball z ((width d j)^(1/5 : ℝ)), ‖a.density y‖)+
        coarseMass b (width d j) (thinShell x r (width d j) \ Metric.ball z ((width d j)^(1/5 : ℝ))) ≤
          2*(t*(width d j)^(1/10 : ℝ))) :
    max 0 (-inner ℝ e ((∫ y in Metric.ball x r, a.density y)+(∑ v, ∫ y in Metric.ball x r, (b v).density y))) ≤
      (1+216*Cs)/d^(1/100 : ℝ)*errorPrice b (1/100)+
      directionGapConstant Cs κ*t*d^(1/10 : ℝ)/(1-(1/2 : ℝ)^(1/10 : ℝ))
```

</details>
