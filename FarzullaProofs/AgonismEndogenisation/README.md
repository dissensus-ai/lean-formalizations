# AgonismEndogenisation

Canonical source paper:
- Companion note in preparation (no manuscript yet). Upstream functional:
  papers-official/axiom-of-consent/main_v3_hedged.tex ("The Axiom of Consent",
  arXiv:2601.06692). Upstream control problem: Gonzalez & Quandt, "The Agonism
  Hypothesis" (team state x_{t+1} = f(x_t) + g_A·F_t − g_C·F_t² + noise,
  interior optimum F* = g_A/2g_C).

Lean module(s):
- FarzullaProofs/AgonismEndogenisation/Basic.lean

Scope:
- Endogenises the agonism control coefficients from the consent-friction
  functional by modelling entropy as a function of imposed friction,
  ε(F) = ε₀ − aF + cF², and substituting into F_MF = σ(1+ε)/(1+α). Twenty-three
  theorems: the completing-the-square identity, existence and uniqueness of the
  minimising dose F* = a/(2c), invariance of F* in stakes and alignment (both
  pointwise and as an argmin-set equality), the well-depth identity
  G(0) − G(F*) = σa²/(4c(1+α)) with its comparative statics, the
  correspondence back to g_A/(2g_C) under the cost/good sign flip, and the
  activation-overhead threshold (T6–T8).
- The headline result is `endogenousFriction_argmin_invariant_stakes_alignment`:
  the optimal DOSE of friction moves with neither stakes nor alignment, while
  the PENALTY FOR MIS-DOSING moves with both.
- T6–T8 then DERIVE the trigger rule that Gonzalez & Quandt posit. Their trigger
  fires agonism when the consequence level clears a threshold (their Eq 20), with
  no argument for why a threshold in consequence is the right rule — and after
  the invariance result the obvious argument is unavailable, since the dose does
  not move with stakes. With a fixed activation overhead h > 0, the argument is
  that the optimum does not move but the GAIN from reaching it does: D > h is
  EQUIVALENT to σ > σ_threshold = 4hc(1+α)/a²
  (`wellDepth_gt_overhead_iff_stake_gt_threshold`). The threshold binds
  (`stakeThreshold_pos`), rises in the overhead and in alignment, and falls in
  the entropy-response ratio a²/c. So the rule is not "deliberate more when
  stakes are high" — the dose never moves — but "deliberate AT ALL only when
  stakes are high enough for the invariant dose to repay its fixed overhead".
- Scope of T6–T8: the derivation is the one-shot comparison F = 0 against
  F = F*. It does not show that a trigger rule of their form is optimal in any
  wider policy class, and says nothing about dynamic activation or their other
  trigger conditions. The σ-independence of h (`A-AE-OVERHEAD-FIXED`) is what
  makes a stakes threshold exist at all: if the overhead scaled with stakes,
  σ would cancel out of D > h and no threshold would remain.

Honesty note:
- The ENTROPY BRIDGE is the binding assumption (`A-AE-ENT-BRIDGE` in
  `ASSUMPTIONS_LEDGER.md`), and it is prior to the functional form. The two
  frameworks use "entropy" for different objects. AoC's ε is the proportion of
  affected parties' PREFERENCES the consent-holder does not know
  (`axiom-of-consent/sections/02_axiom.tex` line 142) — a property of a
  delegation relation over a set of affected parties. Gonzalez & Quandt have two
  entropies, both components of their team-state vector: task entropy
  H_t = H(Y | Γ_t) over a TARGET VARIABLE (their Eq 12) and process entropy
  C_t = H(Z_t | Z_{t−1},…,Z_{t−p}) over the COORDINATION STATE (their Eq 15).
  Substituting ε(F) into the AoC functional silently identifies these. Four
  separable gaps: different domains (preferences vs. the value of a target
  variable); different levels (an aggregate over affected parties vs. the
  entropy of a single random variable, with their interaction term explicitly
  dyadic — coordination can fail among agents who are all pairwise well
  aligned); different roles, hence causal direction (ε is a state property
  friction REFLECTS; theirs is what imposed friction ACTS ON); and aggregation
  (ε carries their H_t in its linear term and their C_t in its quadratic term,
  under an unstated weight). Lean does not and cannot verify any of this. Distinct
  from `A-AE-ENT-RANGE-UNCHECKED`, which is about the VALUE of ε staying
  interpretable rather than about the OBJECT being the same.
- The quadratic entropy response ε(F) = ε₀ − aF + cF² is a second MODELLING
  ASSUMPTION (`A-AE-ENT-QUAD`). It is posited, not derived, and Lean does not
  and cannot verify it. Every theorem in this module is conditional on both it
  and the bridge. Nothing here estimates a or c from data, and the
  identification of g_A and g_C is a posited bridge between two models
  (`A-AE-LQ-GAINS`), not a calibration.
- The activation overhead h is a third MODELLING ASSUMPTION
  (`A-AE-OVERHEAD-FIXED`, `A-AE-OVERHEAD-POS`), carried by T6–T8 only. Treating
  it as an additive constant independent of σ and α is a substantive commitment,
  not a normalisation, and nothing here estimates h either.
- The Axiom of Consent entropy-range assumptions are deliberately not imposed
  (`A-AE-ENT-RANGE-UNCHECKED`); see `PaperMap.md` falsification boundaries.

Tiered depth policy:
- Bronze: definitions + 2+ checked claims
- Silver: core theorem family
- Gold: near-parity for formal core

Status (`gold-formal-core-prospective`):
- The depth bar for gold is met — the formal core is complete and closed under its
  own assumptions — but the `-prospective` suffix records that this module is
  formalization-FIRST. There is no manuscript, so there is no formal core for the
  proofs to be at near-parity WITH; the tier describes the Lean, not coverage of a
  paper. The upstream reference in `PaperMap.md` is the source of the FUNCTIONAL
  (`AxiomOfConsent`), not a manuscript of these results.
- The suffix does not relax any gate. `tools/verify_claims_consistency.py` keys its
  gold rules on the substring `gold`, so claim-level assumption tags remain required
  on all 23 gold claims — which is the point, since `A-AE-ENT-BRIDGE` is carried
  per-claim and is the binding conditionality of the whole module.
- Drop the suffix to plain `gold-formal-core` when the companion note exists, and
  replace the `Canonical paper` bullet with its path. Four places carry the status:
  `coverage.json`, this module's `PaperMap.md` `## Status`, the root `README.md`
  coverage table, and `claims_matrix.json` (derived — regenerate, never hand-edit).
