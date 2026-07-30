# Assumptions Ledger

This ledger defines reusable assumption tags referenced by `PaperMap.md` files.

## Core dynamics tags
- `A-DYN-NOFIX`: update rule has no pointwise fixed point (`forall t x, F t x != x`).
- `A-DYN-VARPATH`: observable path varies over time (`exists t1 t2, path t1 != path t2`).
- `A-DYN-MOVEQ`: moving-equilibrium recursion (`F t (x* t) = x* (t+1)`).

## Discrepancy / dissensus tags
- `A-DISC-EQ0`: discrepancy vanishes on equality (`d a a = 0`).
- `A-DISC-POS`: discrepancy is strictly positive against target trajectory.
- `A-CHASE-EXACT`: exact tracking (path vs itself).
- `A-CHASE-RELAX`: epsilon-relaxation (`eps1 <= eps2`).

## ROM tags
- `A-ROM-ROWSTOCH`: kernel rows sum to 1.
- `A-ROM-SIMPLEX`: state mass sums to 1.
- `A-ROM-L-NN`: legitimacy signal is nonnegative.
- `A-ROM-F-NN`: friction signal is nonnegative.

## Axiom of Consent tags
- `A-AOC-ALPHA-DOM`: alignment denominator domain (`-1 < alpha`).
- `A-AOC-ALPHA-NN`: nonnegative alignment (`0 <= alpha`).
- `A-AOC-SIGMA-NN`: nonnegative stake (`0 <= sigma`).
- `A-AOC-SIGMA-POS`: positive stake (`0 < sigma`).
- `A-AOC-ENT-NN`: nonnegative entropy (`0 <= eps`).

## Consensual Sovereignty tags
- `A-CS-FINITE`: finite index type (`Fintype iota`).
- `A-CS-STAKE-NN`: pointwise nonnegative stakes.
- `A-CS-STAKE-POS-WIT`: existence of strictly positive stake witness.
- `A-CS-VOICE-BOUND`: voice bounded by 1.
- `A-CS-VOICE-MONO`: pointwise voice monotonicity.
- `A-CS-W1-NN`: nonnegative alignment weight.
- `A-CS-W2-NN`: nonnegative performance weight.
- `A-CS-W2-POS`: positive performance weight.

## Identity Thesis tags
- `A-ID-DELTA-IRREFL`: irreflexive distinguishability relation (`forall A, not delta A A`).
- `A-ID-SET-EXT`: set-theoretic extensional instance modeled by inequality (`delta A B := A != B`).
- `A-ID-CPLX-STD`: standard complex-number field structure (`Complex` over `Real`).
- `A-ID-ENCODING`: encoding-specific interpretation for Von Neumann vs Zermelo constructions.

## Quantum Oscillatory tags
- `A-QO-CPLX`: amplitudes and intensity are modeled in standard complex arithmetic (`Complex.normSq` semantics).
- `A-QO-TRIG`: trigonometric equalities rely on standard real cosine identities.
- `A-QO-ORTHO`: cross-term orthogonality witness is explicitly provided (`cross term = 0`).

## Semantic Vision tags
- `A-SV-FINSET`: semantic units are represented as finite sets with standard card/intersection/union behavior.
- `A-SV-UNION-NONEMPTY`: non-empty union witness (`0 < (A ∪ B).card`) is provided where required.
- `A-SV-DISJOINT`: disjointness witness is provided for maximal-distance identities.

## Genre Mimicry tags
- `A-GM-TOTAL-POS`: total/sample denominator is strictly positive.
- `A-GM-COUNT-BOUNDS`: numerator-order/count-bounds assumptions are provided (`0 <= d`, `d <= t`, or monotone variants).
- `A-GM-ODDS-DOM`: odds argument remains in open interval `(0,1)`.

## Asymptotic Protection tags
- `A-AP-NONNEG`: protection parameters are nonnegative (`0 <= k`, `0 <= n`).
- `A-AP-DEN-POS`: denominator-domain condition (`0 < 1 + k*n`).
- `A-AP-EFFORT-MONO`: ordered effort inputs for monotonic comparisons (`n1 <= n2`).

