import TheoLib.Profiles.Salvation

/-!
# Conditional possibilities of sufficient understanding

The model supplies readers, textual expositions and attainable learning
situations. Possibility is a witnessed situation, not current acquisition.
See docs/perfis/escritura/contrato-clareza-westminster.md.
-/

namespace TheoLib.Profiles.Clarity

open Salvation

universe u v w x

/-- Documentary judgments about a selected content and reader domain.
No classification, means, illumination or acquisition is provided globally. -/
structure ClarityContext (C : SalvationTeachingContext.{u}) where
  Reader : Type v
  Passage : Type w
  Situation : Type x
  learned : Reader → Prop
  unlearned : Reader → Prop
  dueUseOrdinaryMeans : Reader → Prop
  clearlyPresents : Passage → C.Teaching → Prop
  passageAt : Situation → Passage
  attainable : Reader → Situation → Prop
  illuminatedAt : Reader → Situation → Prop
  sufficientlyUnderstandsAt : Reader → C.Teaching → Situation → Prop
  actuallyUnderstands : Reader → C.Teaching → Prop

/-- A supplied attainable situation with illumination, pertinent clear exposition
and adequate understanding. This does not assert current illumination or acquisition. -/
def CanAttainSufficientUnderstanding {C : SalvationTeachingContext.{u}}
    (K : ClarityContext.{u, v, w, x} C) (r : K.Reader) (t : C.Teaching) : Prop :=
  ∃ s, K.attainable r s ∧ K.illuminatedAt r s ∧
    K.clearlyPresents (K.passageAt s) t ∧ K.sufficientlyUnderstandsAt r t s

end TheoLib.Profiles.Clarity
