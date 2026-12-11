import TheoLib.Profiles.Canon

/-!
# Partial interpretation of Westminster I.3, OPC publication

Reading is bounded by the supplied ordinary-human permission. The converse is
not supplied; neither permission nor prohibition follows from documentary silence.
See docs/specs/canon-usos-comparados/spec.md.
-/

namespace TheoLib.Profiles.Westminster

universe u

/-- Supplied exclusions and a necessary reading bound, not a complete canon doctrine. -/
structure TextualUse (TextUnit : Type u)
    (apocryphal : TextUnit → Prop) (S : Canon.TextualStatus TextUnit)
    (ordinaryHumanReadingPermitted : TextUnit → Prop) : Prop where
  noncanonical : ∀ t, apocryphal t → ¬ S.recognizedCanonical t
  noDoctrinalAuthority : ∀ t, apocryphal t → ¬ S.doctrinalAuthority t
  readingBound : ∀ t, apocryphal t → S.edifyingReadingPermitted t →
    ordinaryHumanReadingPermitted t

/-- Apply the supplied classification and the two documentary exclusions. -/
theorem noncanonical_and_without_doctrinal_authority (TextUnit : Type u)
    (apocryphal : TextUnit → Prop) (S : Canon.TextualStatus TextUnit)
    (ordinaryHumanReadingPermitted : TextUnit → Prop)
    (hProfile : TextualUse TextUnit apocryphal S ordinaryHumanReadingPermitted)
    (t : TextUnit) (hApocryphal : apocryphal t) :
    ¬ S.recognizedCanonical t ∧ ¬ S.doctrinalAuthority t :=
  ⟨hProfile.noncanonical t hApocryphal, hProfile.noDoctrinalAuthority t hApocryphal⟩

/-- Reading permission requires the supplied ordinary-human permission, not conversely. -/
theorem reading_requires_ordinary_permission (TextUnit : Type u)
    (apocryphal : TextUnit → Prop) (S : Canon.TextualStatus TextUnit)
    (ordinaryHumanReadingPermitted : TextUnit → Prop)
    (hProfile : TextualUse TextUnit apocryphal S ordinaryHumanReadingPermitted)
    (t : TextUnit) (hApocryphal : apocryphal t)
    (hReading : S.edifyingReadingPermitted t) : ordinaryHumanReadingPermitted t :=
  hProfile.readingBound t hApocryphal hReading

/-- Refute reading permission only with an explicit negative ordinary-use premise. -/
theorem reading_not_permitted_of_no_ordinary_permission (TextUnit : Type u)
    (apocryphal : TextUnit → Prop) (S : Canon.TextualStatus TextUnit)
    (ordinaryHumanReadingPermitted : TextUnit → Prop)
    (hProfile : TextualUse TextUnit apocryphal S ordinaryHumanReadingPermitted)
    (t : TextUnit) (hApocryphal : apocryphal t)
    (hNoOrdinary : ¬ ordinaryHumanReadingPermitted t) : ¬ S.edifyingReadingPermitted t :=
  fun hReading => hNoOrdinary (hProfile.readingBound t hApocryphal hReading)

end TheoLib.Profiles.Westminster
