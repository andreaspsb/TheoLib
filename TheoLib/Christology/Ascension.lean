import TheoLib.Christology.Resurrection
import TheoLib.Scripture.Ascension

/-!
# Shared Christological Ascension vocabulary and biblical bridge

Reuses `TheoLib.Core.Temporal`, `TheoLib.Christology.Incarnation` and
`TheoLib.Christology.Resurrection` without modifying them. Separates bodily
Ascension and session/exaltation at the right hand of God (with dominion over
powers) from mediation, priestly intercession, atonement/reconciliation,
ecclesiology, eschatology (*parousia*) and spatial-presence debates tied to
Acts 3:21 (`PB-ASC6`) and Ephesians 4:10 (`PB-ASC7`).
-/

set_option autoImplicit false

namespace TheoLib.Christology

universe u v w z

/-- Explicit predicates for the ascended/exalted state, ascension to heaven,
exaltation/session at the right hand of God and cosmic dominion over powers
over a supplied `TemporalModel`/`StateModel`. Imposes no spatial-location law. -/
structure AscensionModel {O : Ontology.{v}}
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM) where
  ascendedExaltedState : SM.State
  isAscendedToHeaven : SM.State → Prop
  isExaltedAtRightHand : SM.State → Prop
  hasCosmicDominion : O.Person → TM.Moment → Prop

/-- Target shared formulation of the Ascension: the same incarnate and bodily
risen Christ ascended bodily into heaven and is exalted at the right hand of
God with dominion over all powers, in personal and bodily continuity. -/
structure AscensionConfession {O : Ontology.{v}}
    (M : IncarnationModel O) (T : TrinityContext O) (C : ChristologyContext O)
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM)
    (R : ResurrectionModel TM SM) (A : AscensionModel TM SM)
    (tDead tRisen tAscended : TM.Moment) : Prop where
  resurrection : ResurrectionConfession M T C TM SM R tDead tRisen
  distinctFromDead : R.deadBuriedState ≠ A.ascendedExaltedState
  distinctFromRisen : R.bodilyRisenState ≠ A.ascendedExaltedState
  ascendedAt : SM.stateAt C.christ tAscended A.ascendedExaltedState
  precedesAfterResurrection : R.precedes tRisen tAscended
  bodilyAscended : R.isBodilyState A.ascendedExaltedState
  composeContinuity :
    R.sameBodyAcross C.christ tDead tRisen →
    R.sameBodyAcross C.christ tRisen tAscended →
    R.sameBodyAcross C.christ tDead tAscended
  bodilyContinuityFromResurrection : R.sameBodyAcross C.christ tRisen tAscended
  ascendedToHeaven : A.isAscendedToHeaven A.ascendedExaltedState
  exaltedAtRightHand : A.isExaltedAtRightHand A.ascendedExaltedState
  cosmicDominion : A.hasCosmicDominion C.christ tAscended

/-- Explicit semantic transports from the interpreted biblical context to the
temporal/state model. `ResurrectionConfession` and state distinctness are kept
outside this bridge as separate structural premises. -/
structure AscensionBridge
    (B : TheoLib.Scripture.Ascension.AscensionBiblicalContext.{u})
    {O : Ontology.{v}} (C : ChristologyContext O)
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM)
    (R : ResurrectionModel TM SM) (A : AscensionModel TM SM)
    (tDead tRisen tAscended : TM.Moment) : Prop where
  liftedUpToAscendedStateAndPrecedes :
    B.liftedUpToHeaven B.christ →
      SM.stateAt C.christ tAscended A.ascendedExaltedState ∧ R.precedes tRisen tAscended
  composeContinuity :
    R.sameBodyAcross C.christ tDead tRisen →
    R.sameBodyAcross C.christ tRisen tAscended →
    R.sameBodyAcross C.christ tDead tAscended
  visiblyTakenUpToBodilyContinuity :
    B.visiblyTakenUpToHeaven B.christ →
      R.isBodilyState A.ascendedExaltedState ∧ R.sameBodyAcross C.christ tRisen tAscended
  goneToHeavenToAscendedPredicate :
    B.goneToHeavenAtRightHand B.christ →
      A.isAscendedToHeaven A.ascendedExaltedState
  seatedInHeavenliesAndMajestyToExalted :
    B.seatedAtRightHandInHeavenlies B.christ →
    B.sonSeatedAtRightHandOfMajesty B.christ →
      A.isExaltedAtRightHand A.ascendedExaltedState
  powersSubordinatedToCosmicDominion :
    B.allThingsUnderFeet B.christ →
    B.angelsAndPowersSubordinated B.christ →
      A.hasCosmicDominion C.christ tAscended

