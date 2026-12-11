import TheoLib.Prolegomena.Sufficiency

/-!
# Shared minimal clarity of Scripture for salvation

Possibility is a witnessed attainable reception situation with appropriate means,
illumination and sufficient understanding. The law supplies a reader per necessary
content, not current acquisition or a promise for every candidate reader.
See docs/specs/clareza-compartilhada/spec.md.
-/

namespace TheoLib.Prolegomena

universe u v w

/-- Documentary judgments for a selected teaching domain, not automatic human facts. -/
structure ScriptureReceptionContext (C : SalvationTeachingContext.{u}) where
  Reader : Type v
  Situation : Type w
  attainable : Reader → Situation → Prop
  appropriateMeansAt : Reader → C.Teaching → Situation → Prop
  illuminatedAt : Reader → Situation → Prop
  sufficientlyUnderstandsAt : Reader → C.Teaching → Situation → Prop
  actuallyUnderstands : Reader → C.Teaching → Prop

/-- Possible sufficient reception, separate from actual understanding. -/
def CanReceiveSufficientUnderstanding {C : SalvationTeachingContext.{u}}
    (K : ScriptureReceptionContext.{u, v, w} C) (r : K.Reader) (t : C.Teaching) : Prop :=
  ∃ s, K.attainable r s ∧ K.appropriateMeansAt r t s ∧
    K.illuminatedAt r s ∧ K.sufficientlyUnderstandsAt r t s

/-- An explicit minimal-clarity premise; witnesses may vary with the content. -/
structure ScriptureClarity (C : SalvationTeachingContext.{u})
    (K : ScriptureReceptionContext.{u, v, w} C) : Prop where
  understandingPossible : ∀ t, C.necessaryForSalvation t →
    ∃ r, CanReceiveSufficientUnderstanding K r t

/-- Apply supplied minimal clarity to a supplied necessity judgment. -/
theorem possible_understanding_of_necessary (C : SalvationTeachingContext.{u})
    (K : ScriptureReceptionContext.{u, v, w} C) (hClarity : ScriptureClarity C K)
    (t : C.Teaching) (hNecessary : C.necessaryForSalvation t) :
    ∃ r, CanReceiveSufficientUnderstanding K r t :=
  hClarity.understandingPossible t hNecessary

/-- Expose the possible reader, situation and four conditions, not current acquisition. -/
theorem reception_witness_of_necessary (C : SalvationTeachingContext.{u})
    (K : ScriptureReceptionContext.{u, v, w} C) (hClarity : ScriptureClarity C K)
    (t : C.Teaching) (hNecessary : C.necessaryForSalvation t) :
    ∃ r s, K.attainable r s ∧ K.appropriateMeansAt r t s ∧
      K.illuminatedAt r s ∧ K.sufficientlyUnderstandsAt r t s :=
  hClarity.understandingPossible t hNecessary

end TheoLib.Prolegomena
