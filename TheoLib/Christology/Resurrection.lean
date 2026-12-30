import TheoLib.Core.Temporal
import TheoLib.Christology.Incarnation
import TheoLib.Scripture.Resurrection

/-!
# Shared Christological bodily Resurrection vocabulary and biblical bridge (C4)

Reuses `TheoLib.Core.Temporal` and `TheoLib.Christology.Incarnation` without
modifying them. Separates the bodily Resurrection event and bodily continuity
from soteriological inferences, *descensus ad inferos*, post-ascension ubiquity
and harmonizations of 1 Corinthians 15:44 (`PB-RES4`) and John 20:26 (`PB-RES5`).
-/

set_option autoImplicit false

namespace TheoLib.Christology

universe u v w z

/-- Explicit predicates for death/burial, bodily resurrection, local temporal
precedence and bodily continuity over a supplied `TemporalModel`/`StateModel`. -/
structure ResurrectionModel {O : Ontology.{v}}
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM) where
  deadBuriedState : SM.State
  bodilyRisenState : SM.State
  precedes : TM.Moment → TM.Moment → Prop
  /-- Inclusive day reckoning relative to the death, independent of elapsed hours. -/
  onThirdDay : TM.Moment → TM.Moment → Prop
  isBodilyState : SM.State → Prop
  sameBodyAcross : O.Person → TM.Moment → TM.Moment → Prop

/-- Local chronology. The general temporal model remains unrestricted. -/
structure StrictChronology {O : Ontology.{v}} {TM : TemporalModel.{v, w} O}
    {SM : StateModel.{v, w, z} TM} (R : ResurrectionModel TM SM) : Prop where
  irrefl : ∀ t, ¬ R.precedes t t
  trans : ∀ a b c, R.precedes a b → R.precedes b c → R.precedes a c

/-- Target shared formulation of C4: the same incarnate Christ died/was buried
and truly rose bodily from the dead in personal and bodily continuity. -/
structure ResurrectionConfession {O : Ontology.{v}}
    (M : IncarnationModel O) (T : TrinityContext O) (C : ChristologyContext O)
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM)
    (R : ResurrectionModel TM SM)
    (tDead tRisen : TM.Moment) : Prop where
  incarnation : IncarnationConfession O M T C
  distinctStates : R.deadBuriedState ≠ R.bodilyRisenState
  deadAt : SM.stateAt C.christ tDead R.deadBuriedState
  risenAt : SM.stateAt C.christ tRisen R.bodilyRisenState
  chronology : StrictChronology R
  thirdDay : R.onThirdDay tDead tRisen
  precedes : R.precedes tDead tRisen
  bodilyRisen : R.isBodilyState R.bodilyRisenState
  bodilyContinuity : R.sameBodyAcross C.christ tDead tRisen

/-- Explicit semantic transports from the interpreted biblical context to the
temporal/state model. `IncarnationConfession` and state distinctness are kept
outside this bridge as separate structural premises. -/
structure ResurrectionBridge
    (B : TheoLib.Scripture.Resurrection.ResurrectionBiblicalContext.{u})
    {O : Ontology.{v}} (C : ChristologyContext O)
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM)
    (R : ResurrectionModel TM SM)
    (tDead tRisen : TM.Moment) : Prop where
  diedBuriedToDeadState :
    B.diedAndBuried B.christ →
      SM.stateAt C.christ tDead R.deadBuriedState
  chronology : StrictChronology R
  roseThirdDayToRisenAndPrecedes :
    B.roseThirdDay B.christ →
      SM.stateAt C.christ tRisen R.bodilyRisenState ∧ R.precedes tDead tRisen ∧
        R.onThirdDay tDead tRisen
  fleshAndBonesToBodily :
    B.fleshAndBonesRisen B.christ →
      R.isBodilyState R.bodilyRisenState
  marksToBodilyContinuity :
    B.bearsCrucifixionMarks B.christ →
      R.sameBodyAcross C.christ tDead tRisen

