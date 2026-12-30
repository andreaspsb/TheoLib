import TheoLib.Profiles.Comparison.OriginalSin
import TheoLib.Christology.Incarnation

/-!
Synthetic constructive models auditing the five original sin profiles
(Option B: Westminster, Augsburg, Thirty-Nine Articles, Wesleyan, BFM 2000),
their mutual incompatibilities, anti-caricature safeguards, AG §4 open silence,
Christological exemption compatibility, independent universes, and zero-axiom proofs.
-/

set_option autoImplicit false

open TheoLib
open TheoLib.Anthropology
open TheoLib.Christology
open TheoLib.Profiles
open TheoLib.Profiles.Westminster
open TheoLib.Profiles.Augsburg
open TheoLib.Profiles.ThirtyNineArticles
open TheoLib.Profiles.Wesleyan
open TheoLib.Profiles.BFM
open TheoLib.Profiles.Comparison

namespace TheoLib.Tests.OriginalSinProfiles

/-! ## Shared ontology, Incarnation exemption, and H1–H3 core -/

inductive Person where
  | father | son | spirit | regen | unregen | infElect | infNonElect | adult

inductive Nature where
  | divine | human

def hasNaturePred (p : Person) (n : Nature) : Prop :=
  match p with
  | .father => match n with | .divine => True | .human => False
  | .son => True
  | .spirit => match n with | .divine => True | .human => False
  | .regen => match n with | .divine => False | .human => True
  | .unregen => match n with | .divine => False | .human => True
  | .infElect => match n with | .divine => False | .human => True
  | .infNonElect => match n with | .divine => False | .human => True
  | .adult => match n with | .divine => False | .human => True

def ont : Ontology where
  Person := Person
  Nature := Nature
  hasNature := hasNaturePred
  isDivineNature := fun n => match n with | .divine => True | .human => False
  isHumanNature := fun n => match n with | .human => True | .divine => False

def trinityCtx : TrinityContext ont where
  father := .father
  son := .son
  spirit := .spirit
  divineNature := .divine

def christCtx : ChristologyContext ont where
  christ := .son
  divineNature := .divine
  humanNature := .human

def incModel : IncarnationModel ont where
  isCompleteHumanNature := fun n => n = .human
  isSinless := fun p =>
    match p with
    | .father | .son | .spirit => True
    | .regen | .unregen | .infElect | .infNonElect | .adult => False

theorem positive_incarnation : IncarnationConfession ont incModel trinityCtx christCtx where
  hasBothNatures := ⟨True.intro, True.intro, True.intro, True.intro⟩
  samePersonAsSon := rfl
  distinctUnconfused := ⟨(fun h => Nature.noConfusion h), (fun h => h), (fun h => h)⟩
  completeSinlessHumanity := ⟨rfl, True.intro⟩

def postFallPred : Person → Prop
  | .father | .spirit => False
  | .son | .regen | .unregen | .infElect | .infNonElect | .adult => True

def exemptPred : Person → Prop
  | .son => True
  | .father | .spirit | .regen | .unregen | .infElect | .infNonElect | .adult => False

def fallenHumanPred : Person → Prop
  | .father | .spirit | .son => False
  | .regen | .unregen | .infElect | .infNonElect | .adult => True

def sinModel : OriginalSinModel ont where
  historicalFallOccurred := True
  sinAndDeathEnteredHumanHistory := True
  inPostFallScope := postFallPred
  isExemptFromPostFallSinScope := exemptPred
  hasOriginalRighteousness := fun _ => False
  corruptedOrInclinedToSin := fallenHumanPred
  underSin := fallenHumanPred
  needsDivineGrace := fallenHumanPred

theorem fallen_of_non_exempt (p : Person) (hP : NonExemptPostFallHuman sinModel p) :
    fallenHumanPred p := by
  cases p with
  | father | spirit => exact False.elim hP.2.1
  | son => exact False.elim (hP.2.2 True.intro)
  | regen | unregen | infElect | infNonElect | adult => exact True.intro

theorem coreH123 : SharedOriginalSinCore sinModel where
  fallEntry := ⟨True.intro, True.intro⟩
  corruptionAndGrace :=
    ⟨fun p hH hPF hNE => fallen_of_non_exempt p ⟨hH, hPF, hNE⟩,
     fun _ _ _ _ h => h,
     fun p hH hPF hNE => fallen_of_non_exempt p ⟨hH, hPF, hNE⟩⟩
  universality :=
    ⟨fun p hH hPF hNE => fallen_of_non_exempt p ⟨hH, hPF, hNE⟩,
     fun p hH hPF hNE => fallen_of_non_exempt p ⟨hH, hPF, hNE⟩⟩

