import TheoLib.Profiles.Westminster.OriginalSin
import TheoLib.Profiles.Augsburg.OriginalSin
import TheoLib.Profiles.ThirtyNineArticles.OriginalSin
import TheoLib.Profiles.Wesleyan.OriginalSin
import TheoLib.Profiles.BFM.OriginalSin

/-!
# Formal comparisons among the five original sin profiles (Option B)

Derives explicit mutual incompatibilities under non-empty diverging witnesses,
showing that confessional differences are real and preserved rather than
collapsed into `SharedOriginalSinCore`. Assemblies of God `§4` remains open.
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

/-- Westminster and Wesleyan profiles are incompatible given an unregenerate
non-exempt post-Fall human under prevenient enabling grace (R8). -/
theorem westminster_and_wesleyan_incompatible_on_unregenerate_prevenient_grace
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hWit : ∃ p, NonExemptPostFallHuman M p ∧ ¬ D.isRegenerate p ∧ D.hasPrevenientEnablingGrace p) :
    ¬ (WestminsterOriginalSinProfile M D ∧ WesleyanOriginalSinProfile M D) := by
  intro ⟨hWest, hWes⟩
  match hWit with
  | ⟨p, hP, hUnreg, hGrace⟩ =>
      exact (hWest.totalSpiritualInabilityUnregenerate p hP hUnreg).2
        (hWes.prevenientGraceRestoresResponsibleFreedom p hP hGrace)

/-- Augsburg and BFM 2000 profiles are incompatible given an unreborn infant
not yet capable of moral action (R9). -/
theorem augsburg_and_bfm_incompatible_on_unreborn_incapable_infant
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hWit : ∃ p, NonExemptPostFallHuman M p ∧ D.isInfant p ∧
      ¬ D.isCapableOfMoralAction p ∧ ¬ D.isBaptizedAndReborn p) :
    ¬ (AugsburgOriginalSinProfile M D ∧ BFMOriginalSinProfile M D) := by
  intro ⟨hAug, hBfm⟩
  match hWit with
  | ⟨p, hP, hInf, hIncap, hUnreborn⟩ =>
      exact (hBfm.noCondemnationBeforeMoralAction p hP hInf hIncap)
        (hAug.unrebornUnderCondemnation p hP hUnreborn)

/-- Thirty-Nine Articles and BFM 2000 profiles are incompatible given an
unreborn infant not yet capable of moral action (R10). -/
theorem anglican_and_bfm_incompatible_on_unreborn_incapable_infant
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hWit : ∃ p, NonExemptPostFallHuman M p ∧ D.isInfant p ∧
      ¬ D.isCapableOfMoralAction p ∧ ¬ D.isBaptizedAndReborn p) :
    ¬ (ArticlesIXToXProfile M D ∧ BFMOriginalSinProfile M D) := by
  intro ⟨hAng, hBfm⟩
  match hWit with
  | ⟨p, hP, hInf, hIncap, hUnreborn⟩ =>
      exact (hBfm.noCondemnationBeforeMoralAction p hP hInf hIncap)
        (hAng.birthSinDeservesCondemnation p hP hUnreborn)

/-- Westminster and Thirty-Nine Articles profiles are incompatible given an
unregenerate non-exempt post-Fall human under prevenient enabling grace (R11). -/
theorem westminster_and_anglican_incompatible_on_unregenerate_prevenient_grace
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hWit : ∃ p, NonExemptPostFallHuman M p ∧ ¬ D.isRegenerate p ∧ D.hasPrevenientEnablingGrace p) :
    ¬ (WestminsterOriginalSinProfile M D ∧ ArticlesIXToXProfile M D) := by
  intro ⟨hWest, hAng⟩
  match hWit with
  | ⟨p, hP, hUnreg, hGrace⟩ =>
      exact (hWest.totalSpiritualInabilityUnregenerate p hP hUnreg).2
        (hAng.prevenientGraceEnablesGoodWill p hP hGrace)

end TheoLib.Profiles.Comparison
