import TheoLib.Profiles.Comparison.CommunicatioIdiomatum

/-!
Constructive models and countermodels validating the *communicatio idiomatum*
profiles contract (`docs/specs/communicatio-idiomatum/spec.md`).
-/

set_option autoImplicit false

open TheoLib
open TheoLib.Christology
open TheoLib.Profiles
open TheoLib.Profiles.FormulaOfConcord
open TheoLib.Profiles.Westminster
open TheoLib.Profiles.Comparison

namespace TheoLib.Tests.CommunicatioIdiomatum

inductive Person where
  | father | son | spirit | adam

inductive Nature where
  | divine | human

inductive PropId where
  | omnipresence | blood | crucified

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

theorem base_confession :
    IncarnationConfession ontology incarnationModel trinity christology :=
  { hasBothNatures := ⟨True.intro, True.intro, True.intro, True.intro⟩
    samePersonAsSon := rfl
    distinctUnconfused :=
      ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h)⟩
    completeSinlessHumanity := ⟨True.intro, True.intro⟩ }

def essentialProp (n : Nature) (pr : PropId) : Prop :=
  match n with
  | .divine =>
    match pr with
    | .omnipresence => True
    | .blood => False
    | .crucified => False
  | .human =>
    match pr with
    | .omnipresence => False
    | .blood => True
    | .crucified => True

def attributedToSon (p : Person) (_pr : PropId) : Prop :=
  match p with
  | .son => True
  | .father => False
  | .spirit => False
  | .adam => False

def isMajestic (pr : PropId) : Prop :=
  match pr with
  | .omnipresence => True
  | .blood => False
  | .crucified => False

/-! ## 1. Perfil luterano positivo (Epítome VIII) -/

def lutheranProps : PropertyModel.{0, 0} ontology where
  Property := PropId
  essentialToNature := essentialProp
  attributedToPerson := attributedToSon
  communicatedToHumanByUnion pr := isMajestic pr
  isDivineMajestic := isMajestic

theorem lutheran_profile :
    EpitomeVIIIProfile ontology incarnationModel lutheranProps trinity christology :=
  { sharedCore :=
      { incarnation := base_confession
        preservesEssential :=
          ⟨(fun pr hDiv hHum => by cases pr with
            | omnipresence => exact hHum
            | blood => exact hDiv
            | crucified => exact hDiv),
           (fun pr hHum hDiv => by cases pr with
            | omnipresence => exact hHum
            | blood => exact hDiv
            | crucified => exact hDiv)⟩
        genusIdiomaticum :=
          ⟨(fun _ _ => True.intro), (fun _ _ => True.intro)⟩ }
    majesticAreDivineEssential := fun pr hMaj => by
      cases pr with
      | omnipresence => exact True.intro
      | blood => exact hMaj
      | crucified => exact hMaj
    majesticCommunicatedByUnion := fun _ hMaj => hMaj }

theorem compatibleCore :
    SharedPredicationCore ontology incarnationModel lutheranProps trinity christology ∧
    ¬ DeniesCommunicationByUnion lutheranProps :=
  ⟨lutheran_profile.sharedCore, fun h => h .omnipresence True.intro True.intro⟩

theorem lutheran_son_attributed_majestic :
    lutheranProps.attributedToPerson trinity.son .omnipresence :=
  son_attributed_of_essential_nature_property lutheran_profile.sharedCore .omnipresence
    (Or.inl True.intro)

theorem lutheran_son_attributed_human :
    lutheranProps.attributedToPerson trinity.son .blood :=
  son_attributed_of_essential_nature_property lutheran_profile.sharedCore .blood
    (Or.inr True.intro)

theorem lutheran_essential_not_confused :
    ¬ (lutheranProps.essentialToNature christology.divineNature .omnipresence ∧
       lutheranProps.essentialToNature christology.humanNature .omnipresence) :=
  essential_properties_not_confused lutheran_profile.sharedCore .omnipresence

