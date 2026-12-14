import TheoLib.Core

/-!
# Affirmation, interpretation and truth controls

These synthetic claims have no biblical passage or confessional attribution.
They test the formal vocabulary, not the interpretation of a biblical text.
-/

namespace TheoLib.Tests.ScriptureModels

inductive SampleClaim where
  | supported
  | unattributed

/-- Both meanings hold, but only one claim is attributed to Scripture. -/
def positive : ScriptureModel where
  Claim := SampleClaim
  meaning _ := True
  affirmed
    | .supported => True
    | .unattributed => False

theorem positive_is_truthful : ScriptureTruthfulness positive where
  sound _ _ := True.intro

/-- The positive control actually affirms a claim: its law is not merely vacuous. -/
theorem positive_has_true_affirmed_claim :
    ∃ c : positive.Claim, positive.affirmed c ∧ positive.meaning c := by
  exact ⟨.supported, True.intro,
    affirmed_claim_holds positive positive_is_truthful .supported True.intro⟩

theorem true_claim_not_affirmed :
    positive.meaning .unattributed ∧ ¬ positive.affirmed .unattributed :=
  ⟨True.intro, fun h => h⟩

/-- Claim identity is not identity of its propositional meaning. -/
theorem distinct_claims_same_meaning :
    (SampleClaim.supported : positive.Claim) ≠ SampleClaim.unattributed ∧
      positive.meaning .supported = positive.meaning .unattributed := by
  refine ⟨?_, rfl⟩
  intro h
  cases h

theorem affirmation_does_not_transfer_by_meaning :
    ¬ ∀ c d : positive.Claim, positive.meaning c = positive.meaning d →
      positive.affirmed c → positive.affirmed d := by
  intro h
  exact h .supported .unattributed rfl True.intro

/-- Change the supplied interpretation, keeping the claim domain and attribution. -/
def falseReading : ScriptureModel :=
  { positive with meaning := fun _ => False }

theorem false_reading_affirms_false :
    ∃ c : falseReading.Claim, falseReading.affirmed c ∧ ¬ falseReading.meaning c :=
  ⟨.supported, True.intro, fun h => h⟩

theorem false_reading_not_truthful : ¬ ScriptureTruthfulness falseReading := by
  intro h
  exact h.sound .supported True.intro

/-- Attribution alone does not determine whether the supplied meaning holds. -/
theorem same_affirmation_different_interpretation :
    positive.affirmed .supported ∧ falseReading.affirmed .supported ∧
      positive.meaning .supported ∧ ¬ falseReading.meaning .supported :=
  ⟨True.intro, True.intro, True.intro, fun h => h⟩

def empty : ScriptureModel where
  Claim := Empty
  meaning _ := False
  affirmed _ := False

theorem empty_is_truthful : ScriptureTruthfulness empty where
  sound c := nomatch c

theorem empty_has_no_claim : ¬ Nonempty empty.Claim := by
  intro h
  exact h.elim (fun c => nomatch c)

/-! Reject changes to the audited dependency sets. -/

/-- info: 'TheoLib.affirmed_claim_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms affirmed_claim_holds

/-- info: 'TheoLib.Tests.ScriptureModels.positive_is_truthful' does not depend on any axioms -/
#guard_msgs in
#print axioms positive_is_truthful

/-- info: 'TheoLib.Tests.ScriptureModels.positive_has_true_affirmed_claim' does not depend on any axioms -/
#guard_msgs in
#print axioms positive_has_true_affirmed_claim

/-- info: 'TheoLib.Tests.ScriptureModels.true_claim_not_affirmed' does not depend on any axioms -/
#guard_msgs in
#print axioms true_claim_not_affirmed

/-- info: 'TheoLib.Tests.ScriptureModels.distinct_claims_same_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms distinct_claims_same_meaning

/-- info: 'TheoLib.Tests.ScriptureModels.affirmation_does_not_transfer_by_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms affirmation_does_not_transfer_by_meaning

/-- info: 'TheoLib.Tests.ScriptureModels.false_reading_affirms_false' does not depend on any axioms -/
#guard_msgs in
#print axioms false_reading_affirms_false

/-- info: 'TheoLib.Tests.ScriptureModels.false_reading_not_truthful' does not depend on any axioms -/
#guard_msgs in
#print axioms false_reading_not_truthful

/-- info: 'TheoLib.Tests.ScriptureModels.same_affirmation_different_interpretation' does not depend on any axioms -/
#guard_msgs in
#print axioms same_affirmation_different_interpretation

