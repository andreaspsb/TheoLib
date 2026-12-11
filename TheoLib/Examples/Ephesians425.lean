import TheoLib.Prolegomena.Authority

/-!
# Ephesians 4:25: a documented interpretation of the duty of truthful speech

Source: NAA (SBB, 2017), Ephesians 4:25 in the context of 4:17–32.
Interpretative contract: docs/exemplos/contrato-efesios-4-25.md.
The selected community scope does not limit the biblical meaning of neighbor
or authorize false speech outside that scope. Duties, practice and endorsement
are separate supplied relations. Import this example explicitly.
-/

namespace TheoLib.Examples.Ephesians425

open TheoLib.Prolegomena

universe u

/-- A supplied community and its selected speech relations, duties and practice.
No relation, duty or actual conduct is assumed globally. -/
structure CommunitySpeechContext where
  Person : Type u
  member : Person → Prop
  neighbor : Person → Person → Prop
  oughtSpeakTruthfullyTo : Person → Person → Prop
  speaksTruthfullyTo : Person → Person → Prop

/-- The selected duty holds for the neighbor relations between members. -/
def TruthfulSpeechRequired (C : CommunitySpeechContext) : Prop :=
  ∀ p q, C.member p → C.member q → C.neighbor p q → C.oughtSpeakTruthfullyTo p q

/-- Actual truthful speech in the supplied situation, under the same scope. -/
def TruthfulSpeechPractice (C : CommunitySpeechContext) : Prop :=
  ∀ p q, C.member p → C.member q → C.neighbor p q → C.speaksTruthfullyTo p q

/-- Identifier of the selected interpreted duty, not the whole verse. -/
inductive Claim where
  | truthfulSpeechDuty

/-- Attribution is the documented interpretative input, not an exegesis proof. -/
def scripture (C : CommunitySpeechContext) : ScriptureModel where
  Claim := Claim
  meaning
    | .truthfulSpeechDuty => TruthfulSpeechRequired C
  affirmed
    | .truthfulSpeechDuty => True

/-- Candidates include a technical control with no registered provenance. -/
inductive Teaching where
  | requireTruthfulSpeech
  | denyRequirement
  | unlinkedCandidate

/-- Meanings and identifier-based interpretative links are specified separately.
The denial is exactly the negation of the quantified duty. -/
def teachingContext (C : CommunitySpeechContext) : TeachingContext (scripture C) where
  Teaching := Teaching
  meaning
    | .requireTruthfulSpeech => TruthfulSpeechRequired C
    | .denyRequirement => ¬ TruthfulSpeechRequired C
    | .unlinkedCandidate => TruthfulSpeechRequired C
  inScope _ := True
  expresses t _ :=
    match t with
    | .requireTruthfulSpeech => True
    | .denyRequirement => False
    | .unlinkedCandidate => False
  denies t _ :=
    match t with
    | .requireTruthfulSpeech => False
    | .denyRequirement => True
    | .unlinkedCandidate => False

/-- Apply C1 to the documented expression; no truthfulness premise is supplied. -/
theorem truthful_speech_endorsement_required (C : CommunitySpeechContext)
    (N : TeachingNorm (teachingContext C))
    (hAuthority : ScriptureNormativeAuthority (scripture C) (teachingContext C) N) :
    N.requiresEndorsement .requireTruthfulSpeech :=
  endorsement_required_of_scriptural_expression (scripture C) (teachingContext C) N
    hAuthority .truthfulSpeechDuty .requireTruthfulSpeech True.intro True.intro True.intro

/-- Apply C1 to the documented denial; this does not impose active censure. -/
theorem denial_endorsement_forbidden (C : CommunitySpeechContext)
    (N : TeachingNorm (teachingContext C))
    (hAuthority : ScriptureNormativeAuthority (scripture C) (teachingContext C) N) :
    N.forbidsEndorsement .denyRequirement :=
  endorsement_forbidden_of_scriptural_denial (scripture C) (teachingContext C) N
    hAuthority .truthfulSpeechDuty .denyRequirement True.intro True.intro True.intro

/-- A conforming position endorses the selected duty; actual speech is separate. -/
theorem truthful_speech_endorsed_of_conformity (C : CommunitySpeechContext)
    (N : TeachingNorm (teachingContext C))
    (hAuthority : ScriptureNormativeAuthority (scripture C) (teachingContext C) N)
    (endorses : Teaching → Prop)
    (hConforms : ConformsToTeachingNorm (teachingContext C) N endorses) :
    endorses .requireTruthfulSpeech :=
  endorsed_of_scriptural_expression_of_conformity (scripture C) (teachingContext C) N
    hAuthority endorses hConforms .truthfulSpeechDuty .requireTruthfulSpeech
    True.intro True.intro True.intro

/-- A conforming position does not endorse the exact denial of that duty. -/
theorem denial_not_endorsed_of_conformity (C : CommunitySpeechContext)
    (N : TeachingNorm (teachingContext C))
    (hAuthority : ScriptureNormativeAuthority (scripture C) (teachingContext C) N)
    (endorses : Teaching → Prop)
    (hConforms : ConformsToTeachingNorm (teachingContext C) N endorses) :
    ¬ endorses .denyRequirement :=
  not_endorsed_of_scriptural_denial_of_conformity (scripture C) (teachingContext C) N
    hAuthority endorses hConforms .truthfulSpeechDuty .denyRequirement
    True.intro True.intro True.intro

end TheoLib.Examples.Ephesians425