/-- Integrated conditional bridge from `PB-ASC1`–`PB-ASC5`, explicit transports,
`ResurrectionConfession` and state distinctness to `AscensionConfession`. -/
theorem ascension_confession_of_scripture
    (B : TheoLib.Scripture.Ascension.AscensionBiblicalContext.{u})
    {O : Ontology.{v}} (M : IncarnationModel O)
    (T : TrinityContext O) (C : ChristologyContext O)
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM)
    (R : ResurrectionModel TM SM) (A : AscensionModel TM SM)
    (tDead tRisen tAscended : TM.Moment)
    (hPremises : TheoLib.Scripture.Ascension.AscensionPremises B)
    (hBridge : AscensionBridge B C TM SM R A tDead tRisen tAscended)
    (hRes : ResurrectionConfession M T C TM SM R tDead tRisen)
    (hDistinctDead : R.deadBuriedState ≠ A.ascendedExaltedState)
    (hDistinctRisen : R.bodilyRisenState ≠ A.ascendedExaltedState) :
    AscensionConfession M T C TM SM R A tDead tRisen tAscended :=
  let hLifted := hBridge.liftedUpToAscendedStateAndPrecedes hPremises.luke245051LiftedUpToHeaven
  let hVisible := hBridge.visiblyTakenUpToBodilyContinuity hPremises.acts1911VisiblyTakenUp
  { resurrection := hRes
    distinctFromDead := hDistinctDead
    distinctFromRisen := hDistinctRisen
    ascendedAt := hLifted.1
    precedesAfterResurrection := hLifted.2
    bodilyAscended := hVisible.1
    composeContinuity := hBridge.composeContinuity
    bodilyContinuityFromResurrection := hVisible.2
    ascendedToHeaven :=
      hBridge.goneToHeavenToAscendedPredicate
        hPremises.firstPet322GoneToHeavenAndPowersSubordinated.1
    exaltedAtRightHand :=
      hBridge.seatedInHeavenliesAndMajestyToExalted
        hPremises.eph12022SeatedAndPowersSubjected.1
        hPremises.heb13SeatedAtRightHandOfMajesty
    cosmicDominion :=
      hBridge.powersSubordinatedToCosmicDominion
        hPremises.eph12022SeatedAndPowersSubjected.2
        hPremises.firstPet322GoneToHeavenAndPowersSubordinated.2 }

/-- Derive pairwise distinctness of death, resurrection and ascension moments
constructively via `death_and_resurrection_moments_distinct` and
`StateModel.moments_ne_of_distinct_states` under explicit `SM.Exclusive`. -/
theorem resurrection_and_ascension_moments_distinct
    {O : Ontology.{v}} {M : IncarnationModel O}
    {T : TrinityContext O} {C : ChristologyContext O}
    {TM : TemporalModel.{v, w} O} {SM : StateModel.{v, w, z} TM}
    {R : ResurrectionModel TM SM} {A : AscensionModel TM SM}
    {tDead tRisen tAscended : TM.Moment}
    (hAsc : AscensionConfession M T C TM SM R A tDead tRisen tAscended)
    (hExclusive : SM.Exclusive) :
    tDead ≠ tRisen ∧ tRisen ≠ tAscended ∧ tDead ≠ tAscended :=
  ⟨death_and_resurrection_moments_distinct hAsc.resurrection hExclusive,
   SM.moments_ne_of_distinct_states hExclusive C.christ tRisen tAscended
     R.bodilyRisenState A.ascendedExaltedState
     hAsc.resurrection.risenAt hAsc.ascendedAt hAsc.distinctFromRisen,
   SM.moments_ne_of_distinct_states hExclusive C.christ tDead tAscended
     R.deadBuriedState A.ascendedExaltedState
     hAsc.resurrection.deadAt hAsc.ascendedAt hAsc.distinctFromDead⟩

