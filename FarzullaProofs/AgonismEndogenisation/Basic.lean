/-
  AgonismEndogenisation: endogenising the agonism control coefficients from the
  consent-friction functional.

  Two literatures meet here.

  (i) Farzulla, *The Axiom of Consent* (arXiv:2601.06692), gives the friction
      functional F_MF = σ(1+ε)/(1+α) with stake σ > 0, entropy ε, and alignment
      α ∈ (-1, 1]. There friction is an EMERGENT state and a COST: lower is
      better.

  (ii) Gonzalez & Quandt, *The Agonism Hypothesis*, give a DESIGNER-CHOSEN
      friction control input F ≥ 0 in the linear-quadratic team-state transition
      x_{t+1} = f(x_t) + g_A·F_t - g_C·F_t² + noise, with interior optimum
      F* = g_A / (2 g_C). Their g_A and g_C are free, unestimated coefficients,
      and their team state is a GOOD: their optimum is a MAXIMUM. Below, the
      `x₀` argument of `agonismPayoff` carries their persistence term f(x_t);
      every payoff result holds for arbitrary `x₀`.

  This module endogenises (ii) from (i). Model the entropy as responding to
  imposed friction,

      ε(F) = ε₀ - a·F + c·F²,    a > 0, c > 0, ε₀ ≥ 0,

  (imposed friction cuts TASK entropy at first order and raises PROCESS entropy
  at second order; no linear process term because at F = 0 there is no
  deliberative process to destabilise), and substitute into the consent
  functional to obtain G(F) = σ(1 + ε(F))/(1 + α).

  ⚠ TWO MODELLING ASSUMPTIONS, both unverifiable by Lean, carry everything below.

  (A) `A-AE-ENT-QUAD` — the quadratic FORM of the entropy response.

  (B) `A-AE-ENT-BRIDGE` — the identification of the two frameworks' "entropy".
      This one is prior to (A) and at least as load-bearing. AoC's ε is the
      proportion of affected parties' PREFERENCES the consent-holder does not
      know (02_axiom.tex line 142) — a property of a delegation relation over a
      set of affected parties. Gonzalez & Quandt's entropies are the task
      entropy H_t = H(Y | Γ_t) over a TARGET VARIABLE (their Eq 12) and the
      process entropy C_t = H(Z_t | Z_{t-1},…,Z_{t-p}) over the COORDINATION
      STATE (their Eq 15). Substituting a response function defined over
      outcome/process uncertainty into a functional defined over
      preference-knowledge uncertainty is not licensed by either source. The
      domains differ, the levels differ (population-level vs. the dyadic
      human/AI posteriors of their Eq 13 — coordination can fail among agents
      who are all pairwise well aligned), the causal direction differs (ε is a
      state property friction REFLECTS; their entropy is what imposed friction
      ACTS ON), and `entropy` below collapses two of their state coordinates
      into one of ours. See `ASSUMPTIONS_LEDGER.md` for the full entry.

  Lean does not and cannot verify either; every theorem below is conditional on
  both. Each theorem docstring repeats the pair so the conditionality is visible
  at the point of use and not only in a separate markdown file.

  The substantive result is `endogenousFriction_argmin_invariant_stakes_alignment`:
  the optimal DOSE of friction, F* = a/(2c), is independent of stakes and of
  alignment, while `wellDepth_strict_mono_stake` / `wellDepth_strict_anti_alignment`
  show that the PENALTY FOR MIS-DOSING is exactly what moves with them. A
  stakes-based trigger rule for deliberative procedure is therefore justified
  not because the optimum shifts with consequence, but because the gain from
  hitting it is too small at low stakes to repay the procedural overhead.
-/
import Mathlib
import FarzullaProofs.AxiomOfConsent.Friction

namespace FarzullaProofs.AgonismEndogenisation

/-! ## Definitions -/

/-- Entropy as a function of imposed friction: `ε(F) = ε₀ - a·F + c·F²`.

MODELLING ASSUMPTION (`A-AE-ENT-QUAD`): imposed friction reduces TASK entropy at
first order and raises PROCESS entropy at second order, with no linear process
term because at `F = 0` there is no deliberative process to destabilise. This is
posited, not derived, and Lean verifies none of it.

