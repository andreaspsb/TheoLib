import TheoLib.Christology.Incarnation

/-!
Synthetic constructive models and countermodels auditing logical dependencies
for the Incarnation contract (`docs/specs/encarnacao/spec.md`).
-/

set_option autoImplicit false

open TheoLib
open TheoLib.Scripture.Incarnation
open TheoLib.Christology

namespace TheoLib.Tests.Incarnation

/-! ## 1. Cadastro bíblico e 2. Modelo positivo fiel -/

inductive Person where
  | father | son | spirit | adam

inductive Nature where
  | divine | human

inductive Subject where
  | jesus | other

def positiveOntology : Ontology.{0} where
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

def positiveTrinity : TrinityContext positiveOntology :=
  ⟨.father, .son, .spirit, .divine⟩

def positiveChristology : ChristologyContext positiveOntology :=
  ⟨.son, .divine, .human⟩

def positiveModel : IncarnationModel positiveOntology where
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

def positiveBiblical : IncarnationBiblicalContext.{0} where
  Subject := Subject
  wordIsDivine s := s = .jesus
  becameFlesh s := s = .jesus
  assumedServantHumanity s := s = .jesus
  fullDeityDwellsBodily s := s = .jesus
  sharesRealFleshAndBlood s := s = .jesus
  temptedWithoutSin s := s = .jesus
  incarnate := .jesus

theorem claims_distinct :
    Claim.john1114WordBecameFlesh ≠ .phil2511EmptiedAssumedHumanity ∧
    Claim.john1114WordBecameFlesh ≠ .col29FullDeityBodily ∧
    Claim.john1114WordBecameFlesh ≠ .heb21417RealFleshAndBlood ∧
    Claim.john1114WordBecameFlesh ≠ .heb415TemptedWithoutSin ∧
    Claim.phil2511EmptiedAssumedHumanity ≠ .col29FullDeityBodily ∧
    Claim.phil2511EmptiedAssumedHumanity ≠ .heb21417RealFleshAndBlood ∧
    Claim.phil2511EmptiedAssumedHumanity ≠ .heb415TemptedWithoutSin ∧
    Claim.col29FullDeityBodily ≠ .heb21417RealFleshAndBlood ∧
    Claim.col29FullDeityBodily ≠ .heb415TemptedWithoutSin ∧
    Claim.heb21417RealFleshAndBlood ≠ .heb415TemptedWithoutSin :=
  ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h),
   (by intro h; cases h), (by intro h; cases h), (by intro h; cases h),
   (by intro h; cases h), (by intro h; cases h), (by intro h; cases h),
   (by intro h; cases h)⟩

theorem attributed : ∀ c, (scripture positiveBiblical).affirmed c :=
  fun _ => True.intro

theorem positive_premises : IncarnationPremises positiveBiblical :=
  { john1114WordBecameFlesh := ⟨rfl, rfl⟩
    phil2511EmptiedAssumedHumanity := ⟨rfl, rfl⟩
    col29FullDeityBodily := rfl
    heb21417RealFleshAndBlood := rfl
    heb415TemptedWithoutSin := rfl }

theorem exposed_john1114 :
    (scripture positiveBiblical).meaning .john1114WordBecameFlesh :=
  incarnation_claim_holds positiveBiblical positive_premises .john1114WordBecameFlesh

theorem exposed_phil2511 :
    (scripture positiveBiblical).meaning .phil2511EmptiedAssumedHumanity :=
  incarnation_claim_holds positiveBiblical positive_premises .phil2511EmptiedAssumedHumanity

theorem exposed_col29 :
    (scripture positiveBiblical).meaning .col29FullDeityBodily :=
  incarnation_claim_holds positiveBiblical positive_premises .col29FullDeityBodily

theorem exposed_heb21417 :
    (scripture positiveBiblical).meaning .heb21417RealFleshAndBlood :=
  incarnation_claim_holds positiveBiblical positive_premises .heb21417RealFleshAndBlood

theorem exposed_heb415 :
    (scripture positiveBiblical).meaning .heb415TemptedWithoutSin :=
  incarnation_claim_holds positiveBiblical positive_premises .heb415TemptedWithoutSin

theorem positive_trinity_distinct : positiveTrinity.Distinct :=
  ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h)⟩

theorem positive_trinity_shared : positiveTrinity.ShareDivineNature :=
  ⟨True.intro, True.intro, True.intro, True.intro⟩

