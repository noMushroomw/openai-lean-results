# OpenAI Math · Proofs in Graphs

**18 official main results and 46 guides to individual lemmas.** Each folder pairs the original OpenAI Lean file with an English explanation and an editable proof graph. Blue nodes introduce objects or assumptions. Green marks the conclusion. Each arrow names what the next step uses.

## Start with a question

- [Can one compact set defeat every finite-dimensional target?](proofs/CompactBanach/README.md) See why the proof must build the set before it knows the target.
- [Why does an arbitrarily long path force a contradiction?](proofs/IndependentProducts/README.md) A fixed gain at each step collides with a uniform bound.
- [Why is complementing a two-way automaton expensive?](proofs/TwoWayComplementation/README.md) Follow a chain of relations until two independent costs add up.

## Main results

These targets are listed by their full declaration names in the [OpenAI Math catalog](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/formalization.yaml). The module count includes the file containing the main theorem. Each guide links to the complete dependency list at the same revision.

| Proof guide | Original declaration | Modules |
|---|---|---:|
| [A polynomial with an affine zero fiber that is not a coordinate](proofs/AbhyankarSathaye/README.md) | [Counterexample.lean](proofs/AbhyankarSathaye/Counterexample.lean#L35-L41) | 15 |
| [Why a two-way deterministic machine still needs many states](proofs/OneWayLiveness/README.md) | [Main.lean](proofs/OneWayLiveness/Main.lean#L10-L16) | 16 |
| [Two models at the Hanf number, one isomorphism type in the tail](proofs/CHObstruction/README.md) | [Main.lean](proofs/CHObstruction/Main.lean#L233-L240) | 15 |
| [A geometric action obstructed by three braid chains](proofs/ArtinCAT0/README.md) | [Main.lean](proofs/ArtinCAT0/Main.lean#L53-L61) | 20 |
| [Twelve points on a circle defeat fifty colors](proofs/GrahamSpherical/README.md) | [Main.lean](proofs/GrahamSpherical/Main.lean#L23-L27) | 18 |
| [Bounding the average sensitivity of a polynomial threshold](proofs/GotsmanLinial/README.md) | [Main.lean](proofs/GotsmanLinial/Main.lean#L123-L125) | 22 |
| [Commuting derivations whose common kernel contains no coordinate](proofs/CommutingDerivations/README.md) | [OrdinaryExtraMain.lean](proofs/CommutingDerivations/OrdinaryExtraMain.lean#L25-L85) | 32 |
| [Two kinds of convexity in the dual of a forest space](proofs/ForestSpace/README.md) | [Main.lean](proofs/ForestSpace/Main.lean#L16-L27) | 20 |
| [Two ten-dimensional simplices beat one twenty-dimensional simplex](proofs/ProjectionCounterexample/README.md) | [Counterexample.lean](proofs/ProjectionCounterexample/Counterexample.lean#L96-L99) | 41 |
| [Why independent path products resist convex renorming](proofs/IndependentProducts/README.md) | [WeakNullity.lean](proofs/IndependentProducts/WeakNullity.lean#L203-L206) | 4 |
| [Why forbidding a clique gives a logarithmic gain in independence](proofs/CliqueFreeLog/README.md) | [Main.lean](proofs/CliqueFreeLog/Main.lean#L22-L27) | 31 |
| [The cost of complementing a two-way nondeterministic automaton](proofs/TwoWayComplementation/README.md) | [Main.lean](proofs/TwoWayComplementation/Main.lean#L31-L35) | 19 |
| [How an equivalence of trace cones transports zero ideals](proofs/TraceIdealTransportSupport/README.md) | [IdealTransport.lean](proofs/TraceIdealTransportSupport/IdealTransport.lean#L411-L412) | 3 |
| [Recovering bounded operators in a fourfold spectral band](proofs/BoundedRecovery/README.md) | [Recovery.lean](proofs/BoundedRecovery/Recovery.lean#L227-L234) | 21 |
| [Simulating a time-capped single tape in two-fifths power space](proofs/OneTapeSpace/README.md) | [Main.lean](proofs/OneTapeSpace/Main.lean#L39-L43) | 49 |
| [A nonzero operator with vanishing power growth and a transitive commutant](proofs/BackwardIntertwiners/README.md) | [AlgebraCorollary.lean](proofs/BackwardIntertwiners/AlgebraCorollary.lean#L78-L80) | 23 |
| [One compact doubling set that defeats every finite-dimensional target](proofs/CompactBanach/README.md) | [CompactBanach.lean](proofs/CompactBanach/CompactBanach.lean#L20-L24) | 28 |
| [Covering the exceptions to Talagrand’s discrete convexity theorem](proofs/TalagrandDiscreteConvexity/README.md) | [Main.lean](proofs/TalagrandDiscreteConvexity/Main.lean#L61-L64) | 36 |

## Selected lemmas

The following guides focus on individual arguments within their original modules. They are listed separately from the official main results.

### Three places to start

| Question | What to watch for |
|---|---|
| [Why do the mixed terms vanish?](proofs/FiniteMean/README.md) | A single average cancels a cross term before the second average begins. |
| [Why do two shortest paths agree?](proofs/SprayMinimizerUnique/README.md) | An exact distance across the meeting point rules out a corner. |
| [How can one point avoid countably many closed sets?](proofs/Configurations/README.md) | One algebra map handles every forbidden set at once. |

### Open sets, grids and series

| Proof guide | Lean source |
|---|---|
| [Small open neighborhoods with disjoint closures](proofs/DustCover/README.md) | [DustCover.lean](proofs/DustCover/DustCover.lean) |
| [The reciprocal tail of a doubling sequence](proofs/GeometricTails/README.md) | [GeometricTails.lean](proofs/GeometricTails/GeometricTails.lean) |
| [Why choosing at most one open set per step suffices](proofs/GreedyOpenSelection/README.md) | [GreedyOpenSelection.lean](proofs/GreedyOpenSelection/GreedyOpenSelection.lean) |
| [One dyadic level works for the entire interval](proofs/DyadicPartition/README.md) | [DyadicPartition.lean](proofs/DyadicPartition/DyadicPartition.lean) |
| [Geometric sums on both sides of a scale](proofs/ScaleSums/README.md) | [ScaleSums.lean](proofs/ScaleSums/ScaleSums.lean) |
| [Where to split a sum of growing and decaying powers](proofs/Summation/README.md) | [Summation.lean](proofs/Summation/Summation.lean) |
| [Why the pointwise sum belongs to L²](proofs/L2Series/README.md) | [L2Series.lean](proofs/L2Series/L2Series.lean) |
| [One L² bound for a sequence of selected terms](proofs/L2DominatingSubsequence/README.md) | [L2DominatingSubsequence.lean](proofs/L2DominatingSubsequence/L2DominatingSubsequence.lean) |
| [Why the infinite sums vanish as the mesh shrinks](proofs/GridSummability/README.md) | [GridSummability.lean](proofs/GridSummability/GridSummability.lean) |
| [How area and flux force the identity map](proofs/LengthArea/README.md) | [LengthArea.lean](proofs/LengthArea/LengthArea.lean) |

### Finite sums and algebraic estimates

| Proof guide | Lean source |
|---|---|
| [Why mean squares add on a product](proofs/FiniteMean/README.md) | [FiniteMean.lean](proofs/FiniteMean/FiniteMean.lean) |
| [From a global square integral to a local integral](proofs/CountingDiscard/README.md) | [CountingDiscard.lean](proofs/CountingDiscard/CountingDiscard.lean) |
| [Three moments for a squared difference on an antidiagonal](proofs/Binomial/README.md) | [Binomial.lean](proofs/Binomial/Binomial.lean) |
| [Why a noncommutative product bound grows quadratically](proofs/FiniteWordTelescoping/README.md) | [FiniteWordTelescoping.lean](proofs/FiniteWordTelescoping/FiniteWordTelescoping.lean) |
| [Why every prefix of the layer sequence stays balanced](proofs/BalancedSchedule/README.md) | [BalancedSchedule.lean](proofs/BalancedSchedule/BalancedSchedule.lean) |
| [Canceling a common factor in a determinant comparison](proofs/ExactScalarBounds/README.md) | [ExactScalarBounds.lean](proofs/ExactScalarBounds/ExactScalarBounds.lean) |
| [One time parameter for three complex exponential bounds](proofs/TimedShiftScalars/README.md) | [TimedShiftScalars.lean](proofs/TimedShiftScalars/TimedShiftScalars.lean) |
| [A good-λ estimate for a finite family](proofs/GoodLambda/README.md) | [GoodLambda.lean](proofs/GoodLambda/GoodLambda.lean) |

### Formal groups, algebraic geometry and topology

| Proof guide | Lean source |
|---|---|
| [Why a homogeneous cocycle is a coboundary in characteristic p](proofs/Cocycle/README.md) | [Cocycle.lean](proofs/Cocycle/Cocycle.lean) |
| [Choosing a configuration outside countably many closed sets](proofs/Configurations/README.md) | [Configurations.lean](proofs/Configurations/Configurations.lean) |
| [Why one subdivision threshold works in the quotient](proofs/Singular/README.md) | [Singular.lean](proofs/Singular/Singular.lean) |

### Partial differential equations

| Proof guide | Lean source |
|---|---|
| [Reducing a cutoff estimate to a quartic inequality](proofs/Cutoffs/README.md) | [Cutoffs.lean](proofs/Cutoffs/Cutoffs.lean) |
| [A gradient bound independent of the initial estimate](proofs/LogGradient/README.md) | [LogGradient.lean](proofs/LogGradient/LogGradient.lean) |
| [A Lipschitz bound from a pair of points](proofs/PoissonEstimates/README.md) | [PoissonEstimates.lean](proofs/PoissonEstimates/PoissonEstimates.lean) |
| [A symmetric solution below a given positive solution](proofs/ResolventJets/README.md) | [ResolventJets.lean](proofs/ResolventJets/ResolventJets.lean) |
| [Keeping four derivative estimates at every order](proofs/PositiveJets/README.md) | [PositiveJets.lean](proofs/PositiveJets/PositiveJets.lean) |
| [Why vanishing defect leads to harmonic functions](proofs/DefectLimits/README.md) | [DefectLimits.lean](proofs/DefectLimits/DefectLimits.lean) |
| [A common bound for four terms in the Hessian equation](proofs/TensorCalculus/README.md) | [TensorCalculus.lean](proofs/TensorCalculus/TensorCalculus.lean) |
| [From five coefficient bounds to a derivative bound for the source](proofs/TensorSources/README.md) | [TensorSources.lean](proofs/TensorSources/TensorSources.lean) |
| [A lower bound for the drift Laplacian of the squared third derivatives](proofs/Bernstein/README.md) | [Bernstein.lean](proofs/Bernstein/Bernstein.lean) |
| [A relative bound that holds even at zero defect](proofs/RelativeDerivatives/README.md) | [RelativeDerivatives.lean](proofs/RelativeDerivatives/RelativeDerivatives.lean) |

### Optimal transport and geodesic flow

| Proof guide | Lean source |
|---|---|
| [Why two minimizing geodesics must agree](proofs/SprayMinimizerUnique/README.md) | [SprayMinimizerUnique.lean](proofs/SprayMinimizerUnique/SprayMinimizerUnique.lean) |
| [One quadratic bound with a different index at each point](proofs/FinitePositiveWeight/README.md) | [FinitePositiveWeight.lean](proofs/FinitePositiveWeight/FinitePositiveWeight.lean) |
| [Local quadratic growth under the weak MTW condition](proofs/FiniteActiveGrowth/README.md) | [FiniteActiveGrowth.lean](proofs/FiniteActiveGrowth/FiniteActiveGrowth.lean) |
| [Why a geodesic variation gives a derivative of e/2](proofs/GlobalGauss/README.md) | [GlobalGauss.lean](proofs/GlobalGauss/GlobalGauss.lean) |
| [How a local distance formula determines a geodesic](proofs/MetricCurveLocal/README.md) | [MetricCurveLocal.lean](proofs/MetricCurveLocal/MetricCurveLocal.lean) |
| [Why a minimizing geodesic has no interior conjugate point](proofs/SprayNonconjugacy/README.md) | [SprayNonconjugacy.lean](proofs/SprayNonconjugacy/SprayNonconjugacy.lean) |
| [How the endpoint differential controls the broken action](proofs/DiagonalKernel/README.md) | [DiagonalKernel.lean](proofs/DiagonalKernel/DiagonalKernel.lean) |

### Kernels, scales and limits

| Proof guide | Lean source |
|---|---|
| [Bounding a tail from a single test value](proofs/Ancestry/README.md) | [Ancestry.lean](proofs/Ancestry/Ancestry.lean) |
| [A single matrix for test points and samples](proofs/Reciprocal/README.md) | [Reciprocal.lean](proofs/Reciprocal/Reciprocal.lean) |
| [From a sectorial resolvent bound to a vertical line estimate](proofs/FiniteContour/README.md) | [FiniteContour.lean](proofs/FiniteContour/FiniteContour.lean) |
| [One exceptional set for every radius](proofs/Scales/README.md) | [Scales.lean](proofs/Scales/Scales.lean) |
| [Controlling the negative projection in one direction](proofs/Telescoping/README.md) | [Telescoping.lean](proofs/Telescoping/Telescoping.lean) |
| [Counting direction changes along an active path](proofs/SpatialLaws/README.md) | [SpatialLaws.lean](proofs/SpatialLaws/SpatialLaws.lean) |
| [A gradient bound uniform in the range of radii](proofs/BandBounds/README.md) | [BandBounds.lean](proofs/BandBounds/BandBounds.lean) |
| [Recovering a weak gradient after excluding singular mass](proofs/AbsoluteContinuity/README.md) | [AbsoluteContinuity.lean](proofs/AbsoluteContinuity/AbsoluteContinuity.lean) |

## Source and verification

Each Lean file matches the corresponding Git blob in [OpenAI Math at 25d68c0](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/lean). The main results and their project dependencies were compiled locally with Lean 4.34.1 and the pinned Mathlib version. The theorem types and definitions they reference were compared against the official challenge files. These checks ran locally. We did not run the full official Comparator. To compile a proof, follow the [project build instructions](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/README.md) at that revision. The files rely on imports from the full project.

The English explanations and diagrams draw on [Graph Narrative Agent](https://github.com/noMushroomw/graph_narrative_agent) runs on the original proofs. Lean checks the formal proofs. The guides are reading aids and can be checked against the linked declarations. This is an independent project. The original Lean sources are distributed under the [Apache License 2.0](UPSTREAM_LICENSE).
