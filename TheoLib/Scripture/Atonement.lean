import TheoLib.Core.Scripture

set_option autoImplicit false

namespace TheoLib.Scripture.Atonement

universe u

/-- Interpreted readings about a subject, independent of their truth. -/
structure AtonementBiblicalContext (Subject : Type u) where
  christ : Subject
  deathOnCross : Subject → Prop
  diedForOurSins : Subject → Prop
  offeredToTakeAwaySins : Subject → Prop

inductive Claim where
  | john1917To30CrossDeath
  | firstCor153ForOurSins
  | heb92628Removal

variable {Subject : Type u} (B : AtonementBiblicalContext Subject)

def scripture : ScriptureModel.{0} where
  Claim := Claim
  affirmed := fun _ => True
  meaning claim :=
    match claim with
    | .john1917To30CrossDeath => B.deathOnCross B.christ
    | .firstCor153ForOurSins => B.diedForOurSins B.christ
    | .heb92628Removal => B.offeredToTakeAwaySins B.christ

structure AtonementPremises : Prop where
  john : (scripture B).meaning .john1917To30CrossDeath
  paul : (scripture B).meaning .firstCor153ForOurSins
  hebrews : (scripture B).meaning .heb92628Removal

theorem atonement_claim_holds (h : AtonementPremises B) (claim : Claim) :
    (scripture B).meaning claim := by
  cases claim with
  | john1917To30CrossDeath => exact h.john
  | firstCor153ForOurSins => exact h.paul
  | heb92628Removal => exact h.hebrews

end TheoLib.Scripture.Atonement
