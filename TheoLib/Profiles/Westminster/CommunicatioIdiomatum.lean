import TheoLib.Profiles.CommunicatioIdiomatum

/-!
# Reformed profile: Westminster Confession VIII.7

Preserves the distinct essential properties of each nature and the predication
to the one person (*genus idiomaticum*), while denying that divine majestic
properties are communicated to the human nature.
-/

set_option autoImplicit false

namespace TheoLib.Profiles.Westminster

open TheoLib
open TheoLib.Christology
open TheoLib.Profiles

universe v w

/-- Extra interpretive premise beyond VIII.7's personal predication. -/
def DeniesCommunicationByUnion {O : Ontology.{v}} (P : PropertyModel.{v, w} O) : Prop :=
  ∀ prop, P.isDivineMajestic prop → ¬ P.communicatedToHumanByUnion prop

/-- Interpretive profile of Westminster Confession VIII.2 and VIII.7.
Majestic properties are essential to the divine nature, attributed to the one
person, and NOT communicated to the human nature. -/
structure WestminsterVIII7Profile (O : Ontology.{v}) (M : IncarnationModel O)
    (P : PropertyModel.{v, w} O) (T : TrinityContext O)
    (C : ChristologyContext O) : Prop where
  sharedCore : SharedPredicationCore O M P T C
  majesticAreDivineEssential :
    ∀ prop, P.isDivineMajestic prop → P.essentialToNature C.divineNature prop
  noMajesticCommunicatedToHuman : DeniesCommunicationByUnion P

/-- Under the Reformed profile, a divine majestic property is attributed to
`T.son`, is NOT an essential property of the human nature, and is NOT
communicated to the human nature. -/
theorem reformed_majestic_attributed_to_son_not_communicated_to_human
    {O : Ontology.{v}} {M : IncarnationModel O}
    {P : PropertyModel.{v, w} O} {T : TrinityContext O}
    {C : ChristologyContext O}
    (hProfile : WestminsterVIII7Profile O M P T C)
    (prop : P.Property)
    (hMaj : P.isDivineMajestic prop) :
    P.attributedToPerson T.son prop ∧
    ¬ P.essentialToNature C.humanNature prop ∧
    ¬ P.communicatedToHumanByUnion prop :=
  let hDiv := hProfile.majesticAreDivineEssential prop hMaj
  ⟨son_attributed_of_essential_nature_property hProfile.sharedCore prop (Or.inl hDiv),
   hProfile.sharedCore.preservesEssential.1 prop hDiv,
   hProfile.noMajesticCommunicatedToHuman prop hMaj⟩

end TheoLib.Profiles.Westminster