theorem lutheran_majestic_result :
    lutheranProps.communicatedToHumanByUnion .omnipresence ∧
    ¬ lutheranProps.essentialToNature christology.humanNature .omnipresence ∧
    lutheranProps.attributedToPerson trinity.son .omnipresence :=
  lutheran_majestic_communicated_without_essential_confusion lutheran_profile .omnipresence
    True.intro

/-! ## 2. Perfil reformado positivo (Westminster VIII.7) -/

def reformedProps : PropertyModel.{0, 0} ontology where
  Property := PropId
  essentialToNature := essentialProp
  attributedToPerson := attributedToSon
  communicatedToHumanByUnion _ := False
  isDivineMajestic := isMajestic

theorem reformed_profile :
    WestminsterVIII7Profile ontology incarnationModel reformedProps trinity christology :=
  { sharedCore :=
      { incarnation := base_confession
        preservesEssential :=
          ⟨(fun pr hDiv hHum => by cases pr with
            | omnipresence => exact hHum
            | blood => exact hDiv
            | crucified => exact hDiv),
           (fun pr hHum hDiv => by cases pr with
            | omnipresence => exact hHum
            | blood => exact hDiv
            | crucified => exact hDiv)⟩
        genusIdiomaticum :=
          ⟨(fun _ _ => True.intro), (fun _ _ => True.intro)⟩ }
    majesticAreDivineEssential := fun pr hMaj => by
      cases pr with
      | omnipresence => exact True.intro
      | blood => exact hMaj
      | crucified => exact hMaj
    noMajesticCommunicatedToHuman := fun _ _ h => h }

theorem reformed_son_attributed_majestic :
    reformedProps.attributedToPerson trinity.son .omnipresence :=
  son_attributed_of_essential_nature_property reformed_profile.sharedCore .omnipresence
    (Or.inl True.intro)

theorem reformed_son_attributed_human :
    reformedProps.attributedToPerson trinity.son .crucified :=
  son_attributed_of_essential_nature_property reformed_profile.sharedCore .crucified
    (Or.inr True.intro)

theorem reformed_essential_not_confused :
    ¬ (reformedProps.essentialToNature christology.divineNature .blood ∧
       reformedProps.essentialToNature christology.humanNature .blood) :=
  essential_properties_not_confused reformed_profile.sharedCore .blood

theorem reformed_majestic_result :
    reformedProps.attributedToPerson trinity.son .omnipresence ∧
    ¬ reformedProps.essentialToNature christology.humanNature .omnipresence ∧
    ¬ reformedProps.communicatedToHumanByUnion .omnipresence :=
  reformed_majestic_attributed_to_son_not_communicated_to_human reformed_profile .omnipresence
    True.intro

/-! ## 3. Incompatibilidade mútua com testemunha majestática -/

theorem profiles_incompatible_on_omnipresence :
    ¬ (EpitomeVIIIProfile ontology incarnationModel lutheranProps trinity christology ∧
       WestminsterVIII7Profile ontology incarnationModel lutheranProps trinity christology) :=
  lutheran_and_reformed_profiles_incompatible_on_majestic_property
    ⟨.omnipresence, True.intro⟩

/-! ## 4. Indispensabilidade da testemunha majestática -/

def noMajesticProps : PropertyModel.{0, 0} ontology where
  Property := PropId
  essentialToNature := essentialProp
  attributedToPerson := attributedToSon
  communicatedToHumanByUnion _ := False
  isDivineMajestic _ := False

