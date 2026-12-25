import TheoLib.Core.Scripture

/-!
# Biblical premise registration for sin and original sin (H1, H2, H3)

Registers five interpreted scriptural claims (`PB-SIN1`, `PB-SIN2`, `PB-SIN3`,
`PB-SIN5`, `PB-SIN6`) in NAA 2017 with distinct provenance identifiers and no
global axioms. Psalm 51:5 (`PB-SIN4`) remains documented as poetic-penitential
background rather than a standalone universal claim. Hebrews 4:15 (`PB-INC5`)
remains in `TheoLib.Scripture.Incarnation` without duplication.
-/

set_option autoImplicit false

namespace TheoLib.Scripture.OriginalSin

universe u

/-- Supplied predicates for interpreted scriptural claims about the Fall,
post-Fall corruption, universality of sin, and need for divine grace.
No ontological identifications or confessional mechanisms are built in. -/
structure OriginalSinContext where
  Subject : Type u
  historicalFallEnteredSinAndDeath : Prop
  inPostFallHumanScope : Subject → Prop
  corruptedOrInclinedToSin : Subject → Prop
  needsDivineGrace : Subject → Prop
  underSin : Subject → Prop

/-- Provenance identifiers for the five registered passages
(`PB-SIN1`, `PB-SIN2`, `PB-SIN3`, `PB-SIN5`, `PB-SIN6`). -/
inductive Claim where
  | genesis3FallAndDeath
  | romans3923AllUnderSin
  | romans51219FallAndUniversality
  | ephesians213CorruptedAndNeedsGrace
  | firstJohn1810UnderSinNeedsGrace

/-- Interpreted scriptural model registering the five approved passages.
Attribution records provenance, not automatic truth, inspiration, or exegesis. -/
def scripture (C : OriginalSinContext.{u}) : ScriptureModel.{0} where
  Claim := Claim
  affirmed _ := True
  meaning claim :=
    match claim with
    | .genesis3FallAndDeath =>
        C.historicalFallEnteredSinAndDeath
    | .romans3923AllUnderSin =>
        ∀ s : C.Subject, C.inPostFallHumanScope s → C.underSin s
    | .romans51219FallAndUniversality =>
        C.historicalFallEnteredSinAndDeath ∧
          (∀ s : C.Subject, C.inPostFallHumanScope s → C.underSin s)
    | .ephesians213CorruptedAndNeedsGrace =>
        ∀ s : C.Subject, C.inPostFallHumanScope s →
          C.corruptedOrInclinedToSin s ∧ C.needsDivineGrace s
    | .firstJohn1810UnderSinNeedsGrace =>
        ∀ s : C.Subject, C.inPostFallHumanScope s →
          C.underSin s ∧ C.needsDivineGrace s

/-- Explicit premise that the indexed biblical reading holds in the supplied context. -/
structure BiblicalOriginalSinPremise
    (C : OriginalSinContext.{u}) (claim : Claim) : Prop where
  holds : (scripture C).meaning claim

/-- Expose the minimal meaning of the chosen indexed biblical premise (R1).
Does not prove exegesis or supply existence of post-Fall subjects. -/
theorem biblical_original_sin_holds
    (C : OriginalSinContext.{u}) (sourceClaim : Claim)
    (hPremise : BiblicalOriginalSinPremise C sourceClaim) :
    (scripture C).meaning sourceClaim :=
  hPremise.holds

end TheoLib.Scripture.OriginalSin
