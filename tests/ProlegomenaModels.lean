import TheoLib.Prolegomena

/-!
# Prolegomena pilot controls

All models are artificial. True and False describe their supplied meanings and
attributions; they are not placeholders for biblical or confessional doctrines.
-/

open TheoLib.Prolegomena

namespace TheoLib.Tests.ProlegomenaModels

def positive : ScriptureModel where
  Claim := Unit
  meaning _ := True
  affirmed _ := True

def positiveDivine : DivineAffirmationModel positive where
  affirms _ := True

theorem positive_authorship : ScripturalAffirmationsAreDivine positive positiveDivine where
  toDivine _ _ := True.intro

theorem positive_divine_truthfulness : DivineTruthfulness positive positiveDivine where
  sound _ _ := True.intro

theorem positive_scripture_truthfulness : ScriptureTruthfulness positive :=
  scripture_truthfulness_of_divine_affirmations
    positive positiveDivine positive_authorship positive_divine_truthfulness

/-- The positive application is inhabited and actually attributes an affirmation. -/
theorem positive_application :
    ∃ c : positive.Claim, positive.affirmed c ∧ positive.meaning c :=
  ⟨(), True.intro, scriptural_claim_holds
    positive positiveDivine positive_authorship positive_divine_truthfulness () True.intro⟩

def falseScripture : ScriptureModel where
  Claim := Unit
  meaning _ := False
  affirmed _ := True

def falseDivine : DivineAffirmationModel falseScripture where
  affirms _ := True

theorem authorship_alone_insufficient :
    ScripturalAffirmationsAreDivine falseScripture falseDivine ∧
      ¬ DivineTruthfulness falseScripture falseDivine ∧
      ¬ ScriptureTruthfulness falseScripture := by
  refine ⟨⟨fun _ _ => True.intro⟩, ?_, ?_⟩
  · intro h
    exact h.sound () True.intro
  · intro h
    exact h.sound () True.intro

def silentDivine : DivineAffirmationModel falseScripture where
  affirms _ := False

theorem divine_truthfulness_alone_insufficient :
    DivineTruthfulness falseScripture silentDivine ∧
      ¬ ScripturalAffirmationsAreDivine falseScripture silentDivine ∧
      ¬ ScriptureTruthfulness falseScripture := by
  refine ⟨⟨fun _ h => h⟩, ?_, ?_⟩
  · intro h
    exact h.toDivine () True.intro
  · intro h
    exact h.sound () True.intro

def unaffirmed : ScriptureModel where
  Claim := Unit
  meaning _ := False
  affirmed _ := False

def unaffirmedDivine : DivineAffirmationModel unaffirmed where
  affirms _ := False

/-- Even with both laws, an unendorsed interpretation need not hold. -/
theorem unaffirmed_false_interpretation_allowed :
    ScripturalAffirmationsAreDivine unaffirmed unaffirmedDivine ∧
      DivineTruthfulness unaffirmed unaffirmedDivine ∧
      ¬ unaffirmed.affirmed () ∧ ¬ unaffirmed.meaning () :=
  ⟨⟨fun _ h => h⟩, ⟨fun _ h => h⟩, (fun h => h), (fun h => h)⟩

inductive SpeechClaim where
  | report
  | content

/-- A report of an utterance holds; endorsement of its content does not. -/
def quotation : ScriptureModel where
  Claim := SpeechClaim
  meaning
    | .report => True
    | .content => False
  affirmed
    | .report => True
    | .content => False

def quotationDivine : DivineAffirmationModel quotation where
  affirms := quotation.affirmed

theorem quotation_is_not_endorsement :
    ScripturalAffirmationsAreDivine quotation quotationDivine ∧
      DivineTruthfulness quotation quotationDivine ∧
      quotation.affirmed .report ∧ quotation.meaning .report ∧
      ¬ quotation.affirmed .content ∧ ¬ quotationDivine.affirms .content ∧
      ¬ quotation.meaning .content := by
  have hA : ScripturalAffirmationsAreDivine quotation quotationDivine := ⟨fun _ h => h⟩
  have hB : DivineTruthfulness quotation quotationDivine := ⟨fun _ h => h⟩
  exact ⟨hA, hB, True.intro,
    scriptural_claim_holds quotation quotationDivine hA hB .report True.intro,
    (fun h => h), (fun h => h), (fun h => h)⟩

inductive Polarity where
  | positive
  | negative

def opposites (p : Prop) : ScriptureModel where
  Claim := Polarity
  meaning
    | .positive => p
    | .negative => ¬ p
  affirmed
    | .positive => p
    | .negative => False