theorem vacuous_profiles_coexist :
    EpitomeVIIIProfile ontology incarnationModel noMajesticProps trinity christology ∧
    WestminsterVIII7Profile ontology incarnationModel noMajesticProps trinity christology :=
  let core : SharedPredicationCore ontology incarnationModel noMajesticProps trinity christology :=
    { incarnation := base_confession
      preservesEssential :=
        ⟨(fun pr hDiv hHum => by cases pr with
          | omnipresence => exact hHum
          | blood => exact hDiv
          | crucified => exact hDiv),
         (fun pr hHum hDiv => by cases pr with
          | omnipresence => exact hHum
          | blood => exact hDiv
          | crucified => exact hDiv)⟩
      genusIdiomaticum := ⟨(fun _ _ => True.intro), (fun _ _ => True.intro)⟩ }
  ⟨{ sharedCore := core
     majesticAreDivineEssential := fun _ h => False.elim h
     majesticCommunicatedByUnion := fun _ h => False.elim h },
   { sharedCore := core
     majesticAreDivineEssential := fun _ h => False.elim h
     noMajesticCommunicatedToHuman := fun _ h => False.elim h }⟩

/-! ## 5. Confusão essencial (eutiquianismo) rejeitada em ambos os perfis -/

def eutychianProps : PropertyModel.{0, 0} ontology where
  Property := PropId
  essentialToNature _ _ := True
  attributedToPerson := attributedToSon
  communicatedToHumanByUnion pr := isMajestic pr
  isDivineMajestic := isMajestic

theorem eutychian_confusion_rejected :
    ¬ PreservesEssentialProperties ontology eutychianProps christology ∧
    ¬ SharedPredicationCore ontology incarnationModel eutychianProps trinity christology ∧
    ¬ EpitomeVIIIProfile ontology incarnationModel eutychianProps trinity christology ∧
    ¬ WestminsterVIII7Profile ontology incarnationModel eutychianProps trinity christology :=
  ⟨(fun h => h.1 .omnipresence True.intro True.intro),
   (fun h => h.preservesEssential.1 .omnipresence True.intro True.intro),
   (fun h => h.sharedCore.preservesEssential.1 .omnipresence True.intro True.intro),
   (fun h => h.sharedCore.preservesEssential.1 .omnipresence True.intro True.intro)⟩

/-! ## 6. Ausência de *genus idiomaticum* rejeitada -/

def noGenusProps : PropertyModel.{0, 0} ontology where
  Property := PropId
  essentialToNature := essentialProp
  attributedToPerson _ _ := False
  communicatedToHumanByUnion _ := False
  isDivineMajestic := isMajestic

theorem missing_genus_idiomaticum_rejected :
    ¬ GenusIdiomaticum ontology noGenusProps christology ∧
    ¬ SharedPredicationCore ontology incarnationModel noGenusProps trinity christology :=
  ⟨(fun h => h.2 .blood True.intro),
   (fun h => h.genusIdiomaticum.2 .blood True.intro)⟩

/-! ## 7. Independência frente a `PB-K7` (Marcos 13:32) e `PB-INC6` (Lucas 2:52) -/

structure TensionReading where
  sonHumanKnowsHour : Prop
  sonHumanGrowsInWisdom : Prop

theorem tensions_mark1332_luke252_independent :
    (SharedPredicationCore ontology incarnationModel lutheranProps trinity christology ∧
      (TensionReading.mk True False).sonHumanKnowsHour ∧
      ¬ (TensionReading.mk True False).sonHumanGrowsInWisdom) ∧
    (SharedPredicationCore ontology incarnationModel reformedProps trinity christology ∧
      ¬ (TensionReading.mk False True).sonHumanKnowsHour ∧
      (TensionReading.mk False True).sonHumanGrowsInWisdom) :=
  ⟨⟨lutheran_profile.sharedCore, True.intro, (fun h => h)⟩,
   ⟨reformed_profile.sharedCore, (fun h => h), True.intro⟩⟩

/-! ## 8. Universos independentes (`Ontology.{0}`, `PropertyModel.{0, 1}`) -/

def liftedLutheranProps : PropertyModel.{0, 1} ontology where
  Property := ULift.{1, 0} PropId
  essentialToNature n pr := essentialProp n pr.down
  attributedToPerson p pr := attributedToSon p pr.down
  communicatedToHumanByUnion pr := isMajestic pr.down
  isDivineMajestic pr := isMajestic pr.down

