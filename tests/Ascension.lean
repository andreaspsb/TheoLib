import TheoLib.Christology.Ascension

/-!
Synthetic constructive models and countermodels validating the Ascension
contract (`docs/specs/ascensao/spec.md`).
-/

set_option autoImplicit false

open TheoLib
open TheoLib.Scripture.Ascension
open TheoLib.Christology

namespace TheoLib.Tests.Ascension

inductive Person where
  | father | son | spirit | adam

inductive Nature where
  | divine | human

inductive Subject where
  | jesus | other

inductive Moment where
  | goodFriday | easterSunday | ascensionDay

inductive State where
  | deadBuried | bodilyRisen | ascendedExalted

def ontology : Ontology.{0} where
  Person := Person
  Nature := Nature
  hasNature p n :=
    match n with
    | .divine =>
      match p with
      | .father => True
      | .son => True
      | .spirit => True
      | .adam => False
    | .human =>
      match p with
      | .father => False
      | .son => True
      | .spirit => False
      | .adam => True
  isDivineNature n :=
    match n with
    | .divine => True
    | .human => False
  isHumanNature n :=
    match n with
    | .divine => False
    | .human => True

def trinity : TrinityContext ontology := ⟨.father, .son, .spirit, .divine⟩
def christology : ChristologyContext ontology := ⟨.son, .divine, .human⟩

def incarnationModel : IncarnationModel ontology where
  isCompleteHumanNature n :=
    match n with
    | .human => True
    | .divine => False
  isSinless p :=
    match p with
    | .father => True
    | .son => True
    | .spirit => True
    | .adam => False

theorem positive_incarnation :
    IncarnationConfession ontology incarnationModel trinity christology :=
  { hasBothNatures := ⟨True.intro, True.intro, True.intro, True.intro⟩
    samePersonAsSon := rfl
    distinctUnconfused :=
      ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h)⟩
    completeSinlessHumanity := ⟨True.intro, True.intro⟩ }

def temporal : TemporalModel.{0, 0} ontology where
  Moment := Moment
  existsAt p t :=
    match p with
    | .son =>
      match t with
      | .goodFriday => True
      | .easterSunday => True
      | .ascensionDay => True
    | .father => False
    | .spirit => False
    | .adam => False

def states : StateModel.{0, 0, 0} temporal where
  State := State
  stateAt p t s :=
    match p with
    | .son =>
      match t with
      | .goodFriday =>
        match s with
        | .deadBuried => True
        | .bodilyRisen => False
        | .ascendedExalted => False
      | .easterSunday =>
        match s with
        | .deadBuried => False
        | .bodilyRisen => True
        | .ascendedExalted => False
      | .ascensionDay =>
        match s with
        | .deadBuried => False
        | .bodilyRisen => False
        | .ascendedExalted => True
    | .father => False
    | .spirit => False
    | .adam => False

theorem positive_exclusive : states.Exclusive := by
  intro p t s r hs hr
  cases p with
  | father => exact False.elim hs
  | spirit => exact False.elim hs
  | adam => exact False.elim hs
  | son =>
    cases t with
    | goodFriday =>
      cases s with
      | deadBuried =>
        cases r with
        | deadBuried => rfl
        | bodilyRisen => exact False.elim hr
        | ascendedExalted => exact False.elim hr
      | bodilyRisen => exact False.elim hs
      | ascendedExalted => exact False.elim hs
    | easterSunday =>
      cases s with
      | deadBuried => exact False.elim hs
      | bodilyRisen =>
        cases r with
        | deadBuried => exact False.elim hr
        | bodilyRisen => rfl
        | ascendedExalted => exact False.elim hr
      | ascendedExalted => exact False.elim hs
    | ascensionDay =>
      cases s with
      | deadBuried => exact False.elim hs
      | bodilyRisen => exact False.elim hs
      | ascendedExalted =>
        cases r with
        | deadBuried => exact False.elim hr
        | bodilyRisen => exact False.elim hr
        | ascendedExalted => rfl

