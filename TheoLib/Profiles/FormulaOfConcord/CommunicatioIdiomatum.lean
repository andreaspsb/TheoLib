import TheoLib.Profiles.CommunicatioIdiomatum

/-!
# Lutheran profile: Formula of Concord, Epitome VIII

Represents the real communication of divine majesty to Christ's human nature
by virtue of the personal union (Epitome VIII §§6–8) while preserving the
distinct essential properties of each nature (Epitome VIII §§1–3).
-/

set_option autoImplicit false

namespace TheoLib.Profiles.FormulaOfConcord

open TheoLib
open TheoLib.Christology
open TheoLib.Profiles

universe v w

/-- Profile of Formula of Concord, Epitome VIII §§1–3 and §§6–8.
Majestic properties are essential to the divine nature and communicated to the
human nature by virtue of the personal union (*unio personalis*). -/
structure EpitomeVIIIProfile (O : Ontology.{v}) (M : IncarnationModel O)
    (P : PropertyModel.{v, w} O) (T : TrinityContext O)
    (C : ChristologyContext O) : Prop where
  sharedCore : SharedPredicationCore O M P T C
  majesticAreDivineEssential :
    ∀ prop, P.isDivineMajestic prop → P.essentialToNature C.divineNature prop
  majesticCommunicatedByUnion :
    ∀ prop, P.isDivineMajestic prop → P.communicatedToHumanByUnion prop

/-- Under the Lutheran profile, a divine majestic property is communicated to
the human nature by the personal union, is NOT an essential property of the
human nature (no Eutychian confusion), and is attributed to `T.son`. -/
theorem lutheran_majestic_communicated_without_essential_confusion
    {O : Ontology.{v}} {M : IncarnationModel O}
    {P : PropertyModel.{v, w} O} {T : TrinityContext O}
    {C : ChristologyContext O}
    (hProfile : EpitomeVIIIProfile O M P T C)
    (prop : P.Property)
    (hMaj : P.isDivineMajestic prop) :
    P.communicatedToHumanByUnion prop ∧
    ¬ P.essentialToNature C.humanNature prop ∧
    P.attributedToPerson T.son prop :=
  let hDiv := hProfile.majesticAreDivineEssential prop hMaj
  ⟨hProfile.majesticCommunicatedByUnion prop hMaj,
   hProfile.sharedCore.preservesEssential.1 prop hDiv,
   son_attributed_of_essential_nature_property hProfile.sharedCore prop (Or.inl hDiv)⟩

end TheoLib.Profiles.FormulaOfConcord
