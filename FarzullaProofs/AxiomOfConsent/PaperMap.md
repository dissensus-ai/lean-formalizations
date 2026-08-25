# PaperMap: AxiomOfConsent

> **RETRACTED MAPPING — 30 July 2026.**
>
> This module formalises `friction σ α ε = σ(1+ε)/(1+α)`, a closed form that has been
> retracted. It is not the first-order expansion of expected delegation regret about the
> origin under any DGP: there is no first-order term in ε (Θ(√ε) cusp at 0⁺, sign
> belief-model-dependent, ε-exponent flips sign with α); α is not identified, since
> `E[G](α) = E[G](−α)` is an exact distributional identity; and the σ result is a units
> identity rather than a comparative static.
>
> The declarations named below are valid statements about that formula. **What is
> withdrawn is the mapping from them to the manuscript's claims**, and with it the
> previous "12/12 match" claim.
>
> | Declaration | Disposition |
> |---|---|
> | `friction_strict_anti_alignment` | Withdrawn — alignment effect dies on identification |
> | `friction_strict_mono_entropy`, `friction_mono_entropy` | Withdrawn — non-monotone under every belief model |
> | `friction_at_perfect_alignment`, `friction_ge_half_stake` | Withdrawn with the σ/2 baseline |
> | `friction_unbounded` | Withdrawn — downstream of the retracted signed denominator |
> | `friction_strict_mono_stake`, `friction_stake_linear`, `friction_mono_stake` | Units identity, not a comparative static; also subject to an unresolved normalisation question |
> | `friction_zero_of_stake_zero`, `stake_zero_of_friction_zero`, `friction_eq_zero_iff`, `friction_pos` | Statement retained, **proof retired** — the result survives on a quantization/deadband argument not formalised here |
> | `friction_at_zero_alignment`, `friction_at_zero_entropy`, `friction_at_max_entropy`, `friction_le_linear_upper` | Properties of the retracted functional; no current mapping |
>
> The rectified apparatus replaces the single functional with three typed objects:
> `G := W*(principal-executed) − W(realised)`, `F := max(G, 0)`, `B := max(−G, 0)`.

## Canonical paper
- papers-official/axiom-of-consent/main_v3_hedged.tex

## Lean entrypoints
- FarzullaProofs/AxiomOfConsent/Friction.lean
- FarzullaProofs/AxiomOfConsent/Advanced.lean
- FarzullaProofs/AxiomOfConsent/Transfers.lean

## Theorem ID convention
- Manuscript: THM-<paper-slug>-<section>-<index>
- Lean: matching docstring comment above theorem declaration.

## Core mapping (selected)
- friction definition -> `friction`
- Section 2 (zero condition) -> `friction_zero_of_stake_zero`, `stake_zero_of_friction_zero`, `friction_eq_zero_iff`
- Section 2 (monotonicity) -> `friction_strict_anti_alignment`, `friction_strict_mono_stake`, `friction_strict_mono_entropy`
- Section 4 (bounds) -> `friction_pos`, `friction_at_perfect_alignment`, `friction_ge_half_stake`, `friction_unbounded`
- Remark 2.5 quadratic friction definition (formal variant; empirical motivation withdrawn) -> `friction_quad`
- Remark 2.5 / Appendix B.7 quadratic nonnegativity -> `friction_quad_nonneg`
- Remark 2.5 / Appendix B.7 quadratic boundedness (no pole at alpha = -1) -> `friction_quad_le`
- Remark 2.5 / Appendix B.7 maximum friction at zero alignment -> `friction_quad_max_at_zero`
- Remark 2.5 / Appendix B.7 agreement with canonical form at alpha = 0 -> `friction_quad_agrees_at_zero`
- Remark 2.5 / Appendix B.7 agreement with canonical form at alpha = 1 -> `friction_quad_agrees_at_one`

Note: the quadratic form F^(2) is retained in AoC v2 only as a formal
under-determination illustration (desiderata with D6 relaxed to D6'). Its
original empirical motivation (the MARL U-shape) was withdrawn by the
companion MARL study as a sign-blind data-generating-process artifact; the
Lean theorems above are valid independent of empirical adequacy.

## Gold extensions
- THM-aoc-gold-1 -> `friction_mono_entropy`
- THM-aoc-gold-2 -> `friction_mono_stake`
- THM-aoc-gold-3 -> `friction_at_zero_alignment`
- THM-aoc-gold-4 -> `friction_at_zero_entropy`
- THM-aoc-gold-5 -> `friction_le_linear_upper`
- THM-aoc-gold-6 -> `friction_at_max_entropy`

## Transfer mapping
- THM-aoc-transfer-1 -> `aoc_movingEquilibrium`
- THM-aoc-transfer-2 -> `aoc_no_static_if_path_varies`
- THM-aoc-transfer-3 -> `aocPath_nonneg`
- THM-aoc-transfer-4 -> `aoc_dissensus_of_positive_discrepancy`
- THM-aoc-transfer-5 -> `aoc_path_boundedChase_zero`

## Assumption tags
- denominator/positivity claims: `A-AOC-ALPHA-DOM`
- monotonicity in stake/entropy: `A-AOC-SIGMA-NN`, `A-AOC-ENT-NN`, `A-AOC-ALPHA-DOM`
- linear upper bound: `A-AOC-SIGMA-NN`, `A-AOC-ALPHA-NN`, `A-AOC-ENT-NN`
- transfer no-static theorem: `A-DYN-VARPATH`
- transfer dissensus theorem: `A-DISC-EQ0`, `A-DISC-POS`

## Claim-level assumptions
- THM-aoc-gold-1 -> `A-AOC-SIGMA-NN`, `A-AOC-ALPHA-DOM`
- THM-aoc-gold-2 -> `A-AOC-ALPHA-DOM`, `A-AOC-ENT-NN`
- THM-aoc-gold-3 -> `NONE`
- THM-aoc-gold-4 -> `NONE`
- THM-aoc-gold-5 -> `A-AOC-SIGMA-NN`, `A-AOC-ALPHA-NN`, `A-AOC-ENT-NN`
- THM-aoc-gold-6 -> `NONE`
- THM-aoc-transfer-1 -> `A-DYN-MOVEQ`
- THM-aoc-transfer-2 -> `A-DYN-VARPATH`
- THM-aoc-transfer-3 -> `A-AOC-SIGMA-NN`, `A-AOC-ALPHA-DOM`, `A-AOC-ENT-NN`
- THM-aoc-transfer-4 -> `A-DISC-EQ0`, `A-DISC-POS`
- THM-aoc-transfer-5 -> `A-CHASE-EXACT`, `A-DISC-EQ0`

## Falsification boundaries
- If `alpha <= -1`, denominator safety assumptions fail and multiple bounds/monotonicity claims no longer apply.
- If stakes or entropy leave nonnegative domain, monotonicity/bound claims can reverse.
- If path variation witness is absent, no-static transfer theorem is not triggered.

## Status
- retracted-functional
