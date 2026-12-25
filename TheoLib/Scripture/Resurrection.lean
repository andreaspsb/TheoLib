import TheoLib.Core.Scripture

/-!
# Interpreted scriptural claims for the bodily Resurrection (C4)

Records three interpreted claims (`PB-RES1`–`PB-RES3`) with explicit provenance
without supplying global truthfulness, soteriological inferences or
harmonizations of 1 Corinthians 15:44 (`PB-RES4`) and John 20:26 (`PB-RES5`).
-/

set_option autoImplicit false

namespace TheoLib.Scripture.Resurrection

universe u

/-- Supplied predicates for interpreted scriptural claims about Christ's bodily
Resurrection. No temporal or ontological laws are built into this record. -/
structure ResurrectionBiblicalContext where
  Subject : Type u
  diedAndBuried : Subject → Prop
  roseThirdDay : Subject → Prop
  fleshAndBonesRisen : Subject → Prop
  bearsCrucifixionMarks : Subject → Prop
  christ : Subject

/-- Identifiers for the three interpreted Resurrection passages (`PB-RES1`–`PB-RES3`). -/
inductive Claim where
  | firstCor1534DiedBuriedRose
  | luke2439FleshAndBones
  | john2027CrucifixionMarks

/-- A `ScriptureModel` assigning formal meanings to the three attributed claims.
Attribution does not prove exegesis, inspiration or the meanings themselves. -/
def scripture (C : ResurrectionBiblicalContext.{u}) : ScriptureModel.{0} where
  Claim := Claim
  affirmed := fun _ => True
  meaning claim :=
    match claim with
    | .firstCor1534DiedBuriedRose =>
        C.diedAndBuried C.christ ∧ C.roseThirdDay C.christ
    | .luke2439FleshAndBones =>
        C.fleshAndBonesRisen C.christ
    | .john2027CrucifixionMarks =>
        C.bearsCrucifixionMarks C.christ

/-- Explicit assumption of the three interpreted Resurrection claim meanings.
Not derived automatically and does not require universal `ScriptureTruthfulness`. -/
structure ResurrectionPremises (C : ResurrectionBiblicalContext.{u}) : Prop where
  firstCor1534DiedBuriedRose : (scripture C).meaning .firstCor1534DiedBuriedRose
  luke2439FleshAndBones : (scripture C).meaning .luke2439FleshAndBones
  john2027CrucifixionMarks : (scripture C).meaning .john2027CrucifixionMarks

/-- Expose the supplied meaning for any of the three Resurrection claims. -/
theorem resurrection_claim_holds (C : ResurrectionBiblicalContext.{u})
    (hPremises : ResurrectionPremises C) (claim : Claim) :
    (scripture C).meaning claim := by
  cases claim with
  | firstCor1534DiedBuriedRose => exact hPremises.firstCor1534DiedBuriedRose
  | luke2439FleshAndBones => exact hPremises.luke2439FleshAndBones
  | john2027CrucifixionMarks => exact hPremises.john2027CrucifixionMarks

end TheoLib.Scripture.Resurrection