theorem r1_adult :
    (sinModel.historicalFallOccurred ∧ sinModel.sinAndDeathEnteredHumanHistory) ∧
      (sinModel.corruptedOrInclinedToSin .adult ∧ ¬ sinModel.hasOriginalRighteousness .adult) ∧
      sinModel.underSin .adult ∧ sinModel.needsDivineGrace .adult :=
  shared_core_applies_to_non_exempt_post_fall_human sinModel coreH123 .adult
    ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩

/-! ## 1. Five distinct positive profile models (applying R2–R7) -/

def isRegenPred : Person → Prop
  | .regen => True
  | .father | .son | .spirit | .unregen | .infElect | .infNonElect | .adult => False

def isInfantPred : Person → Prop
  | .infElect | .infNonElect => True
  | .father | .son | .spirit | .regen | .unregen | .adult => False

def isElectPred : Person → Prop
  | .infElect => True
  | .father | .son | .spirit | .regen | .unregen | .infNonElect | .adult => False

def isMoralPred : Person → Prop
  | .regen | .unregen | .adult => True
  | .father | .son | .spirit | .infElect | .infNonElect => False

def isBaptizedPred : Person → Prop
  | .regen => True
  | .father | .son | .spirit | .unregen | .infElect | .infNonElect | .adult => False

def notRegenFallenPred : Person → Prop
  | .unregen | .infElect | .infNonElect | .adult => True
  | .father | .son | .spirit | .regen => False

def unregenOnlyPred : Person → Prop
  | .unregen => True
  | .father | .son | .spirit | .regen | .infElect | .infNonElect | .adult => False

def regenOrUnregenPred : Person → Prop
  | .regen | .unregen => True
  | .father | .son | .spirit | .infElect | .infNonElect | .adult => False

def westUncondPred : Person → Prop
  | .unregen | .infNonElect | .adult => True
  | .father | .son | .spirit | .regen | .infElect => False

def westRegen : Person → Prop
  | .regen | .infElect => True
  | .father | .son | .spirit | .unregen | .infNonElect | .adult => False

def westminsterData : OriginalSinProfileData ont where
  hasImputedAdamicGuilt := fallenHumanPred
  concupiscenceIsProperlySin := fallenHumanPred
  hasTotalSpiritualInability := westUncondPred
  retainsCivilRighteousness := fun _ => False
  hasPrevenientEnablingGrace := unregenOnlyPred
  canWillSpiritualGoodByOwnStrength := isRegenPred
  canWillSpiritualGood := westRegen
  isCapableOfMoralAction := isMoralPred
  transgressesAtMoralOnset := isMoralPred
  entersCondemnationAtMoralOnset := isMoralPred
  deservesCondemnation := fallenHumanPred
  underCondemnation := westUncondPred
  isInfant := isInfantPred
  isRegenerate := westRegen
  isBaptizedAndReborn := isBaptizedPred
  isElect := isElectPred
  diesInInfancy := isInfantPred
  isSavedInInfancy := isElectPred

theorem westminster_pos : WestminsterOriginalSinProfile sinModel westminsterData where
  sharedCore := coreH123
  imputedAdamicGuilt := fun p hP => fallen_of_non_exempt p hP
  concupiscenceSinInRegenerate := fun p hP _ => fallen_of_non_exempt p hP
  totalSpiritualInabilityUnregenerate := fun p hP hUnreg => by
    cases p with
    | father | spirit => exact False.elim hP.2.1
    | son => exact False.elim (hP.2.2 True.intro)
    | regen => exact False.elim (hUnreg True.intro)
    | infElect => exact False.elim (hUnreg True.intro)
    | unregen | infNonElect | adult => exact ⟨True.intro, (fun h => h)⟩
  electInfantsSaved := by
    intro p _ _ hEle _
    cases p <;> first | exact ⟨True.intro, True.intro⟩ | cases hEle

theorem r2_westminster :
    westminsterData.hasImputedAdamicGuilt .unregen ∧
      westminsterData.hasTotalSpiritualInability .unregen ∧
      ¬ westminsterData.canWillSpiritualGoodByOwnStrength .unregen :=
  westminster_unregenerate_imputed_and_unable sinModel westminsterData westminster_pos .unregen
    ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ (fun h => h)

