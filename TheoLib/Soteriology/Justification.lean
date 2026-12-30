import TheoLib.Scripture.Justification
import TheoLib.Soteriology.Atonement

set_option autoImplicit false

namespace TheoLib.Soteriology

open TheoLib.Christology TheoLib.Scripture.Justification

universe v w z

variable {O : Ontology.{v}} {TM : TemporalModel.{v, w} O}

/-- The moment identifies Christ's death within his work, not when a person believes. -/
structure JustificationModel (TM : TemporalModel.{v, w} O) where
  sinner : O.Person → Prop
  trusts : O.Person → O.Person → Prop
  groundedInWork : O.Person → O.Person → TM.Moment → Prop
  receivesByFaith : O.Person → O.Person → Prop
  believingEarnsJustification : O.Person → Prop
  godJustifiesByGrace : O.Person → Prop

/-- Each interpretation must disclose its additional conditions of reception. -/
structure ApplicationConditions (O : Ontology.{v}) where
  additional : O.Person → Prop

variable (B : JustificationBiblicalContext O.Person) (C : ChristologyContext O)
    (SM : StateModel.{v, w, z} TM) (R : ResurrectionModel TM SM)
    (A : AtonementModel TM) (J : JustificationModel TM) (K : ApplicationConditions O)
    (tDead : TM.Moment) (p : O.Person)

structure JustificationConfession : Prop where
  sinner : J.sinner p
  faith : J.trusts p C.christ
  ground : J.groundedInWork p C.christ tDead
  reception : J.receivesByFaith p C.christ
  noMerit : ¬ J.believingEarnsJustification p
  grace : J.godJustifiesByGrace p

/-- Conditional readings and application for this Christ and this historical death. -/
structure JustificationBridge : Prop where
  sameChrist : B.christ = C.christ
  ground : ∀ x, B.graciousJustificationThroughRedemption C.christ →
    B.justificationByBloodThroughFaith C.christ → AtonementConfession C SM R A tDead →
    J.sinner x → K.additional x → J.groundedInWork x C.christ tDead
  reception : ∀ x, B.graciousJustificationThroughRedemption C.christ →
    B.justificationByBloodThroughFaith C.christ → B.faithDirectedToChristForJustification C.christ →
    J.sinner x → J.trusts x C.christ →
    J.receivesByFaith x C.christ ∧ ¬ J.believingEarnsJustification x
  applyGrace : ∀ x, J.groundedInWork x C.christ tDead → J.receivesByFaith x C.christ →
    ¬ J.believingEarnsJustification x → K.additional x → J.godJustifiesByGrace x

variable {B C SM R A J K tDead p}

theorem justification_of_atonement_and_faith
    (death : AtonementConfession C SM R A tDead) (h : JustificationPremises B)
    (bridge : JustificationBridge B C SM R A J K tDead)
    (sin : J.sinner p) (faith : J.trusts p C.christ) (conditions : K.additional p) :
    JustificationConfession C J tDead p := by
  have grace : B.graciousJustificationThroughRedemption C.christ := bridge.sameChrist ▸ h.romansThree
  have blood : B.justificationByBloodThroughFaith C.christ := bridge.sameChrist ▸ h.romansFive
  have trust : B.faithDirectedToChristForJustification C.christ := bridge.sameChrist ▸ h.galatians
  have ground := bridge.ground p grace blood death sin conditions
  have received := bridge.reception p grace blood trust sin faith
  exact ⟨sin, faith, ground, received.1, received.2,
    bridge.applyGrace p ground received.1 received.2 conditions⟩

theorem atonement_and_justification_of_scripture
    {D : Scripture.Atonement.AtonementBiblicalContext O.Person}
    (readings : Scripture.Atonement.AtonementPremises D)
    (cross : AtonementBridge D C SM R A tDead)
    (dead : SM.stateAt C.christ tDead R.deadBuriedState)
    (h : JustificationPremises B) (bridge : JustificationBridge B C SM R A J K tDead)
    (sin : J.sinner p) (faith : J.trusts p C.christ) (conditions : K.additional p) :
    AtonementConfession C SM R A tDead ∧ JustificationConfession C J tDead p := by
  have death := atonement_confession_of_scripture readings cross dead
  exact ⟨death, justification_of_atonement_and_faith death h bridge sin faith conditions⟩

end TheoLib.Soteriology
