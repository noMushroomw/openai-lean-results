# How an equivalence of trace cones transports zero ideals

[All guides](../../README.md) · [Original Lean file](IdealTransport.lean#L411-L412) · [Mermaid graph](narrative.mmd)

Scale a trace toward infinity. Every positive value becomes infinite and every zero stays zero. The resulting weight remembers exactly one closed ideal. Transporting this limit in two ways identifies the image of that ideal.

```mermaid
flowchart TD
    A["Closed two-sided star ideal"]
    B["Hereditary positive cone"]
    C["Zero or infinity weight"]
    D["Finite ideal of an extended trace"]
    E["Ideals correspond to idempotent traces"]
    F["Additive equivalence of trace cones"]
    G["Order isomorphism of ideals"]
    H["Positive cutoffs and lower semicontinuity"]
    I["Unique canonical limit"]
    J["Scalar multiples tend to the zero-ideal weight"]
    K["Two limits on the target cone"]
    L["The zero ideal is transported exactly"]
    A -->|use an approximate identity| B
    B -->|checks additivity| C
    C -->|recover the original ideal| E
    D -->|close the finite domain| E
    E -->|encode inclusion by addition| G
    F -->|preserves idempotents| G
    H -->|recover values by a supremum| I
    E -->|identify the limiting weight| J
    F -->|transport convergence and scaling| K
    J -->|apply on both sides| K
    G -->|identifies the image weight| L
    I -->|equates limits| L
    K -->|provides both candidates| L
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,D,F,H given
    class L result
```

## Recovering an ideal from a weight

Work with complex star-ordered C*-algebras $A,B$, possibly without units. An extended trace on the positive cone takes values in $[0,\infty]$, is additive, zero preserving, positively homogeneous and lower semicontinuous, and takes equal values on $x^*x$ and $xx^*$. Write $E$ for the trace equivalence underlying $F$. It preserves addition, zero and positive scalings, with canonical convergence preserved in both directions. We want the induced order isomorphism $\Phi$ to send the zero ideal of each $\tau$ to that of $E\tau$.

For a closed two-sided star ideal $I$, set $w_I(a)=0$ for positive $a\in I$ and $\infty$ otherwise. Why is this additive? If $x^*x\le b\in I$, take positive contractions $e$ in an approximate identity of $I$. Conjugation by $1-e$ in the unitization gives
$$
(x-xe)^*(x-xe)\le (b-eb)-(b-eb)e.
$$
Thus $\|x-xe\|^2\le2\|b-eb\|\to0$, so $x\in I$. This proves $x^*x\in I$ exactly when $x\in I$. Applying it to $x=\sqrt a$ shows that $0\le a\le b\in I$ implies $a\in I$. A positive sum belongs to $I$ exactly when both summands do. The square criterion gives the trace identity, and closed sublevel sets give lower semicontinuity.

For any trace let $K_\tau$ be the closure of $\{x:\tau(x^*x)<\infty\}$. The bounds
$$
(x+y)^*(x+y)\le2(x^*x+y^*y),\qquad
(xy)^*(xy)\le\|x^*x\|y^*y
$$
give addition and left absorption. Taking adjoints gives right absorption. These properties pass to the closure. The square criterion now gives $K_{w_I}=I$.

## Why addition encodes the order

An additively idempotent trace $\rho$ takes only zero and infinity since a finite value equal to twice itself must vanish. For positive $a\in K_\rho$, functional calculus puts $\sqrt a$ there too. Approximate it by $x_n$ with finite $\rho(x_n^*x_n)$. These values vanish, so lower semicontinuity gives $\rho(a)=0$. Outside $K_\rho$ a finite value would place the square root in the finite domain. Hence $\rho=w_{K_\rho}$.

The bijection $E$ preserves and reflects idempotence. Consequently $\Phi(I)=K_{E(w_I)}$ satisfies $w_{\Phi(I)}=E(w_I)$. Inclusion is encoded by $I\subseteq J$ exactly when $w_I+w_J=w_I$, as testing on $x^*x$ for $x\in I$ shows. Additivity and injectivity therefore transport the order.

## One net with two limits

The weight $s_\tau$ that is zero where $\tau$ vanishes and infinity elsewhere is itself a trace. Its finite sublevel sets are the closed zero set of $\tau$, and a positive sum has trace zero exactly when both summands do. By definition $Z_\tau=K_{s_\tau}$, so $w_{Z_\tau}=s_\tau$.

Write $a_h=(a-h)_+$ via nonunital functional calculus. Canonical convergence to $\rho$ requires for every positive $a$ and $h>0$
$$
\limsup_i f_i(a_h)\le\rho(a)\le\liminf_i f_i(a).
$$
Since $a_h\le a$ and $\|a-a_h\|\le h$, monotonicity and lower semicontinuity give $\rho(a)=\sup_{h>0}\rho(a_h)$. Two limits $\rho,\kappa$ along a nontrivial filter satisfy $\rho(a_h)\le\liminf f_i(a_h)\le\limsup f_i(a_h)\le\kappa(a)$. Take the supremum and reverse the roles to prove uniqueness.

As $r\to\infty$, $r\tau$ converges pointwise to $w_{Z_\tau}$, including at infinite trace values. Pointwise convergence implies canonical convergence by monotonicity. Transport this net through $E$ using the image filter. Its limit becomes $E(w_{Z_\tau})$. But $E(r\tau)=rE(\tau)$, so applying the same argument in $B$ gives the limit $w_{Z_{E\tau}}$. Uniqueness and injectivity of the ideal weights give $\Phi(Z_\tau)=Z_{E\tau}$, with no density assumption on the finite domain.

## Formal statement

[`OAI.TraceConeClassification.TraceConeEquiv.idealOrderIso_zeroIdeal`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/TraceCone/IdealTransport.lean#L411-L412) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/TraceIdealTransportSupport.json)

```lean
theorem idealOrderIso_zeroIdeal (τ : ExtendedTrace A) :
    F.idealOrderIso τ.zeroIdeal = (F.toEquiv τ).zeroIdeal
```

<details>
<summary>Follow all 3 project modules in dependency order</summary>

1. [`OAI.Analysis.TraceCone.Basic`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/TraceCone/Basic.lean)
2. [`OAI.Analysis.TraceCone.FiniteIdeal`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/TraceCone/FiniteIdeal.lean)
3. [`OAI.Analysis.TraceCone.IdealTransport`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/TraceCone/IdealTransport.lean)

</details>