theorem r3_westminster :
    westminsterData.isSavedInInfancy .infElect ∧
      westminsterData.hasImputedAdamicGuilt .infElect :=
  westminster_elect_infant_saved_without_universalism sinModel westminsterData westminster_pos .infElect
    ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ True.intro True.intro True.intro

def survivorData : OriginalSinProfileData ont :=
  { westminsterData with
    diesInInfancy := fun p => p = .infNonElect
    isSavedInInfancy := fun _ => False }

theorem survivor_profile : WestminsterOriginalSinProfile sinModel survivorData where
  sharedCore := coreH123
  imputedAdamicGuilt := westminster_pos.imputedAdamicGuilt
  concupiscenceSinInRegenerate := westminster_pos.concupiscenceSinInRegenerate
  totalSpiritualInabilityUnregenerate := westminster_pos.totalSpiritualInabilityUnregenerate
  electInfantsSaved := by
    intro p _ _ hElect hDeath
    change p = .infNonElect at hDeath
    subst p
    cases hElect

theorem survivor :
    survivorData.isInfant .infElect ∧ survivorData.isElect .infElect ∧
    ¬ survivorData.diesInInfancy .infElect ∧ ¬ survivorData.isSavedInInfancy .infElect ∧
    WestminsterOriginalSinProfile sinModel survivorData :=
  ⟨True.intro, True.intro, (fun h => nomatch h), (fun h => h), survivor_profile⟩

theorem dying_elect_regenerated_and_saved :
    westminsterData.isRegenerate .infElect ∧ westminsterData.isSavedInInfancy .infElect :=
  westminster_pos.electInfantsSaved .infElect
    ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ True.intro True.intro True.intro

theorem missing_regeneration_rejected :
    ¬ WestminsterOriginalSinProfile sinModel { westminsterData with isRegenerate := isRegenPred } :=
  fun h => (h.electInfantsSaved .infElect
    ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ True.intro True.intro True.intro).1

theorem missing_salvation_rejected :
    ¬ WestminsterOriginalSinProfile sinModel { westminsterData with isSavedInInfancy := fun _ => False } :=
  fun h => (h.electInfantsSaved .infElect
    ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ True.intro True.intro True.intro).2

def augsburgData : OriginalSinProfileData ont where
  hasImputedAdamicGuilt := fun _ => False
  concupiscenceIsProperlySin := fallenHumanPred
  hasTotalSpiritualInability := notRegenFallenPred
  retainsCivilRighteousness := notRegenFallenPred
  hasPrevenientEnablingGrace := fun _ => False
  canWillSpiritualGoodByOwnStrength := fun _ => False
  canWillSpiritualGood := isRegenPred
  isCapableOfMoralAction := isMoralPred
  transgressesAtMoralOnset := isMoralPred
  entersCondemnationAtMoralOnset := isMoralPred
  deservesCondemnation := fallenHumanPred
  underCondemnation := notRegenFallenPred
  isInfant := isInfantPred
  isRegenerate := isRegenPred
  isBaptizedAndReborn := isBaptizedPred
  isElect := fun _ => False
  diesInInfancy := fun _ => False
  isSavedInInfancy := fun _ => False

theorem augsburg_pos : AugsburgOriginalSinProfile sinModel augsburgData where
  sharedCore := coreH123
  concupiscenceIsTrulySin := fun p hP => fallen_of_non_exempt p hP
  unrebornUnderCondemnation := fun p hP hUnreb => by
    cases p with
    | father | spirit => exact False.elim hP.2.1
    | son => exact False.elim (hP.2.2 True.intro)
    | regen => exact False.elim (hUnreb True.intro)
    | unregen | infElect | infNonElect | adult => exact True.intro
  spiritualInabilityWithCivilRighteousness := fun p hP hUnreg => by
    cases p with
    | father | spirit => exact False.elim hP.2.1
    | son => exact False.elim (hP.2.2 True.intro)
    | regen => exact False.elim (hUnreg True.intro)
    | unregen | infElect | infNonElect | adult => exact ⟨True.intro, True.intro⟩