theorem positive_shares_divine_nature :
    SharesTrinityDivineNature positiveTrinity positiveChristology :=
  rfl

theorem positive_distinct_unconfused :
    DistinctUnconfusedNatures positiveOntology positiveChristology :=
  ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h)⟩

theorem positive_bridge :
    IncarnationBridge positiveBiblical positiveModel positiveTrinity positiveChristology :=
  { wordDivineToDivineNature := fun _ => ⟨True.intro, True.intro⟩
    fullDeityToIdentityWithSon := fun _ => rfl
    fleshAndServantToHumanNature := fun _ _ => ⟨True.intro, True.intro⟩
    realFleshToCompleteHumanity := fun _ => True.intro
    temptedWithoutSinToSinless := fun _ => True.intro }

theorem positive_both_natures : positiveChristology.HasDivineAndHumanNatures :=
  christ_has_both_natures_of_scripture positiveBiblical positiveChristology
    exposed_john1114 exposed_phil2511
    positive_bridge.wordDivineToDivineNature
    positive_bridge.fleshAndServantToHumanNature

theorem positive_complete_sinless :
    CompleteSinlessHumanity positiveOntology positiveModel positiveChristology :=
  christ_complete_sinless_humanity_of_scripture positiveBiblical positiveModel positiveChristology
    exposed_heb21417 exposed_heb415
    positive_bridge.realFleshToCompleteHumanity
    positive_bridge.temptedWithoutSinToSinless

theorem positive_confession :
    IncarnationConfession positiveOntology positiveModel positiveTrinity positiveChristology :=
  incarnation_confession_of_scripture positiveBiblical positiveModel
    positiveTrinity positiveChristology
    positive_premises positive_bridge positive_distinct_unconfused

theorem positive_son_divine_and_human :
    positiveOntology.IsDivinePerson positiveTrinity.son ∧
    positiveOntology.HasHumanNature positiveTrinity.son :=
  son_is_divine_and_human_of_incarnation positiveModel
    positiveTrinity positiveChristology positive_confession

/-! ## 3. Indispensabilidade de `PB-INC1`–`PB-INC5` -/

def missingJohn1114Biblical : IncarnationBiblicalContext.{0} :=
  { positiveBiblical with becameFlesh := fun _ => False }

theorem missing_john1114_fails : ¬ IncarnationPremises missingJohn1114Biblical :=
  fun h => h.john1114WordBecameFlesh.2

def missingPhil2511Biblical : IncarnationBiblicalContext.{0} :=
  { positiveBiblical with assumedServantHumanity := fun _ => False }

theorem missing_phil2511_fails : ¬ IncarnationPremises missingPhil2511Biblical :=
  fun h => h.phil2511EmptiedAssumedHumanity.2

def missingCol29Biblical : IncarnationBiblicalContext.{0} :=
  { positiveBiblical with fullDeityDwellsBodily := fun _ => False }

theorem missing_col29_fails : ¬ IncarnationPremises missingCol29Biblical :=
  fun h => h.col29FullDeityBodily

def missingHeb21417Biblical : IncarnationBiblicalContext.{0} :=
  { positiveBiblical with sharesRealFleshAndBlood := fun _ => False }

theorem missing_heb21417_fails : ¬ IncarnationPremises missingHeb21417Biblical :=
  fun h => h.heb21417RealFleshAndBlood

def missingHeb415Biblical : IncarnationBiblicalContext.{0} :=
  { positiveBiblical with temptedWithoutSin := fun _ => False }

theorem missing_heb415_fails : ¬ IncarnationPremises missingHeb415Biblical :=
  fun h => h.heb415TemptedWithoutSin

/-! ## 4. Colapso de naturezas (`C.divineNature = C.humanNature`) -/

def collapsedOntology : Ontology.{0} where
  Person := Person
  Nature := Nature
  hasNature _ _ := True
  isDivineNature _ := True
  isHumanNature _ := True

def collapsedChristology : ChristologyContext collapsedOntology :=
  ⟨.son, .divine, .divine⟩

def collapsedTrinity : TrinityContext collapsedOntology :=
  ⟨.father, .son, .spirit, .divine⟩

def collapsedModel : IncarnationModel collapsedOntology :=
  ⟨fun _ => True, fun _ => True⟩