theorem positive_respects_existence : states.RespectsExistence := by
  intro p t s hs
  cases p with
  | father => exact False.elim hs
  | spirit => exact False.elim hs
  | adam => exact False.elim hs
  | son =>
    cases t with
    | goodFriday => exact True.intro
    | easterSunday => exact True.intro
    | ascensionDay => exact True.intro

def positiveResModel : ResurrectionModel temporal states where
  deadBuriedState := .deadBuried
  bodilyRisenState := .bodilyRisen
  precedes t₁ t₂ :=
    match t₁ with
    | .goodFriday =>
      match t₂ with
      | .goodFriday => False
      | .easterSunday => True
      | .ascensionDay => True
    | .easterSunday =>
      match t₂ with
      | .goodFriday => False
      | .easterSunday => False
      | .ascensionDay => True
    | .ascensionDay => False
  onThirdDay a b := a = .goodFriday ∧ b = .easterSunday
  isBodilyState _ := True
  sameBodyAcross p t₁ t₂ :=
    match p with
    | .son =>
      match t₁ with
      | .goodFriday =>
        match t₂ with
        | .goodFriday => False
        | .easterSunday => True
        | .ascensionDay => True
      | .easterSunday =>
        match t₂ with
        | .goodFriday => False
        | .easterSunday => False
        | .ascensionDay => True
      | .ascensionDay => False
    | .father => False
    | .spirit => False
    | .adam => False

theorem positive_order : StrictChronology positiveResModel where
  irrefl := by intro a; cases a <;> exact fun h => h
  trans := by
    intro a b c hab hbc
    cases a <;> cases b <;> cases c <;> first | exact True.intro | exact False.elim hab | exact False.elim hbc

theorem positive_res_confession :
    ResurrectionConfession incarnationModel trinity christology temporal states
      positiveResModel .goodFriday .easterSunday :=
  { incarnation := positive_incarnation
    distinctStates := (by intro h; cases h)
    deadAt := True.intro
    risenAt := True.intro
    chronology := positive_order
    thirdDay := ⟨rfl, rfl⟩
    precedes := True.intro
    bodilyRisen := True.intro
    bodilyContinuity := True.intro }

def positiveAscModel : AscensionModel temporal states where
  ascendedExaltedState := .ascendedExalted
  isAscendedToHeaven s :=
    match s with
    | .deadBuried => False
    | .bodilyRisen => False
    | .ascendedExalted => True
  isExaltedAtRightHand s :=
    match s with
    | .deadBuried => False
    | .bodilyRisen => False
    | .ascendedExalted => True
  hasCosmicDominion p t :=
    match p with
    | .son =>
      match t with
      | .goodFriday => False
      | .easterSunday => False
      | .ascensionDay => True
    | .father => False
    | .spirit => False
    | .adam => False

/-! ## 1. Cadastro bíblico e exposição (`PB-ASC1`–`PB-ASC5`) -/

def positiveBiblical : AscensionBiblicalContext.{0} where
  Subject := Subject
  liftedUpToHeaven s := s = .jesus
  visiblyTakenUpToHeaven s := s = .jesus
  seatedAtRightHandInHeavenlies s := s = .jesus
  allThingsUnderFeet s := s = .jesus
  goneToHeavenAtRightHand s := s = .jesus
  angelsAndPowersSubordinated s := s = .jesus
  sonSeatedAtRightHandOfMajesty s := s = .jesus
  christ := .jesus

theorem claims_distinct :
    Claim.luke245051LiftedUpToHeaven ≠ .acts1911VisiblyTakenUp ∧
    Claim.luke245051LiftedUpToHeaven ≠ .eph12022SeatedAndPowersSubjected ∧
    Claim.luke245051LiftedUpToHeaven ≠ .firstPet322GoneToHeavenAndPowersSubordinated ∧
    Claim.luke245051LiftedUpToHeaven ≠ .heb13SeatedAtRightHandOfMajesty ∧
    Claim.acts1911VisiblyTakenUp ≠ .eph12022SeatedAndPowersSubjected ∧
    Claim.acts1911VisiblyTakenUp ≠ .firstPet322GoneToHeavenAndPowersSubordinated ∧
    Claim.acts1911VisiblyTakenUp ≠ .heb13SeatedAtRightHandOfMajesty ∧
    Claim.eph12022SeatedAndPowersSubjected ≠ .firstPet322GoneToHeavenAndPowersSubordinated ∧
    Claim.eph12022SeatedAndPowersSubjected ≠ .heb13SeatedAtRightHandOfMajesty ∧
    Claim.firstPet322GoneToHeavenAndPowersSubordinated ≠ .heb13SeatedAtRightHandOfMajesty :=
  ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h),
   (by intro h; cases h), (by intro h; cases h), (by intro h; cases h),
   (by intro h; cases h), (by intro h; cases h), (by intro h; cases h),
   (by intro h; cases h)⟩