MODELLING ASSUMPTION (`A-AE-ENT-BRIDGE`): the `ε` written here as a function of
`F` is the Axiom-of-Consent `ε` — the proportion of affected parties'
PREFERENCES the consent-holder does not know. What the two response terms
describe is Gonzalez & Quandt's entropy: `-a·F` their task entropy
`H_t = H(Y | Γ_t)` over a TARGET VARIABLE, `+c·F²` their process entropy
`C_t = H(Z_t | Z_{t-1},…,Z_{t-p})` over the COORDINATION STATE. Identifying
those objects is a posited bridge, not a derivation: different domains,
different levels (population-level vs. dyadic), opposite causal direction (`ε`
is a state property friction reflects, theirs is what friction acts on), and two
of their state coordinates collapsed into this one scalar with an unstated
weight. Lean cannot verify any of that. See `ASSUMPTIONS_LEDGER.md`. -/
def entropy (ε₀ a c F : ℝ) : ℝ := ε₀ - a * F + c * F ^ 2

/-- The endogenised friction functional `G(F) = σ(1 + ε(F))/(1 + α)`: the
Axiom-of-Consent friction with the entropy argument made a function of the
imposed friction dose `F`. It is a COST — lower is better.

⚠ THIS DEFINITION IS THE BRIDGE. Writing `entropy` into the `ε` slot of
`AxiomOfConsent.friction` is the single unlicensed step in the module
(`A-AE-ENT-BRIDGE`): it substitutes a response function defined over
outcome/process uncertainty into a functional defined over preference-knowledge
uncertainty. `endogenousFriction_eq_friction` records that the substitution is
literal and adds no new functional form — which is exactly why the whole burden
sits on the identification rather than on the algebra. -/
noncomputable def endogenousFriction (σ α ε₀ a c F : ℝ) : ℝ :=
  σ * (1 + entropy ε₀ a c F) / (1 + α)

/-- The optimal friction dose `F* = a/(2c)`. Note the absence of `σ` and `α`;
`endogenousFriction_argmin_invariant_stakes_alignment` turns that syntactic
observation into a theorem. -/
noncomputable def frictionStar (a c : ℝ) : ℝ := a / (2 * c)

/-- Depth of the friction well: `G(0) - G(F*) = σa²/(4c(1+α))`. This is the
gain from dosing correctly rather than not deliberating at all. -/
noncomputable def wellDepth (σ α a c : ℝ) : ℝ := σ * a ^ 2 / (4 * c * (1 + α))

/-- The DERIVED STAKES THRESHOLD `σ_threshold = 4hc(1+α)/a²`: the level of stakes
at which the well depth exactly repays a fixed activation overhead `h`.

`h > 0` is the procedural cost of running the agonistic process AT ALL, as
distinct from the cost of the dose chosen — the latter is already inside `G` via
the `+cF²` term. Treating it as an additive constant independent of `σ`, `α`, `a`
and `c` is itself a modelling choice (`A-AE-OVERHEAD-POS`,
`A-AE-OVERHEAD-FIXED`), and a consequential one: if the overhead scaled with
stakes, `σ` would cancel out of `D > h` and there would be no stakes threshold at
all. -/
noncomputable def stakeThreshold (α a c h : ℝ) : ℝ := 4 * h * c * (1 + α) / a ^ 2

/-- The Gonzalez–Quandt linear-quadratic team-state payoff
`x(F) = x₀ + g_A·F - g_C·F²`. Their state is a GOOD: this is MAXIMISED. -/
def agonismPayoff (x₀ gA gC F : ℝ) : ℝ := x₀ + gA * F - gC * F ^ 2

/-- Endogenised first-order gain `g_A = σa/(1+α)`. -/
noncomputable def gainA (σ α a : ℝ) : ℝ := σ * a / (1 + α)

/-- Endogenised curvature cost `g_C = σc/(1+α)`. -/
noncomputable def gainC (σ α c : ℝ) : ℝ := σ * c / (1 + α)

/-! ## Link to the Axiom of Consent functional -/

