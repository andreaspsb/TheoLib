import TheoLib.Core.Scripture

/-!
# Conditional transport between interpreted scriptural representations

Correspondence, coverage and semantic transport are supplied separately.
These premises do not certify textual authenticity or fidelity of interpretation.
See docs/specs/inerrancia-bfm-ag/spec.md.
-/

namespace TheoLib.Prolegomena

universe u v

/-- Transport one affirmed claim; this does not establish global coverage. -/
theorem represented_scriptural_claim_holds (S : ScriptureModel.{u}) (T : ScriptureModel.{v})
    (corresponds : T.Claim → S.Claim → Prop) (hSource : ScriptureTruthfulness S)
    (hMeaning : ∀ t s, T.affirmed t → S.affirmed s → corresponds t s →
      S.meaning s → T.meaning t)
    (t : T.Claim) (s : S.Claim) (ht : T.affirmed t) (hs : S.affirmed s)
    (hLink : corresponds t s) : T.meaning t :=
  hMeaning t s ht hs hLink (hSource.sound s hs)

/-- Obtain destination truthfulness with coverage and the sufficient semantic direction. -/
theorem scripture_truthfulness_of_representation (S : ScriptureModel.{u})
    (T : ScriptureModel.{v}) (corresponds : T.Claim → S.Claim → Prop)
    (hSource : ScriptureTruthfulness S)
    (hCoverage : ∀ t, T.affirmed t → ∃ s, S.affirmed s ∧ corresponds t s)
    (hMeaning : ∀ t s, T.affirmed t → S.affirmed s → corresponds t s →
      S.meaning s → T.meaning t) : ScriptureTruthfulness T where
  sound t ht := by
    obtain ⟨s, hs, hLink⟩ := hCoverage t ht
    exact represented_scriptural_claim_holds S T corresponds hSource hMeaning t s ht hs hLink

end TheoLib.Prolegomena
