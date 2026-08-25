# PaperMap: AgonismEndogenisation

## Canonical paper
- Companion note in preparation (no manuscript yet): endogenisation of the Gonzalez-Quandt agonism control coefficients from the Axiom of Consent friction functional (papers-official/axiom-of-consent/main_v3_hedged.tex is the upstream source for the functional itself).

## Lean entrypoints
- FarzullaProofs/AgonismEndogenisation/Basic.lean

## Theorem ID convention
- Manuscript: THM-<paper-slug>-<section>-<index>
- Lean: matching `THM-AgonismEndogenisation-gold-<n>` docstring comment above each theorem declaration.

## Core mapping
- friction-dependent entropy definition (MODELLING ASSUMPTION) -> `entropy`
- endogenised friction functional G(F) = sigma(1+eps(F))/(1+alpha) -> `endogenousFriction`
- optimal friction dose F* = a/(2c) -> `frictionStar`
- friction well depth G(0) - G(F*) -> `wellDepth`
- Gonzalez-Quandt linear-quadratic team-state payoff -> `agonismPayoff`
- endogenised first-order gain g_A = sigma*a/(1+alpha) -> `gainA`
- endogenised curvature cost g_C = sigma*c/(1+alpha) -> `gainC`
- derived stakes threshold sigma_threshold = 4*h*c*(1+alpha)/a^2 -> `stakeThreshold`

## Gold mapping
- THM-AgonismEndogenisation-gold-1 -> `endogenousFriction_eq_friction`
- THM-AgonismEndogenisation-gold-2 -> `frictionStar_pos`
- THM-AgonismEndogenisation-gold-3 -> `endogenousFriction_sub_star`
- THM-AgonismEndogenisation-gold-4 -> `endogenousFriction_star_le`
- THM-AgonismEndogenisation-gold-5 -> `endogenousFriction_star_lt`
- THM-AgonismEndogenisation-gold-6 -> `eq_frictionStar_of_forall_le`
- THM-AgonismEndogenisation-gold-7 -> `endogenousFriction_argmin_eq_singleton`
- THM-AgonismEndogenisation-gold-8 -> `endogenousFriction_minimiser_invariant_stakes_alignment`
- THM-AgonismEndogenisation-gold-9 -> `endogenousFriction_argmin_invariant_stakes_alignment`
- THM-AgonismEndogenisation-gold-10 -> `wellDepth_eq`
- THM-AgonismEndogenisation-gold-11 -> `wellDepth_strict_mono_stake`
- THM-AgonismEndogenisation-gold-12 -> `wellDepth_strict_anti_alignment`
- THM-AgonismEndogenisation-gold-13 -> `agonismPayoff_eq_neg_endogenousFriction`
- THM-AgonismEndogenisation-gold-14 -> `agonism_optimum_eq_frictionStar`
- THM-AgonismEndogenisation-gold-15 -> `agonismPayoff_le_at_frictionStar`
- THM-AgonismEndogenisation-gold-16 -> `activation_warranted_iff_wellDepth_gt_overhead`
- THM-AgonismEndogenisation-gold-17 -> `wellDepth_gt_overhead_iff_stake_gt_threshold`
- THM-AgonismEndogenisation-gold-18 -> `activation_warranted_iff_stake_gt_threshold`
- THM-AgonismEndogenisation-gold-19 -> `stakeThreshold_pos`
- THM-AgonismEndogenisation-gold-20 -> `stakeThreshold_strict_mono_overhead`
- THM-AgonismEndogenisation-gold-21 -> `stakeThreshold_strict_mono_alignment`
- THM-AgonismEndogenisation-gold-22 -> `stakeThreshold_eq_div_ratio`
- THM-AgonismEndogenisation-gold-23 -> `stakeThreshold_strict_anti_ratio`

## Assumption tags
- Quadratic entropy response `eps(F) = eps0 - a*F + c*F^2` (MODELLING ASSUMPTION, not verified by Lean): `A-AE-ENT-QUAD`.
- Identification of the Axiom of Consent `eps` (preference-knowledge loss over affected parties) with the Gonzalez-Quandt entropy on which imposed friction acts (task entropy `H_t = H(Y | Gamma_t)`, Eq 12; process entropy `C_t = H(Z_t | Z_{t-1},...,Z_{t-p})`, Eq 15) (MODELLING ASSUMPTION, NOT VERIFIED BY LEAN and unverifiable by Lean): `A-AE-ENT-BRIDGE`.
- Positive first-order task-entropy reduction (`0 < a`): `A-AE-DOSE-A-POS`.
- Positive second-order process-entropy cost (`0 < c`): `A-AE-DOSE-C-POS`.
- Identification of the agonism gains with `g_A = sigma*a/(1+alpha)`, `g_C = sigma*c/(1+alpha)` under the cost/good sign flip: `A-AE-LQ-GAINS`.
- Optimisation over all real `F` rather than the feasible set `F >= 0`: `A-AE-UNCONSTRAINED`.
- Axiom of Consent entropy-range assumptions deliberately not imposed: `A-AE-ENT-RANGE-UNCHECKED`.
- Ordered-parameter witnesses for comparative statics: `A-AE-ORDERED`.
- Positive activation overhead (`0 < h`): `A-AE-OVERHEAD-POS`.
- Activation overhead is an additive fixed cost, independent of `sigma`, `alpha`, `a`, `c` and the dose `F` (MODELLING ASSUMPTION, not verified by Lean): `A-AE-OVERHEAD-FIXED`.
- Alignment denominator domain (`-1 < alpha`), inherited from the Axiom of Consent: `A-AOC-ALPHA-DOM`.
- Positive stake (`0 < sigma`), inherited from the Axiom of Consent: `A-AOC-SIGMA-POS`.

