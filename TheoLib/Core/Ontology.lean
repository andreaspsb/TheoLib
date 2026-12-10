/-!
# Explicit ontology vocabulary

Each model supplies its own people, natures and relations. This vocabulary
imposes no existence, cardinality, disjointness or theological laws.
-/

namespace TheoLib

universe u

/-- Data for reasoning about people and natures within a supplied model. -/
structure Ontology where
  Person : Type u
  Nature : Type u
  hasNature : Person → Nature → Prop
  isDivineNature : Nature → Prop
  isHumanNature : Nature → Prop

namespace Ontology

/-- A person is related to a nature classified as divine in this model.
This predicate alone does not express a complete doctrine of divinity. -/
def IsDivinePerson (O : Ontology) (p : O.Person) : Prop :=
  ∃ n : O.Nature, O.hasNature p n ∧ O.isDivineNature n

/-- A person is related to a nature classified as human in this model.
This predicate alone makes no claim about sin or completeness of humanity. -/
def HasHumanNature (O : Ontology) (p : O.Person) : Prop :=
  ∃ n : O.Nature, O.hasNature p n ∧ O.isHumanNature n

end Ontology

end TheoLib
