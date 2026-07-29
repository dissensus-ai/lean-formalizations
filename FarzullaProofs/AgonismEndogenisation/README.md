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
  ε(F) = ε₀ − aF + cF², and substituting into F_MF = σ(1+ε)/(1+α). Fifteen
  theorems: the completing-the-square identity, existence and uniqueness of the
  minimising dose F* = a/(2c), invariance of F* in stakes and alignment (both
  pointwise and as an argmin-set equality), the well-depth identity
  G(0) − G(F*) = σa²/(4c(1+α)) with its comparative statics, and the
  correspondence back to g_A/(2g_C) under the cost/good sign flip.
- The headline result is `endogenousFriction_argmin_invariant_stakes_alignment`:
  the optimal DOSE of friction moves with neither stakes nor alignment, while
  the PENALTY FOR MIS-DOSING moves with both. A stakes-based trigger rule for
  deliberative procedure is therefore justified not because the optimum shifts
  with consequence, but because the gain from hitting it is too small at low
  stakes to repay the procedural overhead.

Honesty note:
- The quadratic entropy response ε(F) = ε₀ − aF + cF² is a MODELLING
  ASSUMPTION (`A-AE-ENT-QUAD` in `ASSUMPTIONS_LEDGER.md`). It is posited, not
  derived, and Lean does not and cannot verify it. Every theorem in this module
  is conditional on it. Nothing here estimates a or c from data, and the
  identification of g_A and g_C is a posited bridge between two models
  (`A-AE-LQ-GAINS`), not a calibration.
- The Axiom of Consent entropy-range assumptions are deliberately not imposed
  (`A-AE-ENT-RANGE-UNCHECKED`); see `PaperMap.md` falsification boundaries.

Tiered depth policy:
- Bronze: definitions + 2+ checked claims
- Silver: core theorem family
- Gold: near-parity for formal core
