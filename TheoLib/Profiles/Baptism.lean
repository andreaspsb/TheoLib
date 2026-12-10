import TheoLib.Core.Ontology

/-!
# Facts for comparing partial baptism-recipient profiles

Facts are supplied independently of each admissibility policy. They do not
identify profession with belief or decide whether every infant believes.
-/

namespace TheoLib.Profiles

universe u

/-- Facts about people used in the restricted recipient comparison.
Admissibility is supplied separately and does not mean baptism or regeneration. -/
structure BaptismContext (O : Ontology.{u}) where
  professesFaithAndObedience : O.Person → Prop
  isInfant : O.Person → Prop
  hasBelievingParent : O.Person → Prop
  believesInChrist : O.Person → Prop

end TheoLib.Profiles