/-- THM-AgonismEndogenisation-gold-1: `G` is literally the Axiom-of-Consent
friction functional evaluated at the friction-dependent entropy. The
endogenisation adds no new functional form.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem endogenousFriction_eq_friction (σ α ε₀ a c F : ℝ) :
    endogenousFriction σ α ε₀ a c F = AxiomOfConsent.friction σ α (entropy ε₀ a c F) := rfl

/-- THM-AgonismEndogenisation-gold-2: the optimal dose is strictly positive, so
the unconstrained optimum is interior to the designer's feasible set `F ≥ 0`.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem frictionStar_pos {a c : ℝ} (ha : 0 < a) (hc : 0 < c) : 0 < frictionStar a c :=
  div_pos ha (by linarith)

/-! ## T1: the completing-the-square identity -/

/-- THM-AgonismEndogenisation-gold-3: the exact shift identity

`G(F) - G(F*) = (σc/(1+α))·(F - F*)²`,  `F* = a/(2c)`.

This single identity carries the minimiser, the invariance, and the well depth.
It is pure algebra: it needs only `1 + α ≠ 0` and `c ≠ 0`, and holds for every
sign of `σ`.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem endogenousFriction_sub_star {α c : ℝ} (hα : -1 < α) (hc : 0 < c) (σ ε₀ a F : ℝ) :
    endogenousFriction σ α ε₀ a c F - endogenousFriction σ α ε₀ a c (frictionStar a c)
      = σ * c / (1 + α) * (F - frictionStar a c) ^ 2 := by
  have hα' : (1 : ℝ) + α ≠ 0 := by linarith
  have hc' : c ≠ 0 := ne_of_gt hc
  unfold endogenousFriction entropy frictionStar
  field_simp
  ring

/-! ## T2: `F* = a/(2c)` is the unique global minimiser -/

/-- THM-AgonismEndogenisation-gold-4: `F*` attains a global minimum of `G`.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem endogenousFriction_star_le {σ α c : ℝ} (hσ : 0 < σ) (hα : -1 < α) (hc : 0 < c)
    (ε₀ a F : ℝ) :
    endogenousFriction σ α ε₀ a c (frictionStar a c) ≤ endogenousFriction σ α ε₀ a c F := by
  have hden : (0 : ℝ) < 1 + α := by linarith
  have hid := endogenousFriction_sub_star hα hc σ ε₀ a F
  have hk : 0 < σ * c / (1 + α) := div_pos (mul_pos hσ hc) hden
  have hnn : 0 ≤ σ * c / (1 + α) * (F - frictionStar a c) ^ 2 :=
    mul_nonneg hk.le (sq_nonneg _)
  linarith

/-- THM-AgonismEndogenisation-gold-5: the minimum is STRICT — every other dose
is strictly worse. `G` is strictly convex, so the minimiser is unique.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem endogenousFriction_star_lt {σ α c : ℝ} (hσ : 0 < σ) (hα : -1 < α) (hc : 0 < c)
    (ε₀ a : ℝ) {F : ℝ} (hF : F ≠ frictionStar a c) :
    endogenousFriction σ α ε₀ a c (frictionStar a c) < endogenousFriction σ α ε₀ a c F := by
  have hden : (0 : ℝ) < 1 + α := by linarith
  have hid := endogenousFriction_sub_star hα hc σ ε₀ a F
  have hk : 0 < σ * c / (1 + α) := div_pos (mul_pos hσ hc) hden
  have hsq : 0 < (F - frictionStar a c) ^ 2 :=
    lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 (sub_ne_zero.mpr hF)))
  have hpos : 0 < σ * c / (1 + α) * (F - frictionStar a c) ^ 2 := mul_pos hk hsq
  linarith

/-- THM-AgonismEndogenisation-gold-6: conversely, ANY global minimiser of `G`
equals `a/(2c)`.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem eq_frictionStar_of_forall_le {σ α ε₀ a c F : ℝ}
    (hσ : 0 < σ) (hα : -1 < α) (hc : 0 < c)
    (hmin : ∀ F', endogenousFriction σ α ε₀ a c F ≤ endogenousFriction σ α ε₀ a c F') :
    F = frictionStar a c := by
  by_contra hne
  have hlt := endogenousFriction_star_lt hσ hα hc ε₀ a hne
  have hle := hmin (frictionStar a c)
  linarith

