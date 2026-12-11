import TheoLib.Profiles.Baptism

/-!
# Partial BFM 2000 baptism-recipient profile

The necessary belief condition interprets BFM VII, SBC publication, in the
restricted recipient criterion. Its converse is not asserted by this record.
See docs/perfis/batismo/perfis-confessionais.md and docs/perfis/batismo/perfis-confessionais-resultados.md.
-/

namespace TheoLib.Profiles.Bfm2000

universe u

variable {O : Ontology.{u}}

/-- An explicitly supplied necessary condition, not a complete Baptist doctrine. -/
structure BaptismRecipients (C : BaptismContext O) (admissible : O.Person → Prop) : Prop where
  requiresBelief : ∀ p, admissible p → C.believesInChrist p

/-- Refute admissibility from an explicit proof of absence of belief. -/
theorem not_admissible_of_not_believing
    (C : BaptismContext O) (admissible : O.Person → Prop)
    (hProfile : BaptismRecipients C admissible) (p : O.Person)
    (hNotBelieving : ¬ C.believesInChrist p) : ¬ admissible p := by
  intro hp
  exact hNotBelieving (hProfile.requiresBelief p hp)

end TheoLib.Profiles.Bfm2000
