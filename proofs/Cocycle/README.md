# Why a homogeneous cocycle is a coboundary in characteristic p

[All proofs](../../README.md) · [Lean source](Cocycle.lean) · [Graph file](narrative.mmd)

Over a field K of prime characteristic p, let D be a symmetric homogeneous series of positive degree n in two variables, vanishing on both axes and satisfying the cocycle identity and zero trace condition. Then D = aBₙ for some a in K, where Bₙ = (x+y)ⁿ−xⁿ−yⁿ.

```mermaid
flowchart TD
    A["Differentiate the identity at z = 0"]
    B["Express the partial derivative using c"]
    C["If p does not divide n subtract (c/n)Bₙ"]
    D["For n = p use zero trace"]
    E["For larger multiples of p compare coefficients"]
    F["Vanishing partials force exponents divisible by p"]
    G["Reduce the degree and substitute back"]
    H["Conclude D = aBₙ"]
    A -->|coefficient| B
    B -->|divide| C
    B -->|trace| D
    B -->|digit formula| E
    C -->|remainder| F
    D -->|original series| F
    E -->|original series| F
    F -->|divisible case| G
    F -->|zero remainder| H
    G -->|restore exponents| H
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A given
    class H result
```

Differentiate D(x,y)+D(x+y,z) = D(y,z)+D(x,y+z) in z at zero. If c is the coefficient of xⁿ⁻¹y, this gives ∂ᵧD = c((x+y)ⁿ⁻¹−yⁿ⁻¹). If p does not divide n, subtract (c/n)Bₙ. By symmetry both partial derivatives of the remainder vanish, forcing both exponents of each surviving term to be multiples of p, impossible in degree n. When p divides n and n exceeds p, compare coefficients of x^(n−p)y^(p−1). Differentiation gives zero on the left and Lucas’s theorem gives c on the right. At n = p the pure y terms cancel, so use the trace ∑ᵢD(iT,T) = −cTᵖ = 0 instead. Thus in both divisible cases D = E(xᵖ,yᵖ). Frobenius fixes the prime field and respects addition, so injectivity of this substitution passes the hypotheses to E. Induction at degree n/p and substitution back give the same coefficient a.

## Read the proof in Lean

- [`OAI.HeightThree.HomogeneousCocycle.cocycle_is_coboundary`](Cocycle.lean#L583-L611) · [OpenAI Math, lines 583–611](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Algebra/FormalGroup/Honda/Cocycle.lean#L583-L611)

<details>
<summary>View the declarations</summary>

The source file supplies the surrounding namespace, variables and typeclass instances.

```lean
theorem cocycle_is_coboundary (p : ℕ) [hp : Fact p.Prime] [CharP K p]
    (n : ℕ) (hn : 0<n) (D : MvPowerSeries (Fin 2) K)
    (hD : IsCocycle p D) (hH : D.IsHomogeneous n) :
    ∃ a : K, D=a • coboundary n
```

</details>