theorem collapsed_natures_has_both_but_fails_confession :
    collapsedChristology.HasDivineAndHumanNatures ∧
    ¬ DistinctUnconfusedNatures collapsedOntology collapsedChristology ∧
    ¬ IncarnationConfession collapsedOntology collapsedModel
        collapsedTrinity collapsedChristology :=
  ⟨⟨True.intro, True.intro, True.intro, True.intro⟩,
   (fun h => h.1 rfl),
   (fun h => h.distinctUnconfused.1 rfl)⟩

/-! ## 5. Mistura classificatória com naturezas distintas -/

def mixedOntology : Ontology.{0} where
  Person := Person
  Nature := Nature
  hasNature := positiveOntology.hasNature
  isDivineNature := positiveOntology.isDivineNature
  isHumanNature _ := True

def mixedTrinity : TrinityContext mixedOntology :=
  ⟨.father, .son, .spirit, .divine⟩

def mixedChristology : ChristologyContext mixedOntology :=
  ⟨.son, .divine, .human⟩

def mixedModel : IncarnationModel mixedOntology :=
  ⟨fun _ => True, fun _ => True⟩

theorem mixed_classification_fails_confession :
    mixedChristology.divineNature ≠ mixedChristology.humanNature ∧
    mixedOntology.isHumanNature mixedChristology.divineNature ∧
    ¬ DistinctUnconfusedNatures mixedOntology mixedChristology ∧
    ¬ IncarnationConfession mixedOntology mixedModel mixedTrinity mixedChristology :=
  ⟨(by intro h; cases h),
   True.intro,
   (fun h => h.2.1 True.intro),
   (fun h => h.distinctUnconfused.2.1 True.intro)⟩

/-! ## 6. Unidade pessoal (`C.christ ≠ T.son`) -/

def dividedChristology : ChristologyContext positiveOntology :=
  ⟨.adam, .divine, .human⟩

theorem divided_subject_fails_confession :
    ¬ SamePersonAsSon positiveTrinity dividedChristology ∧
    ¬ IncarnationConfession positiveOntology positiveModel
        positiveTrinity dividedChristology :=
  ⟨(by intro h; cases h),
   (fun h => by cases h.samePersonAsSon)⟩

/-! ## 7. Integridade humana (anti-docetismo / anti-apolinarismo) -/

def incompleteHumanModel : IncarnationModel positiveOntology where
  isCompleteHumanNature _ := False
  isSinless _ := True

theorem incomplete_humanity_fails_confession :
    positiveOntology.HasHumanNature positiveChristology.christ ∧
    ¬ incompleteHumanModel.isCompleteHumanNature positiveChristology.humanNature ∧
    ¬ IncarnationConfession positiveOntology incompleteHumanModel
        positiveTrinity positiveChristology :=
  ⟨⟨.human, True.intro, True.intro⟩,
   (fun h => h),
   (fun h => h.completeSinlessHumanity.1)⟩

/-! ## 8. Ausência de pecado (Hebreus 4:15) -/

def sinfulChristModel : IncarnationModel positiveOntology where
  isCompleteHumanNature n :=
    match n with
    | .human => True
    | .divine => False
  isSinless _ := False

theorem sinful_christ_fails_confession :
    positiveOntology.HasHumanNature positiveChristology.christ ∧
    sinfulChristModel.isCompleteHumanNature positiveChristology.humanNature ∧
    ¬ sinfulChristModel.isSinless positiveChristology.christ ∧
    ¬ IncarnationConfession positiveOntology sinfulChristModel
        positiveTrinity positiveChristology :=
  ⟨⟨.human, True.intro, True.intro⟩,
   True.intro,
   (fun h => h),
   (fun h => h.completeSinlessHumanity.2)⟩

/-! ## 9. Compatibilidade com Antropologia e sem unicidade global -/

inductive MultiHumanNature where
  | divine | christHuman | adamHuman

def multiHumanOntology : Ontology.{0} where
  Person := Person
  Nature := MultiHumanNature
  hasNature p n :=
    match n with
    | .divine =>
      match p with
      | .father => True
      | .son => True
      | .spirit => True
      | .adam => False
    | .christHuman =>
      match p with
      | .father => False
      | .son => True
      | .spirit => False
      | .adam => False
    | .adamHuman =>
      match p with
      | .father => False
      | .son => False
      | .spirit => False
      | .adam => True
  isDivineNature n :=
    match n with
    | .divine => True
    | .christHuman => False
    | .adamHuman => False
  isHumanNature n :=
    match n with
    | .divine => False
    | .christHuman => True
    | .adamHuman => True