theorem attributed : ∀ c, (scripture positiveBiblical).affirmed c :=
  fun _ => True.intro

theorem positive_premises : AscensionPremises positiveBiblical :=
  { luke245051LiftedUpToHeaven := rfl
    acts1911VisiblyTakenUp := rfl
    eph12022SeatedAndPowersSubjected := ⟨rfl, rfl⟩
    firstPet322GoneToHeavenAndPowersSubordinated := ⟨rfl, rfl⟩
    heb13SeatedAtRightHandOfMajesty := rfl }

theorem exposed_luke245051 :
    (scripture positiveBiblical).meaning .luke245051LiftedUpToHeaven :=
  ascension_claim_holds positiveBiblical positive_premises .luke245051LiftedUpToHeaven

theorem exposed_acts1911 :
    (scripture positiveBiblical).meaning .acts1911VisiblyTakenUp :=
  ascension_claim_holds positiveBiblical positive_premises .acts1911VisiblyTakenUp

theorem exposed_eph12022 :
    (scripture positiveBiblical).meaning .eph12022SeatedAndPowersSubjected :=
  ascension_claim_holds positiveBiblical positive_premises .eph12022SeatedAndPowersSubjected

theorem exposed_firstPet322 :
    (scripture positiveBiblical).meaning .firstPet322GoneToHeavenAndPowersSubordinated :=
  ascension_claim_holds positiveBiblical positive_premises
    .firstPet322GoneToHeavenAndPowersSubordinated

theorem exposed_heb13 :
    (scripture positiveBiblical).meaning .heb13SeatedAtRightHandOfMajesty :=
  ascension_claim_holds positiveBiblical positive_premises .heb13SeatedAtRightHandOfMajesty

/-! ## 2. Modelo positivo fiel (resultados 2–5) -/

theorem positive_bridge :
    AscensionBridge positiveBiblical christology temporal states
      positiveResModel positiveAscModel .goodFriday .easterSunday .ascensionDay :=
  { liftedUpToAscendedStateAndPrecedes := fun _ => ⟨True.intro, True.intro⟩
    composeContinuity := fun _ _ => True.intro
    visiblyTakenUpToBodilyContinuity := fun _ => ⟨True.intro, True.intro⟩
    goneToHeavenToAscendedPredicate := fun _ => True.intro
    seatedInHeavenliesAndMajestyToExalted := fun _ _ => True.intro
    powersSubordinatedToCosmicDominion := fun _ _ => True.intro }

theorem positive_confession :
    AscensionConfession incarnationModel trinity christology temporal states
      positiveResModel positiveAscModel .goodFriday .easterSunday .ascensionDay :=
  ascension_confession_of_scripture positiveBiblical incarnationModel
    trinity christology temporal states positiveResModel positiveAscModel
    .goodFriday .easterSunday .ascensionDay
    positive_premises positive_bridge positive_res_confession
    (by intro h; cases h) (by intro h; cases h)

theorem positive_distinct_moments :
    Moment.goodFriday ≠ Moment.easterSunday ∧
    Moment.easterSunday ≠ Moment.ascensionDay ∧
    Moment.goodFriday ≠ Moment.ascensionDay :=
  resurrection_and_ascension_moments_distinct positive_confession positive_exclusive

theorem positive_son_ascended :
    states.stateAt trinity.son .ascensionDay positiveAscModel.ascendedExaltedState ∧
    positiveResModel.sameBodyAcross trinity.son .easterSunday .ascensionDay ∧
    positiveAscModel.hasCosmicDominion trinity.son .ascensionDay :=
  son_ascended_and_exalted_bodily positive_confession

