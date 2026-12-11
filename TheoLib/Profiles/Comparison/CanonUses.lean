import TheoLib.Profiles.Westminster.Canon
import TheoLib.Profiles.Anglican.Canon

/-! Compare documentary exclusions and reading without inventing a necessary disagreement.
Both classifications of the same identified unit must be supplied independently.
See docs/specs/canon-usos-comparados/spec.md. -/

namespace TheoLib.Profiles.Comparison

universe u

/-- Obtain common exclusions and Anglican permission, leaving Westminster reading open. -/
theorem exclusions_and_anglican_reading (TextUnit : Type u)
    (apocryphal otherBooks : TextUnit → Prop) (W A : Canon.TextualStatus TextUnit)
    (ordinaryHumanReadingPermitted : TextUnit → Prop)
    (hWestminster : Westminster.TextualUse TextUnit apocryphal W ordinaryHumanReadingPermitted)
    (hAnglican : Anglican.TextualUse TextUnit otherBooks A)
    (t : TextUnit) (hApocryphal : apocryphal t) (hOther : otherBooks t) :
    (¬ W.recognizedCanonical t ∧ ¬ W.doctrinalAuthority t) ∧
    (¬ A.recognizedCanonical t ∧ ¬ A.doctrinalAuthority t ∧ A.edifyingReadingPermitted t) :=
  ⟨Westminster.noncanonical_and_without_doctrinal_authority TextUnit apocryphal W
      ordinaryHumanReadingPermitted hWestminster t hApocryphal,
    Anglican.other_book_status TextUnit otherBooks A hAnglican t hOther⟩

end TheoLib.Profiles.Comparison
