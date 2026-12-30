import TheoLib.Core.Scripture

set_option autoImplicit false

namespace TheoLib.Scripture.Justification

universe u

/-- Interpreted readings about a subject, independent of their truth. -/
structure JustificationBiblicalContext (Subject : Type u) where
  christ : Subject
  graciousJustificationThroughRedemption : Subject → Prop
  justificationByBloodThroughFaith : Subject → Prop
  faithDirectedToChristForJustification : Subject → Prop

inductive Claim where
  | rom32128Grace
  | rom51To10Blood
  | gal21521Faith

variable {Subject : Type u} (B : JustificationBiblicalContext Subject)

def scripture : ScriptureModel.{0} where
  Claim := Claim
  affirmed := fun _ => True
  meaning claim :=
    match claim with
    | .rom32128Grace => B.graciousJustificationThroughRedemption B.christ
    | .rom51To10Blood => B.justificationByBloodThroughFaith B.christ
    | .gal21521Faith => B.faithDirectedToChristForJustification B.christ

structure JustificationPremises : Prop where
  romansThree : (scripture B).meaning .rom32128Grace
  romansFive : (scripture B).meaning .rom51To10Blood
  galatians : (scripture B).meaning .gal21521Faith

theorem justification_claim_holds (h : JustificationPremises B) (claim : Claim) :
    (scripture B).meaning claim := by
  cases claim with
  | rom32128Grace => exact h.romansThree
  | rom51To10Blood => exact h.romansFive
  | gal21521Faith => exact h.galatians

end TheoLib.Scripture.Justification
