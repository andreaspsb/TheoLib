import TheoLib.Profiles.OriginalSin

/-!
# Wesleyan / Methodist profile for original sin (UMC Articles VII–VIII, EUB VII)

Preserves the editorial omission in `UMC VII` (does not require condemnation
at birth or concupiscence as properly sin in the regenerate) while expressing
inability without grace and responsible freedom enabled by prevenient grace.
Entire sanctification (`EUB XI`) remains outside this scope.
-/

set_option autoImplicit false

namespace TheoLib.Profiles.Wesleyan

universe u

open TheoLib.Anthropology
open TheoLib.Profiles

/-- Wesleyan/Methodist profile grounded in UMC Articles VII–VIII and EUB VII. -/
structure WesleyanOriginalSinProfile {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O) : Prop where
  sharedCore : SharedOriginalSinCore M
  unableWithoutGrace :
    ∀ p, NonExemptPostFallHuman M p → ¬ D.hasPrevenientEnablingGrace p →
      ¬ D.canExerciseFreeWillForGood p
  prevenientGraceRestoresResponsibleFreedom :
    ∀ p, NonExemptPostFallHuman M p → D.hasPrevenientEnablingGrace p →
      D.canExerciseFreeWillForGood p

/-- Under prevenient enabling grace, a non-exempt post-Fall human can exercise
free will for good while remaining corrupted/inclined and dependent on grace (R6). -/
theorem wesleyan_prevenient_grace_enables_free_will_for_good
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hProf : WesleyanOriginalSinProfile M D)
    (p : O.Person) (hP : NonExemptPostFallHuman M p)
    (hGrace : D.hasPrevenientEnablingGrace p) :
    D.canExerciseFreeWillForGood p ∧
      M.corruptedOrInclinedToSin p ∧
      M.needsDivineGrace p :=
  ⟨hProf.prevenientGraceRestoresResponsibleFreedom p hP hGrace,
   hProf.sharedCore.corruptionAndGrace.corruptedOrInclined p hP.1 hP.2.1 hP.2.2,
   hProf.sharedCore.corruptionAndGrace.needsGrace p hP.1 hP.2.1 hP.2.2⟩

end TheoLib.Profiles.Wesleyan
