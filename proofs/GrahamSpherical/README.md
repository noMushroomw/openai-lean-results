# Twelve points on a circle defeat fifty colors

[All guides](../../README.md) · [Original Lean file](Main.lean#L23-L27) · [Mermaid graph](narrative.mmd)

The proof constructs a particular twelve-point subset of the unit circle. In every positive dimension it gives a coloring of Euclidean space with 50 colors that avoids a monochromatic isometric copy. This single choice of color count disproves the Ramsey property for the set.

```mermaid
flowchart TD
    A["A transcendental parameter t"]
    B["Two rotations of a square"]
    C["Twelve distinct points on one circle"]
    D["A derivation with prescribed speed"]
    E["Distances force a common affine frame"]
    F["A weighted energy sum equal to eight"]
    G["Integer rounding rules out equal colors"]
    H["A spherical set without the Ramsey property"]
    A -->|half-angle formulas| B
    B -->|bound the coordinates| C
    A -->|extend from a basis| D
    C -->|recover inner products| E
    B -->|opposite rotations| F
    D -->|differentiate| F
    E -->|cancel frame terms| F
    F -->|reduce modulo fifty| G
    G -->|every dimension| H
    C -->|witness| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class H result
```

Set $t=\sum_{k\ge1}10^{-k!}$. Adding $1/10$ gives the Liouville number used in the proof, so $t$ is transcendental. The tail estimate gives $0.11<t<0.12$. Put

$$u=\frac{1-t^2}{1+t^2},\qquad v=\frac{2t}{1+t^2}.$$

Start with the four signed coordinate vectors in the plane. Add the two squares obtained by rotating with cosine $u$ and sine $v$ or $-v$. The identity $u^2+v^2=1$ puts all points on the unit circle, and $0<v<u<1$ makes them distinct.

## An invariant independent of the copy

Include $t$ in a transcendence basis, differentiate the corresponding rational-function coordinate and extend over the algebraic extension. In characteristic zero the finite extensions give compatible derivations. Rescale so that $Dt=(1+t^2)/2$. Then $Du=-v$ and $Dv=u$.

Distances recover a common representation $z+xA+yB$ of any isometric copy, with $A,B$ orthonormal. For a point $Y$ let $E(Y)=\sum_j(DY_j)^2$. Weight each rotated square by $1$ and the original square by $-2$. Within a square, opposite vertices cancel the linear terms. The opposite rotations cancel the mixed terms involving frame derivatives. The original square with weight $-2$ cancels the remaining frame and translation terms. The weighted energy is exactly $4(\|A\|^2+\|B\|^2)=8$.

## Why the rounding works

Color $Y$ by $\lfloor3E(Y)\rfloor$ modulo 50. Before rounding, the weighted total is 24. The positive and negative rounding corrections are each in $[0,8)$, so the integer total is strictly between 16 and 32. A monochromatic copy would make it a multiple of 50 because the weights sum to zero. That is impossible in every positive dimension.

## Formal statement

[`OAI.GrahamSpherical.full_main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/Main.lean#L23-L27) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/GrahamSpherical.json)

```lean
theorem full_main : Specification.FullAuthoredResult
```

The following definitions give the scope of the statement.

```lean
def FullAuthoredResult : Prop :=
  witness.ncard = 12 ∧
  witness ⊆ Metric.sphere (0 : Point 2) 1 ∧
  (∀ n : ℕ, 0 < n → ∃ color : Point n → Fin 50, AvoidsCopy witness color) ∧
  ¬ EuclideanRamsey witness

def EuclideanRamsey {d : ℕ} (X : Set (Point d)) : Prop :=
  ∀ r : ℕ, 0 < r → ∃ n : ℕ, 0 < n ∧
    ∀ color : Point n → Fin r,
      ∃ f : X → Point n, Isometry f ∧ ∃ c : Fin r, ∀ x, color (f x) = c
```

<details>
<summary>Follow all 18 project modules in dependency order</summary>

1. [`OAI.Combinatorics.SphericalRamsey.Model`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/Model.lean)
2. [`OAI.Combinatorics.SphericalRamsey.Specification`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/Specification.lean)
3. [`OAI.Combinatorics.SphericalRamsey.Ramsey`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/Ramsey.lean)
4. [`OAI.Combinatorics.SphericalRamsey.Coloring`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/Coloring.lean)
5. [`OAI.Combinatorics.SphericalRamsey.DerivationCoordinates`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/DerivationCoordinates.lean)
6. [`OAI.Combinatorics.SphericalRamsey.EnergyIdentity`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/EnergyIdentity.lean)
7. [`OAI.Combinatorics.SphericalRamsey.MonochromaticObstruction`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/MonochromaticObstruction.lean)
8. [`OAI.Combinatorics.SphericalRamsey.AffineCopyCore`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/AffineCopyCore.lean)
9. [`OAI.Combinatorics.SphericalRamsey.AffineCopy`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/AffineCopy.lean)
10. [`OAI.Combinatorics.SphericalRamsey.CopyInvariant`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/CopyInvariant.lean)
11. [`OAI.Combinatorics.SphericalRamsey.RealTranscendenceBasis`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/RealTranscendenceBasis.lean)
12. [`OAI.Combinatorics.SphericalRamsey.BasisDerivation`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/BasisDerivation.lean)
13. [`OAI.Combinatorics.SphericalRamsey.AlgebraicExtension`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/AlgebraicExtension.lean)
14. [`OAI.Combinatorics.SphericalRamsey.RealDerivation`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/RealDerivation.lean)
15. [`OAI.Combinatorics.SphericalRamsey.Parameter`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/Parameter.lean)
16. [`OAI.Combinatorics.SphericalRamsey.WitnessScalars`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/WitnessScalars.lean)
17. [`OAI.Combinatorics.SphericalRamsey.WitnessCoordinates`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/WitnessCoordinates.lean)
18. [`OAI.Combinatorics.SphericalRamsey.Main`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Combinatorics/SphericalRamsey/Main.lean)

</details>
