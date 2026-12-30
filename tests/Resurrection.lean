import TheoLib.Christology.Resurrection

/-!
Synthetic constructive models and countermodels validating the bodily
Resurrection (C4) contract (`docs/specs/ressurreicao/spec.md`).
-/

set_option autoImplicit false

open TheoLib
open TheoLib.Scripture.Resurrection
open TheoLib.Christology

namespace TheoLib.Tests.Resurrection

inductive Person where
  | father | son | spirit | adam

inductive Nature where
  | divine | human

inductive Subject where
  | jesus | other

inductive Moment where
  | goodFriday | easterSunday

inductive State where
  | deadBuried | bodilyRisen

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
    | .father => False
    | .spirit => False
    | .adam => False

def states : StateModel.{0, 0, 0} temporal where
  State := State
  stateAt p t s :=
    match p with
    | .son =>
      match t, s with
      | .goodFriday, .deadBuried => True
      | .goodFriday, .bodilyRisen => False
      | .easterSunday, .deadBuried => False
      | .easterSunday, .bodilyRisen => True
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
      | bodilyRisen => exact False.elim hs
    | easterSunday =>
      cases s with
      | deadBuried => exact False.elim hs
      | bodilyRisen =>
        cases r with
        | deadBuried => exact False.elim hr
        | bodilyRisen => rfl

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

def positiveResModel : ResurrectionModel temporal states where
  deadBuriedState := .deadBuried
  bodilyRisenState := .bodilyRisen
  precedes t₁ t₂ :=
    match t₁ with
    | .goodFriday =>
      match t₂ with
      | .goodFriday => False
      | .easterSunday => True
    | .easterSunday => False
  onThirdDay a b := a = .goodFriday ∧ b = .easterSunday
  isBodilyState s :=
    match s with
    | .deadBuried => True
    | .bodilyRisen => True
  sameBodyAcross p t₁ t₂ :=
    match p with
    | .son =>
      match t₁ with
      | .goodFriday =>
        match t₂ with
        | .easterSunday => True
        | .goodFriday => False
      | .easterSunday => False
    | .father => False
    | .spirit => False
    | .adam => False

/-! ## 1. Cadastro bíblico e exposição -/

def positiveBiblical : ResurrectionBiblicalContext.{0} where
  Subject := Subject
  diedAndBuried s := s = .jesus
  roseThirdDay s := s = .jesus
  fleshAndBonesRisen s := s = .jesus
  bearsCrucifixionMarks s := s = .jesus
  christ := .jesus

theorem claims_distinct :
    Claim.firstCor1534DiedBuriedRose ≠ .luke2439FleshAndBones ∧
    Claim.firstCor1534DiedBuriedRose ≠ .john2027CrucifixionMarks ∧
    Claim.luke2439FleshAndBones ≠ .john2027CrucifixionMarks :=
  ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h)⟩

theorem attributed : ∀ c, (scripture positiveBiblical).affirmed c :=
  fun _ => True.intro

theorem positive_premises : ResurrectionPremises positiveBiblical :=
  { firstCor1534DiedBuriedRose := ⟨rfl, rfl⟩
    luke2439FleshAndBones := rfl
    john2027CrucifixionMarks := rfl }

theorem exposed_firstCor1534 :
    (scripture positiveBiblical).meaning .firstCor1534DiedBuriedRose :=
  resurrection_claim_holds positiveBiblical positive_premises .firstCor1534DiedBuriedRose

theorem exposed_luke2439 :
    (scripture positiveBiblical).meaning .luke2439FleshAndBones :=
  resurrection_claim_holds positiveBiblical positive_premises .luke2439FleshAndBones

theorem exposed_john2027 :
    (scripture positiveBiblical).meaning .john2027CrucifixionMarks :=
  resurrection_claim_holds positiveBiblical positive_premises .john2027CrucifixionMarks

/-! ## 2. Modelo positivo fiel (resultados 2–5) -/

theorem positive_order : StrictChronology positiveResModel where
  irrefl := by intro a; cases a <;> exact fun h => h
  trans := by
    intro a b c hab hbc
    cases a <;> cases b <;> cases c <;> first | exact True.intro | exact False.elim hab | exact False.elim hbc

