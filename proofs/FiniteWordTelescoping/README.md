# Why a noncommutative product bound grows quadratically

[All proofs](../../README.md) · [Lean source](FiniteWordTelescoping.lean) · [Graph file](narrative.mmd)

For a product of length m, bounds S and D on the contributions from one and two changes give a total bound of mS+m²D under the linear functional.

```mermaid
flowchart TD
    A["First factor and suffix"]
    B["Change in the first factor"]
    C["Original first factor times the suffix difference"]
    D["First bound mB by induction"]
    E["Apply the bound after a fixed increment"]
    F["At most S+mD per position"]
    G["Total at most mS+m²D"]
    A -->|distribute| B
    A -->|distribute| C
    B -->|triangle inequality| D
    C -->|induction| D
    D -->|apply to suffix| E
    E -->|insert original suffix| F
    F -->|reapply bound| G
    D -->|sum over positions| G
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class G result
```

Separate the first factor from the suffix. Expanding the difference yields terms with an original prefix, one increment and an updated suffix, preserving the factor order. If each term has norm at most B after applying the functional, induction gives mB. Now fix the increment and add and subtract the term with the original suffix. This term costs at most S, and the first bound applied to the suffix gives at most mD for the remaining difference. Applying the same bound to the whole product with B = S+mD gives the result.

## Read the proof in Lean

- [`OAI.Kadison.FinitePatching.trace_word_difference_bound`](FiniteWordTelescoping.lean#L40-L68) · [OpenAI Math, lines 40–68](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/Commutator/FiniteWordTelescoping.lean#L40-L68)
- [`OAI.Kadison.FinitePatching.trace_word_second_order_bound`](FiniteWordTelescoping.lean#L70-L103) · [OpenAI Math, lines 70–103](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/Commutator/FiniteWordTelescoping.lean#L70-L103)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
lemma trace_word_difference_bound (τ : A →ₗ[ℂ] ℂ) (old new : I → A)
    (l : List I) (a : A) {B : ℝ} (_hB : 0 ≤ B)
    (h : ∀ s i t, l=s++i::t →
      ‖τ (a*wordProduct old s*new i*wordProduct (fun j => old j+new j) t)‖ ≤ B) :
    ‖τ (a*wordProduct (fun j => old j+new j) l)-τ (a*wordProduct old l)‖ ≤
      (l.length:ℝ)*B
```

```lean
lemma trace_word_second_order_bound (τ : A →ₗ[ℂ] ℂ) (old new : I → A)
    (l : List I) {S D : ℝ} (hS : 0 ≤ S) (hD : 0 ≤ D)
    (hsingle : ∀ s i t, l=s++i::t →
      ‖τ (wordProduct old s*new i*wordProduct old t)‖ ≤ S)
    (hdouble : ∀ s i t j r, l=s++i::(t++j::r) →
      ‖τ (wordProduct old s*new i*wordProduct old t*new j*
        wordProduct (fun k => old k+new k) r)‖ ≤ D) :
    ‖τ (wordProduct (fun i => old i+new i) l)-τ (wordProduct old l)‖ ≤
      (l.length:ℝ)*S+(l.length:ℝ)^2*D
```

</details>
