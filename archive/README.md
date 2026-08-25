# Archived modules

These modules are **not built, not maintained, and not part of any claim made by this
repository**. They were moved here on 25 August 2026 following an internal audit. They
are retained because the git history is worth keeping and because some of them could be
redone properly; they are not retained as results.

They are excluded from the `FarzullaProofs` Lean library target, so `lake build` does not
compile them. They are pinned to Lean v4.27.0 / Mathlib v4.27.0 and will not build against
current toolchains without work.

## Why these were pulled

An adversarial triage of the whole library asked, for each theorem, whether its proof does
any work. The finding across these nine modules was that they define an elementary
arithmetic operation — addition, subtraction, multiplication, division, absolute value,
squaring — then prove standard facts about that operation under domain vocabulary that
never enters a single statement. The vocabulary is in the module name, the docstrings and
the `PaperMap.md`; it is not in the mathematics.

Per module:

| Module | What it actually defines | Why it was pulled |
|---|---|---|
| `CBDCPrivacy` | `composedEpsilon ε₁ ε₂ := ε₁ + ε₂` | Presented as differential-privacy composition. Never defines a DP mechanism, neighbouring datasets, a measure, or δ. Sequential composition of DP is precisely the theorem that is absent. Any referee who knows DP would read the module as claiming a formalisation that is not there. |
| `AsymptoticProtection` | `kn/(1+kn)` and its complement | Nothing asymptotic is proved. No `Filter`, `Tendsto` or `atTop` anywhere in the module. Three of its claims are three phrasings of `P + G = 1`, one of them by `rfl`. |
| `AutonomousRedteam` | subtraction, division | `residualIncidents_zero_of_ratio_one` states `incidents * (1 - 1) = 0`; neither named function appears in the statement. |
| `AMLParadox` | `amlUtility := tp - penalty * fp` | Every monotonicity runs in the expected direction. No paradox is formalised. The utility function is the same function as `ROMEthics.welfareScore`, under a different name. |
| `MonographQualia` | `qualiaDistance q₁ q₂ := \|q₁ - q₂\|` | The core results are the metric axioms for `\|·\|` on ℝ, three of them one-line calls to `abs_nonneg`, `abs_sub_comm`, `abs_sub_le`. |
| `ConsciousnessNominalisation` | subtraction of two reals | Grounding-gap algebra with no grounding relation defined. |
| `QuantumOscillatory` | `Complex.normSq` | `normSq_nonneg'`, `normSq_mul'`, `normSq_zero'` are one-token aliases of Mathlib lemmas. No Hilbert space, no operator, no measurement. `constructive_interference` evaluates `cos 0 = 1`. |
| `Common/Probability.lean` | nothing | The file in full was `theorem prob_nonneg (p : ℝ) (hp : 0 ≤ p) : 0 ≤ p := hp` and `theorem prob_le_one (p : ℝ) (hp : p ≤ 1) : p ≤ 1 := hp`. Two identity functions, neither about probability — `p` is an arbitrary real. |
| `Common/Relations.lean` | nothing | One trivial declaration. |

## What this does not mean

The Lean in these files type-checks. Nothing here was unsound, and nothing here contained
a false statement. The defect was in what the surrounding documentation claimed the files
established, which is a different and more ordinary failure: the names and the paper maps
described work the proofs did not do.

The corresponding claims have been removed from `README.md`, `coverage.json` and
`claims_matrix.json` rather than restated more carefully, because in these nine cases
there was no accurate restatement short of "this defines arithmetic".