/-- THM-AgonismEndogenisation-gold-7: the argmin set of `G` is exactly the
singleton `{a/(2c)}`. Note that `σ`, `α` and `ε₀` are universally quantified on
the left while the right mentions none of them — this is the invariance in its
sharpest form.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem endogenousFriction_argmin_eq_singleton {σ α ε₀ a c : ℝ}
    (hσ : 0 < σ) (hα : -1 < α) (hc : 0 < c) :
    {F : ℝ | ∀ F', endogenousFriction σ α ε₀ a c F ≤ endogenousFriction σ α ε₀ a c F'}
      = {frictionStar a c} := by
  ext F
  simp only [Set.mem_setOf_eq, Set.mem_singleton_iff]
  constructor
  · intro hmin
    exact eq_frictionStar_of_forall_le hσ hα hc hmin
  · rintro rfl
    intro F'
    exact endogenousFriction_star_le hσ hα hc ε₀ a F'

/-! ## T3: invariance of the optimal dose (the substantive result) -/

/-- THM-AgonismEndogenisation-gold-8: INVARIANCE, pointwise form. If `F₁`
minimises the endogenised friction at stakes `σ₁` and alignment `α₁`, and `F₂`
minimises it at `σ₂`, `α₂`, then `F₁ = F₂`. The optimal dose of friction does
not move with stakes or with alignment.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem endogenousFriction_minimiser_invariant_stakes_alignment
    {σ₁ σ₂ α₁ α₂ ε₀ a c F₁ F₂ : ℝ}
    (hσ₁ : 0 < σ₁) (hσ₂ : 0 < σ₂) (hα₁ : -1 < α₁) (hα₂ : -1 < α₂) (hc : 0 < c)
    (h₁ : ∀ F, endogenousFriction σ₁ α₁ ε₀ a c F₁ ≤ endogenousFriction σ₁ α₁ ε₀ a c F)
    (h₂ : ∀ F, endogenousFriction σ₂ α₂ ε₀ a c F₂ ≤ endogenousFriction σ₂ α₂ ε₀ a c F) :
    F₁ = F₂ := by
  rw [eq_frictionStar_of_forall_le hσ₁ hα₁ hc h₁, eq_frictionStar_of_forall_le hσ₂ hα₂ hc h₂]

/-- THM-AgonismEndogenisation-gold-9: INVARIANCE, set form. The whole argmin set
is the same object at any two stake/alignment pairs. This is the version worth
citing: independence of `σ` and `α` is a theorem about the optimisation problem,
not an observation about the syntax of `a/(2c)`.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem endogenousFriction_argmin_invariant_stakes_alignment
    {σ₁ σ₂ α₁ α₂ ε₀ a c : ℝ}
    (hσ₁ : 0 < σ₁) (hσ₂ : 0 < σ₂) (hα₁ : -1 < α₁) (hα₂ : -1 < α₂) (hc : 0 < c) :
    {F : ℝ | ∀ F', endogenousFriction σ₁ α₁ ε₀ a c F ≤ endogenousFriction σ₁ α₁ ε₀ a c F'}
      = {F : ℝ | ∀ F', endogenousFriction σ₂ α₂ ε₀ a c F ≤ endogenousFriction σ₂ α₂ ε₀ a c F'} := by
  rw [endogenousFriction_argmin_eq_singleton hσ₁ hα₁ hc,
    endogenousFriction_argmin_eq_singleton hσ₂ hα₂ hc]

/-! ## T4: the well depth scales, and it is what moves with stakes -/

/-- THM-AgonismEndogenisation-gold-10: `G(0) - G(F*) = σa²/(4c(1+α))`. The
foregone gain from not deliberating at all.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem wellDepth_eq {α c : ℝ} (hα : -1 < α) (hc : 0 < c) (σ ε₀ a : ℝ) :
    endogenousFriction σ α ε₀ a c 0 - endogenousFriction σ α ε₀ a c (frictionStar a c)
      = wellDepth σ α a c := by
  have hα' : (1 : ℝ) + α ≠ 0 := by linarith
  have hc' : c ≠ 0 := ne_of_gt hc
  unfold endogenousFriction entropy frictionStar wellDepth
  field_simp
  ring

