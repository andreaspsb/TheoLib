import TheoLib.Profiles.Baptism

/-!
# Partial Westminster baptism-recipient profile

The two sufficient conditions interpret WCF XXVIII.4, OPC edition, only for the
restricted recipient criterion. They do not characterize every possible recipient.
See docs/perfis/batismo/perfis-confessionais.md and docs/perfis/batismo/perfis-confessionais-resultados.md.
-/

namespace TheoLib.Profiles.Westminster

universe u

variable {O : Ontology.{u}}

/-- Explicit premises for two positive recipient conditions, not a global profile. -/
structure BaptismRecipients (C : BaptismContext O) (admissible : O.Person → Prop) : Prop where
  professors : ∀ p, C.professesFaithAndObedience p → admissible p
  infantsOfBelievers : ∀ p, C.isInfant p → C.hasBelievingParent p → admissible p

/-- Apply the profession condition supplied by the partial profile. -/
theorem admissible_of_profession (C : BaptismContext O) (admissible : O.Person → Prop)
    (hProfile : BaptismRecipients C admissible) (p : O.Person)
    (hProfession : C.professesFaithAndObedience p) : admissible p :=
  hProfile.professors p hProfession

/-- Apply the infant-and-parent condition without adding personal belief as a premise. -/
theorem admissible_of_infant_and_believing_parent
    (C : BaptismContext O) (admissible : O.Person → Prop)
    (hProfile : BaptismRecipients C admissible) (p : O.Person)
    (hInfant : C.isInfant p) (hParent : C.hasBelievingParent p) : admissible p :=
  hProfile.infantsOfBelievers p hInfant hParent

end TheoLib.Profiles.Westminster