theorem positive_bridge :
    ResurrectionBridge positiveBiblical christology temporal states
      positiveResModel .goodFriday .easterSunday :=
  { diedBuriedToDeadState := fun _ => True.intro
    chronology := positive_order
    roseThirdDayToRisenAndPrecedes := fun _ => ⟨True.intro, True.intro, rfl, rfl⟩
    fleshAndBonesToBodily := fun _ => True.intro
    marksToBodilyContinuity := fun _ => True.intro }

theorem positive_confession :
    ResurrectionConfession incarnationModel trinity christology temporal states
      positiveResModel .goodFriday .easterSunday :=
  resurrection_confession_of_scripture positiveBiblical incarnationModel
    trinity christology temporal states positiveResModel .goodFriday .easterSunday
    positive_premises positive_bridge positive_incarnation (by intro h; cases h)

theorem positive_distinct_moments : Moment.goodFriday ≠ Moment.easterSunday :=
  death_and_resurrection_moments_distinct positive_confession positive_exclusive

theorem positive_son_died_and_rose :
    states.stateAt trinity.son .goodFriday positiveResModel.deadBuriedState ∧
    states.stateAt trinity.son .easterSunday positiveResModel.bodilyRisenState ∧
    positiveResModel.sameBodyAcross trinity.son .goodFriday .easterSunday :=
  son_died_and_rose_bodily positive_confession

theorem positive_son_exists :
    temporal.existsAt trinity.son .goodFriday ∧
    temporal.existsAt trinity.son .easterSunday :=
  son_exists_at_death_and_resurrection positive_confession positive_respects_existence

/-! ## 3. Indispensabilidade de `PB-RES1`–`PB-RES3` -/

def missingFirstCor1534 : ResurrectionBiblicalContext.{0} :=
  { positiveBiblical with roseThirdDay := fun _ => False }

theorem missing_firstCor1534_fails : ¬ ResurrectionPremises missingFirstCor1534 :=
  fun h => h.firstCor1534DiedBuriedRose.2

def missingLuke2439 : ResurrectionBiblicalContext.{0} :=
  { positiveBiblical with fleshAndBonesRisen := fun _ => False }

theorem missing_luke2439_fails : ¬ ResurrectionPremises missingLuke2439 :=
  fun h => h.luke2439FleshAndBones

def missingJohn2027 : ResurrectionBiblicalContext.{0} :=
  { positiveBiblical with bearsCrucifixionMarks := fun _ => False }

theorem missing_john2027_fails : ¬ ResurrectionPremises missingJohn2027 :=
  fun h => h.john2027CrucifixionMarks

/-! ## 4. Leitura meramente simbólica/docética rejeitada -/

def nonBodilyResModel : ResurrectionModel temporal states :=
  { positiveResModel with
      isBodilyState := fun s =>
        match s with
        | .deadBuried => True
        | .bodilyRisen => False }

theorem non_bodily_fails_confession :
    ¬ nonBodilyResModel.isBodilyState nonBodilyResModel.bodilyRisenState ∧
    ¬ ResurrectionConfession incarnationModel trinity christology temporal states
        nonBodilyResModel .goodFriday .easterSunday :=
  ⟨(fun h => h), (fun h => h.bodilyRisen)⟩

/-! ## 5. Substituição de corpo rejeitada -/

def replacedBodyResModel : ResurrectionModel temporal states :=
  { positiveResModel with sameBodyAcross := fun _ _ _ => False }

theorem replaced_body_fails_confession :
    ¬ replacedBodyResModel.sameBodyAcross christology.christ .goodFriday .easterSunday ∧
    ¬ ResurrectionConfession incarnationModel trinity christology temporal states
        replacedBodyResModel .goodFriday .easterSunday :=
  ⟨(fun h => h), (fun h => h.bodilyContinuity)⟩

/-! ## 6. Colapso de estados rejeitado -/

def collapsedStatesResModel : ResurrectionModel temporal states :=
  { positiveResModel with bodilyRisenState := .deadBuried }