/-- THM-AgonismEndogenisation-gold-11: the well depth is STRICTLY INCREASING in
stakes. Stakes do not move the optimum; they move the penalty for missing it.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem wellDepth_strict_mono_stake {σ₁ σ₂ α a c : ℝ}
    (hα : -1 < α) (ha : 0 < a) (hc : 0 < c) (h : σ₁ < σ₂) :
    wellDepth σ₁ α a c < wellDepth σ₂ α a c := by
  have hden : (0 : ℝ) < 4 * c * (1 + α) := mul_pos (by linarith) (by linarith)
  unfold wellDepth
  apply div_lt_div_of_pos_right _ hden
  have hsq : 0 < a ^ 2 := pow_pos ha 2
  nlinarith [mul_pos (sub_pos.mpr h) hsq]

/-- THM-AgonismEndogenisation-gold-12: the well depth is STRICTLY DECREASING in
alignment. Better-aligned teams have less to gain from procedure, but they want
the same dose of it.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem wellDepth_strict_anti_alignment {σ α₁ α₂ a c : ℝ}
    (hσ : 0 < σ) (ha : 0 < a) (hc : 0 < c) (hα₁ : -1 < α₁) (h : α₁ < α₂) :
    wellDepth σ α₂ a c < wellDepth σ α₁ a c := by
  unfold wellDepth
  have hden₁ : (0 : ℝ) < 4 * c * (1 + α₁) := mul_pos (by linarith) (by linarith)
  have hnum : (0 : ℝ) < σ * a ^ 2 := mul_pos hσ (pow_pos ha 2)
  refine div_lt_div_of_pos_left hnum hden₁ ?_
  nlinarith [mul_pos (show (0 : ℝ) < 4 * c by linarith) (sub_pos.mpr h)]

/-! ## T5: correspondence with the Gonzalez–Quandt control problem

The sign conventions are opposite — `G` is a cost to be MINIMISED, the agonism
team state is a good to be MAXIMISED — so the bridge is a negation. -/

/-- THM-AgonismEndogenisation-gold-13: with `g_A = σa/(1+α)` and
`g_C = σc/(1+α)`, the agonism payoff at baseline `x₀ = -σ(1+ε₀)/(1+α)` is
EXACTLY the negated endogenised friction. The designer's linear-quadratic good
and the consent-friction cost are the same object up to sign.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem agonismPayoff_eq_neg_endogenousFriction {α : ℝ} (hα : -1 < α) (σ ε₀ a c F : ℝ) :
    agonismPayoff (-(σ * (1 + ε₀) / (1 + α))) (gainA σ α a) (gainC σ α c) F
      = -endogenousFriction σ α ε₀ a c F := by
  have hα' : (1 : ℝ) + α ≠ 0 := by linarith
  unfold agonismPayoff gainA gainC endogenousFriction entropy
  field_simp
  ring

/-- THM-AgonismEndogenisation-gold-14: THE CORRESPONDENCE. The Gonzalez–Quandt
interior optimum `g_A/(2 g_C)`, evaluated at the endogenised coefficients,
reproduces `F* = a/(2c)` exactly. The common factor `σ/(1+α)` cancels in the
ratio — which is precisely the mechanism behind the invariance in
`endogenousFriction_argmin_invariant_stakes_alignment`.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem agonism_optimum_eq_frictionStar {σ α a c : ℝ}
    (hσ : 0 < σ) (hα : -1 < α) (hc : 0 < c) :
    gainA σ α a / (2 * gainC σ α c) = frictionStar a c := by
  have hα' : (1 : ℝ) + α ≠ 0 := by linarith
  have hσ' : σ ≠ 0 := ne_of_gt hσ
  have hc' : c ≠ 0 := ne_of_gt hc
  unfold gainA gainC frictionStar
  field_simp