## Claim-level assumptions
- THM-AgonismEndogenisation-gold-1 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-ENT-RANGE-UNCHECKED`
- THM-AgonismEndogenisation-gold-2 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-A-POS`, `A-AE-DOSE-C-POS`
- THM-AgonismEndogenisation-gold-3 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AOC-ALPHA-DOM`
- THM-AgonismEndogenisation-gold-4 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-UNCONSTRAINED`, `A-AOC-ALPHA-DOM`, `A-AOC-SIGMA-POS`
- THM-AgonismEndogenisation-gold-5 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-UNCONSTRAINED`, `A-AOC-ALPHA-DOM`, `A-AOC-SIGMA-POS`
- THM-AgonismEndogenisation-gold-6 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-UNCONSTRAINED`, `A-AOC-ALPHA-DOM`, `A-AOC-SIGMA-POS`
- THM-AgonismEndogenisation-gold-7 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-UNCONSTRAINED`, `A-AOC-ALPHA-DOM`, `A-AOC-SIGMA-POS`
- THM-AgonismEndogenisation-gold-8 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-UNCONSTRAINED`, `A-AOC-ALPHA-DOM`, `A-AOC-SIGMA-POS`
- THM-AgonismEndogenisation-gold-9 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-UNCONSTRAINED`, `A-AOC-ALPHA-DOM`, `A-AOC-SIGMA-POS`
- THM-AgonismEndogenisation-gold-10 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AOC-ALPHA-DOM`
- THM-AgonismEndogenisation-gold-11 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-A-POS`, `A-AE-DOSE-C-POS`, `A-AE-ORDERED`, `A-AOC-ALPHA-DOM`
- THM-AgonismEndogenisation-gold-12 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-A-POS`, `A-AE-DOSE-C-POS`, `A-AE-ORDERED`, `A-AOC-ALPHA-DOM`, `A-AOC-SIGMA-POS`
- THM-AgonismEndogenisation-gold-13 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-LQ-GAINS`, `A-AOC-ALPHA-DOM`
- THM-AgonismEndogenisation-gold-14 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-LQ-GAINS`, `A-AE-DOSE-C-POS`, `A-AOC-ALPHA-DOM`, `A-AOC-SIGMA-POS`
- THM-AgonismEndogenisation-gold-15 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-LQ-GAINS`, `A-AE-DOSE-C-POS`, `A-AE-UNCONSTRAINED`, `A-AOC-ALPHA-DOM`, `A-AOC-SIGMA-POS`
- THM-AgonismEndogenisation-gold-16 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-OVERHEAD-FIXED`, `A-AOC-ALPHA-DOM`
- THM-AgonismEndogenisation-gold-17 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-OVERHEAD-FIXED`, `A-AOC-ALPHA-DOM`
- THM-AgonismEndogenisation-gold-18 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-OVERHEAD-FIXED`, `A-AOC-ALPHA-DOM`
- THM-AgonismEndogenisation-gold-19 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-OVERHEAD-FIXED`, `A-AE-OVERHEAD-POS`, `A-AOC-ALPHA-DOM`
- THM-AgonismEndogenisation-gold-20 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-OVERHEAD-FIXED`, `A-AE-ORDERED`, `A-AOC-ALPHA-DOM`
- THM-AgonismEndogenisation-gold-21 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-OVERHEAD-FIXED`, `A-AE-OVERHEAD-POS`, `A-AE-ORDERED`
- THM-AgonismEndogenisation-gold-22 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-OVERHEAD-FIXED`
- THM-AgonismEndogenisation-gold-23 -> `A-AE-ENT-QUAD`, `A-AE-ENT-BRIDGE`, `A-AE-DOSE-C-POS`, `A-AE-OVERHEAD-FIXED`, `A-AE-OVERHEAD-POS`, `A-AE-ORDERED`, `A-AOC-ALPHA-DOM`