/-- Integrated conditional bridge from `PB-RES1`–`PB-RES3`, explicit transports,
`IncarnationConfession` and state distinctness to `ResurrectionConfession`. -/
theorem resurrection_confession_of_scripture
    (B : TheoLib.Scripture.Resurrection.ResurrectionBiblicalContext.{u})
    {O : Ontology.{v}} (M : IncarnationModel O)
    (T : TrinityContext O) (C : ChristologyContext O)
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM)
    (R : ResurrectionModel TM SM) (tDead tRisen : TM.Moment)
    (hPremises : TheoLib.Scripture.Resurrection.ResurrectionPremises B)
    (hBridge : ResurrectionBridge B C TM SM R tDead tRisen)
    (hIncarnation : IncarnationConfession O M T C)
    (hDistinctStates : R.deadBuriedState ≠ R.bodilyRisenState) :
    ResurrectionConfession M T C TM SM R tDead tRisen :=
  let hRisen := hBridge.roseThirdDayToRisenAndPrecedes hPremises.firstCor1534DiedBuriedRose.2
  { incarnation := hIncarnation
    distinctStates := hDistinctStates
    deadAt := hBridge.diedBuriedToDeadState hPremises.firstCor1534DiedBuriedRose.1
    risenAt := hRisen.1
    chronology := hBridge.chronology
    thirdDay := hRisen.2.2
    precedes := hRisen.2.1
    bodilyRisen := hBridge.fleshAndBonesToBodily hPremises.luke2439FleshAndBones
    bodilyContinuity := hBridge.marksToBodilyContinuity hPremises.john2027CrucifixionMarks }

/-- Derive `tDead ≠ tRisen` constructively via `StateModel.moments_ne_of_distinct_states`
under explicit `SM.Exclusive`. -/
theorem death_and_resurrection_moments_distinct
    {O : Ontology.{v}} {M : IncarnationModel O}
    {T : TrinityContext O} {C : ChristologyContext O}
    {TM : TemporalModel.{v, w} O} {SM : StateModel.{v, w, z} TM}
    {R : ResurrectionModel TM SM} {tDead tRisen : TM.Moment}
    (hRes : ResurrectionConfession M T C TM SM R tDead tRisen)
    (hExclusive : SM.Exclusive) :
    tDead ≠ tRisen :=
  SM.moments_ne_of_distinct_states hExclusive C.christ tDead tRisen
    R.deadBuriedState R.bodilyRisenState hRes.deadAt hRes.risenAt hRes.distinctStates

/-- Transfer death, bodily resurrection and bodily continuity to `T.son` via
`hRes.incarnation.samePersonAsSon`. -/
theorem son_died_and_rose_bodily
    {O : Ontology.{v}} {M : IncarnationModel O}
    {T : TrinityContext O} {C : ChristologyContext O}
    {TM : TemporalModel.{v, w} O} {SM : StateModel.{v, w, z} TM}
    {R : ResurrectionModel TM SM} {tDead tRisen : TM.Moment}
    (hRes : ResurrectionConfession M T C TM SM R tDead tRisen) :
    SM.stateAt T.son tDead R.deadBuriedState ∧
    SM.stateAt T.son tRisen R.bodilyRisenState ∧
    R.sameBodyAcross T.son tDead tRisen :=
  ⟨hRes.incarnation.samePersonAsSon ▸ hRes.deadAt,
   hRes.incarnation.samePersonAsSon ▸ hRes.risenAt,
   hRes.incarnation.samePersonAsSon ▸ hRes.bodilyContinuity⟩

/-- Derive temporal existence of `T.son` at both moments under explicit
`SM.RespectsExistence`. -/
theorem son_exists_at_death_and_resurrection
    {O : Ontology.{v}} {M : IncarnationModel O}
    {T : TrinityContext O} {C : ChristologyContext O}
    {TM : TemporalModel.{v, w} O} {SM : StateModel.{v, w, z} TM}
    {R : ResurrectionModel TM SM} {tDead tRisen : TM.Moment}
    (hRes : ResurrectionConfession M T C TM SM R tDead tRisen)
    (hRespects : SM.RespectsExistence) :
    TM.existsAt T.son tDead ∧ TM.existsAt T.son tRisen :=
  let hSon := son_died_and_rose_bodily hRes
  ⟨hRespects T.son tDead R.deadBuriedState hSon.1,
   hRespects T.son tRisen R.bodilyRisenState hSon.2.1⟩

end TheoLib.Christology