## CBDC Privacy tags
- `A-CBDC-ADD-COMP`: privacy composition is modeled as additive epsilon accounting.
- `A-CBDC-EPS-NN`: epsilon budgets are nonnegative.
- `A-CBDC-STEPS-MONO`: step counts are compared under an order witness (`n <= m`).
- `A-CBDC-AVG-NORM`: average-normalization algebra for two-step composition rewrites.

## AML Paradox tags
- `A-AML-LINEAR-UTILITY`: utility model is linear (`tp - penalty*fp`).
- `A-AML-TOTAL-POS`: normalized rates/advantages use strictly positive total volume.
- `A-AML-NONNEG`: nonnegative penalty/false-positive assumptions for anti-monotonicity statements.

## Autonomous Redteam tags
- `A-AR-LINEAR-RESIDUAL`: residual incidents are modeled linearly (`incidents - blocked`).
- `A-AR-INC-POS`: incident baseline is strictly positive where ratio normalization is used.
- `A-AR-BOUNDS`: bound/order assumptions are supplied (`0 <= blocked <= incidents` or ordered ratios).

## Consciousness Nominalisation tags
- `A-CN-LINEAR-GAP`: nominalisation gap is modeled linearly (`nominal - grounded`).
- `A-CN-NORM-DEN`: normalized deficit denominator is strictly positive (`|nominal| + 1`).
- `A-CN-GROUNDED-MONO`: grounding variables are ordered for monotonic comparisons.
- `A-CN-ZERO-CHAR`: zero-characterization lemmas for real-valued grounding gap forms.

## Monograph Qualia tags
- `A-MQ-ABS-METRIC`: qualia distance uses absolute-value real metric form.
- `A-MQ-ENERGY-SQ`: qualia energy is modeled as squared distance.
- `A-MQ-TRIANGLE`: triangle inequality inherited from absolute-value metric geometry.
- `A-MQ-ZERO-CHAR`: zero-characterization lemmas over real distance/energy forms.

## ROM Ethics tags
- `A-RE-LINEAR-WELFARE`: welfare is linear (`benefit - weight*harm`).
- `A-RE-FRICTION-DOM`: friction/denominator domain ensures valid survival normalization.
- `A-RE-WEIGHT-NN`: ethical weight is nonnegative for anti-harm monotonicity.
- `A-RE-AOC-ROM-BRIDGE`: bridge uses AoC friction monotonicity and ROM survival monotonicity assumptions.
- `A-RE-WELFARE-NN`: welfare is assumed nonnegative for sign/bound survival claims.

## Regime Tenure tags
- `A-RT-LINEAR-BURDEN`: capacity drain is linear (burden `gamma*kappa*F - r`; coupled `gamma*kappa*(1-L)*F - r`) with tenure law `T = C0/b`.
- `A-RT-RESERVES-POS`: initial suppression capacity is strictly positive (`0 < C0`).
- `A-RT-BURDEN-POS`: draining-regime witness (`0 < burden`).
- `A-RT-COST-POS`: unit suppression cost is positive (`0 < gamma*kappa`, or componentwise positivity).
- `A-RT-REPL-NN`: replenishment is nonnegative (`0 <= r`).
- `A-RT-GATE-LINEAR`: legitimacy gate is linear (`g(L) = 1 - L`).
- `A-RT-ORDERED`: ordered-parameter witnesses for comparative statics (`F1 < F2`, `r1 < r2`, etc.).

## Agonism Endogenisation tags
- `A-AE-ENT-QUAD`: **MODELLING ASSUMPTION — NOT VERIFIED BY LEAN.** Entropy responds to
  imposed friction as `eps(F) = eps0 - a*F + c*F^2` with `a > 0`, `c > 0`, `eps0 >= 0`.
  Rationale (posited, not derived): imposed friction reduces TASK entropy at first order
  and raises PROCESS entropy at second order, with no linear process term because at
  `F = 0` there is no deliberative process to destabilise. Lean checks only the algebra
  that FOLLOWS from this functional form; it cannot check that real deliberative systems
  obey it. Every claim in the `AgonismEndogenisation` module is conditional on it. In
  particular the quadratic form is what makes the optimum interior and unique, and the
  cancellation of the common factor `sigma/(1+alpha)` is what makes it invariant — a
  different entropy response would generally destroy both.
