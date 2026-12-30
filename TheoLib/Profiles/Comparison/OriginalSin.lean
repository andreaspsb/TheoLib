import TheoLib.Profiles.Westminster.OriginalSin
import TheoLib.Profiles.Augsburg.OriginalSin
import TheoLib.Profiles.ThirtyNineArticles.OriginalSin
import TheoLib.Profiles.Wesleyan.OriginalSin
import TheoLib.Profiles.BFM.OriginalSin

/-!
# Formal comparisons among the five original sin profiles (Option B)

Comparisons depend on named interpretive assumptions and witnesses.
R10 distinguishes desert from current status. Assemblies of God §4 remains open.
-/

set_option autoImplicit false

namespace TheoLib.Profiles.Comparison

universe u

open TheoLib.Anthropology
open TheoLib.Profiles
open TheoLib.Profiles.Westminster
open TheoLib.Profiles.Augsburg
open TheoLib.Profiles.ThirtyNineArticles
open TheoLib.Profiles.Wesleyan
open TheoLib.Profiles.BFM

/-- Extra comparison assumption. WCF IX.3 alone concerns natural strength. -/
def GraceAbilityImpliesNaturalAbility {O : Ontology.{u}} (M : OriginalSinModel O)
    (D : OriginalSinProfileData O) : Prop :=
  ∀ p, NonExemptPostFallHuman M p → ¬ D.isRegenerate p → D.hasPrevenientEnablingGrace p →
    D.canWillSpiritualGood p → D.canWillSpiritualGoodByOwnStrength p

/-- Westminster and Wesleyan profiles are incompatible under the additional ability bridge given an unregenerate
non-exempt post-Fall human under prevenient enabling grace (R8). -/
theorem westminster_and_wesleyan_incompatible_on_unregenerate_prevenient_grace
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hAbility : GraceAbilityImpliesNaturalAbility M D)
    (hWit : ∃ p, NonExemptPostFallHuman M p ∧ ¬ D.isRegenerate p ∧ D.hasPrevenientEnablingGrace p) :
    ¬ (WestminsterOriginalSinProfile M D ∧ WesleyanOriginalSinProfile M D) := by
  intro ⟨hWest, hWes⟩
  match hWit with
  | ⟨p, hP, hUnreg, hGrace⟩ =>
      exact (hWest.totalSpiritualInabilityUnregenerate p hP hUnreg).2
        (hAbility p hP hUnreg hGrace (hWes.prevenientGraceRestoresResponsibleFreedom p hP hGrace))

/-- Augsburg and BFM 2000 profiles are incompatible under the additional pre-capacity premise given an unreborn infant
not yet capable of moral action (R9). -/
theorem augsburg_and_bfm_incompatible_on_unreborn_incapable_infant
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hBefore : NoInfantCondemnationBeforeCapacity M D)
    (hWit : ∃ p, NonExemptPostFallHuman M p ∧ D.isInfant p ∧
      ¬ D.isCapableOfMoralAction p ∧ ¬ D.isBaptizedAndReborn p) :
    ¬ (AugsburgOriginalSinProfile M D ∧ BFMOriginalSinProfile M D) := by
  intro ⟨hAug, _⟩
  match hWit with
  | ⟨p, hP, hInf, hIncap, hUnreborn⟩ =>
      exact (hBefore p hP hInf hIncap)
        (hAug.unrebornUnderCondemnation p hP hUnreborn)

/-- R10: deserving condemnation and entering it at moral onset can coexist. -/
theorem anglican_and_bfm_distinguish_desert_from_status
    {O : Ontology.{u}} (M : OriginalSinModel O) (D : OriginalSinProfileData O)
    (hAng : ArticlesIXToXProfile M D) (hBefore : NoInfantCondemnationBeforeCapacity M D)
    (p : O.Person) (hp : NonExemptPostFallHuman M p) (hi : D.isInfant p)
    (hc : ¬ D.isCapableOfMoralAction p) :
    D.deservesCondemnation p ∧ ¬ D.underCondemnation p :=
  ⟨hAng.birthSinDeservesCondemnation p hp, hBefore p hp hi hc⟩

/-- Westminster and Thirty-Nine Articles profiles are incompatible under the additional ability bridge given an
unregenerate non-exempt post-Fall human under prevenient enabling grace (R11). -/
theorem westminster_and_anglican_incompatible_on_unregenerate_prevenient_grace
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hAbility : GraceAbilityImpliesNaturalAbility M D)
    (hWit : ∃ p, NonExemptPostFallHuman M p ∧ ¬ D.isRegenerate p ∧ D.hasPrevenientEnablingGrace p) :
    ¬ (WestminsterOriginalSinProfile M D ∧ ArticlesIXToXProfile M D) := by
  intro ⟨hWest, hAng⟩
  match hWit with
  | ⟨p, hP, hUnreg, hGrace⟩ =>
      exact (hWest.totalSpiritualInabilityUnregenerate p hP hUnreg).2
        (hAbility p hP hUnreg hGrace (hAng.prevenientGraceEnablesGoodWill p hP hGrace))

end TheoLib.Profiles.Comparison