theorem r4_augsburg :
    augsburgData.underCondemnation .unregen ∧
      augsburgData.concupiscenceIsProperlySin .unregen ∧
      augsburgData.hasTotalSpiritualInability .unregen ∧
      augsburgData.retainsCivilRighteousness .unregen :=
  augsburg_unreborn_condemned_yet_retains_civil_righteousness sinModel augsburgData augsburg_pos
    .unregen ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ (fun h => h) (fun h => h)

def anglicanData : OriginalSinProfileData ont where
  hasImputedAdamicGuilt := fun _ => False
  concupiscenceIsProperlySin := isRegenPred
  hasTotalSpiritualInability := fun _ => False
  retainsCivilRighteousness := fun _ => True
  hasPrevenientEnablingGrace := regenOrUnregenPred
  canWillSpiritualGoodByOwnStrength := fun _ => False
  canWillSpiritualGood := regenOrUnregenPred
  isCapableOfMoralAction := isMoralPred
  transgressesAtMoralOnset := isMoralPred
  entersCondemnationAtMoralOnset := isMoralPred
  deservesCondemnation := fallenHumanPred
  underCondemnation := fun _ => False
  isInfant := isInfantPred
  isRegenerate := isRegenPred
  isBaptizedAndReborn := isBaptizedPred
  isElect := fun _ => False
  diesInInfancy := fun _ => False
  isSavedInInfancy := fun _ => False

theorem anglican_pos : ArticlesIXToXProfile sinModel anglicanData where
  sharedCore := coreH123
  birthSinDeservesCondemnation := fun p hP => fallen_of_non_exempt p hP
  concupiscenceSinInRegenerate := fun _ _ hReg => hReg
  prevenientGraceEnablesGoodWill := fun _ _ hGrace => hGrace

theorem r5_anglican :
    anglicanData.concupiscenceIsProperlySin .regen ∧
      anglicanData.canWillSpiritualGood .regen :=
  anglican_combines_concupiscence_sin_and_prevenient_grace sinModel anglicanData anglican_pos
    .regen ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ True.intro True.intro

def wesleyanData : OriginalSinProfileData ont where
  hasImputedAdamicGuilt := fun _ => False
  concupiscenceIsProperlySin := fun _ => False
  hasTotalSpiritualInability := fun _ => False
  retainsCivilRighteousness := fun _ => True
  hasPrevenientEnablingGrace := regenOrUnregenPred
  canWillSpiritualGoodByOwnStrength := fun _ => False
  canWillSpiritualGood := regenOrUnregenPred
  isCapableOfMoralAction := isMoralPred
  transgressesAtMoralOnset := isMoralPred
  entersCondemnationAtMoralOnset := isMoralPred
  deservesCondemnation := fallenHumanPred
  underCondemnation := fun _ => False
  isInfant := isInfantPred
  isRegenerate := isRegenPred
  isBaptizedAndReborn := isBaptizedPred
  isElect := fun _ => False
  diesInInfancy := fun _ => False
  isSavedInInfancy := fun _ => False

theorem wesleyan_pos : WesleyanOriginalSinProfile sinModel wesleyanData where
  sharedCore := coreH123
  unableWithoutGrace := fun _ _ hNoGrace hCan => hNoGrace hCan
  prevenientGraceRestoresResponsibleFreedom := fun _ _ hGrace => hGrace

theorem r6_wesleyan :
    wesleyanData.canWillSpiritualGood .unregen ∧
      sinModel.corruptedOrInclinedToSin .unregen ∧
      sinModel.needsDivineGrace .unregen :=
  wesleyan_prevenient_grace_enables_free_will_for_good sinModel wesleyanData wesleyan_pos
    .unregen ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ True.intro

def bfmData : OriginalSinProfileData ont where
  hasImputedAdamicGuilt := fun _ => False
  concupiscenceIsProperlySin := fun _ => False
  hasTotalSpiritualInability := fun _ => False
  retainsCivilRighteousness := fun _ => True
  hasPrevenientEnablingGrace := fun _ => False
  canWillSpiritualGoodByOwnStrength := fun _ => False
  canWillSpiritualGood := fun _ => False
  isCapableOfMoralAction := isMoralPred
  transgressesAtMoralOnset := isMoralPred
  entersCondemnationAtMoralOnset := isMoralPred
  deservesCondemnation := fallenHumanPred
  underCondemnation := fun p => isMoralPred p ∧ ¬ isRegenPred p
  isInfant := isInfantPred
  isRegenerate := isRegenPred
  isBaptizedAndReborn := isBaptizedPred
  isElect := fun _ => False
  diesInInfancy := fun _ => False
  isSavedInInfancy := fun _ => False

