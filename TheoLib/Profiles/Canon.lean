/-!
# Vocabulary for documentary recognition and textual uses

Canonical recognition, scriptural doctrinal authority and permission for edifying
reading are supplied independently. No catalogue or default relation is asserted.
See docs/specs/canon-usos-comparados/spec.md.
-/

namespace TheoLib.Profiles.Canon

universe u

/-- Judgments about identified textual units, not automatic textual or historical facts. -/
structure TextualStatus (TextUnit : Type u) where
  recognizedCanonical : TextUnit → Prop
  doctrinalAuthority : TextUnit → Prop
  edifyingReadingPermitted : TextUnit → Prop

end TheoLib.Profiles.Canon
