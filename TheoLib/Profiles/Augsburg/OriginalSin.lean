import TheoLib.Profiles.OriginalSin

/-!
# Augsburg Confession profile for original sin (AC II, AC XVIII)

Records concupiscence as truly sin, condemnation of those not reborn through
Baptism and the Holy Spirit, and spiritual inability alongside preserved civil
righteousness in external things (`AC XVIII`).
-/

set_option autoImplicit false

namespace TheoLib.Profiles.Augsburg

universe u

open TheoLib.Anthropology
open TheoLib.Profiles

/-- Lutheran profile grounded in Augsburg Confession II and XVIII. -/
structure AugsburgOriginalSinProfile {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O) : Prop where
  sharedCore : SharedOriginalSinCore M
  concupiscenceIsTrulySin :
    ∀ p, NonExemptPostFallHuman M p → D.concupiscenceIsProperlySin p
  unrebornUnderCondemnation :
    ∀ p, NonExemptPostFallHuman M p → ¬ D.isBaptizedAndReborn p → D.underCondemnation p
  spiritualInabilityWithCivilRighteousness :
    ∀ p, NonExemptPostFallHuman M p → ¬ D.isRegenerate p →
      D.hasTotalSpiritualInability p ∧ D.retainsCivilRighteousness p

/-- Unreborn, unregenerate non-exempt post-Fall humans stand under condemnation
with concupiscence as truly sin and spiritual inability, yet retain civil
righteousness in external things (R4). -/
theorem augsburg_unreborn_condemned_yet_retains_civil_righteousness
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hProf : AugsburgOriginalSinProfile M D)
    (p : O.Person) (hP : NonExemptPostFallHuman M p)
    (hUnreborn : ¬ D.isBaptizedAndReborn p) (hUnreg : ¬ D.isRegenerate p) :
    D.underCondemnation p ∧
      D.concupiscenceIsProperlySin p ∧
      D.hasTotalSpiritualInability p ∧
      D.retainsCivilRighteousness p :=
  let hCiv := hProf.spiritualInabilityWithCivilRighteousness p hP hUnreg
  ⟨hProf.unrebornUnderCondemnation p hP hUnreborn,
   hProf.concupiscenceIsTrulySin p hP,
   hCiv.1,
   hCiv.2⟩

end TheoLib.Profiles.Augsburg
