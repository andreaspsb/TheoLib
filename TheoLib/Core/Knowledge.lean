import TheoLib.Core.Ontology

/-!
# Interpreted knowledge vocabulary

The relation records knowledge attributed to a person according to a supplied
nature. Data alone impose neither coverage nor correctness of that relation.
-/

namespace TheoLib

universe u v

/-- Supplied contents, meanings and knowledge, indexed by person and nature. -/
structure KnowledgeModel (O : Ontology.{u}) where
  Content : Type v
  meaning : Content → Prop
  knows : O.Person → O.Nature → Content → Prop

end TheoLib
