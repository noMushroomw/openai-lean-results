# A polynomial with an affine zero fiber that is not a coordinate

[All guides](../../README.md) · [Original Lean file](Counterexample.lean#L35-L41) · [Mermaid graph](narrative.mmd)

For every $n\ge4$ there is a complex polynomial $F$ whose quotient ring is a polynomial ring in $n-1$ variables, even though no complex algebra automorphism sends a variable to $F$. The two tests use different fibers of the same polynomial.

```mermaid
flowchart TD
    A["Start with h, u, v, w"]
    B["Build a shifted cusp identity"]
    C["On F = 0 choose two plane coordinates"]
    D["Lift using one free parameter"]
    E["The quotient is a polynomial ring"]
    F["On F = -1 find a critical point"]
    G["The chain rule rules out a coordinate"]
    H["Keep both properties in every dimension n ≥ 4"]
    A -->|expand| B
    B -->|specialize| C
    C -->|solve| D
    D -->|invert| E
    B -->|differentiate| F
    F -->|contradict| G
    E -->|adjoin variables| H
    G -->|extend the point| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class H result
```

## Why the zero fiber is easy to parametrize

Set $x=u^3+hv$ and $y=-u^2+hw$. The pure sixth powers cancel in $x^2+y^3$, leaving $hs$ for a polynomial $s$. Shift to $X=x+s^3$ and $Y=y-s^2$. Expanding once more gives

$$X^2+Y^3=s(1+F),\qquad F=h-P-1,\qquad P=-2s^2x+3sy^2-3s^3y.$$

On the zero fiber, $X,Y$ recover $s=X^2+Y^3$, then $x,y$ by reversing the shift and $h=1+P$. To lift back to $u,v,w$, put $G=v+uw$. The equation $hG-yu=x$ admits a free parameter because $h$ and $y$ generate the unit ideal in the auxiliary ring. With $\alpha h+\beta y=1$, take $u=hT-\beta x$ and $G=yT+\alpha x$.

The remaining equations prescribe both $hw$ and $y^2w$. Their compatibility reduces to $x^2+y^3=hs$. Since $h,y^2$ also generate the unit ideal, there is a unique polynomial solution for $w$, and $v=G-uw$. The inverse recovers $T=\alpha u+\beta G$. This yields the three polynomial coordinates on the fiber.

## Why a coordinate is impossible

At $(h,u,v,w)=(2,0,-1/2,1/2)$, one has $s=1$, $X=Y=0$ and $F=-1$. Differentiating the shifted identity forces every partial derivative of $F$ to vanish there. A coordinate would become a variable under the inverse change of coordinates. Differentiating that composite would give a derivative equal to one where the chain rule forces zero.

Adjoining the other variables preserves the quotient description. Extending the critical point by zeros still kills every partial derivative, including the new directions.

## Formal statement

[`OAI.AbhyankarSathaye.exists_noncoordinate_polynomial`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/Counterexample.lean#L35-L41) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/AbhyankarSathaye.json)

```lean
theorem exists_noncoordinate_polynomial (n : ℕ) (hn : 4 ≤ n) :
    ∃ F : MvPolynomial (Fin n) ℂ,
      Nonempty ((MvPolynomial (Fin n) ℂ ⧸ Ideal.span {F}) ≃ₐ[ℂ]
        MvPolynomial (Fin (n - 1)) ℂ) ∧
      ¬ ∃ (equiv : MvPolynomial (Fin n) ℂ ≃ₐ[ℂ] MvPolynomial (Fin n) ℂ)
        (index : Fin n), equiv (MvPolynomial.X index) = F
```

<details>
<summary>Follow all 15 project modules in dependency order</summary>

1. [`OAI.AlgebraicGeometry.AbhyankarSathaye.Identities`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/Identities.lean)
2. [`OAI.AlgebraicGeometry.AbhyankarSathaye.Quotient`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/Quotient.lean)
3. [`OAI.AlgebraicGeometry.AbhyankarSathaye.LiftingIdentities`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/LiftingIdentities.lean)
4. [`OAI.AlgebraicGeometry.AbhyankarSathaye.Reconstruction`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/Reconstruction.lean)
5. [`OAI.AlgebraicGeometry.AbhyankarSathaye.Lifting`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/Lifting.lean)
6. [`OAI.AlgebraicGeometry.AbhyankarSathaye.Plane`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/Plane.lean)
7. [`OAI.AlgebraicGeometry.AbhyankarSathaye.Presentation`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/Presentation.lean)
8. [`OAI.AlgebraicGeometry.AbhyankarSathaye.Fiber`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/Fiber.lean)
9. [`OAI.AlgebraicGeometry.AbhyankarSathaye.FiberFormulas`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/FiberFormulas.lean)
10. [`OAI.AlgebraicGeometry.AbhyankarSathaye.LinearElimination`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/LinearElimination.lean)
11. [`OAI.AlgebraicGeometry.AbhyankarSathaye.LinearPresentation`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/LinearPresentation.lean)
12. [`OAI.AlgebraicGeometry.AbhyankarSathaye.CriticalPoint`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/CriticalPoint.lean)
13. [`OAI.AlgebraicGeometry.AbhyankarSathaye.NonCoordinate`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/NonCoordinate.lean)
14. [`OAI.AlgebraicGeometry.AbhyankarSathaye.Stabilization`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/Stabilization.lean)
15. [`OAI.AlgebraicGeometry.AbhyankarSathaye.Counterexample`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/AlgebraicGeometry/AbhyankarSathaye/Counterexample.lean)

</details>