theorem bfm_pos : BFMOriginalSinProfile sinModel bfmData where
  sharedCore := coreH123
  transgressionAndCondemnationAtOnset := fun _ _ hCap => ⟨hCap, hCap⟩

theorem before_capacity : NoInfantCondemnationBeforeCapacity sinModel bfmData :=
  fun _ _ _ hIncap h => hIncap h.1

theorem regen_not_condemned :
    bfmData.isRegenerate .regen ∧ bfmData.isCapableOfMoralAction .regen ∧
    bfmData.entersCondemnationAtMoralOnset .regen ∧ ¬ bfmData.underCondemnation .regen :=
  ⟨True.intro, True.intro, True.intro, fun h => h.2 True.intro⟩

theorem r7_bfm :
    ¬ bfmData.underCondemnation .infNonElect ∧ bfmData.entersCondemnationAtMoralOnset .adult :=
  bfm_distinguishes_incapable_infant_from_moral_transgressor sinModel bfmData bfm_pos before_capacity
    .infNonElect .adult
    ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ True.intro (fun h => h)
    ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ True.intro

/-! ## 2. Conditional comparisons on concrete non-empty witnesses (R8–R11) -/

theorem r8_applied :
    ¬ (WestminsterOriginalSinProfile sinModel westminsterData ∧
        WesleyanOriginalSinProfile sinModel westminsterData) :=
  westminster_and_wesleyan_incompatible_on_unregenerate_prevenient_grace sinModel westminsterData
    (by intro p _ _ hGrace h; cases p <;> first | exact False.elim hGrace | exact False.elim h)
    ⟨.unregen, ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩, (fun h => h), True.intro⟩

def graceData := { westminsterData with canWillSpiritualGood := unregenOnlyPred }

theorem overlap :
    WestminsterOriginalSinProfile sinModel graceData ∧ WesleyanOriginalSinProfile sinModel graceData ∧
    ¬ graceData.isRegenerate .unregen ∧ graceData.hasPrevenientEnablingGrace .unregen ∧
    ¬ graceData.canWillSpiritualGoodByOwnStrength .unregen ∧ graceData.canWillSpiritualGood .unregen :=
  ⟨{ westminster_pos with electInfantsSaved := westminster_pos.electInfantsSaved },
   ⟨coreH123, fun _ _ h => h, fun _ _ h => h⟩, fun h => h, True.intro, fun h => h, True.intro⟩

theorem comparison_requires_bridge :
    ¬ GraceAbilityImpliesNaturalAbility sinModel graceData :=
  fun h => h .unregen ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun x => x)⟩
    overlap.2.2.1 overlap.2.2.2.1 overlap.2.2.2.2.2

theorem r9_applied :
    ¬ (AugsburgOriginalSinProfile sinModel bfmData ∧ BFMOriginalSinProfile sinModel bfmData) :=
  augsburg_and_bfm_incompatible_on_unreborn_incapable_infant sinModel bfmData before_capacity
    ⟨.infNonElect, ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩,
      True.intro, (fun h => h), (fun h => h)⟩

/-- Augsburg and III admit the same witnesses when the extra infant reading is dropped. -/
theorem r9_without_premise :
    AugsburgOriginalSinProfile sinModel augsburgData ∧ BFMOriginalSinProfile sinModel augsburgData ∧
    ¬ NoInfantCondemnationBeforeCapacity sinModel augsburgData :=
  ⟨augsburg_pos, ⟨coreH123, fun _ _ h => ⟨h,h⟩⟩,
   fun h => h .infNonElect ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun x => x)⟩
     True.intro (fun x => x) True.intro⟩

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r9_without_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r9_without_premise

theorem r10_applied :
    anglicanData.deservesCondemnation .infNonElect ∧ ¬ anglicanData.underCondemnation .infNonElect :=
  anglican_and_bfm_distinguish_desert_from_status sinModel anglicanData anglican_pos
    (fun _ _ _ _ h => h) .infNonElect
    ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ True.intro (fun h => h)

theorem anglican_bfm_coexist :
    ArticlesIXToXProfile sinModel anglicanData ∧ BFMOriginalSinProfile sinModel anglicanData :=
  ⟨anglican_pos, ⟨coreH123, fun _ _ h => ⟨h,h⟩⟩⟩