/-- THM-AgonismEndogenisation-gold-15: and the correspondence respects the sign
flip — `F*` MAXIMISES the agonism payoff, for any baseline `x₀`, exactly as it
MINIMISES the friction cost.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem agonismPayoff_le_at_frictionStar {σ α c : ℝ}
    (hσ : 0 < σ) (hα : -1 < α) (hc : 0 < c) (x₀ a F : ℝ) :
    agonismPayoff x₀ (gainA σ α a) (gainC σ α c) F
      ≤ agonismPayoff x₀ (gainA σ α a) (gainC σ α c) (frictionStar a c) := by
  have hden : (0 : ℝ) < 1 + α := by linarith
  have hid : agonismPayoff x₀ (gainA σ α a) (gainC σ α c) (frictionStar a c)
      - agonismPayoff x₀ (gainA σ α a) (gainC σ α c) F
      = σ * c / (1 + α) * (F - frictionStar a c) ^ 2 := by
    have hα' : (1 : ℝ) + α ≠ 0 := ne_of_gt hden
    have hc' : c ≠ 0 := ne_of_gt hc
    unfold agonismPayoff gainA gainC frictionStar
    field_simp
    ring
  have hk : 0 < σ * c / (1 + α) := div_pos (mul_pos hσ hc) hden
  have hnn : 0 ≤ σ * c / (1 + α) * (F - frictionStar a c) ^ 2 :=
    mul_nonneg hk.le (sq_nonneg _)
  linarith

/-! ## T6–T8: the activation-overhead threshold

Gonzalez & Quandt fire agonism when the decision is "sufficiently consequential":
their trigger requires `K_t > K̄` on a consequence level `K_t` (their Eq 20). They
give no argument for why a threshold in CONSEQUENCE is the right rule, and after
T3 the obvious argument is unavailable — the optimal dose does not move with
stakes, so "higher stakes, more friction" is false in this model.

This section supplies the missing argument. Let `h` be a fixed activation
overhead: the procedural cost of running the agonistic process at all, incurred
on activation, additive, and independent of `σ` and `α` (`A-AE-OVERHEAD-POS`,
`A-AE-OVERHEAD-FIXED`). The gross gain from moving from `F = 0` to `F = F*` is the
well depth `D = σa²/(4c(1+α))` (T4). Activation is warranted exactly when
`D > h`; and because `D` is strictly increasing and LINEAR in `σ` while `F*` does
not move at all, that inequality is EQUIVALENT to a threshold in stakes,

  `σ > σ_threshold = 4hc(1+α)/a²`.

So the trigger rule is not "deliberate more when stakes are high" — the dose
never moves. It is "deliberate AT ALL only when stakes are high enough for the
invariant dose to repay its fixed overhead". The threshold is a derived object,
not a posited one, and its comparative statics (T8) are predictions: better-aligned
teams and costlier procedures need higher stakes before deliberation pays. -/

/-- THM-AgonismEndogenisation-gold-16 (T6): activation is warranted — the gross
gain from moving from `F = 0` to `F = F*` exceeds the activation overhead — iff
the closed-form well depth exceeds `h`. Stated on the primitive functional `G` so
that "warranted" is not defined into existence; the content is T4's identity in
threshold form.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem activation_warranted_iff_wellDepth_gt_overhead {α c : ℝ}
    (hα : -1 < α) (hc : 0 < c) (σ ε₀ a h : ℝ) :
    0 < (endogenousFriction σ α ε₀ a c 0
          - endogenousFriction σ α ε₀ a c (frictionStar a c)) - h
      ↔ h < wellDepth σ α a c := by
  rw [wellDepth_eq hα hc σ ε₀ a, sub_pos]

/-- THM-AgonismEndogenisation-gold-17 (T7): THE DERIVED STAKES THRESHOLD. For
`a ≠ 0`, the well depth repays the overhead iff stakes exceed
`σ_threshold = 4hc(1+α)/a²`. This is the substantive result of the section: a
threshold rule in CONSEQUENCE is derived, not posited, from an invariant optimum
plus a fixed activation cost.

