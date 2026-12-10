import TheoLib.Profiles.Westminster.Baptism
import TheoLib.Profiles.Bfm2000.Baptism

/-! Compare two supplied policies over the same facts, without merging their laws. -/

namespace TheoLib.Profiles.Comparison

universe u

variable {O : Ontology.{u}}

/-- The policies disagree for the supplied infant/parent/nonbelief case.
Nonbelief is a local hypothesis, not a universal assertion about infants. -/
theorem admissibility_differs (C : BaptismContext O)
    (admissibleW admissibleB : O.Person → Prop)
    (hWestminster : Westminster.BaptismRecipients C admissibleW)
    (hBfm : Bfm2000.BaptismRecipients C admissibleB) (p : O.Person)
    (hInfant : C.isInfant p) (hParent : C.hasBelievingParent p)
    (hNotBelieving : ¬ C.believesInChrist p) :
    admissibleW p ∧ ¬ admissibleB p :=
  ⟨Westminster.admissible_of_infant_and_believing_parent
      C admissibleW hWestminster p hInfant hParent,
    Bfm2000.not_admissible_of_not_believing C admissibleB hBfm p hNotBelieving⟩

end TheoLib.Profiles.Comparison
