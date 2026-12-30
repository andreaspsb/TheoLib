import TheoLib.Christology.Incarnation

/-!
# Neutral predication vocabulary over `IncarnationConfession`

Separates essential properties of each nature from majestic properties
communicated to the human nature by the personal union, capturing the shared
preservation of essential properties and *genus idiomaticum* without deciding
between the Lutheran and Reformed profiles.
-/

set_option autoImplicit false

namespace TheoLib.Profiles

open TheoLib
open TheoLib.Christology

universe v w

/-- Properties indexed independently of `Ontology`, keeping essential
properties distinct from properties communicated to the human nature by the
personal union. -/
structure PropertyModel (O : Ontology.{v}) where
  Property : Type w
  essentialToNature : O.Nature → Property → Prop
  attributedToPerson : O.Person → Property → Prop
  communicatedToHumanByUnion : Property → Prop
  /-- Selected divine prerogatives at issue in Epitome VIII, e.g. presence by union.
  Excludes essential conversion and the timing of exercise. -/
  isDivineMajestic : Property → Prop

/-- Neither nature's essential properties become essential properties of the
other nature (rejecting Eutychian confusion). -/
def PreservesEssentialProperties (O : Ontology.{v}) (P : PropertyModel.{v, w} O)
    (C : ChristologyContext O) : Prop :=
  (∀ prop, P.essentialToNature C.divineNature prop → ¬ P.essentialToNature C.humanNature prop) ∧
  (∀ prop, P.essentialToNature C.humanNature prop → ¬ P.essentialToNature C.divineNature prop)

/-- Essential properties of either nature are predicated of the one person
`C.christ` (*genus idiomaticum*). -/
def GenusIdiomaticum (O : Ontology.{v}) (P : PropertyModel.{v, w} O)
    (C : ChristologyContext O) : Prop :=
  (∀ prop, P.essentialToNature C.divineNature prop → P.attributedToPerson C.christ prop) ∧
  (∀ prop, P.essentialToNature C.humanNature prop → P.attributedToPerson C.christ prop)

/-- Convergent predication core shared by the Formula of Concord (Epitome VIII
§§1–3) and Westminster Confession (VIII.2, VIII.7) over `IncarnationConfession`. -/
structure SharedPredicationCore (O : Ontology.{v}) (M : IncarnationModel O)
    (P : PropertyModel.{v, w} O) (T : TrinityContext O)
    (C : ChristologyContext O) : Prop where
  incarnation : IncarnationConfession O M T C
  preservesEssential : PreservesEssentialProperties O P C
  genusIdiomaticum : GenusIdiomaticum O P C

/-- Any essential property of either nature is predicated of `T.son` via
*genus idiomaticum* and the explicit personal identification `C.christ = T.son`. -/
theorem son_attributed_of_essential_nature_property
    {O : Ontology.{v}} {M : IncarnationModel O}
    {P : PropertyModel.{v, w} O} {T : TrinityContext O}
    {C : ChristologyContext O}
    (hCore : SharedPredicationCore O M P T C)
    (prop : P.Property)
    (hEss : P.essentialToNature C.divineNature prop ∨
      P.essentialToNature C.humanNature prop) :
    P.attributedToPerson T.son prop :=
  hCore.incarnation.samePersonAsSon ▸
    match hEss with
    | Or.inl hDiv => hCore.genusIdiomaticum.1 prop hDiv
    | Or.inr hHum => hCore.genusIdiomaticum.2 prop hHum

/-- No property can simultaneously be an essential property of both designated
natures under `SharedPredicationCore`. -/
theorem essential_properties_not_confused
    {O : Ontology.{v}} {M : IncarnationModel O}
    {P : PropertyModel.{v, w} O} {T : TrinityContext O}
    {C : ChristologyContext O}
    (hCore : SharedPredicationCore O M P T C)
    (prop : P.Property) :
    ¬ (P.essentialToNature C.divineNature prop ∧
       P.essentialToNature C.humanNature prop) :=
  fun h => hCore.preservesEssential.1 prop h.1 h.2

end TheoLib.Profiles