Note what is NOT assumed: the equivalence holds for every real `σ` and `h`,
including `h ≤ 0`. `h > 0` is not needed for the algebra — it is needed for the
threshold to be a binding one (`stakeThreshold_pos`) and for the comparative
statics in `α` (`stakeThreshold_strict_mono_alignment`).
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem wellDepth_gt_overhead_iff_stake_gt_threshold {α a c : ℝ}
    (hα : -1 < α) (ha : a ≠ 0) (hc : 0 < c) (σ h : ℝ) :
    h < wellDepth σ α a c ↔ stakeThreshold α a c h < σ := by
  have hα' : (0 : ℝ) < 1 + α := by linarith
  have hsq : (0 : ℝ) < a ^ 2 := lt_of_le_of_ne (sq_nonneg a) (Ne.symm (pow_ne_zero 2 ha))
  have hden : (0 : ℝ) < 4 * c * (1 + α) := mul_pos (by linarith) hα'
  unfold wellDepth stakeThreshold
  rw [lt_div_iff₀ hden, div_lt_iff₀ hsq]
  constructor <;> intro hx <;> nlinarith [hx]

/-- THM-AgonismEndogenisation-gold-18 (T7, on the primitive): the same threshold
stated directly against `G`. Activation of the agonistic process repays its fixed
overhead iff stakes exceed the derived threshold.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem activation_warranted_iff_stake_gt_threshold {α a c : ℝ}
    (hα : -1 < α) (ha : a ≠ 0) (hc : 0 < c) (σ ε₀ h : ℝ) :
    0 < (endogenousFriction σ α ε₀ a c 0
          - endogenousFriction σ α ε₀ a c (frictionStar a c)) - h
      ↔ stakeThreshold α a c h < σ :=
  (activation_warranted_iff_wellDepth_gt_overhead hα hc σ ε₀ a h).trans
    (wellDepth_gt_overhead_iff_stake_gt_threshold hα ha hc σ h)

/-- THM-AgonismEndogenisation-gold-19: the threshold is strictly positive, so it
BINDS — there is a non-empty band of positive stakes `0 < σ ≤ σ_threshold` on
which activation is not warranted even though the optimal dose is unchanged and
still strictly positive. Without this the derivation would be vacuous: a
threshold at or below zero is not a trigger rule.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem stakeThreshold_pos {α a c h : ℝ}
    (hα : -1 < α) (hh : 0 < h) (ha : a ≠ 0) (hc : 0 < c) :
    0 < stakeThreshold α a c h := by
  have hsq : (0 : ℝ) < a ^ 2 := lt_of_le_of_ne (sq_nonneg a) (Ne.symm (pow_ne_zero 2 ha))
  unfold stakeThreshold
  exact div_pos
    (mul_pos (mul_pos (by linarith : (0 : ℝ) < 4 * h) hc) (by linarith : (0 : ℝ) < 1 + α)) hsq

