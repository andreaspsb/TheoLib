import TheoLib.Prolegomena.Clarity
import TheoLib.Profiles.Westminster.Clarity

/-!
# Explicit bridge from partial Westminster clarity to shared minimal clarity

The bridge requires an eligible reader using ordinary means. The conditional
Westminster law alone does not supply that existence premise.
See docs/specs/clareza-compartilhada/spec.md.
-/

namespace TheoLib.Profiles.Comparison

universe u v w x

/-- Interpret Westminster's reader qualifications as the means for this adapter only. -/
def westminsterReceptionContext (C : Prolegomena.SalvationTeachingContext.{u})
    (K : Clarity.ClarityContext.{u, v, w, x} C) :
    Prolegomena.ScriptureReceptionContext.{u, v, x} C where
  Reader := K.Reader
  Situation := K.Situation
  attainable := K.attainable
  appropriateMeansAt r _ _ :=
    (K.learned r ∨ K.unlearned r) ∧ K.dueUseOrdinaryMeans r
  illuminatedAt := K.illuminatedAt
  sufficientlyUnderstandsAt := K.sufficientlyUnderstandsAt
  actuallyUnderstands := K.actuallyUnderstands

/-- Obtain minimal clarity from the supplied profile and a nonvacuous reader premise. -/
theorem shared_clarity_of_westminster (C : Prolegomena.SalvationTeachingContext.{u})
    (K : Clarity.ClarityContext.{u, v, w, x} C) (hClarity : Westminster.ScriptureClarity C K)
    (hReader : ∃ r, (K.learned r ∨ K.unlearned r) ∧ K.dueUseOrdinaryMeans r) :
    Prolegomena.ScriptureClarity C (westminsterReceptionContext C K) where
  understandingPossible t hn := by
    obtain ⟨r, hr, hm⟩ := hReader
    obtain ⟨s, ha, hi, _, hu⟩ := hClarity.understandingPossible r t hr hm hn
    exact ⟨r, s, ha, ⟨hr, hm⟩, hi, hu⟩

end TheoLib.Profiles.Comparison