- `A-AE-ENT-BRIDGE`: **MODELLING ASSUMPTION — NOT VERIFIED BY LEAN, AND UNVERIFIABLE BY
  LEAN.** The `eps` of the Axiom of Consent friction functional is identified with (or
  taken to be a monotone transform of) the entropy quantity on which imposed agonistic
  friction acts in the Gonzalez-Quandt model. This is the substitution that produces
  every result in the `AgonismEndogenisation` module, and it is not licensed by either
  source. The two frameworks use "entropy" for different objects:
  - **AoC `eps`.** `axiom-of-consent/sections/02_axiom.tex` line 123 gives the range
    (`eps(d,t) in [0,1]`, "the information entropy"); line 142 gives the substance:
    "**Entropy ($\varepsilon$)** captures information loss in the consent-holding
    relationship---the proportion of affected parties' preferences that the
    consent-holder does not know or cannot implement." It is a property of a DELEGATION
    RELATION over a set `S_d` of affected parties.
  - **Gonzalez-Quandt entropy.** Two distinct components of their team-state vector
    `x_t` (their Eq 11): `H_t = H(Y | Gamma_t)` (Eq 12), task entropy — unresolved
    uncertainty over the live hypothesis space for a TARGET VARIABLE `Y`, conditional on
    the public team record `Gamma_t`; and `C_t = H(Z_t | Z_{t-1},...,Z_{t-p})` (Eq 15),
    process entropy over the team's coordination state `Z_t`. Imposed friction is
    posited to reduce the first and raise the second.

  Four distinct gaps, none of which Lean can close:
  1. **Different domains.** AoC's `eps` ranges over the PREFERENCES of affected parties;
     `H_t` ranges over the VALUE OF A TARGET VARIABLE `Y`. Not knowing what people want
     and not knowing what the world is are different ignorances, and nothing in either
     source connects them.
  2. **Different levels.** AoC's `eps` is an aggregate over a set of affected parties
     (`S_d`), arguably population-level; `H_t` is the entropy of a single random
     variable, and the disagreement term that carries the interaction (`D_t =
     JSD(p_t^H, p_t^A)`, Eq 13) is explicitly DYADIC — one human posterior, one AI
     posterior. Coordination can fail among agents who are all pairwise well aligned,
     and a dyadic entropy cannot represent that failure. Collapsing the population-level
     object into a dyadic one discards exactly the system-level dispersion the AoC
     quantity is meant to carry.
  3. **Different roles, hence different causal direction.** In AoC, `eps` is a STATE
     PROPERTY that friction REFLECTS: `F` is emergent, and `eps` is one of its
     arguments. In Gonzalez-Quandt, entropy is what imposed friction is designed to ACT
     ON: `F_t` is a control input and `H_t`, `C_t` are what it moves. `entropy` in this
     module writes `eps` as a FUNCTION OF `F`, which requires reading the AoC argument
     as a response variable. That inverts the AoC direction of dependence.
  4. **Two of their coordinates collapsed into one of ours.** `entropy` puts their task
     entropy in the linear term (`-a*F`) and their process entropy in the quadratic term
     (`+c*F^2`), so the single scalar `eps` simultaneously carries `H_t` and `C_t` —
     which are separate components of `x_t` with, in their own words, "different
     normative valences". The aggregation weight is unstated and unidentified.

  Distinct from `A-AE-ENT-RANGE-UNCHECKED`: that tag concerns whether the VALUE of `eps`
  stays inside the interpretable range; this tag concerns whether the OBJECT is the same
  thing at all. A model could satisfy either while violating the other. Lean checks the
  algebra downstream of the substitution and says nothing about the substitution itself.
  Every claim in the `AgonismEndogenisation` module is conditional on this tag exactly as
  much as on `A-AE-ENT-QUAD`.