/-- Transfer the ascended/exalted state, bodily continuity from resurrection and
cosmic dominion to `T.son` via `hAsc.resurrection.incarnation.samePersonAsSon`. -/
theorem son_ascended_and_exalted_bodily
    {O : Ontology.{v}} {M : IncarnationModel O}
    {T : TrinityContext O} {C : ChristologyContext O}
    {TM : TemporalModel.{v, w} O} {SM : StateModel.{v, w, z} TM}
    {R : ResurrectionModel TM SM} {A : AscensionModel TM SM}
    {tDead tRisen tAscended : TM.Moment}
    (hAsc : AscensionConfession M T C TM SM R A tDead tRisen tAscended) :
    SM.stateAt T.son tAscended A.ascendedExaltedState ∧
    R.sameBodyAcross T.son tRisen tAscended ∧
    A.hasCosmicDominion T.son tAscended :=
  ⟨hAsc.resurrection.incarnation.samePersonAsSon ▸ hAsc.ascendedAt,
   hAsc.resurrection.incarnation.samePersonAsSon ▸ hAsc.bodilyContinuityFromResurrection,
   hAsc.resurrection.incarnation.samePersonAsSon ▸ hAsc.cosmicDominion⟩

/-- Derive temporal existence of `T.son` at death, resurrection and ascension
under explicit `SM.RespectsExistence`. -/
theorem son_exists_at_death_resurrection_and_ascension
    {O : Ontology.{v}} {M : IncarnationModel O}
    {T : TrinityContext O} {C : ChristologyContext O}
    {TM : TemporalModel.{v, w} O} {SM : StateModel.{v, w, z} TM}
    {R : ResurrectionModel TM SM} {A : AscensionModel TM SM}
    {tDead tRisen tAscended : TM.Moment}
    (hAsc : AscensionConfession M T C TM SM R A tDead tRisen tAscended)
    (hRespects : SM.RespectsExistence) :
    TM.existsAt T.son tDead ∧ TM.existsAt T.son tRisen ∧ TM.existsAt T.son tAscended :=
  let hDR := son_exists_at_death_and_resurrection hAsc.resurrection hRespects
  let hSonAsc := son_ascended_and_exalted_bodily hAsc
  ⟨hDR.1, hDR.2, hRespects T.son tAscended A.ascendedExaltedState hSonAsc.1⟩

/-- The whole sequence, without assuming exclusivity of unrelated states. -/
theorem ascension_chronology_and_body
    {O : Ontology.{v}} {M : IncarnationModel O} {T : TrinityContext O} {C : ChristologyContext O}
    {TM : TemporalModel.{v, w} O} {SM : StateModel.{v, w, z} TM}
    {R : ResurrectionModel TM SM} {A : AscensionModel TM SM}
    {d r a : TM.Moment} (h : AscensionConfession M T C TM SM R A d r a) :
    d ≠ r ∧ r ≠ a ∧ d ≠ a ∧ R.precedes d a ∧ R.onThirdDay d r ∧
      R.sameBodyAcross C.christ d a := by
  have order := h.resurrection.chronology
  have before := order.trans d r a h.resurrection.precedes h.precedesAfterResurrection
  have ne : ∀ x y, R.precedes x y → x ≠ y := by
    intro x y hxy heq
    subst y
    exact order.irrefl x hxy
  exact ⟨ne d r h.resurrection.precedes, ne r a h.precedesAfterResurrection,
    ne d a before, before, h.resurrection.thirdDay,
    h.composeContinuity h.resurrection.bodilyContinuity h.bodilyContinuityFromResurrection⟩

end TheoLib.Christology