def multiHumanTrinity : TrinityContext multiHumanOntology :=
  ⟨.father, .son, .spirit, .divine⟩

def multiHumanChristology : ChristologyContext multiHumanOntology :=
  ⟨.son, .divine, .christHuman⟩

def multiHumanModel : IncarnationModel multiHumanOntology where
  isCompleteHumanNature n :=
    match n with
    | .divine => False
    | .christHuman => True
    | .adamHuman => True
  isSinless p :=
    match p with
    | .father => True
    | .son => True
    | .spirit => True
    | .adam => False

theorem distinct_sinful_human_coexists :
    IncarnationConfession multiHumanOntology multiHumanModel
      multiHumanTrinity multiHumanChristology ∧
    (Person.adam ≠ multiHumanChristology.christ) ∧
    (MultiHumanNature.adamHuman ≠ multiHumanChristology.humanNature) ∧
    multiHumanOntology.HasHumanNature .adam ∧
    ¬ multiHumanModel.isSinless .adam ∧
    ¬ (∀ p, multiHumanOntology.HasHumanNature p → multiHumanModel.isSinless p) ∧
    ¬ (∀ n, multiHumanOntology.isHumanNature n → n = multiHumanChristology.humanNature) :=
  ⟨{ hasBothNatures := ⟨True.intro, True.intro, True.intro, True.intro⟩
     samePersonAsSon := rfl
     distinctUnconfused :=
       ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h)⟩
     completeSinlessHumanity := ⟨True.intro, True.intro⟩ },
   (by intro h; cases h),
   (by intro h; cases h),
   ⟨.adamHuman, True.intro, True.intro⟩,
   (fun h => h),
   (fun hall => hall .adam ⟨.adamHuman, True.intro, True.intro⟩),
   (fun huniq => by cases huniq .adamHuman True.intro)⟩

/-! ## 10. Independência de perfis de *communicatio idiomatum* e tensões -/

structure ProfileExtension where
  humanSharesDivineProperty : Prop
  knowsHourByHumanNature : Prop

def majesticAndKnowingProfile : ProfileExtension := ⟨True, True⟩
def reformedAndLimitedProfile : ProfileExtension := ⟨False, False⟩

theorem communicatio_and_tension_independence :
    (IncarnationConfession positiveOntology positiveModel positiveTrinity positiveChristology ∧
      majesticAndKnowingProfile.humanSharesDivineProperty ∧
      majesticAndKnowingProfile.knowsHourByHumanNature) ∧
    (IncarnationConfession positiveOntology positiveModel positiveTrinity positiveChristology ∧
      ¬ reformedAndLimitedProfile.humanSharesDivineProperty ∧
      ¬ reformedAndLimitedProfile.knowsHourByHumanNature) :=
  ⟨⟨positive_confession, True.intro, True.intro⟩,
   ⟨positive_confession, (fun h => h), (fun h => h)⟩⟩

/-! ## 11. Universos independentes (`IncarnationBiblicalContext.{1}` × `Ontology.{0}`) -/

def liftedBiblical : IncarnationBiblicalContext.{1} where
  Subject := ULift.{1, 0} Subject
  wordIsDivine s := s.down = .jesus
  becameFlesh s := s.down = .jesus
  assumedServantHumanity s := s.down = .jesus
  fullDeityDwellsBodily s := s.down = .jesus
  sharesRealFleshAndBlood s := s.down = .jesus
  temptedWithoutSin s := s.down = .jesus
  incarnate := ULift.up .jesus

theorem lifted_premises : IncarnationPremises liftedBiblical :=
  { john1114WordBecameFlesh := ⟨rfl, rfl⟩
    phil2511EmptiedAssumedHumanity := ⟨rfl, rfl⟩
    col29FullDeityBodily := rfl
    heb21417RealFleshAndBlood := rfl
    heb415TemptedWithoutSin := rfl }

theorem lifted_bridge :
    IncarnationBridge liftedBiblical positiveModel positiveTrinity positiveChristology :=
  { wordDivineToDivineNature := fun _ => ⟨True.intro, True.intro⟩
    fullDeityToIdentityWithSon := fun _ => rfl
    fleshAndServantToHumanNature := fun _ _ => ⟨True.intro, True.intro⟩
    realFleshToCompleteHumanity := fun _ => True.intro
    temptedWithoutSinToSinless := fun _ => True.intro }

