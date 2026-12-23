# Reducing a cutoff estimate to a quartic inequality

[All proofs](../../README.md) · [Lean source](Cutoffs.lean) · [Graph file](narrative.mmd)

Set t = r√w. The quantity r²w is exactly t², so a quartic inequality in t gives the desired bound.

```mermaid
flowchart TD
    A["Multiply by r⁴"]
    B["Bound the Laplacian term by Qt²"]
    C["Write the drift bound in quadratic and cubic terms"]
    D["Upper bound for t⁴"]
    E["Absorb the cubic term using a square"]
    F["Bound t² by contradiction"]
    G["Recover the bound for r²w"]
    A -->|laplacian| B
    A -->|drift| C
    B -->|combine| D
    C -->|combine| D
    D -->|complete square| E
    E -->|compare| F
    F -->|substitute| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Multiply the differential inequality by r⁴. Since 0 < r ≤ 1, we can replace extra factors of r in nonnegative lower-order terms by 1. With A = L+p(Q+4B) and C′ = 4pC, the result is t⁴ ≤ L+At²+C′t³. The inequality (t²−C′t)² ≥ 0 absorbs the cubic term, giving t⁴ ≤ 2L+(2A+C′²)t². If t² exceeded 2A+C′²+2L+1, it would exceed 1 and the right side would be strictly below t⁴. This bounds r²w even when w is zero.

## Read the proof in Lean

- [`OAI.DeGiorgi.quartic_cubic_bound`](Cutoffs.lean#L299-L309) · [OpenAI Math, lines 299–309](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/Cutoffs.lean#L299-L309)
- [`OAI.DeGiorgi.cutoff_bernstein_algebra`](Cutoffs.lean#L311-L348) · [OpenAI Math, lines 311–348](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/AllenCahn/Cutoffs.lean#L311-L348)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma quartic_cubic_bound {t L A C : ℝ} (hL : 0 ≤ L) (hA : 0 ≤ A)
    (_hC : 0 ≤ C) (_ht : 0 ≤ t) (h : t ^ 4 ≤ L + A * t ^ 2 + C * t ^ 3) :
    t ^ 2 ≤ 2 * A + C ^ 2 + 2 * L + 1
```

```lean
lemma cutoff_bernstein_algebra {r w lap drv L p Q B C : ℝ}
    (hr : 0 < r) (hr1 : r ≤ 1) (hw : 0 ≤ w) (hL : 0 ≤ L) (hp : 0 ≤ p)
    (hQ : 0 ≤ Q) (hB : 0 ≤ B) (hC : 0 ≤ C)
    (hpde : w ^ 2 ≤ L * (1 + w) + p * (lap - drv))
    (hlap : r ^ 2 * lap ≤ Q * w)
    (hdrv : -(r ^ 2) * drv ≤ 4 * r * w * (B + C * Real.sqrt w)) :
    r ^ 2 * w ≤ 2 * (L + p * (Q + 4 * B)) + (4 * p * C) ^ 2 + 2 * L + 1
```

</details>