theorem positive_son_exists :
    temporal.existsAt trinity.son .goodFriday ∧
    temporal.existsAt trinity.son .easterSunday ∧
    temporal.existsAt trinity.son .ascensionDay :=
  son_exists_at_death_resurrection_and_ascension positive_confession positive_respects_existence

/-! ## 3. Indispensabilidade de `PB-ASC1`–`PB-ASC5` -/

def missingLuke245051 : AscensionBiblicalContext.{0} :=
  { positiveBiblical with liftedUpToHeaven := fun _ => False }

theorem missing_luke245051_fails : ¬ AscensionPremises missingLuke245051 :=
  fun h => h.luke245051LiftedUpToHeaven

def missingActs1911 : AscensionBiblicalContext.{0} :=
  { positiveBiblical with visiblyTakenUpToHeaven := fun _ => False }

theorem missing_acts1911_fails : ¬ AscensionPremises missingActs1911 :=
  fun h => h.acts1911VisiblyTakenUp

def missingEph12022 : AscensionBiblicalContext.{0} :=
  { positiveBiblical with allThingsUnderFeet := fun _ => False }

theorem missing_eph12022_fails : ¬ AscensionPremises missingEph12022 :=
  fun h => h.eph12022SeatedAndPowersSubjected.2

def missingFirstPet322 : AscensionBiblicalContext.{0} :=
  { positiveBiblical with angelsAndPowersSubordinated := fun _ => False }

theorem missing_firstPet322_fails : ¬ AscensionPremises missingFirstPet322 :=
  fun h => h.firstPet322GoneToHeavenAndPowersSubordinated.2

def missingHeb13 : AscensionBiblicalContext.{0} :=
  { positiveBiblical with sonSeatedAtRightHandOfMajesty := fun _ => False }

theorem missing_heb13_fails : ¬ AscensionPremises missingHeb13 :=
  fun h => h.heb13SeatedAtRightHandOfMajesty

/-! ## 4. Ascensão desencarnada/simbólica rejeitada -/

def nonBodilyAscResModel : ResurrectionModel temporal states :=
  { positiveResModel with
      isBodilyState := fun s =>
        match s with
        | .deadBuried => True
        | .bodilyRisen => True
        | .ascendedExalted => False }

theorem non_bodily_ascension_fails :
    ¬ nonBodilyAscResModel.isBodilyState positiveAscModel.ascendedExaltedState ∧
    ¬ AscensionConfession incarnationModel trinity christology temporal states
        nonBodilyAscResModel positiveAscModel .goodFriday .easterSunday .ascensionDay :=
  ⟨(fun h => h), (fun h => h.bodilyAscended)⟩

/-! ## 5. Ruptura de continuidade corporal rejeitada -/

def brokenContinuityResModel : ResurrectionModel temporal states :=
  { positiveResModel with
      sameBodyAcross := fun p t₁ t₂ =>
        match p with
        | .son =>
          match t₁ with
          | .goodFriday =>
            match t₂ with
            | .goodFriday => False
            | .easterSunday => True
            | .ascensionDay => False
          | .easterSunday => False
          | .ascensionDay => False
        | .father => False
        | .spirit => False
        | .adam => False }

theorem broken_bodily_continuity_fails :
    ¬ brokenContinuityResModel.sameBodyAcross christology.christ .easterSunday .ascensionDay ∧
    ¬ AscensionConfession incarnationModel trinity christology temporal states
        brokenContinuityResModel positiveAscModel .goodFriday .easterSunday .ascensionDay :=
  ⟨(fun h => h), (fun h => h.bodilyContinuityFromResurrection)⟩

/-! ## 6. Colapso de estados rejeitado -/

def collapsedRisenAscModel : AscensionModel temporal states :=
  { positiveAscModel with ascendedExaltedState := .bodilyRisen }

theorem collapsed_risen_ascended_fails :
    positiveResModel.bodilyRisenState = collapsedRisenAscModel.ascendedExaltedState ∧
    ¬ AscensionConfession incarnationModel trinity christology temporal states
        positiveResModel collapsedRisenAscModel .goodFriday .easterSunday .ascensionDay :=
  ⟨rfl, (fun h => h.distinctFromRisen rfl)⟩