theorem r11_applied :
    ¬ (WestminsterOriginalSinProfile sinModel westminsterData ∧
        ArticlesIXToXProfile sinModel westminsterData) :=
  westminster_and_anglican_incompatible_on_unregenerate_prevenient_grace sinModel westminsterData
    (by intro p _ _ hGrace h; cases p <;> first | exact False.elim hGrace | exact False.elim h)
    ⟨.unregen, ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩, (fun h => h), True.intro⟩

/-! ## 3. Indispensability of diverging witnesses (vacuous coexistence) -/

def vacuousData : OriginalSinProfileData ont where
  hasImputedAdamicGuilt := fallenHumanPred
  concupiscenceIsProperlySin := fallenHumanPred
  hasTotalSpiritualInability := fun _ => False
  retainsCivilRighteousness := fun _ => True
  hasPrevenientEnablingGrace := fun _ => False
  canWillSpiritualGoodByOwnStrength := fun _ => False
  canWillSpiritualGood := fun _ => False
  isCapableOfMoralAction := fun _ => True
  transgressesAtMoralOnset := fun _ => True
  entersCondemnationAtMoralOnset := fun _ => True
  deservesCondemnation := fun _ => True
  underCondemnation := fallenHumanPred
  isInfant := fun _ => False
  isRegenerate := fun _ => True
  isBaptizedAndReborn := fun _ => True
  isElect := fun _ => False
  diesInInfancy := fun _ => False
  isSavedInInfancy := fun _ => False

theorem all_five_coexist_without_diverging_witnesses :
    WestminsterOriginalSinProfile sinModel vacuousData ∧
      AugsburgOriginalSinProfile sinModel vacuousData ∧
      ArticlesIXToXProfile sinModel vacuousData ∧
      WesleyanOriginalSinProfile sinModel vacuousData ∧
      BFMOriginalSinProfile sinModel vacuousData :=
  ⟨⟨coreH123, (fun p hP => fallen_of_non_exempt p hP), (fun p hP _ => fallen_of_non_exempt p hP),
    (fun _ _ hUnreg => False.elim (hUnreg True.intro)), (fun _ _ hInf _ => False.elim hInf)⟩,
   ⟨coreH123, (fun p hP => fallen_of_non_exempt p hP), (fun _ _ hUnreb => False.elim (hUnreb True.intro)),
    (fun _ _ hUnreg => False.elim (hUnreg True.intro))⟩,
   ⟨coreH123, (fun _ _ => True.intro), (fun p hP _ => fallen_of_non_exempt p hP),
    (fun _ _ hGrace => False.elim hGrace)⟩,
   ⟨coreH123, (fun _ _ _ hCan => hCan), (fun _ _ hGrace => False.elim hGrace)⟩,
   ⟨coreH123, (fun _ _ _ => ⟨True.intro, True.intro⟩)⟩⟩

/-! ## 4. Editorial omission in `UMC VII` preserved -/

theorem wesleyan_editorial_omission_rejects_concupiscence_profiles :
    WesleyanOriginalSinProfile sinModel wesleyanData ∧
      ¬ wesleyanData.concupiscenceIsProperlySin .regen ∧
      ¬ WestminsterOriginalSinProfile sinModel wesleyanData ∧
      ¬ AugsburgOriginalSinProfile sinModel wesleyanData ∧
      ¬ ArticlesIXToXProfile sinModel wesleyanData :=
  let hP : NonExemptPostFallHuman sinModel .regen :=
    ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩
  ⟨wesleyan_pos,
   (fun h => h),
   (fun h => h.concupiscenceSinInRegenerate .regen hP True.intro),
   (fun h => h.concupiscenceIsTrulySin .regen hP),
   (fun h => h.concupiscenceSinInRegenerate .regen hP True.intro)⟩

/-! ## 5. Civil righteousness preserved in `AC XVIII` -/

theorem augsburg_ac18_civil_righteousness_preserved :
    augsburgData.hasTotalSpiritualInability .adult ∧
      augsburgData.retainsCivilRighteousness .adult :=
  augsburg_pos.spiritualInabilityWithCivilRighteousness .adult
    ⟨⟨.human, True.intro, True.intro⟩, True.intro, (fun h => h)⟩ (fun h => h)

/-! ## 6. Elect infant saved without universalism in `WCF X.3` -/