theorem collapsed_states_fails_confession :
    collapsedStatesResModel.deadBuriedState = collapsedStatesResModel.bodilyRisenState ∧
    ¬ ResurrectionConfession incarnationModel trinity christology temporal states
        collapsedStatesResModel .goodFriday .easterSunday :=
  ⟨rfl, (fun h => h.distinctStates rfl)⟩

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

theorem collapsed :
    ¬ ResurrectionConfession incarnationModel trinity christology temporal nonExclusiveStates
      sameMomentResModel .goodFriday .goodFriday :=
  fun h => h.chronology.irrefl _ h.precedes

theorem third_day_preserved : positiveResModel.onThirdDay .goodFriday .easterSunday :=
  positive_confession.thirdDay

theorem wrong_day :
    ¬ ResurrectionConfession incarnationModel trinity christology temporal states
      { positiveResModel with onThirdDay := fun _ _ => False } .goodFriday .easterSunday :=
  fun h => h.thirdDay

/-! ## 8. Independência soteriológica -/

structure SoteriologyFlag where
  atonementAccepted : Prop

theorem soteriology_independent :
    (ResurrectionConfession incarnationModel trinity christology temporal states
        positiveResModel .goodFriday .easterSunday ∧
      (SoteriologyFlag.mk True).atonementAccepted) ∧
    (ResurrectionConfession incarnationModel trinity christology temporal states
        positiveResModel .goodFriday .easterSunday ∧
      ¬ (SoteriologyFlag.mk False).atonementAccepted) :=
  ⟨⟨positive_confession, True.intro⟩, ⟨positive_confession, (fun h => h)⟩⟩

/-! ## 9. Independência de `PB-RES4` (1Co 15:44) e `PB-RES5` (Jo 20:26) -/

structure GlorificationReading where
  spiritualBodyIsImmaterial : Prop
  passesThroughLockedDoorsByUbiquity : Prop

theorem tensions_1cor1544_john2026_independent :
    (ResurrectionConfession incarnationModel trinity christology temporal states
        positiveResModel .goodFriday .easterSunday ∧
      (GlorificationReading.mk True False).spiritualBodyIsImmaterial ∧
      ¬ (GlorificationReading.mk True False).passesThroughLockedDoorsByUbiquity) ∧
    (ResurrectionConfession incarnationModel trinity christology temporal states
        positiveResModel .goodFriday .easterSunday ∧
      ¬ (GlorificationReading.mk False True).spiritualBodyIsImmaterial ∧
      (GlorificationReading.mk False True).passesThroughLockedDoorsByUbiquity) :=
  ⟨⟨positive_confession, True.intro, (fun h => h)⟩,
   ⟨positive_confession, (fun h => h), True.intro⟩⟩

/-! ## 10. Universos independentes (`u = 1`, `v = 0`, `w = 0`, `z = 1`) -/

def liftedBiblical : ResurrectionBiblicalContext.{1} where
  Subject := ULift.{1, 0} Subject
  diedAndBuried s := s.down = .jesus
  roseThirdDay s := s.down = .jesus
  fleshAndBonesRisen s := s.down = .jesus
  bearsCrucifixionMarks s := s.down = .jesus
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

theorem lifted_premises : ResurrectionPremises liftedBiblical :=
  { firstCor1534DiedBuriedRose := ⟨rfl, rfl⟩
    luke2439FleshAndBones := rfl
    john2027CrucifixionMarks := rfl }

theorem lifted_bridge :
    ResurrectionBridge liftedBiblical christology temporal liftedStates
      liftedResModel .goodFriday .easterSunday :=
  { diedBuriedToDeadState := fun _ => True.intro
    chronology := ⟨positive_order.irrefl, positive_order.trans⟩
    roseThirdDayToRisenAndPrecedes := fun _ => ⟨True.intro, True.intro, rfl, rfl⟩
    fleshAndBonesToBodily := fun _ => True.intro
    marksToBodilyContinuity := fun _ => True.intro }

