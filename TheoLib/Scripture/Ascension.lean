import TheoLib.Core.Scripture

/-!
# Interpreted scriptural claims for the Ascension

Records five interpreted claims (`PB-ASC1`–`PB-ASC5`) with explicit provenance
without supplying global truthfulness, soteriological/priestly inferences,
ecclesiology, eschatology (*parousia*) or harmonizations of Acts 3:21
(`PB-ASC6`) and Ephesians 4:10 (`PB-ASC7`).
-/

set_option autoImplicit false

namespace TheoLib.Scripture.Ascension

universe u

/-- Supplied predicates for interpreted scriptural claims about Christ's
Ascension and session/exaltation at the right hand of God. No temporal,
spatial or ontological laws are built into this record. -/
structure AscensionBiblicalContext where
  Subject : Type u
  liftedUpToHeaven : Subject → Prop
  visiblyTakenUpToHeaven : Subject → Prop
  seatedAtRightHandInHeavenlies : Subject → Prop
  allThingsUnderFeet : Subject → Prop
  goneToHeavenAtRightHand : Subject → Prop
  angelsAndPowersSubordinated : Subject → Prop
  sonSeatedAtRightHandOfMajesty : Subject → Prop
  christ : Subject

/-- Identifiers for the five interpreted Ascension passages (`PB-ASC1`–`PB-ASC5`). -/
inductive Claim where
  | luke245051LiftedUpToHeaven
  | acts1911VisiblyTakenUp
  | eph12022SeatedAndPowersSubjected
  | firstPet322GoneToHeavenAndPowersSubordinated
  | heb13SeatedAtRightHandOfMajesty

/-- A `ScriptureModel` assigning formal meanings to the five attributed claims.
Attribution does not prove exegesis, inspiration or the meanings themselves. -/
def scripture (C : AscensionBiblicalContext.{u}) : ScriptureModel.{0} where
  Claim := Claim
  affirmed := fun _ => True
  meaning claim :=
    match claim with
    | .luke245051LiftedUpToHeaven =>
        C.liftedUpToHeaven C.christ
    | .acts1911VisiblyTakenUp =>
        C.visiblyTakenUpToHeaven C.christ
    | .eph12022SeatedAndPowersSubjected =>
        C.seatedAtRightHandInHeavenlies C.christ ∧ C.allThingsUnderFeet C.christ
    | .firstPet322GoneToHeavenAndPowersSubordinated =>
        C.goneToHeavenAtRightHand C.christ ∧ C.angelsAndPowersSubordinated C.christ
    | .heb13SeatedAtRightHandOfMajesty =>
        C.sonSeatedAtRightHandOfMajesty C.christ

/-- Explicit assumption of the five interpreted Ascension claim meanings.
Not derived automatically and does not require universal `ScriptureTruthfulness`. -/
structure AscensionPremises (C : AscensionBiblicalContext.{u}) : Prop where
  luke245051LiftedUpToHeaven : (scripture C).meaning .luke245051LiftedUpToHeaven
  acts1911VisiblyTakenUp : (scripture C).meaning .acts1911VisiblyTakenUp
  eph12022SeatedAndPowersSubjected : (scripture C).meaning .eph12022SeatedAndPowersSubjected
  firstPet322GoneToHeavenAndPowersSubordinated :
    (scripture C).meaning .firstPet322GoneToHeavenAndPowersSubordinated
  heb13SeatedAtRightHandOfMajesty : (scripture C).meaning .heb13SeatedAtRightHandOfMajesty

/-- Expose the supplied meaning for any of the five Ascension claims. -/
theorem ascension_claim_holds (C : AscensionBiblicalContext.{u})
    (hPremises : AscensionPremises C) (claim : Claim) :
    (scripture C).meaning claim := by
  cases claim with
  | luke245051LiftedUpToHeaven => exact hPremises.luke245051LiftedUpToHeaven
  | acts1911VisiblyTakenUp => exact hPremises.acts1911VisiblyTakenUp
  | eph12022SeatedAndPowersSubjected => exact hPremises.eph12022SeatedAndPowersSubjected
  | firstPet322GoneToHeavenAndPowersSubordinated =>
      exact hPremises.firstPet322GoneToHeavenAndPowersSubordinated
  | heb13SeatedAtRightHandOfMajesty => exact hPremises.heb13SeatedAtRightHandOfMajesty

end TheoLib.Scripture.Ascension
