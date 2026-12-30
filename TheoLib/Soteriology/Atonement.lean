import TheoLib.Scripture.Atonement
import TheoLib.Christology.Resurrection

set_option autoImplicit false

namespace TheoLib.Soteriology

open TheoLib.Christology TheoLib.Scripture.Atonement

universe v w z

variable {O : Ontology.{v}} {TM : TemporalModel.{v, w} O}

/-- The moment indexes the death, not the application of its benefits. -/
structure AtonementModel (TM : TemporalModel.{v, w} O) where
  deathOnCrossAt : O.Person → TM.Moment → Prop
  deathToSaveUsFromSinAt : O.Person → TM.Moment → Prop

variable (B : AtonementBiblicalContext O.Person) (C : ChristologyContext O)
    (SM : StateModel.{v, w, z} TM) (R : ResurrectionModel TM SM)
    (A : AtonementModel TM) (tDead : TM.Moment)

structure AtonementConfession : Prop where
  deadAt : SM.stateAt C.christ tDead R.deadBuriedState
  cross : A.deathOnCrossAt C.christ tDead
  purpose : A.deathToSaveUsFromSinAt C.christ tDead

/-- The joint reading of Paul and Hebrews is an explicit interpretive premise. -/
structure AtonementBridge : Prop where
  sameChrist : B.christ = C.christ
  locateCross : ∀ x, B.deathOnCross x → SM.stateAt x tDead R.deadBuriedState →
    A.deathOnCrossAt x tDead
  interpretPurpose : ∀ x, A.deathOnCrossAt x tDead → B.diedForOurSins x →
    B.offeredToTakeAwaySins x → A.deathToSaveUsFromSinAt x tDead

variable {B C SM R A tDead}

theorem atonement_confession_of_scripture (h : AtonementPremises B)
    (bridge : AtonementBridge B C SM R A tDead)
    (dead : SM.stateAt C.christ tDead R.deadBuriedState) :
    AtonementConfession C SM R A tDead := by
  have cross := bridge.locateCross C.christ (bridge.sameChrist ▸ h.john : B.deathOnCross C.christ) dead
  exact ⟨dead, cross, bridge.interpretPurpose C.christ cross
    (bridge.sameChrist ▸ h.paul : B.diedForOurSins C.christ)
    (bridge.sameChrist ▸ h.hebrews : B.offeredToTakeAwaySins C.christ)⟩

theorem son_died_on_cross_for_our_sins_and_rose_bodily
    {M : IncarnationModel O} {T : TrinityContext O} {tRisen : TM.Moment}
    (hRes : ResurrectionConfession M T C TM SM R tDead tRisen)
    (h : AtonementPremises B) (bridge : AtonementBridge B C SM R A tDead) :
    SM.stateAt T.son tDead R.deadBuriedState ∧
    A.deathOnCrossAt T.son tDead ∧
    A.deathToSaveUsFromSinAt T.son tDead ∧
    SM.stateAt T.son tRisen R.bodilyRisenState ∧
    R.sameBodyAcross T.son tDead tRisen := by
  have death := atonement_confession_of_scripture h bridge hRes.deadAt
  have continuity := son_died_and_rose_bodily hRes
  exact ⟨continuity.1, hRes.incarnation.samePersonAsSon ▸ death.cross,
    hRes.incarnation.samePersonAsSon ▸ death.purpose, continuity.2⟩

end TheoLib.Soteriology
