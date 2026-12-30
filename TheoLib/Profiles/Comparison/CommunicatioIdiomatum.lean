import TheoLib.Profiles.FormulaOfConcord.CommunicatioIdiomatum
import TheoLib.Profiles.Westminster.CommunicatioIdiomatum

/-!
# Comparison of Lutheran and Reformed *communicatio idiomatum* profiles

The incompatibility uses the additional interpretive denial in the Reformed
profile and a witness within the selected class of divine prerogatives.
-/

set_option autoImplicit false

namespace TheoLib.Profiles.Comparison

open TheoLib
open TheoLib.Christology
open TheoLib.Profiles
open TheoLib.Profiles.FormulaOfConcord
open TheoLib.Profiles.Westminster

universe v w

/-- Conditional on the interpretive denial in the Reformed profile and
at least one selected divine majestic property, the Formula of Concord
(Epitome VIII) and Westminster Confession (VIII.7) profiles cannot both hold
for the same `PropertyModel`. -/
theorem lutheran_and_reformed_profiles_incompatible_on_majestic_property
    {O : Ontology.{v}} {M : IncarnationModel O}
    {P : PropertyModel.{v, w} O} {T : TrinityContext O}
    {C : ChristologyContext O}
    (hWitness : ∃ prop, P.isDivineMajestic prop) :
    ¬ (EpitomeVIIIProfile O M P T C ∧ WestminsterVIII7Profile O M P T C) :=
  fun ⟨hLuth, hRef⟩ =>
    match hWitness with
    | ⟨prop, hMaj⟩ =>
        hRef.noMajesticCommunicatedToHuman prop hMaj
          (hLuth.majesticCommunicatedByUnion prop hMaj)

end TheoLib.Profiles.Comparison