def oppositesDivine (p : Prop) : DivineAffirmationModel (opposites p) where
  affirms := (opposites p).affirmed

/-- The incompatibility proof is supplied explicitly for p and its negation. -/
theorem opposite_claims_not_both_affirmed (p : Prop) :
    ¬ ((opposites p).affirmed .positive ∧ (opposites p).affirmed .negative) := by
  have hA : ScripturalAffirmationsAreDivine (opposites p) (oppositesDivine p) :=
    ⟨fun _ h => h⟩
  have hB : DivineTruthfulness (opposites p) (oppositesDivine p) := by
    constructor
    intro c hc
    cases c with
    | positive => exact hc
    | negative => exact False.elim hc
  exact incompatible_scriptural_claims_not_both_affirmed
    (opposites p) (oppositesDivine p) hA hB .positive .negative (fun hp hn => hn hp)

/-! Audit ordinary hypotheses through the signatures, and global dependencies here. -/

/-- info: 'TheoLib.Prolegomena.scripture_truthfulness_of_divine_affirmations' does not depend on any axioms -/
#guard_msgs in
#print axioms scripture_truthfulness_of_divine_affirmations

/-- info: 'TheoLib.Prolegomena.scriptural_claim_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms scriptural_claim_holds

/-- info: 'TheoLib.Prolegomena.incompatible_scriptural_claims_not_both_affirmed' does not depend on any axioms -/
#guard_msgs in
#print axioms incompatible_scriptural_claims_not_both_affirmed

/-- info: 'TheoLib.Tests.ProlegomenaModels.positive_authorship' does not depend on any axioms -/
#guard_msgs in
#print axioms positive_authorship

/-- info: 'TheoLib.Tests.ProlegomenaModels.positive_divine_truthfulness' does not depend on any axioms -/
#guard_msgs in
#print axioms positive_divine_truthfulness

/-- info: 'TheoLib.Tests.ProlegomenaModels.positive_scripture_truthfulness' does not depend on any axioms -/
#guard_msgs in
#print axioms positive_scripture_truthfulness

/-- info: 'TheoLib.Tests.ProlegomenaModels.positive_application' does not depend on any axioms -/
#guard_msgs in
#print axioms positive_application

/-- info: 'TheoLib.Tests.ProlegomenaModels.authorship_alone_insufficient' does not depend on any axioms -/
#guard_msgs in
#print axioms authorship_alone_insufficient

/-- info: 'TheoLib.Tests.ProlegomenaModels.divine_truthfulness_alone_insufficient' does not depend on any axioms -/
#guard_msgs in
#print axioms divine_truthfulness_alone_insufficient

/-- info: 'TheoLib.Tests.ProlegomenaModels.unaffirmed_false_interpretation_allowed' does not depend on any axioms -/
#guard_msgs in
#print axioms unaffirmed_false_interpretation_allowed

/-- info: 'TheoLib.Tests.ProlegomenaModels.quotation_is_not_endorsement' does not depend on any axioms -/
#guard_msgs in
#print axioms quotation_is_not_endorsement

/-- info: 'TheoLib.Tests.ProlegomenaModels.opposite_claims_not_both_affirmed' does not depend on any axioms -/
#guard_msgs in
#print axioms opposite_claims_not_both_affirmed

end TheoLib.Tests.ProlegomenaModels

/-- error: Unknown identifier `TheoLib.Profiles.Salvation.SalvationTeachingContext` -/
#guard_msgs in
#check TheoLib.Profiles.Salvation.SalvationTeachingContext

/-- error: Unknown identifier `TheoLib.Profiles.Clarity.ClarityContext` -/
#guard_msgs in
#check TheoLib.Profiles.Clarity.ClarityContext

/-- error: Unknown identifier `TheoLib.Examples.Ephesians425.CommunitySpeechContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians425.CommunitySpeechContext

/-- error: Unknown identifier `TheoLib.Profiles.Canon.TextualStatus` -/
#guard_msgs in
#check TheoLib.Profiles.Canon.TextualStatus

/-- error: Unknown identifier `TheoLib.Profiles.Westminster.TextualUse` -/
#guard_msgs in
#check TheoLib.Profiles.Westminster.TextualUse

/-- error: Unknown identifier `TheoLib.Profiles.Anglican.TextualUse` -/
#guard_msgs in
#check TheoLib.Profiles.Anglican.TextualUse

/-- error: Unknown identifier `TheoLib.Profiles.Comparison.exclusions_and_anglican_reading` -/
#guard_msgs in
#check TheoLib.Profiles.Comparison.exclusions_and_anglican_reading