theorem independent_universes :
    ResurrectionConfession incarnationModel trinity christology temporal liftedStates
      liftedResModel .goodFriday .easterSunday :=
  resurrection_confession_of_scripture liftedBiblical incarnationModel
    trinity christology temporal liftedStates liftedResModel .goodFriday .easterSunday
    lifted_premises lifted_bridge positive_incarnation (by intro h; cases h)

/-! ## 11. Auditorias de ausência de axiomas (5 resultados públicos + 26 controles) -/

/-- info: 'TheoLib.Scripture.Resurrection.resurrection_claim_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.Resurrection.resurrection_claim_holds

/-- info: 'TheoLib.Christology.resurrection_confession_of_scripture' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.resurrection_confession_of_scripture

/-- info: 'TheoLib.Christology.death_and_resurrection_moments_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.death_and_resurrection_moments_distinct

/-- info: 'TheoLib.Christology.son_died_and_rose_bodily' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.son_died_and_rose_bodily

/-- info: 'TheoLib.Christology.son_exists_at_death_and_resurrection' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.son_exists_at_death_and_resurrection

/-- info: 'TheoLib.Tests.Resurrection.claims_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.claims_distinct

/-- info: 'TheoLib.Tests.Resurrection.attributed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.attributed

/-- info: 'TheoLib.Tests.Resurrection.positive_premises' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.positive_premises

/-- info: 'TheoLib.Tests.Resurrection.exposed_firstCor1534' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.exposed_firstCor1534

/-- info: 'TheoLib.Tests.Resurrection.exposed_luke2439' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.exposed_luke2439

/-- info: 'TheoLib.Tests.Resurrection.exposed_john2027' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.exposed_john2027

/-- info: 'TheoLib.Tests.Resurrection.positive_exclusive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.positive_exclusive

/-- info: 'TheoLib.Tests.Resurrection.positive_respects_existence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.positive_respects_existence

/-- info: 'TheoLib.Tests.Resurrection.positive_incarnation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.positive_incarnation

/-- info: 'TheoLib.Tests.Resurrection.positive_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.positive_bridge

/-- info: 'TheoLib.Tests.Resurrection.positive_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.positive_confession

/-- info: 'TheoLib.Tests.Resurrection.positive_distinct_moments' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.positive_distinct_moments

/-- info: 'TheoLib.Tests.Resurrection.positive_son_died_and_rose' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.positive_son_died_and_rose

/-- info: 'TheoLib.Tests.Resurrection.positive_son_exists' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.positive_son_exists

/-- info: 'TheoLib.Tests.Resurrection.missing_firstCor1534_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.missing_firstCor1534_fails

/-- info: 'TheoLib.Tests.Resurrection.missing_luke2439_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.missing_luke2439_fails

/-- info: 'TheoLib.Tests.Resurrection.missing_john2027_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.missing_john2027_fails

/-- info: 'TheoLib.Tests.Resurrection.non_bodily_fails_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.non_bodily_fails_confession

/-- info: 'TheoLib.Tests.Resurrection.replaced_body_fails_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.replaced_body_fails_confession

/-- info: 'TheoLib.Tests.Resurrection.collapsed_states_fails_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.collapsed_states_fails_confession

/-- info: 'TheoLib.Tests.Resurrection.collapsed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.collapsed

/-- info: 'TheoLib.Tests.Resurrection.soteriology_independent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.soteriology_independent

/-- info: 'TheoLib.Tests.Resurrection.tensions_1cor1544_john2026_independent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.tensions_1cor1544_john2026_independent

/-- info: 'TheoLib.Tests.Resurrection.lifted_premises' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.lifted_premises

/-- info: 'TheoLib.Tests.Resurrection.lifted_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.lifted_bridge

/-- info: 'TheoLib.Tests.Resurrection.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.independent_universes

/-- info: 'TheoLib.Tests.Resurrection.positive_order' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.positive_order

/-- info: 'TheoLib.Tests.Resurrection.wrong_day' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.wrong_day

/-- info: 'TheoLib.Tests.Resurrection.third_day_preserved' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Resurrection.third_day_preserved

end TheoLib.Tests.Resurrection
