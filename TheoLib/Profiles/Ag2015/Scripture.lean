import TheoLib.Core.Scripture

/-!
# Partial AG 2015 profile of original-scripture veracity

Originality is a supplied judgment requiring documentary justification. The
scope does not classify every representation as original or certify manuscripts.
See docs/specs/inerrancia-bfm-ag/spec.md.
-/

namespace TheoLib.Profiles.Ag2015

universe u v

/-- Text models with independently supplied originality; existence is not assumed. -/
structure OriginalScriptureContext where
  Text : Type u
  scripture : Text → ScriptureModel.{v}
  isOriginal : Text → Prop

/-- The restricted original-text premise, not truthfulness of every supplied text. -/
structure OriginalScriptureVeracity (C : OriginalScriptureContext.{u, v}) : Prop where
  originalsTruthful : ∀ text, C.isOriginal text → ScriptureTruthfulness (C.scripture text)

/-- Select truthfulness only after supplying the originality judgment. -/
theorem original_scripture_truthfulness (C : OriginalScriptureContext.{u, v})
    (hProfile : OriginalScriptureVeracity C) (text : C.Text) (hOriginal : C.isOriginal text) :
    ScriptureTruthfulness (C.scripture text) :=
  hProfile.originalsTruthful text hOriginal

end TheoLib.Profiles.Ag2015