def collapsedDeadAscModel : AscensionModel temporal states :=
  { positiveAscModel with ascendedExaltedState := .deadBuried }

theorem collapsed_dead_ascended_fails :
    positiveResModel.deadBuriedState = collapsedDeadAscModel.ascendedExaltedState ∧
    ¬ AscensionConfession incarnationModel trinity christology temporal states
        positiveResModel collapsedDeadAscModel .goodFriday .easterSunday .ascensionDay :=
  ⟨rfl, (fun h => h.distinctFromDead rfl)⟩

/-! ## 7. Ordem estrita mesmo com estados não exclusivos -/

def nonExclusiveStates : StateModel.{0, 0, 0} temporal where
  State := State
  stateAt _ _ _ := True

def sameMomentResModel : ResurrectionModel temporal nonExclusiveStates where
  deadBuriedState := .deadBuried
  bodilyRisenState := .bodilyRisen
  precedes _ _ := True
  onThirdDay a b := a = .goodFriday ∧ b = .easterSunday
  isBodilyState _ := True
  sameBodyAcross _ _ _ := True

def sameMomentAscModel : AscensionModel temporal nonExclusiveStates where
  ascendedExaltedState := .ascendedExalted
  isAscendedToHeaven _ := True
  isExaltedAtRightHand _ := True
  hasCosmicDominion _ _ := True

theorem collapsed :
    ¬ AscensionConfession incarnationModel trinity christology temporal nonExclusiveStates
      sameMomentResModel sameMomentAscModel .goodFriday .goodFriday .goodFriday :=
  fun h => h.resurrection.chronology.irrefl _ h.precedesAfterResurrection

theorem complete_timeline :
    Moment.goodFriday ≠ Moment.easterSunday ∧ Moment.easterSunday ≠ Moment.ascensionDay ∧
    Moment.goodFriday ≠ Moment.ascensionDay ∧ positiveResModel.precedes .goodFriday .ascensionDay ∧
    positiveResModel.onThirdDay .goodFriday .easterSunday ∧
    positiveResModel.sameBodyAcross christology.christ .goodFriday .ascensionDay :=
  ascension_chronology_and_body positive_confession

theorem simultaneous_rising_and_ascent :
    ¬ AscensionConfession incarnationModel trinity christology temporal nonExclusiveStates
      sameMomentResModel sameMomentAscModel .goodFriday .easterSunday .easterSunday :=
  fun h => h.resurrection.chronology.irrefl _ h.precedesAfterResurrection

/-- Each adjacent step holds, but the reverse edge closes a three-event cycle. -/
def cycleModel : ResurrectionModel temporal states :=
  { positiveResModel with precedes := fun a b =>
      (a = .goodFriday ∧ b = .easterSunday) ∨ (a = .easterSunday ∧ b = .ascensionDay) ∨
      (a = .ascensionDay ∧ b = .goodFriday) }

theorem cycle_rejected :
    ¬ AscensionConfession incarnationModel trinity christology temporal states
      cycleModel positiveAscModel .goodFriday .easterSunday .ascensionDay := by
  intro h
  have order := h.resurrection.chronology
  have reverse : cycleModel.precedes .ascensionDay .goodFriday := Or.inr (Or.inr ⟨rfl,rfl⟩)
  exact order.irrefl .goodFriday
    (order.trans _ _ _ (ascension_chronology_and_body h).2.2.2.1 reverse)

/-- info: 'TheoLib.Tests.Ascension.cycle_rejected' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.cycle_rejected

def brokenChainModel : ResurrectionModel temporal states :=
  { positiveResModel with sameBodyAcross := fun _ a b =>
      (a = .goodFriday ∧ b = .easterSunday) ∨ (a = .easterSunday ∧ b = .ascensionDay) }

