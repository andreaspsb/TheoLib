import TheoLib.Profiles.OriginalSin

/-!
# Baptist Faith and Message 2000 profile for original sin (BFM III)

Distinguishes inherited inclination to sin (in `SharedOriginalSinCore`) from
personal transgression and condemnation upon becoming capable of moral action.
-/

set_option autoImplicit false

namespace TheoLib.Profiles.BFM

universe u

open TheoLib.Anthropology
open TheoLib.Profiles

/-- Baptist profile grounded in Baptist Faith and Message 2000, Article III. -/
structure BFMOriginalSinProfile {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O) : Prop where
  sharedCore : SharedOriginalSinCore M
  transgressionAndCondemnationAtOnset :
    ∀ p, NonExemptPostFallHuman M p → D.isCapableOfMoralAction p →
      D.transgressesAtMoralOnset p ∧ D.entersCondemnationAtMoralOnset p

/-- Additional reading of III used only in the infant comparison. -/
def NoInfantCondemnationBeforeCapacity {O : Ontology.{u}}
    (M : OriginalSinModel O) (D : OriginalSinProfileData O) : Prop :=
    ∀ p, NonExemptPostFallHuman M p → D.isInfant p → ¬ D.isCapableOfMoralAction p →
      ¬ D.underCondemnation p

/-- Distinguishes an infant not yet capable of moral action from a morally
transgressor entering condemnation at moral onset (R7). -/
theorem bfm_distinguishes_incapable_infant_from_moral_transgressor
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O)
    (hProf : BFMOriginalSinProfile M D)
    (hBefore : NoInfantCondemnationBeforeCapacity M D)
    (inf adult : O.Person)
    (hInfP : NonExemptPostFallHuman M inf) (hInf : D.isInfant inf)
    (hIncap : ¬ D.isCapableOfMoralAction inf)
    (hAdultP : NonExemptPostFallHuman M adult) (hCap : D.isCapableOfMoralAction adult) :
    ¬ D.underCondemnation inf ∧ D.entersCondemnationAtMoralOnset adult :=
  ⟨hBefore inf hInfP hInf hIncap,
   (hProf.transgressionAndCondemnationAtOnset adult hAdultP hCap).2⟩

end TheoLib.Profiles.BFM