theorem lifted_lutheran_profile :
    EpitomeVIIIProfile ontology incarnationModel liftedLutheranProps trinity christology :=
  { sharedCore :=
      { incarnation := base_confession
        preservesEssential :=
          ⟨(fun ⟨pr⟩ hDiv hHum => by cases pr with
            | omnipresence => exact hHum
            | blood => exact hDiv
            | crucified => exact hDiv),
           (fun ⟨pr⟩ hHum hDiv => by cases pr with
            | omnipresence => exact hHum
            | blood => exact hDiv
            | crucified => exact hDiv)⟩
        genusIdiomaticum := ⟨(fun _ _ => True.intro), (fun _ _ => True.intro)⟩ }
    majesticAreDivineEssential := fun ⟨pr⟩ hMaj => by
      cases pr with
      | omnipresence => exact True.intro
      | blood => exact hMaj
      | crucified => exact hMaj
    majesticCommunicatedByUnion := fun _ hMaj => hMaj }

theorem independent_universes_incompatible :
    ¬ (EpitomeVIIIProfile ontology incarnationModel liftedLutheranProps trinity christology ∧
       WestminsterVIII7Profile ontology incarnationModel liftedLutheranProps trinity christology) :=
  lutheran_and_reformed_profiles_incompatible_on_majestic_property
    ⟨ULift.up .omnipresence, True.intro⟩

/-! ## 9. Auditorias de ausência de axiomas (5 resultados públicos + 18 controles) -/

/-- info: 'TheoLib.Profiles.son_attributed_of_essential_nature_property' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.son_attributed_of_essential_nature_property

/-- info: 'TheoLib.Profiles.essential_properties_not_confused' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.essential_properties_not_confused

/-- info: 'TheoLib.Profiles.FormulaOfConcord.lutheran_majestic_communicated_without_essential_confusion' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.FormulaOfConcord.lutheran_majestic_communicated_without_essential_confusion

/-- info: 'TheoLib.Profiles.Westminster.reformed_majestic_attributed_to_son_not_communicated_to_human' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Westminster.reformed_majestic_attributed_to_son_not_communicated_to_human

/-- info: 'TheoLib.Profiles.Comparison.lutheran_and_reformed_profiles_incompatible_on_majestic_property' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Comparison.lutheran_and_reformed_profiles_incompatible_on_majestic_property

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.base_confession' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.base_confession

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.lutheran_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.lutheran_profile

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.lutheran_son_attributed_majestic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.lutheran_son_attributed_majestic

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.lutheran_son_attributed_human' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.lutheran_son_attributed_human

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.lutheran_essential_not_confused' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.lutheran_essential_not_confused

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.lutheran_majestic_result' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.lutheran_majestic_result

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.reformed_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.reformed_profile

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.reformed_son_attributed_majestic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.reformed_son_attributed_majestic

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.reformed_son_attributed_human' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.reformed_son_attributed_human

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.reformed_essential_not_confused' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.reformed_essential_not_confused

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.reformed_majestic_result' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.reformed_majestic_result

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.profiles_incompatible_on_omnipresence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.profiles_incompatible_on_omnipresence

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.vacuous_profiles_coexist' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.vacuous_profiles_coexist

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.eutychian_confusion_rejected' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.eutychian_confusion_rejected

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.missing_genus_idiomaticum_rejected' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.missing_genus_idiomaticum_rejected

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.tensions_mark1332_luke252_independent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.tensions_mark1332_luke252_independent

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.lifted_lutheran_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.lifted_lutheran_profile

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.independent_universes_incompatible' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.independent_universes_incompatible

/-- info: 'TheoLib.Tests.CommunicatioIdiomatum.compatibleCore' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CommunicatioIdiomatum.compatibleCore

end TheoLib.Tests.CommunicatioIdiomatum