theorem brokenChain :
    brokenChainModel.sameBodyAcross .son .goodFriday .easterSunday ∧
    brokenChainModel.sameBodyAcross .son .easterSunday .ascensionDay ∧
    ¬ AscensionConfession incarnationModel trinity christology temporal states
      brokenChainModel positiveAscModel .goodFriday .easterSunday .ascensionDay := by
  refine ⟨Or.inl ⟨rfl,rfl⟩, Or.inr ⟨rfl,rfl⟩, fun h => ?_⟩
  have hBody := h.composeContinuity h.resurrection.bodilyContinuity h.bodilyContinuityFromResurrection
  exact hBody.elim (fun x => nomatch x.2) (fun x => nomatch x.1)

/-! ## 8. Independência de mediação, intercessão sacerdotal e expiação -/

structure PriestlySoteriologyFlag where
  oneMediatorInterceding : Prop
  purificationOfSinsIncluded : Prop

theorem mediation_atonement_independent :
    (AscensionConfession incarnationModel trinity christology temporal states
        positiveResModel positiveAscModel .goodFriday .easterSunday .ascensionDay ∧
      (PriestlySoteriologyFlag.mk True True).oneMediatorInterceding ∧
      (PriestlySoteriologyFlag.mk True True).purificationOfSinsIncluded) ∧
    (AscensionConfession incarnationModel trinity christology temporal states
        positiveResModel positiveAscModel .goodFriday .easterSunday .ascensionDay ∧
      ¬ (PriestlySoteriologyFlag.mk False False).oneMediatorInterceding ∧
      ¬ (PriestlySoteriologyFlag.mk False False).purificationOfSinsIncluded) :=
  ⟨⟨positive_confession, True.intro, True.intro⟩,
   ⟨positive_confession, (fun h => h), (fun h => h)⟩⟩

/-! ## 9. Independência de presença/localização espacial e de `PB-ASC6`/`PB-ASC7` -/

structure SpatialPresenceReading where
  locallyCircumscribedInHeaven : Prop
  bodilyUbiquitous : Prop
  acts321HeavenMustReceive : Prop
  eph410FillsAllThings : Prop

theorem spatial_presence_and_tensions_independent :
    (AscensionConfession incarnationModel trinity christology temporal states
        positiveResModel positiveAscModel .goodFriday .easterSunday .ascensionDay ∧
      (SpatialPresenceReading.mk True False True False).locallyCircumscribedInHeaven ∧
      ¬ (SpatialPresenceReading.mk True False True False).bodilyUbiquitous ∧
      (SpatialPresenceReading.mk True False True False).acts321HeavenMustReceive ∧
      ¬ (SpatialPresenceReading.mk True False True False).eph410FillsAllThings) ∧
    (AscensionConfession incarnationModel trinity christology temporal states
        positiveResModel positiveAscModel .goodFriday .easterSunday .ascensionDay ∧
      ¬ (SpatialPresenceReading.mk False True False True).locallyCircumscribedInHeaven ∧
      (SpatialPresenceReading.mk False True False True).bodilyUbiquitous ∧
      ¬ (SpatialPresenceReading.mk False True False True).acts321HeavenMustReceive ∧
      (SpatialPresenceReading.mk False True False True).eph410FillsAllThings) :=
  ⟨⟨positive_confession, True.intro, (fun h => h), True.intro, (fun h => h)⟩,
   ⟨positive_confession, (fun h => h), True.intro, (fun h => h), True.intro⟩⟩

/-! ## 10. Independência escatológica (*parousia* / juízo final) -/

structure EschatologyFlag where
  parousiaAndFinalJudgmentIncluded : Prop

theorem parousia_judgment_independent :
    (AscensionConfession incarnationModel trinity christology temporal states
        positiveResModel positiveAscModel .goodFriday .easterSunday .ascensionDay ∧
      (EschatologyFlag.mk True).parousiaAndFinalJudgmentIncluded) ∧
    (AscensionConfession incarnationModel trinity christology temporal states
        positiveResModel positiveAscModel .goodFriday .easterSunday .ascensionDay ∧
      ¬ (EschatologyFlag.mk False).parousiaAndFinalJudgmentIncluded) :=
  ⟨⟨positive_confession, True.intro⟩, ⟨positive_confession, (fun h => h)⟩⟩