theorem independent_universes :
    IncarnationConfession positiveOntology positiveModel positiveTrinity positiveChristology :=
  incarnation_confession_of_scripture liftedBiblical positiveModel
    positiveTrinity positiveChristology
    lifted_premises lifted_bridge positive_distinct_unconfused

/-! ## 12. Auditorias de ausência de axiomas (5 resultados públicos + todos os controles) -/

/-- info: 'TheoLib.Scripture.Incarnation.incarnation_claim_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.Incarnation.incarnation_claim_holds

/-- info: 'TheoLib.Christology.christ_has_both_natures_of_scripture' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.christ_has_both_natures_of_scripture

/-- info: 'TheoLib.Christology.christ_complete_sinless_humanity_of_scripture' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.christ_complete_sinless_humanity_of_scripture

/-- info: 'TheoLib.Christology.incarnation_confession_of_scripture' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.incarnation_confession_of_scripture

/-- info: 'TheoLib.Christology.son_is_divine_and_human_of_incarnation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Christology.son_is_divine_and_human_of_incarnation

/-- info: 'TheoLib.Tests.Incarnation.claims_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.claims_distinct

/-- info: 'TheoLib.Tests.Incarnation.attributed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.attributed

/-- info: 'TheoLib.Tests.Incarnation.positive_premises' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.positive_premises

/-- info: 'TheoLib.Tests.Incarnation.exposed_john1114' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.exposed_john1114

/-- info: 'TheoLib.Tests.Incarnation.exposed_phil2511' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.exposed_phil2511

/-- info: 'TheoLib.Tests.Incarnation.exposed_col29' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.exposed_col29

/-- info: 'TheoLib.Tests.Incarnation.exposed_heb21417' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.exposed_heb21417

/-- info: 'TheoLib.Tests.Incarnation.exposed_heb415' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.exposed_heb415

/-- info: 'TheoLib.Tests.Incarnation.positive_trinity_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.positive_trinity_distinct

/-- info: 'TheoLib.Tests.Incarnation.positive_trinity_shared' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.positive_trinity_shared

/-- info: 'TheoLib.Tests.Incarnation.positive_shares_divine_nature' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.positive_shares_divine_nature

/-- info: 'TheoLib.Tests.Incarnation.positive_distinct_unconfused' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.positive_distinct_unconfused

/-- info: 'TheoLib.Tests.Incarnation.positive_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.positive_bridge

/-- info: 'TheoLib.Tests.Incarnation.positive_both_natures' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.positive_both_natures

/-- info: 'TheoLib.Tests.Incarnation.positive_complete_sinless' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.positive_complete_sinless

/-- info: 'TheoLib.Tests.Incarnation.positive_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.positive_confession

/-- info: 'TheoLib.Tests.Incarnation.positive_son_divine_and_human' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.positive_son_divine_and_human

/-- info: 'TheoLib.Tests.Incarnation.missing_john1114_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.missing_john1114_fails

/-- info: 'TheoLib.Tests.Incarnation.missing_phil2511_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.missing_phil2511_fails

/-- info: 'TheoLib.Tests.Incarnation.missing_col29_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.missing_col29_fails

/-- info: 'TheoLib.Tests.Incarnation.missing_heb21417_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.missing_heb21417_fails

/-- info: 'TheoLib.Tests.Incarnation.missing_heb415_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.missing_heb415_fails

/-- info: 'TheoLib.Tests.Incarnation.collapsed_natures_has_both_but_fails_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.collapsed_natures_has_both_but_fails_confession

/-- info: 'TheoLib.Tests.Incarnation.mixed_classification_fails_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.mixed_classification_fails_confession

/-- info: 'TheoLib.Tests.Incarnation.divided_subject_fails_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.divided_subject_fails_confession

/-- info: 'TheoLib.Tests.Incarnation.incomplete_humanity_fails_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.incomplete_humanity_fails_confession

/-- info: 'TheoLib.Tests.Incarnation.sinful_christ_fails_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.sinful_christ_fails_confession

/-- info: 'TheoLib.Tests.Incarnation.distinct_sinful_human_coexists' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.distinct_sinful_human_coexists

/-- info: 'TheoLib.Tests.Incarnation.communicatio_and_tension_independence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.communicatio_and_tension_independence

/-- info: 'TheoLib.Tests.Incarnation.lifted_premises' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.lifted_premises

/-- info: 'TheoLib.Tests.Incarnation.lifted_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.lifted_bridge

/-- info: 'TheoLib.Tests.Incarnation.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Incarnation.independent_universes

end TheoLib.Tests.Incarnation
