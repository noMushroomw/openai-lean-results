# One time parameter for three complex exponential bounds

[All proofs](../../README.md) · [Lean source](TimedShiftScalars.lean) · [Graph file](narrative.mmd)

When Re z < −|Im z|, taking t = 2/(−Re z) and D = e² bounds the denominator from below, the exponential on the interval from above, and the ratio Dt/‖1−exp(−zt)‖ by 8/‖z‖.

```mermaid
flowchart TD
    A["Negative real part dominates the imaginary part in magnitude"]
    B["Choose t with (−Re z)t = 2"]
    C["Exponential has modulus D"]
    D["Denominator at least D−1 ≥ 2"]
    E["Exponential bounded by D on the interval"]
    F["‖z‖ ≤ 2(−Re z)"]
    G["Ratio at most 8/‖z‖"]
    A -->|positive time| B
    B -->|fix modulus| C
    C -->|reverse triangle| D
    B -->|interval bound| E
    A -->|sector| F
    D -->|denominator| G
    E -->|numerator| G
    F -->|convert| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

The choice of t gives ‖exp(−zt)‖ = D. By the reverse triangle inequality, d = ‖1−exp(−zt)‖ ≥ D−1. Since D ≥ 3, we have d ≥ 2 and D ≤ 2d, so d exceeds any ρ < 2. For 0 ≤ s ≤ t, the real part of z(s−t) is at most 2, so ‖exp(z(s−t))‖ ≤ D as well. Thus Dt/d ≤ 2t = 4/(−Re z). The sector condition gives ‖z‖ ≤ 2(−Re z), yielding the stated bound.

## Read the proof in Lean

- [`OAI.Cotype.timed_shift_negative_data`](TimedShiftScalars.lean#L101-L142) · [OpenAI Math, lines 101–142](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/Cotype/TimedShiftScalars.lean#L101-L142)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem timed_shift_negative_data {ρ : ℝ} (hρ : ρ < 2)
    (z : ℂ) (hneg : z.re < -|z.im|) :
    ∃ t D : ℝ, 0 < t ∧ 0 ≤ D ∧
      ρ ≤ ‖1-Complex.exp (-(z*(t : ℂ)))‖ ∧
      (∀ s ∈ Set.Icc 0 t, Real.exp (z.re*(s-t)) ≤ D) ∧
      D*t / ‖1-Complex.exp (-(z*(t : ℂ)))‖ ≤ 8/‖z‖
```

</details>