- `A-AE-DOSE-A-POS`: positive first-order task-entropy reduction (`0 < a`).
- `A-AE-DOSE-C-POS`: positive second-order process-entropy cost (`0 < c`).
- `A-AE-LQ-GAINS`: the Gonzalez-Quandt linear-quadratic gains are identified with the
  endogenised coefficients `g_A = sigma*a/(1+alpha)` and `g_C = sigma*c/(1+alpha)`, and
  their team state is treated as the negated friction cost (sign flip: cost minimised
  vs good maximised).
- `A-AE-UNCONSTRAINED`: optimisation ranges over all real `F`, not the designer's
  feasible set `F >= 0`. Harmless under `A-AE-DOSE-A-POS`/`A-AE-DOSE-C-POS`, since
  `frictionStar_pos` puts the optimum strictly inside `F > 0`.
- `A-AE-ENT-RANGE-UNCHECKED`: the Axiom of Consent entropy-domain assumptions
  (`A-AOC-ENT-NN`, and the paper's `eps` in `[0,1]`) are NOT imposed here. Under
  `A-AE-ENT-QUAD` the modelled entropy at the optimum is `eps0 - a^2/(4c)`, which is
  negative whenever `eps0 < a^2/(4c)`. The algebra is unaffected; the reading of `G` as
  an Axiom-of-Consent friction level is not valid on that region. This is a claim about
  the VALUE of `eps`; for whether the OBJECT is the same across the two frameworks see
  `A-AE-ENT-BRIDGE`, which is independent of it.
- `A-AE-ORDERED`: ordered-parameter witnesses for comparative statics
  (`sigma1 < sigma2`, `alpha1 < alpha2`, `h1 < h2`, `a1^2/c1 < a2^2/c2`).
- `A-AE-OVERHEAD-POS`: positive activation overhead (`0 < h`). Needed for the
  threshold to BIND (`stakeThreshold_pos`) and for the alignment comparative static
  (`stakeThreshold_strict_mono_alignment`); the threshold EQUIVALENCE itself
  (`wellDepth_gt_overhead_iff_stake_gt_threshold`) holds for every real `h`. At
  `h <= 0` there is no activation decision to make: the procedure is free or
  self-financing and should always be run, so no trigger rule is derivable.
- `A-AE-OVERHEAD-FIXED`: **MODELLING ASSUMPTION — NOT VERIFIED BY LEAN.** The
  activation overhead is an ADDITIVE CONSTANT `h`, incurred on activation, and
  independent of stakes `sigma`, alignment `alpha`, the entropy-response parameters
  `a`, `c`, and the dose `F` actually chosen. Two parts, both posited:
  (i) *Additive and separate from the dose cost.* The cost of the dose is already
      inside `G` through the `+c*F^2` term; `h` is a distinct fixed cost of running
      the process at all (convening, recording, adjudicating). If the true cost were
      wholly proportional to `F`, it would be absorbed into `a` and no separate
      activation decision would exist.
  (ii) *Independent of `sigma`.* This is what makes the derived STAKES threshold
      exist, and it is the sharpest falsification point of T6-T8. If the overhead
      scaled with stakes, `h = h0*sigma` with `sigma > 0`, then
      `D > h` becomes `a^2/(4c(1+alpha)) > h0`, from which `sigma` has cancelled
      entirely: the activation condition would be a condition on the ENTROPY
      RESPONSE and alignment, with no stakes threshold at all, and the Gonzalez-Quandt
      trigger on the consequence level `K_t` would remain unmotivated. Plausible
      readings of procedural cost do scale with stakes (more parties consulted,
      more adjudication, higher documentation standards), so this is a substantive
      commitment and not a harmless normalisation. Lean checks the algebra under the
      fixed-cost reading and cannot check the reading.

## Reading rule
A theorem claim is valid only under the tags listed for that claim in its `PaperMap.md` mapping.
