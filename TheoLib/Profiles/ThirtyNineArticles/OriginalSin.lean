import TheoLib.Profiles.OriginalSin

/-!
# Thirty-Nine Articles profile for original sin (Articles IX–X)

Preserves the distinctive Anglican combination: birth-sin deserves God's wrath
and damnation, concupiscence retains the nature of sin in the regenerate
(`Art. IX`), and prevenient grace enables a good will (`Art. X`).
-/

set_option autoImplicit false

namespace TheoLib.Profiles.ThirtyNineArticles

universe u

open TheoLib.Anthropology
open TheoLib.Profiles

/-- Anglican profile grounded in Thirty-Nine Articles IX and X. -/
structure ArticlesIXToXProfile {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O) : Prop where
  sharedCore : SharedOriginalSinCore M
  birthSinDeservesCondemnation :
    ∀ p, NonExemptPostFallHuman M p → ¬ D.isBaptizedAndReborn p → D.underCondemnation p
  concupiscenceSinInRegenerate :
    ∀ p, NonExemptPostFallHuman M p → D.isRegenerate p → D.concupiscenceIsProperlySin p
  prevenientGraceEnablesGoodWill :
    ∀ p, NonExemptPostFallHuman M p → D.hasPrevenientEnablingGrace p →
      D.canExerciseFreeWillForGood p

/-- A regenerate non-exempt post-Fall human under prevenient grace retains
concupiscence as having the nature of sin while enabled to exercise a good will (R5). -/
theorem anglican_combines_concupiscence_sin_and_prevenient_grace
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hProf : ArticlesIXToXProfile M D)
    (p : O.Person) (hP : NonExemptPostFallHuman M p)
    (hReg : D.isRegenerate p) (hGrace : D.hasPrevenientEnablingGrace p) :
    D.concupiscenceIsProperlySin p ∧ D.canExerciseFreeWillForGood p :=
  ⟨hProf.concupiscenceSinInRegenerate p hP hReg,
   hProf.prevenientGraceEnablesGoodWill p hP hGrace⟩

end TheoLib.Profiles.ThirtyNineArticles
