import TheoLib.Core.Ontology

/-!
# Named theological contexts

Designators are data. Their distinction, nature attributions and exhaustivity
are separate premises; the vocabulary does not establish full doctrines.
-/

namespace TheoLib

universe u

/-- Named persons and a designated nature, without theological laws. -/
structure TrinityContext (O : Ontology.{u}) where
  father : O.Person
  son : O.Person
  spirit : O.Person
  divineNature : O.Nature

namespace TrinityContext

variable {O : Ontology.{u}}

/-- Pairwise distinction of the three designated persons. -/
def Distinct (C : TrinityContext O) : Prop :=
  C.father ≠ C.son ∧ C.father ≠ C.spirit ∧ C.son ≠ C.spirit

/-- The designated nature is divine and attributed to all three persons.
This does not assert uniqueness of divine nature or a complete account of God. -/
def ShareDivineNature (C : TrinityContext O) : Prop :=
  O.isDivineNature C.divineNature ∧ O.hasNature C.father C.divineNature ∧
    O.hasNature C.son C.divineNature ∧ O.hasNature C.spirit C.divineNature

/-- Every divine person is one of the designators; existence is a separate matter. -/
def Exhaustive (C : TrinityContext O) : Prop :=
  ∀ p, O.IsDivinePerson p → p = C.father ∨ p = C.son ∨ p = C.spirit

/-- Shared attribution supplies the reverse implication missing from exhaustivity. -/
theorem divine_person_iff_named (C : TrinityContext O)
    (hShared : C.ShareDivineNature) (hExhaustive : C.Exhaustive) (p : O.Person) :
    O.IsDivinePerson p ↔ p = C.father ∨ p = C.son ∨ p = C.spirit := by
  constructor
  · exact hExhaustive p
  · intro hp
    cases hp with
    | inl heq =>
      cases heq
      exact ⟨C.divineNature, hShared.2.1, hShared.1⟩
    | inr hp =>
      cases hp with
      | inl heq =>
        cases heq
        exact ⟨C.divineNature, hShared.2.2.1, hShared.1⟩
      | inr heq =>
        cases heq
        exact ⟨C.divineNature, hShared.2.2.2, hShared.1⟩

/-- Three distinct witnesses exhaust the divine-person predicate.
This counts that predicate's extension, not every person in the ontology. -/
theorem exactly_three_divine_persons (C : TrinityContext O) (hDistinct : C.Distinct)
    (hShared : C.ShareDivineNature) (hExhaustive : C.Exhaustive) :
    ∃ a b c : O.Person, (a ≠ b ∧ a ≠ c ∧ b ≠ c) ∧
      ∀ p, O.IsDivinePerson p ↔ p = a ∨ p = b ∨ p = c :=
  ⟨C.father, C.son, C.spirit, hDistinct, C.divine_person_iff_named hShared hExhaustive⟩

end TrinityContext

/-- A designated person and two designated natures, without laws or identifications. -/
structure ChristologyContext (O : Ontology.{u}) where
  christ : O.Person
  divineNature : O.Nature
  humanNature : O.Nature

namespace ChristologyContext

variable {O : Ontology.{u}}

/-- Classification and attribution of both designated natures to the same person.
Nature distinction and a complete account of humanity require further premises. -/
def HasDivineAndHumanNatures (C : ChristologyContext O) : Prop :=
  O.isDivineNature C.divineNature ∧ O.isHumanNature C.humanNature ∧
    O.hasNature C.christ C.divineNature ∧ O.hasNature C.christ C.humanNature

/-- Transfer human-nature attribution using an explicit identification of Christ and Son. -/
theorem son_has_human_nature (C : ChristologyContext O) (T : TrinityContext O)
    (hNatures : C.HasDivineAndHumanNatures) (hIdentity : C.christ = T.son) :
    O.HasHumanNature T.son :=
  hIdentity ▸ (show O.HasHumanNature C.christ from
    ⟨C.humanNature, hNatures.2.2.2, hNatures.2.1⟩)

end ChristologyContext

end TheoLib