/-! ## 11. Universos independentes (`u = 1`, `v = 0`, `w = 0`, `z = 1`) -/

def liftedBiblical : AscensionBiblicalContext.{1} where
  Subject := ULift.{1, 0} Subject
  liftedUpToHeaven s := s.down = .jesus
  visiblyTakenUpToHeaven s := s.down = .jesus
  seatedAtRightHandInHeavenlies s := s.down = .jesus
  allThingsUnderFeet s := s.down = .jesus
  goneToHeavenAtRightHand s := s.down = .jesus
  angelsAndPowersSubordinated s := s.down = .jesus
  sonSeatedAtRightHandOfMajesty s := s.down = .jesus
  christ := ULift.up .jesus

def liftedStates : StateModel.{0, 0, 1} temporal where
  State := ULift.{1, 0} State
  stateAt p t s := states.stateAt p t s.down

def liftedResModel : ResurrectionModel temporal liftedStates where
  deadBuriedState := ULift.up .deadBuried
  bodilyRisenState := ULift.up .bodilyRisen
  precedes := positiveResModel.precedes
  onThirdDay := positiveResModel.onThirdDay
  isBodilyState s := positiveResModel.isBodilyState s.down
  sameBodyAcross := positiveResModel.sameBodyAcross

def liftedAscModel : AscensionModel temporal liftedStates where
  ascendedExaltedState := ULift.up .ascendedExalted
  isAscendedToHeaven s := positiveAscModel.isAscendedToHeaven s.down
  isExaltedAtRightHand s := positiveAscModel.isExaltedAtRightHand s.down
  hasCosmicDominion := positiveAscModel.hasCosmicDominion

theorem lifted_premises : AscensionPremises liftedBiblical :=
  { luke245051LiftedUpToHeaven := rfl
    acts1911VisiblyTakenUp := rfl
    eph12022SeatedAndPowersSubjected := ⟨rfl, rfl⟩
    firstPet322GoneToHeavenAndPowersSubordinated := ⟨rfl, rfl⟩
    heb13SeatedAtRightHandOfMajesty := rfl }

theorem lifted_bridge :
    AscensionBridge liftedBiblical christology temporal liftedStates
      liftedResModel liftedAscModel .goodFriday .easterSunday .ascensionDay :=
  { liftedUpToAscendedStateAndPrecedes := fun _ => ⟨True.intro, True.intro⟩
    composeContinuity := fun _ _ => True.intro
    visiblyTakenUpToBodilyContinuity := fun _ => ⟨True.intro, True.intro⟩
    goneToHeavenToAscendedPredicate := fun _ => True.intro
    seatedInHeavenliesAndMajestyToExalted := fun _ _ => True.intro
    powersSubordinatedToCosmicDominion := fun _ _ => True.intro }

theorem independent_universes :
    AscensionConfession incarnationModel trinity christology temporal liftedStates
      liftedResModel liftedAscModel .goodFriday .easterSunday .ascensionDay :=
  ascension_confession_of_scripture liftedBiblical incarnationModel
    trinity christology temporal liftedStates liftedResModel liftedAscModel
    .goodFriday .easterSunday .ascensionDay
    lifted_premises lifted_bridge
    { incarnation := positive_incarnation
      distinctStates := (by intro h; cases h)
      deadAt := True.intro
      risenAt := True.intro
      chronology := ⟨positive_order.irrefl, positive_order.trans⟩
      thirdDay := ⟨rfl, rfl⟩
      precedes := True.intro
      bodilyRisen := True.intro
      bodilyContinuity := True.intro }
    (by intro h; cases h) (by intro h; cases h)

/-! ## 12. Auditorias de ausência de axiomas (5 resultados públicos + 33 controles) -/

/-- info: 'TheoLib.Scripture.Ascension.ascension_claim_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.Ascension.ascension_claim_holds

/-- info: 'TheoLib.Christology.ascension_confession_of_scripture' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.ascension_confession_of_scripture

/-- info: 'TheoLib.Christology.resurrection_and_ascension_moments_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.resurrection_and_ascension_moments_distinct

/-- info: 'TheoLib.Christology.son_ascended_and_exalted_bodily' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.son_ascended_and_exalted_bodily