## Falsification boundaries
- The whole module is conditional on `A-AE-ENT-BRIDGE`, and this is the binding constraint, prior to the functional form. The `eps` of the Axiom of Consent functional is preference-knowledge loss over a set of affected parties (`02_axiom.tex` line 142); the entropy that imposed agonistic friction acts on in Gonzalez-Quandt is task entropy over a target variable `Y` (`H_t = H(Y | Gamma_t)`, Eq 12) and process entropy over the coordination state (`C_t`, Eq 15). If those are not the same object up to a monotone transform, the substitution in `endogenousFriction` is unlicensed and no theorem here transfers to either source framework, however sound the algebra. Four separable failure points: (i) domains — preferences of parties vs. the value of a target variable; (ii) levels — an aggregate over `S_d`, arguably population-level, vs. the entropy of a single random variable, with the interaction term of their model explicitly dyadic (their Eq 13 is a divergence between one human and one AI posterior), so coordination failure among pairwise-well-aligned agents is representable in the AoC quantity and not in theirs; (iii) roles and hence causal direction — `eps` is a state property that friction REFLECTS, whereas their entropy is what imposed friction is designed to ACT ON, so writing `eps` as a function of `F` inverts the AoC dependence; (iv) aggregation — `entropy` carries their `H_t` in its linear term and their `C_t` in its quadratic term, collapsing two coordinates of their state vector with, in their own words, different normative valences into one scalar under an unstated weight. This is distinct from `A-AE-ENT-RANGE-UNCHECKED`, which asks whether the VALUE of `eps` stays interpretable; this asks whether the OBJECT is the same.
- The whole module is also conditional on `A-AE-ENT-QUAD`. If entropy does not respond to imposed friction as `eps0 - a*F + c*F^2`, nothing here applies. The quadratic form is what makes the optimum interior and unique; the fact that `sigma` and `alpha` enter only through the common factor `sigma/(1+alpha)` is what makes the optimum invariant. An entropy response in which stakes or alignment enter the SHAPE (not just the SCALE) of the friction cost would destroy the invariance result — that is the sharpest empirical test of the claim.
- If `c <= 0` the functional is not strictly convex in `F` and `a/(2c)` is not a minimiser (at `c < 0` it is a maximiser; at `c = 0` it is undefined and no interior optimum exists).
- If `a <= 0` the optimal dose is not strictly positive, so the unconstrained optimum leaves the designer's feasible set `F >= 0` and the constrained optimum is the corner `F = 0` — no friction should be imposed at all.
- If `alpha <= -1`, the Axiom of Consent denominator domain fails and every claim here is void.
- The theorems do not impose `0 <= eps(F)`. Where `eps0 < a^2/(4c)` the modelled entropy at the optimum is negative, so `G` is still well-defined algebra but is no longer interpretable as an Axiom of Consent friction level (`A-AE-ENT-RANGE-UNCHECKED`).
- The identification of `g_A` and `g_C` (`A-AE-LQ-GAINS`) is a bridge posited between two models, not a measured calibration. Nothing here estimates `a` or `c` from data.
- Only the one-step, deterministic part of the Gonzalez-Quandt transition is formalized: the persistence term `f(x_t)` is carried as an arbitrary constant `x0` and the noise term is dropped. Multi-period and stochastic optimality are outside the formalized scope. Their `g_A` and `g_C` are functions of the state and of exogenous inputs, `g_A(x_t, e_{t+1})` and `g_C(x_t, e_{t+1})`; here they are constants. Their admissible upper bound `F_bar` on the control (`0 <= F_t <= F_bar`) is not imposed, so `frictionStar_pos` establishes interiority only with respect to the lower end of their feasible set.
- The T6-T8 threshold results are additionally conditional on `A-AE-OVERHEAD-FIXED`, and the `sigma`-independence half of that tag is the sharpest falsification point of the section. The derived STAKES threshold exists only because the activation overhead is a constant. If the overhead scaled with stakes, `h = h0*sigma` for `sigma > 0`, then `D > h` reduces to `a^2/(4c(1+alpha)) > h0` with `sigma` cancelled out: the activation decision would turn on the entropy response and alignment alone, there would be no stakes threshold, and the Gonzalez-Quandt trigger on the consequence level (`K_t > K_bar`, their Eq 20) would remain unmotivated. Verified symbolically. Since plausible readings of procedural cost DO scale with stakes (more parties consulted, higher documentation standards), this is a live empirical question and not a normalisation.
- At `h <= 0` the threshold equivalence still holds but `stakeThreshold` is non-positive, so no positive-stakes region is excluded and there is no trigger rule to derive (`A-AE-OVERHEAD-POS`).
- The threshold is derived for the ONE-SHOT comparison `F = 0` against `F = F*`. It does not establish that a trigger rule of the Gonzalez-Quandt form is optimal within any wider class of policies, nor anything about dynamic or repeated activation, nor about their other trigger conditions (`H_t > H_bar`, `tau_t > tau_bar`). What is established is narrower and specific: given an invariant optimum and a fixed activation cost, a threshold in stakes is implied rather than assumed.
- `stakeThreshold_strict_mono_alignment` does not assume `A-AOC-ALPHA-DOM`; it is true for all real `alpha1 < alpha2`, because `1 + alpha` sits in the numerator of the threshold and the `G`-singularity has cancelled. The domain restriction is still required to read the statement as an Axiom of Consent claim.

## Status
- definitional-algebra-assumption-carried