theorem westminster_wcf_x3_no_universalism :
    WestminsterOriginalSinProfile sinModel westminsterData ∧
      westminsterData.isSavedInInfancy .infElect ∧
      ¬ westminsterData.isSavedInInfancy .infNonElect :=
  ⟨westminster_pos, True.intro, (fun h => h)⟩

/-! ## 7. Open silence of `AG 2025 §4` -/

theorem ag_section4_open_silence_compatible_with_all :
    SharedOriginalSinCore sinModel ∧
      WestminsterOriginalSinProfile sinModel westminsterData ∧
      WesleyanOriginalSinProfile sinModel wesleyanData ∧
      BFMOriginalSinProfile sinModel bfmData :=
  ⟨coreH123, westminster_pos, wesleyan_pos, bfm_pos⟩

/-! ## 8. Christological exemption across all five profiles -/

theorem christ_exempt_in_all_profiles :
    IncarnationConfession ont incModel trinityCtx christCtx ∧
      incModel.isSinless christCtx.christ ∧
      ¬ NonExemptPostFallHuman sinModel christCtx.christ :=
  ⟨positive_incarnation, True.intro, (fun h => h.2.2 True.intro)⟩

/-! ## 9. Independent universe (`Type 1`) -/

def ontU1 : Ontology.{1} where
  Person := PUnit.{2}
  Nature := PUnit.{2}
  hasNature := fun _ _ => True
  isDivineNature := fun _ => False
  isHumanNature := fun _ => True

def sinModelU1 : OriginalSinModel.{1} ontU1 where
  historicalFallOccurred := True
  sinAndDeathEnteredHumanHistory := True
  inPostFallScope := fun _ => True
  isExemptFromPostFallSinScope := fun _ => False
  hasOriginalRighteousness := fun _ => False
  corruptedOrInclinedToSin := fun _ => True
  underSin := fun _ => True
  needsDivineGrace := fun _ => True

def dataU1 : OriginalSinProfileData.{1} ontU1 where
  hasImputedAdamicGuilt := fun _ => False
  concupiscenceIsProperlySin := fun _ => False
  hasTotalSpiritualInability := fun _ => False
  retainsCivilRighteousness := fun _ => True
  hasPrevenientEnablingGrace := fun _ => True
  canWillSpiritualGoodByOwnStrength := fun _ => False
  canWillSpiritualGood := fun _ => True
  isCapableOfMoralAction := fun _ => True
  transgressesAtMoralOnset := fun _ => True
  entersCondemnationAtMoralOnset := fun _ => True
  deservesCondemnation := fun _ => True
  underCondemnation := fun _ => True
  isInfant := fun _ => False
  isRegenerate := fun _ => False
  isBaptizedAndReborn := fun _ => False
  isElect := fun _ => False
  diesInInfancy := fun _ => False
  isSavedInInfancy := fun _ => False

theorem universe_u1_wesleyan : WesleyanOriginalSinProfile sinModelU1 dataU1 :=
  ⟨⟨⟨True.intro, True.intro⟩,
    ⟨(fun _ _ _ _ => True.intro), (fun _ _ _ _ h => h), (fun _ _ _ _ => True.intro)⟩,
    ⟨(fun _ _ _ _ => True.intro), (fun _ _ _ _ => True.intro)⟩⟩,
   (fun _ _ hNoGrace => False.elim (hNoGrace True.intro)),
   (fun _ _ _ => True.intro)⟩

/-! ## 10. Zero-axiom audits (R1–R11 and all controls) -/

/-- info: 'TheoLib.Profiles.shared_core_applies_to_non_exempt_post_fall_human' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.shared_core_applies_to_non_exempt_post_fall_human

/-- info: 'TheoLib.Profiles.Westminster.westminster_unregenerate_imputed_and_unable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Westminster.westminster_unregenerate_imputed_and_unable

/-- info: 'TheoLib.Profiles.Westminster.westminster_elect_infant_saved_without_universalism' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Westminster.westminster_elect_infant_saved_without_universalism

/-- info: 'TheoLib.Profiles.Augsburg.augsburg_unreborn_condemned_yet_retains_civil_righteousness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Augsburg.augsburg_unreborn_condemned_yet_retains_civil_righteousness

/-- info: 'TheoLib.Profiles.ThirtyNineArticles.anglican_combines_concupiscence_sin_and_prevenient_grace' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.ThirtyNineArticles.anglican_combines_concupiscence_sin_and_prevenient_grace

