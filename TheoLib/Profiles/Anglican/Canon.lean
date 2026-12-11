import TheoLib.Profiles.Canon

/-! Partial interpretation of Article VI, Church of England BCP publication.
The identified other books may be read for edification without canonical recognition
or scriptural doctrinal authority. See docs/specs/canon-usos-comparados/spec.md. -/

namespace TheoLib.Profiles.Anglican

universe u

/-- Explicit documentary premises, not an exhaustive classification of all texts. -/
structure TextualUse (TextUnit : Type u)
    (otherBooks : TextUnit → Prop) (S : Canon.TextualStatus TextUnit) : Prop where
  noncanonical : ∀ t, otherBooks t → ¬ S.recognizedCanonical t
  noDoctrinalAuthority : ∀ t, otherBooks t → ¬ S.doctrinalAuthority t
  edifyingReading : ∀ t, otherBooks t → S.edifyingReadingPermitted t

/-- Apply both exclusions and the permission for the supplied other-book classification. -/
theorem other_book_status (TextUnit : Type u) (otherBooks : TextUnit → Prop)
    (S : Canon.TextualStatus TextUnit) (hProfile : TextualUse TextUnit otherBooks S)
    (t : TextUnit) (hOther : otherBooks t) :
    ¬ S.recognizedCanonical t ∧ ¬ S.doctrinalAuthority t ∧ S.edifyingReadingPermitted t :=
  ⟨hProfile.noncanonical t hOther, hProfile.noDoctrinalAuthority t hOther,
    hProfile.edifyingReading t hOther⟩

end TheoLib.Profiles.Anglican