/-- info: 'TheoLib.Tests.ScriptureModels.empty_is_truthful' does not depend on any axioms -/
#guard_msgs in
#print axioms empty_is_truthful

/-- info: 'TheoLib.Tests.ScriptureModels.empty_has_no_claim' does not depend on any axioms -/
#guard_msgs in
#print axioms empty_has_no_claim

end TheoLib.Tests.ScriptureModels

/-- error: Unknown identifier `TheoLib.Scripture.DivineTruthfulness.DivineTruthfulnessContext` -/
#guard_msgs in
#check TheoLib.Scripture.DivineTruthfulness.DivineTruthfulnessContext

/-- error: Unknown identifier `TheoLib.Scripture.DivineTruthfulness.Claim` -/
#guard_msgs in
#check TheoLib.Scripture.DivineTruthfulness.Claim

/-- error: Unknown identifier `TheoLib.Scripture.DivineTruthfulness.scripture` -/
#guard_msgs in
#check TheoLib.Scripture.DivineTruthfulness.scripture

/-- error: Unknown identifier `TheoLib.Scripture.DivineTruthfulness.BiblicalDivineTruthfulness` -/
#guard_msgs in
#check TheoLib.Scripture.DivineTruthfulness.BiblicalDivineTruthfulness

/-- error: Unknown identifier `TheoLib.Scripture.DivineTruthfulness.biblical_divine_truthfulness_holds` -/
#guard_msgs in
#check TheoLib.Scripture.DivineTruthfulness.biblical_divine_truthfulness_holds

/-- error: Unknown identifier `TheoLib.Prolegomena.DivineAffirmationRepresentation` -/
#guard_msgs in
#check TheoLib.Prolegomena.DivineAffirmationRepresentation

/-- error: Unknown identifier `TheoLib.Prolegomena.divinely_affirmed_content_holds_of_biblical_premise` -/
#guard_msgs in
#check TheoLib.Prolegomena.divinely_affirmed_content_holds_of_biblical_premise

/-- error: Unknown identifier `TheoLib.Prolegomena.divine_truthfulness_of_biblical_premise` -/
#guard_msgs in
#check TheoLib.Prolegomena.divine_truthfulness_of_biblical_premise

/-- error: Unknown identifier `TheoLib.Scripture.Inspiration.ScripturalAuthorshipContext` -/
#guard_msgs in
#check TheoLib.Scripture.Inspiration.ScripturalAuthorshipContext

/-- error: Unknown identifier `TheoLib.Scripture.Inspiration.Claim` -/
#guard_msgs in
#check TheoLib.Scripture.Inspiration.Claim

/-- error: Unknown identifier `TheoLib.Scripture.Inspiration.scripture` -/
#guard_msgs in
#check TheoLib.Scripture.Inspiration.scripture

/-- error: Unknown identifier `TheoLib.Scripture.Inspiration.BiblicalScriptureInspiration` -/
#guard_msgs in
#check TheoLib.Scripture.Inspiration.BiblicalScriptureInspiration

/-- error: Unknown identifier `TheoLib.Scripture.Inspiration.InspiredHumanMediation` -/
#guard_msgs in
#check TheoLib.Scripture.Inspiration.InspiredHumanMediation

/-- error: Unknown identifier `TheoLib.Scripture.Inspiration.biblical_scripture_inspiration_holds` -/
#guard_msgs in
#check TheoLib.Scripture.Inspiration.biblical_scripture_inspiration_holds

/-- error: Unknown identifier `TheoLib.Prolegomena.ScripturalAuthorshipRepresentation` -/
#guard_msgs in
#check TheoLib.Prolegomena.ScripturalAuthorshipRepresentation

/-- error: Unknown identifier `TheoLib.Prolegomena.human_mediation_of_scriptural_claim` -/
#guard_msgs in
#check TheoLib.Prolegomena.human_mediation_of_scriptural_claim

/-- error: Unknown identifier `TheoLib.Prolegomena.scriptural_claim_is_divine_of_biblical_inspiration` -/
#guard_msgs in
#check TheoLib.Prolegomena.scriptural_claim_is_divine_of_biblical_inspiration

/-- error: Unknown identifier `TheoLib.Prolegomena.scriptural_affirmations_are_divine_of_biblical_inspiration` -/
#guard_msgs in
#check TheoLib.Prolegomena.scriptural_affirmations_are_divine_of_biblical_inspiration