/-- info: 'TheoLib.Profiles.Wesleyan.wesleyan_prevenient_grace_enables_free_will_for_good' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Wesleyan.wesleyan_prevenient_grace_enables_free_will_for_good

/-- info: 'TheoLib.Profiles.BFM.bfm_distinguishes_incapable_infant_from_moral_transgressor' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.BFM.bfm_distinguishes_incapable_infant_from_moral_transgressor

/-- info: 'TheoLib.Profiles.Comparison.westminster_and_wesleyan_incompatible_on_unregenerate_prevenient_grace' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Comparison.westminster_and_wesleyan_incompatible_on_unregenerate_prevenient_grace

/-- info: 'TheoLib.Profiles.Comparison.augsburg_and_bfm_incompatible_on_unreborn_incapable_infant' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Comparison.augsburg_and_bfm_incompatible_on_unreborn_incapable_infant

/-- info: 'TheoLib.Profiles.Comparison.anglican_and_bfm_distinguish_desert_from_status' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Comparison.anglican_and_bfm_distinguish_desert_from_status

/-- info: 'TheoLib.Profiles.Comparison.westminster_and_anglican_incompatible_on_unregenerate_prevenient_grace' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Comparison.westminster_and_anglican_incompatible_on_unregenerate_prevenient_grace

/-- info: 'TheoLib.Tests.OriginalSinProfiles.positive_incarnation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.positive_incarnation

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r1_adult' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r1_adult

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r2_westminster' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r2_westminster

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r3_westminster' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r3_westminster

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r4_augsburg' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r4_augsburg

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r5_anglican' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r5_anglican

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r6_wesleyan' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r6_wesleyan

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r7_bfm' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r7_bfm

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r8_applied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r8_applied

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r9_applied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r9_applied

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r10_applied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r10_applied

/-- info: 'TheoLib.Tests.OriginalSinProfiles.r11_applied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.r11_applied

/-- info: 'TheoLib.Tests.OriginalSinProfiles.all_five_coexist_without_diverging_witnesses' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.all_five_coexist_without_diverging_witnesses

/-- info: 'TheoLib.Tests.OriginalSinProfiles.wesleyan_editorial_omission_rejects_concupiscence_profiles' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.wesleyan_editorial_omission_rejects_concupiscence_profiles

/-- info: 'TheoLib.Tests.OriginalSinProfiles.augsburg_ac18_civil_righteousness_preserved' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.augsburg_ac18_civil_righteousness_preserved

/-- info: 'TheoLib.Tests.OriginalSinProfiles.westminster_wcf_x3_no_universalism' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.westminster_wcf_x3_no_universalism

/-- info: 'TheoLib.Tests.OriginalSinProfiles.ag_section4_open_silence_compatible_with_all' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.ag_section4_open_silence_compatible_with_all

/-- info: 'TheoLib.Tests.OriginalSinProfiles.christ_exempt_in_all_profiles' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.christ_exempt_in_all_profiles

/-- info: 'TheoLib.Tests.OriginalSinProfiles.universe_u1_wesleyan' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.universe_u1_wesleyan

/-- info: 'TheoLib.Tests.OriginalSinProfiles.survivor_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.survivor_profile

/-- info: 'TheoLib.Tests.OriginalSinProfiles.survivor' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.survivor

/-- info: 'TheoLib.Tests.OriginalSinProfiles.dying_elect_regenerated_and_saved' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.dying_elect_regenerated_and_saved

/-- info: 'TheoLib.Tests.OriginalSinProfiles.missing_regeneration_rejected' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.missing_regeneration_rejected

/-- info: 'TheoLib.Tests.OriginalSinProfiles.missing_salvation_rejected' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.missing_salvation_rejected

/-- info: 'TheoLib.Tests.OriginalSinProfiles.regen_not_condemned' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.regen_not_condemned

/-- info: 'TheoLib.Tests.OriginalSinProfiles.overlap' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.overlap

/-- info: 'TheoLib.Tests.OriginalSinProfiles.comparison_requires_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.comparison_requires_bridge

/-- info: 'TheoLib.Tests.OriginalSinProfiles.anglican_bfm_coexist' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.anglican_bfm_coexist

/-- info: 'TheoLib.Tests.OriginalSinProfiles.before_capacity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSinProfiles.before_capacity

end TheoLib.Tests.OriginalSinProfiles