/-- THM-AgonismEndogenisation-gold-20 (T8, in `h`): the threshold is STRICTLY
INCREASING in the activation overhead. Costlier procedure means deliberation has
to wait for higher stakes. Holds for every real `h₁ < h₂`; `h > 0` is not needed.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem stakeThreshold_strict_mono_overhead {α a c h₁ h₂ : ℝ}
    (hα : -1 < α) (ha : a ≠ 0) (hc : 0 < c) (hlt : h₁ < h₂) :
    stakeThreshold α a c h₁ < stakeThreshold α a c h₂ := by
  have hα' : (0 : ℝ) < 1 + α := by linarith
  have hsq : (0 : ℝ) < a ^ 2 := lt_of_le_of_ne (sq_nonneg a) (Ne.symm (pow_ne_zero 2 ha))
  unfold stakeThreshold
  apply div_lt_div_of_pos_right _ hsq
  nlinarith [mul_pos (mul_pos (sub_pos.mpr hlt) hc) hα']

/-- THM-AgonismEndogenisation-gold-21 (T8, in `α`): the threshold is STRICTLY
INCREASING in alignment. Better-aligned teams need higher stakes before
deliberation repays its overhead — the mirror of
`wellDepth_strict_anti_alignment`, which says they have less to gain. This is the
one monotonicity that genuinely needs `h > 0`: at `h = 0` the threshold is
identically zero and alignment moves nothing.

Unlike every other alignment statement in this module, `A-AOC-ALPHA-DOM`
(`-1 < α`) is deliberately NOT assumed, because it is not needed: `σ_threshold`
is linear in `α`, the `1 + α` factor having moved to the numerator, so the
singularity that forces the domain restriction on `G` and on `wellDepth` is absent
here. Contrast `stakeThreshold_strict_mono_overhead`, which does need it. The
restriction remains necessary to READ the result as an Axiom-of-Consent claim.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem stakeThreshold_strict_mono_alignment {α₁ α₂ a c h : ℝ}
    (hh : 0 < h) (ha : a ≠ 0) (hc : 0 < c) (hlt : α₁ < α₂) :
    stakeThreshold α₁ a c h < stakeThreshold α₂ a c h := by
  have hsq : (0 : ℝ) < a ^ 2 := lt_of_le_of_ne (sq_nonneg a) (Ne.symm (pow_ne_zero 2 ha))
  unfold stakeThreshold
  apply div_lt_div_of_pos_right _ hsq
  nlinarith [mul_pos (mul_pos hh hc) (sub_pos.mpr hlt)]

/-- THM-AgonismEndogenisation-gold-22: reparametrisation.
`σ_threshold = 4h(1+α)/(a²/c)` — the entropy-response parameters `a` and `c`
enter the threshold only through the single ratio `a²/c`, which is the object the
next theorem is monotone in. -/
theorem stakeThreshold_eq_div_ratio {α a c h : ℝ} (ha : a ≠ 0) (hc : 0 < c) :
    stakeThreshold α a c h = 4 * h * (1 + α) / (a ^ 2 / c) := by
  have hsq : a ^ 2 ≠ 0 := pow_ne_zero 2 ha
  have hc' : c ≠ 0 := ne_of_gt hc
  unfold stakeThreshold
  rw [div_div_eq_mul_div]
  ring

/-- THM-AgonismEndogenisation-gold-23 (T8, in `a²/c`): the threshold is STRICTLY
DECREASING in `a²/c`, the responsiveness of the entropy well. A deliberative
process whose first-order entropy gain is larger, or whose second-order process
cost is smaller, pays for itself at LOWER stakes. `a₂ ≠ 0` is not assumed: it
follows from `a₁ ≠ 0` and the ratio ordering.
Conditional on `A-AE-ENT-QUAD` (quadratic form) AND `A-AE-ENT-BRIDGE`
(the two frameworks' "entropy" are the same object) — neither verified by Lean. -/
theorem stakeThreshold_strict_anti_ratio {α a₁ c₁ a₂ c₂ h : ℝ}
    (hα : -1 < α) (hh : 0 < h) (ha₁ : a₁ ≠ 0) (hc₁ : 0 < c₁) (hc₂ : 0 < c₂)
    (hratio : a₁ ^ 2 / c₁ < a₂ ^ 2 / c₂) :
    stakeThreshold α a₂ c₂ h < stakeThreshold α a₁ c₁ h := by
  have hα' : (0 : ℝ) < 1 + α := by linarith
  have hsq₁ : (0 : ℝ) < a₁ ^ 2 := lt_of_le_of_ne (sq_nonneg a₁) (Ne.symm (pow_ne_zero 2 ha₁))
  have hk₁ : (0 : ℝ) < a₁ ^ 2 / c₁ := div_pos hsq₁ hc₁
  have hk₂ : (0 : ℝ) < a₂ ^ 2 / c₂ := lt_trans hk₁ hratio
  have hsq₂ : (0 : ℝ) < a₂ ^ 2 := by
    rw [lt_div_iff₀ hc₂] at hk₂
    linarith
  have ha₂ : a₂ ≠ 0 := by
    intro h0
    rw [h0] at hsq₂
    simp at hsq₂
  have hnum : (0 : ℝ) < 4 * h * (1 + α) := mul_pos (by linarith) hα'
  rw [stakeThreshold_eq_div_ratio ha₂ hc₂, stakeThreshold_eq_div_ratio ha₁ hc₁]
  exact div_lt_div_of_pos_left hnum hk₁ hratio

end FarzullaProofs.AgonismEndogenisation
