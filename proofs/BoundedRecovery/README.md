# Recovering bounded operators in a fourfold spectral band

[All guides](../../README.md) · [Original Lean file](Recovery.lean#L227-L234) · [Mermaid graph](narrative.mmd)

A detector sees positive average energy in narrower and narrower bands. The proof replaces the original vectors by vectors from uniformly bounded algebra elements. One filter sets the initial band. A second filter restores spectral control after truncation.

```mermaid
flowchart TD
    A["Standard modular data"]
    B["A closed graph for the half exponential"]
    C["Reflected data on the commutant"]
    D["A bounded resolvent lift"]
    E["Positive matrix kernels"]
    F["Modular covariance"]
    G["Positive limsup for the fixed mean"]
    H["A subsequence with a uniform margin"]
    I["First spectral filter"]
    J["Simultaneous finite averages"]
    K["Four phases per summand"]
    L["Uniform recovery on the fourfold band"]
    A -->|use the Tomita core| B
    B -->|approximate both graph coordinates| C
    B -->|minimize graph energy and truncate| D
    D -->|sum weak equations| E
    C -->|reverse the inclusion| F
    E -->|take normalized Gaussian averages| F
    G -->|use translation invariance| H
    F -->|keeps averages in the algebra| I
    H -->|retains detection| I
    I -->|control both second moments| J
    J -->|bound detection and fourth moments together| K
    K -->|select a phase after truncation| L
    I -->|filter once more| L
    classDef given fill:#EAF2FC,stroke:#326392,color:#112F4D
    classDef result fill:#CEF3E5,stroke:#15735B,color:#133C32
    class A,G given
    class L result
```

## What the conclusion must keep uniform

The standard modular data consist of a von Neumann algebra $M$ on a complex Hilbert space, a cyclic separating unit vector $\xi$, an antiunitary involution $J$ and a unital star homomorphism $D$ on bounded continuous functions of a real variable. Compactly supported spectral vectors are dense, and the closed Tomita graph has the description below. Write $U_t=D(e^{itu})$ and $\sigma_t(a)=U_taU_{-t}$. Assume that the elements of $M$ fixed at all times are scalar.

For a free ultrafilter containing the tails of the naturals, let $m$ be the ultralimit of averages over $[-k,k]$, taking the zeroth average to be zero. Set $I_d=[s-d,s+d]$. Support in $I$ means that all $D(f)$ for $f$ vanishing there kill the vector. Given unit $h_n$ supported in $I_{\delta_n}$ with positive $\delta_n\to0$ and a bounded complex-linear $T$, assume
$$
L=\limsup_n m(t\mapsto\|TU_t h_n\|^2)>0.
$$
The aim is a strictly increasing subsequence $n_j$ and $v_j\in M$ with a common norm bound, $\|Tv_j\xi\|$ uniformly positive and $v_j\xi$ supported in $I_{4\delta_{n_j}}$.

Compact spectral tests give strong continuity of $U_t$. Shifting the averaging interval by $r$ changes the mean at stage $k$ by at most $\|f\|_\infty |r|/k$. Thus $m$ is translation invariant, positive and unital. Choose $\gamma=L/8$ and successively take late indices with mean above $4\gamma$ and $2\delta_n\le1$.

## Why the averages stay in the algebra

Let $G$ contain $(x,y)$ when $D(e^{\min(n,u)/2})x\to y$. The Tomita assumption identifies the closure of $(a\xi,a^*\xi)$ with the pairs $(x,Jy)$ for $(x,y)\in G$. For $R=D((1+e^{u/2})^{-1})$, multiplication by the cutoff and convergence on compact supports give
$$
(x,y)\in G\quad\Longleftrightarrow\quad R(x+y)=x.
$$
This gives a closed positive graph with the symmetric pairing identity $\langle y,v\rangle=\langle x,w\rangle$ for graph pairs. Testing against $(Rk,k-Rk)$ gives the converse. The identity operator yields $(\xi,J\xi)$ and the pairing gives the reversed pair. Positivity of their difference forces $J\xi=\xi$. Thus $R\xi=\xi/2$ and approximation by multiples of the multiplier of $R-1/2$ puts $\xi$ at spectral value zero. In particular $U_t\xi=\xi$.

The projection onto the closure of $M'\xi$ belongs to $M$ and its complement kills $\xi$, so $M'\xi$ is dense. A bounded sequence $a_n\in M$ with $a_n\xi\to z$ gives a bounded map $b\xi\mapsto bz$ on $M'\xi$. Its extension commutes with $M'$ and represents $z$ in the same norm ball of $M$. Uniform bounds also turn convergence at $\xi$ into strong convergence by approximation on this dense set.

Taking adjoints flips graph pairs to $(Jy,Jx)$. Commutation and the pairing identity put $(Jb\xi,b^*\xi)$ in $G$ for $b\in M'$. For the converse, split $(Jx,y)\in G$ into the two vectors $(x+y)/2,(x-y)/(2i)$ satisfying $(Jz,z)\in G$. Project onto the closure of pairs $(a\xi,\varepsilon az)$. The blocks of this projection $P$ lie in $M'$, and the pairing puts $(-\varepsilon az,a\xi)$ in its orthogonal complement. As $\varepsilon$ decreases to zero the diagonal blocks converge strongly to one and zero. The self-adjoint operators $(P_{21}+P_{12})/(2\varepsilon)$ applied to $\xi$ converge to $z$. Recombining the two approximations gives the commutant core. Spectral reflection $u\mapsto-u$ swaps the graph coordinates, supplying standard data on $M'$.

## From a resolvent to covariance

For $b\in M'$, put $\lambda=e^r$, $w=b\xi$, $z=D((\lambda+e^u)^{-1})w$ and $q=D(e^{u/2}/(\lambda+e^u))w$. The pairs $(z,q),(q,w-\lambda z)$ are in $G$. The excess of $\lambda\|x\|^2+\|y\|^2-2\Re\langle w,x\rangle$ over its value at $(z,q)$ is $\lambda\|x-z\|^2+\|y-q\|^2$ on the graph.

Truncate a core approximant $a$ by $P_K(a)=aK/\max(K,|a|)$ using functional calculus. Factor the removed part as $AB$ with $m_K=\max(K,|a|)$, $c=K/m_K$, $A=a\sqrt{(1-c)/m_K}$ and $B=\sqrt{(1-c)m_K}$. Commutation controls the cross term by $\|b\|(\|A^*\xi\|^2+\|B\xi\|^2)$. The drops in the two squared norms absorb this at $K=1+\|b\|(1+\lambda^{-1})$. Thus bounded approximants still converge at $\xi$, giving a unique $a_r(b)\in M$ with $a_r(b)\xi=z$.

Writing $\varphi(a)=\langle\xi,a\xi\rangle$ and $K_r(b)=e^{r/2}a_r(b)$, the graph pairing yields
$$
e^r\varphi(cK_r(b))+\varphi(K_r(b)c)=e^{r/2}\varphi(bc).
$$
Testing a homogeneous solution against its adjoint proves uniqueness. For the self-adjoint matrix $X_{ij}=K_{r_i-r_j}(b_j^*b_i)$, sum these equations against entries of $Y=Z^*Z$ with row weights $e^{-r_i}$. The weighted diagonal state on $XY+YX$ becomes a sum of squared norms. Taking $Y$ to be the negative part of $X$ forces it to vanish by faithfulness. Two-point comparisons against $K_r(1)=k(r)1$, $k(r)=e^{r/2}/(1+e^r)$, give uniform boundedness.

Average $e^{itr}K_r(b)$ with $e^{-r^2/(4(n+1))}$. Commutation with $M'$ keeps the integral in $M$. Matrix positivity persists because the Gaussian is proportional to the density of a difference of independent Gaussians, so one integrates a positive-definite kernel. The spectral formula $K_r(b)\xi=D(k(r-u))Jb^*\xi$ gives the limit $\kappa(t)U_tJb^*\xi$, where $\kappa$ is the Fourier integral of $k$. Domination by integrable $k$ gives convergence on compact spectral sets and uniform operator bounds give the strong limit in $M$.

Near zero $\kappa(t)>0$. Normalize the limit to a unital map $N$. The two-point matrix inequality gives $N(b)N(b)^*\le N(b^*b)$. The vector state agrees on both sides, so faithfulness and polarization force reversed multiplication. On the dense commutant orbit this identifies $N(b)=\sigma_t(Jb^*J)$. At zero use the reflected data for the reverse inclusion. This yields local covariance of $M$. Subdivide any time into small steps and use negative times to conclude $\sigma_t(M)=M$.

## One choice of times for three estimates

Use a smooth cutoff $\beta$ equal to one on $[-1,1]$ and zero outside $[-2,2]$, with values in $[0,1]$. Fourier inversion realizes $B_d(a)\xi=D(\beta((u-s)/d))a\xi$ by averaging $\sigma_t(a)$ with an integrable kernel of fixed mass in absolute value $F$. Thus $\|B_d(a)\|\le F\|a\|$.

Fix a chosen index and put $\rho=\delta_{n_j}$. Approximate $h_{n_j}$ by $a\xi$ and filter at $\rho$. The multiplier fixes the original vector and is contractive. For $y=B_\rho(a)$ choose the approximation close enough to retain mean above $\gamma$, with $q=\|y\xi\|^2\le4$. The graph formula on $I_{2\rho}$ gives $b=\|y^*\xi\|^2\le e^{s+1}q$.

Take the closed convex hull of the simultaneous orbit of $(y^*y\xi,yy^*\xi)$. The minimum-norm point is fixed. Bounded orbit closure, separation and the scalar centralizer identify it as $(q\xi,b\xi)$. A common finite convex average of $z_i=\sigma_{t_i}(y)$ with probabilities $p_i$ makes $A=\sum p_i z_i^*z_i$ and $B=\sum p_i z_i z_i^*$ close to those scalars on $\xi$. Reverse averaging $B$ and using boundedness to transfer the error to $y\xi$ gives
$$
\varphi(A^2)+\sum p_i\varphi(z_i^*Bz_i)\le(q+1)^2+qb+1\le Q=26+16e^{s+1}.
$$
Translation invariance allows one common shift of the times with $\sum p_i\|Tz_i\xi\|^2\ge\gamma$. The two moment estimates survive because the state is invariant.

## Truncate, then filter again

Set $a_i=\sqrt{p_i}z_i$ and $z=\sum e_i a_i$ for independent uniform fourth roots of unity. Averaging kills unmatched phases. The detector second moment is at least $\gamma$ and
$$
\mathbb E (z^*z)^2=A^2+\sum a_i^*Ba_i-\sum (a_i^*a_i)^2.
$$
The last term removes a double count, so the expected fourth moment in the state is at most $Q$.

Choose $K=1+4\|T\|^2Q/\gamma$. Functional calculus bounds the squared error of truncation on $\xi$ by $K^{-2}\varphi((z^*z)^2)$. Truncation may spread spectral support. Take $v=B_{2\rho}(P_K(z))$ since this filter fixes $z\xi$ and cannot enlarge the error. Then $\|v\|\le FK$, support lies in $I_{4\rho}$ and $\gamma\le2\mathbb E\|Tv\xi\|^2+\gamma/2$. Choosing a maximizing phase tuple gives $\|Tv_j\xi\|\ge\sqrt\gamma/2$ with the same constants for every selected index.

## Formal statement

[`OAI.BoundedRecovery.bounded_recovery`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/Recovery.lean#L227-L234) · [Official target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/BoundedRecovery.json)

```lean
theorem bounded_recovery (S : StandardModularData H) (hscalar : S.ScalarCentralizer)
    (omega : Ultrafilter ℕ) (hfree : (omega : Filter ℕ) ≤ Filter.atTop)
    (T : H →L[ℂ] H) (s : ℝ) (delta : ℕ → ℝ) (hdelta : ∀ n, 0 < delta n)
    (hdelta0 : Tendsto delta atTop (𝓝 0)) (h : ℕ → H) (hunit : ∀ n, ‖h n‖ = 1)
    (hband : ∀ n, S.D.HasSpectralSupport (Icc (s - delta n) (s + delta n)) (h n))
    (hpositive : 0 < Filter.limsup
      (fun n => fixedMean omega (fun t => ‖T (S.D.unitary t (h n))‖ ^ 2)) atTop) :
    RecoveryConclusion S T s delta
```

<details>
<summary>Follow all 21 project modules in dependency order</summary>

1. [`OAI.Analysis.ModularRecovery.Model`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/Model.lean)
2. [`OAI.Analysis.ModularRecovery.SpectralCalculus`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/SpectralCalculus.lean)
3. [`OAI.Analysis.ModularRecovery.TomitaResolvent`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/TomitaResolvent.lean)
4. [`OAI.Analysis.ModularRecovery.PolarCutoff`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/PolarCutoff.lean)
5. [`OAI.Analysis.ModularRecovery.TomitaFundamental`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/TomitaFundamental.lean)
6. [`OAI.Analysis.ModularRecovery.RealGraph`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/RealGraph.lean)
7. [`OAI.Analysis.ModularRecovery.Commutant`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/Commutant.lean)
8. [`OAI.Analysis.ModularRecovery.PositiveKernels`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/PositiveKernels.lean)
9. [`OAI.Analysis.ModularRecovery.KernelContinuity`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/KernelContinuity.lean)
10. [`OAI.Analysis.ModularRecovery.StrongIntegrals`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/StrongIntegrals.lean)
11. [`OAI.Analysis.ModularRecovery.GaussianAverages`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/GaussianAverages.lean)
12. [`OAI.Analysis.ModularRecovery.FourierKernels`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/FourierKernels.lean)
13. [`OAI.Analysis.ModularRecovery.StrongLimits`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/StrongLimits.lean)
14. [`OAI.Analysis.ModularRecovery.FourierOperators`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/FourierOperators.lean)
15. [`OAI.Analysis.ModularRecovery.ModularCovariance`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/ModularCovariance.lean)
16. [`OAI.Analysis.ModularRecovery.ErgodicAverages`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/ErgodicAverages.lean)
17. [`OAI.Analysis.ModularRecovery.FiniteMoments`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/FiniteMoments.lean)
18. [`OAI.Analysis.ModularRecovery.Mean`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/Mean.lean)
19. [`OAI.Analysis.ModularRecovery.FourthMoments`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/FourthMoments.lean)
20. [`OAI.Analysis.ModularRecovery.FourierLocalization`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/FourierLocalization.lean)
21. [`OAI.Analysis.ModularRecovery.Recovery`](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/ModularRecovery/Recovery.lean)

</details>