/-- info: 'TheoLib.Christology.son_exists_at_death_resurrection_and_ascension' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.son_exists_at_death_resurrection_and_ascension

/-- info: 'TheoLib.Tests.Ascension.claims_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.claims_distinct

/-- info: 'TheoLib.Tests.Ascension.attributed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.attributed

/-- info: 'TheoLib.Tests.Ascension.positive_premises' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.positive_premises

/-- info: 'TheoLib.Tests.Ascension.exposed_luke245051' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.exposed_luke245051

/-- info: 'TheoLib.Tests.Ascension.exposed_acts1911' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.exposed_acts1911

/-- info: 'TheoLib.Tests.Ascension.exposed_eph12022' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.exposed_eph12022

/-- info: 'TheoLib.Tests.Ascension.exposed_firstPet322' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.exposed_firstPet322

/-- info: 'TheoLib.Tests.Ascension.exposed_heb13' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.exposed_heb13

/-- info: 'TheoLib.Tests.Ascension.positive_exclusive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.positive_exclusive

/-- info: 'TheoLib.Tests.Ascension.positive_respects_existence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.positive_respects_existence

/-- info: 'TheoLib.Tests.Ascension.positive_incarnation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.positive_incarnation

/-- info: 'TheoLib.Tests.Ascension.positive_res_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.positive_res_confession

/-- info: 'TheoLib.Tests.Ascension.positive_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.positive_bridge

/-- info: 'TheoLib.Tests.Ascension.positive_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.positive_confession

/-- info: 'TheoLib.Tests.Ascension.positive_distinct_moments' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.positive_distinct_moments

/-- info: 'TheoLib.Tests.Ascension.positive_son_ascended' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.positive_son_ascended

/-- info: 'TheoLib.Tests.Ascension.positive_son_exists' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.positive_son_exists

/-- info: 'TheoLib.Tests.Ascension.missing_luke245051_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.missing_luke245051_fails

/-- info: 'TheoLib.Tests.Ascension.missing_acts1911_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.missing_acts1911_fails

/-- info: 'TheoLib.Tests.Ascension.missing_eph12022_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.missing_eph12022_fails

/-- info: 'TheoLib.Tests.Ascension.missing_firstPet322_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.missing_firstPet322_fails

/-- info: 'TheoLib.Tests.Ascension.missing_heb13_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.missing_heb13_fails

/-- info: 'TheoLib.Tests.Ascension.non_bodily_ascension_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.non_bodily_ascension_fails

/-- info: 'TheoLib.Tests.Ascension.broken_bodily_continuity_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.broken_bodily_continuity_fails

/-- info: 'TheoLib.Tests.Ascension.collapsed_risen_ascended_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.collapsed_risen_ascended_fails

/-- info: 'TheoLib.Tests.Ascension.collapsed_dead_ascended_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.collapsed_dead_ascended_fails

/-- info: 'TheoLib.Tests.Ascension.collapsed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.collapsed

/-- info: 'TheoLib.Tests.Ascension.mediation_atonement_independent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.mediation_atonement_independent

/-- info: 'TheoLib.Tests.Ascension.spatial_presence_and_tensions_independent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.spatial_presence_and_tensions_independent

/-- info: 'TheoLib.Tests.Ascension.parousia_judgment_independent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.parousia_judgment_independent

/-- info: 'TheoLib.Tests.Ascension.lifted_premises' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.lifted_premises

/-- info: 'TheoLib.Tests.Ascension.lifted_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.lifted_bridge

/-- info: 'TheoLib.Tests.Ascension.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.independent_universes

/-- info: 'TheoLib.Tests.Ascension.positive_order' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.positive_order

/-- info: 'TheoLib.Tests.Ascension.brokenChain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.brokenChain

/-- info: 'TheoLib.Tests.Ascension.simultaneous_rising_and_ascent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.simultaneous_rising_and_ascent

/-- info: 'TheoLib.Tests.Ascension.complete_timeline' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ascension.complete_timeline

/-- info: 'TheoLib.Christology.ascension_chronology_and_body' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.ascension_chronology_and_body

end TheoLib.Tests.Ascension
