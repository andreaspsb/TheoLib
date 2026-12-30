import TheoLib.Profiles.OriginalSin

/-!
# Westminster Confession profile for original sin (WCF VI.3–5, IX.3, X.3)

Records imputed Adamic guilt, concupiscence as truly and properly sin in the
regenerate, total spiritual inability in the unregenerate, and salvation of
elect infants dying in infancy — without asserting infant universalism or
modifying `TheoLib.Anthropology.OriginalSin`.
-/

set_option autoImplicit false

namespace TheoLib.Profiles.Westminster

universe u

open TheoLib.Anthropology
open TheoLib.Profiles

/-- Reformed profile grounded in Westminster Confession VI.3–5, IX.3, and X.3. -/
structure WestminsterOriginalSinProfile {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O) : Prop where
  sharedCore : SharedOriginalSinCore M
  imputedAdamicGuilt :
    ∀ p, NonExemptPostFallHuman M p → D.hasImputedAdamicGuilt p
  concupiscenceSinInRegenerate :
    ∀ p, NonExemptPostFallHuman M p → D.isRegenerate p → D.concupiscenceIsProperlySin p
  /-- IX.3 concerns spiritual good accompanying salvation by natural strength. -/
  totalSpiritualInabilityUnregenerate :
    ∀ p, NonExemptPostFallHuman M p → ¬ D.isRegenerate p →
      D.hasTotalSpiritualInability p ∧ ¬ D.canWillSpiritualGoodByOwnStrength p
  electInfantsSaved :
    ∀ p, NonExemptPostFallHuman M p → D.isInfant p → D.isElect p →
      D.diesInInfancy p → D.isRegenerate p ∧ D.isSavedInInfancy p

/-- Unregenerate non-exempt post-Fall humans carry imputed Adamic guilt and
total spiritual inability (R2). -/
theorem westminster_unregenerate_imputed_and_unable
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hProf : WestminsterOriginalSinProfile M D)
    (p : O.Person) (hP : NonExemptPostFallHuman M p) (hUnreg : ¬ D.isRegenerate p) :
    D.hasImputedAdamicGuilt p ∧
      D.hasTotalSpiritualInability p ∧
      ¬ D.canWillSpiritualGoodByOwnStrength p :=
  let hInab := hProf.totalSpiritualInabilityUnregenerate p hP hUnreg
  ⟨hProf.imputedAdamicGuilt p hP, hInab.1, hInab.2⟩

/-- Elect infants dying in infancy are saved while remaining under the scope of
imputed Adamic guilt, without asserting universalism for all infants (R3). -/
theorem westminster_elect_infant_saved_without_universalism
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hProf : WestminsterOriginalSinProfile M D)
    (p : O.Person) (hP : NonExemptPostFallHuman M p)
    (hInf : D.isInfant p) (hEle : D.isElect p) (hDeath : D.diesInInfancy p) :
    D.isSavedInInfancy p ∧ D.hasImputedAdamicGuilt p :=
  ⟨(hProf.electInfantsSaved p hP hInf hEle hDeath).2, hProf.imputedAdamicGuilt p hP⟩

end TheoLib.Profiles.Westminster
