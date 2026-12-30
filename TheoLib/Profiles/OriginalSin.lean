import TheoLib.Anthropology.OriginalSin

/-!
# Neutral profile layer for confessional comparisons of original sin

Reuses `TheoLib.Anthropology.OriginalSin` without modifying it. Supplies
unconstrained predicates for the four confessional axes (imputed Adamic guilt,
concupiscence as properly sin, total inability vs. prevenient grace, and infant
status) plus `SharedOriginalSinCore` bundling H1, H2, and H3 explicitly.
-/

set_option autoImplicit false

namespace TheoLib.Profiles

universe u

open TheoLib.Anthropology

/-- Free predicates representing the four confessional axes across profiles.
No confessional law is built into this record. -/
structure OriginalSinProfileData (O : Ontology.{u}) where
  hasImputedAdamicGuilt : O.Person → Prop
  concupiscenceIsProperlySin : O.Person → Prop
  hasTotalSpiritualInability : O.Person → Prop
  retainsCivilRighteousness : O.Person → Prop
  hasPrevenientEnablingGrace : O.Person → Prop
  canWillSpiritualGoodByOwnStrength : O.Person → Prop
  /-- Spiritual good accompanying salvation, distinct from civil righteousness. -/
  canWillSpiritualGood : O.Person → Prop
  isCapableOfMoralAction : O.Person → Prop
  transgressesAtMoralOnset : O.Person → Prop
  entersCondemnationAtMoralOnset : O.Person → Prop
  deservesCondemnation : O.Person → Prop
  underCondemnation : O.Person → Prop
  isInfant : O.Person → Prop
  isRegenerate : O.Person → Prop
  isBaptizedAndReborn : O.Person → Prop
  isElect : O.Person → Prop
  diesInInfancy : O.Person → Prop
  isSavedInInfancy : O.Person → Prop

/-- Explicit guard identifying non-exempt post-Fall humans (preserving Christ's
explicit exemption from post-Fall sin scope). -/
def NonExemptPostFallHuman {O : Ontology.{u}} (M : OriginalSinModel.{u} O)
    (p : O.Person) : Prop :=
  O.HasHumanNature p ∧ M.inPostFallScope p ∧ ¬ M.isExemptFromPostFallSinScope p

/-- Bundled shared hamartiological core (H1, H2, and H3 all supplied explicitly). -/
structure SharedOriginalSinCore {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) : Prop where
  fallEntry : HistoricalFallAndSinEntry M
  corruptionAndGrace : PostFallCorruptionAndGraceNeed M
  universality : PostFallUniversalityOfSin M

/-- Apply the shared core H1–H3 to a non-exempt post-Fall human (R1). -/
theorem shared_core_applies_to_non_exempt_post_fall_human
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O)
    (hCore : SharedOriginalSinCore M)
    (p : O.Person) (hP : NonExemptPostFallHuman M p) :
    (M.historicalFallOccurred ∧ M.sinAndDeathEnteredHumanHistory) ∧
      (M.corruptedOrInclinedToSin p ∧ ¬ M.hasOriginalRighteousness p) ∧
      M.underSin p ∧ M.needsDivineGrace p :=
  post_fall_hamartiology_combined M
    hCore.fallEntry hCore.corruptionAndGrace hCore.universality
    p hP.1 hP.2.1 hP.2.2

end TheoLib.Profiles
