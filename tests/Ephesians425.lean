import TheoLib.Examples.Ephesians425

/-! Synthetic witnesses delimit the documented interpretation; they do not
describe actual communities or attribute a false interpretation to Scripture. -/

open TheoLib.Prolegomena TheoLib.Examples.Ephesians425

namespace TheoLib.Tests.Ephesians425

inductive Person where
  | first | second | outsider
  deriving DecidableEq

def community : CommunitySpeechContext where
  Person := Person
  member p := p ≠ .outsider
  neighbor _ _ := True
  oughtSpeakTruthfullyTo p q := p ≠ .outsider ∧ q ≠ .outsider
  speaksTruthfullyTo _ _ := False

theorem community_required : TruthfulSpeechRequired community := by
  intro _ _ hp hq _
  exact ⟨hp, hq⟩

theorem inhabited_application :
    community.member .first ∧ community.member .second ∧
    (Person.first ≠ .second) ∧ community.neighbor .first .second :=
  ⟨(by intro h; cases h), (by intro h; cases h), by decide, True.intro⟩

def norm (C : CommunitySpeechContext) : TeachingNorm (teachingContext C) where
  requiresEndorsement
    | .requireTruthfulSpeech => True
    | .denyRequirement => False
    | .unlinkedCandidate => False
  forbidsEndorsement
    | .requireTruthfulSpeech => False
    | .denyRequirement => True
    | .unlinkedCandidate => False

theorem authority (C : CommunitySpeechContext) :
    ScriptureNormativeAuthority (scripture C) (teachingContext C) (norm C) where
  requiresExpression _ t _ _ he := by
    cases t with
    | requireTruthfulSpeech => exact True.intro
    | denyRequirement => exact False.elim he
    | unlinkedCandidate => exact False.elim he
  forbidsDenial _ t _ _ hd := by
    cases t with
    | requireTruthfulSpeech => exact False.elim hd
    | denyRequirement => exact True.intro
    | unlinkedCandidate => exact False.elim hd

def position : Teaching → Prop
  | .requireTruthfulSpeech => True
  | .denyRequirement => False
  | .unlinkedCandidate => False

theorem conformity (C : CommunitySpeechContext) :
    ConformsToTeachingNorm (teachingContext C) (norm C) position := by
  intro t _
  cases t with
  | requireTruthfulSpeech => exact ⟨fun _ => True.intro, fun h => False.elim h⟩
  | denyRequirement => exact ⟨fun h => h, fun _ h => h⟩
  | unlinkedCandidate => exact ⟨fun h => h, fun _ h => h⟩

theorem positive_required : (norm community).requiresEndorsement .requireTruthfulSpeech :=
  truthful_speech_endorsement_required community (norm community) (authority community)

theorem denial_forbidden : (norm community).forbidsEndorsement .denyRequirement :=
  denial_endorsement_forbidden community (norm community) (authority community)

theorem positive_endorsed : position .requireTruthfulSpeech :=
  truthful_speech_endorsed_of_conformity community (norm community)
    (authority community) position (conformity community)

theorem denial_not_endorsed : ¬ position .denyRequirement :=
  denial_not_endorsed_of_conformity community (norm community)
    (authority community) position (conformity community)

def disobedient (_ : Teaching) : Prop := True

theorem disobedience_refutes_conformity :
    ScriptureNormativeAuthority (scripture community) (teachingContext community) (norm community) ∧
    ¬ ConformsToTeachingNorm (teachingContext community) (norm community) disobedient := by
  refine ⟨authority community, ?_⟩
  intro h
  exact (h .denyRequirement True.intro).2 denial_forbidden True.intro

theorem endorsement_does_not_supply_practice :
    TruthfulSpeechRequired community ∧
    ScriptureNormativeAuthority (scripture community) (teachingContext community) (norm community) ∧
    ConformsToTeachingNorm (teachingContext community) (norm community) position ∧
    ¬ TruthfulSpeechPractice community := by
  refine ⟨community_required, authority community, conformity community, ?_⟩
  intro h
  exact h .first .second (by intro he; cases he) (by intro he; cases he) True.intro

def absentDuty : CommunitySpeechContext :=
  { community with oughtSpeakTruthfullyTo := fun _ _ => False }

theorem authority_does_not_supply_meaning :
    ScriptureNormativeAuthority (scripture absentDuty) (teachingContext absentDuty) (norm absentDuty) ∧
    ConformsToTeachingNorm (teachingContext absentDuty) (norm absentDuty) position ∧
    ¬ TruthfulSpeechRequired absentDuty := by
  refine ⟨authority absentDuty, conformity absentDuty, ?_⟩
  intro h
  exact h .first .second (by intro he; cases he) (by intro he; cases he) True.intro

theorem truthfulness_supplied_separately : (scripture community).meaning .truthfulSpeechDuty := by
  have h : ScriptureTruthfulness (scripture community) := by
    constructor
    intro c _
    cases c
    exact community_required
  exact affirmed_claim_holds (scripture community) h .truthfulSpeechDuty True.intro

theorem community_scope_not_universal :
    TruthfulSpeechRequired community ∧ ¬ community.member .outsider ∧
    community.neighbor .first .outsider ∧
    ¬ (∀ p q, community.neighbor p q → community.oughtSpeakTruthfullyTo p q) := by
  refine ⟨community_required, ?_, True.intro, ?_⟩
  · intro h
    exact h rfl
  · intro h
    exact (h .first .outsider True.intro).2 rfl

def outsideScope : TeachingContext (scripture community) :=
  { teachingContext community with inScope := fun _ => False }

def unrestrictedNorm : TeachingNorm outsideScope where
  requiresEndorsement _ := False
  forbidsEndorsement _ := False

theorem outside_scope_not_regulated :
    outsideScope.expresses .requireTruthfulSpeech .truthfulSpeechDuty ∧
    ¬ outsideScope.inScope .requireTruthfulSpeech ∧
    ScriptureNormativeAuthority (scripture community) outsideScope unrestrictedNorm ∧
    ¬ unrestrictedNorm.requiresEndorsement .requireTruthfulSpeech := by
  refine ⟨True.intro, (fun h => h), ?_, (fun h => h)⟩
  constructor
  · intro _ _ _ hs _
    exact False.elim hs
  · intro _ _ _ hs _
    exact False.elim hs

def missingExpression : TeachingContext (scripture community) :=
  { teachingContext community with expresses := fun _ _ => False }

def missingNorm : TeachingNorm missingExpression where
  requiresEndorsement _ := False
  forbidsEndorsement
    | .requireTruthfulSpeech => False
    | .denyRequirement => True
    | .unlinkedCandidate => False

theorem missing_link_not_regulated :
    ScriptureNormativeAuthority (scripture community) missingExpression missingNorm ∧
    ¬ missingExpression.expresses .requireTruthfulSpeech .truthfulSpeechDuty ∧
    ¬ missingNorm.requiresEndorsement .requireTruthfulSpeech ∧
    missingNorm.forbidsEndorsement .denyRequirement := by
  refine ⟨?_, (fun h => h), (fun h => h), True.intro⟩
  constructor
  · intro _ _ _ _ he
    exact False.elim he
  · intro _ t _ _ hd
    cases t with
    | requireTruthfulSpeech => exact False.elim hd
    | denyRequirement => exact True.intro
    | unlinkedCandidate => exact False.elim hd

theorem equivalence_does_not_supply_provenance :
    ((teachingContext community).meaning .requireTruthfulSpeech ↔
      (teachingContext community).meaning .unlinkedCandidate) ∧
    ¬ (teachingContext community).expresses .unlinkedCandidate .truthfulSpeechDuty ∧
    ¬ (teachingContext community).denies .unlinkedCandidate .truthfulSpeechDuty ∧
    ¬ (norm community).requiresEndorsement .unlinkedCandidate ∧
    ¬ (norm community).forbidsEndorsement .unlinkedCandidate :=
  ⟨⟨fun h => h, fun h => h⟩, (fun h => h), (fun h => h), (fun h => h), (fun h => h)⟩

theorem meanings_are_exact (C : CommunitySpeechContext) :
    ((teachingContext C).meaning .requireTruthfulSpeech ↔ TruthfulSpeechRequired C) ∧
    ((teachingContext C).meaning .denyRequirement ↔ ¬ TruthfulSpeechRequired C) :=
  ⟨⟨fun h => h, fun h => h⟩, ⟨fun h => h, fun h => h⟩⟩

def noNeighbors : CommunitySpeechContext :=
  { absentDuty with neighbor := fun _ _ => False }

theorem vacuity_identified :
    TruthfulSpeechRequired noNeighbors ∧
    ¬ (∃ p q, noNeighbors.member p ∧ noNeighbors.member q ∧ noNeighbors.neighbor p q) := by
  constructor
  · intro _ _ _ _ hn
    exact False.elim hn
  · intro ⟨_, _, _, _, hn⟩
    exact hn

/-- info: 'TheoLib.Examples.Ephesians425.truthful_speech_endorsement_required' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Examples.Ephesians425.truthful_speech_endorsement_required

/-- info: 'TheoLib.Examples.Ephesians425.denial_endorsement_forbidden' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Examples.Ephesians425.denial_endorsement_forbidden

/-- info: 'TheoLib.Examples.Ephesians425.truthful_speech_endorsed_of_conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Examples.Ephesians425.truthful_speech_endorsed_of_conformity

/-- info: 'TheoLib.Examples.Ephesians425.denial_not_endorsed_of_conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Examples.Ephesians425.denial_not_endorsed_of_conformity

/-- info: 'TheoLib.Tests.Ephesians425.community_required' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.community_required

/-- info: 'TheoLib.Tests.Ephesians425.inhabited_application' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.inhabited_application

/-- info: 'TheoLib.Tests.Ephesians425.authority' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.authority

/-- info: 'TheoLib.Tests.Ephesians425.conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.conformity

/-- info: 'TheoLib.Tests.Ephesians425.positive_required' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.positive_required

/-- info: 'TheoLib.Tests.Ephesians425.denial_forbidden' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.denial_forbidden

/-- info: 'TheoLib.Tests.Ephesians425.positive_endorsed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.positive_endorsed

/-- info: 'TheoLib.Tests.Ephesians425.denial_not_endorsed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.denial_not_endorsed

/-- info: 'TheoLib.Tests.Ephesians425.disobedience_refutes_conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.disobedience_refutes_conformity

/-- info: 'TheoLib.Tests.Ephesians425.endorsement_does_not_supply_practice' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.endorsement_does_not_supply_practice

/-- info: 'TheoLib.Tests.Ephesians425.authority_does_not_supply_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.authority_does_not_supply_meaning

/-- info: 'TheoLib.Tests.Ephesians425.truthfulness_supplied_separately' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.truthfulness_supplied_separately

/-- info: 'TheoLib.Tests.Ephesians425.community_scope_not_universal' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.community_scope_not_universal

/-- info: 'TheoLib.Tests.Ephesians425.outside_scope_not_regulated' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.outside_scope_not_regulated

/-- info: 'TheoLib.Tests.Ephesians425.missing_link_not_regulated' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.missing_link_not_regulated

/-- info: 'TheoLib.Tests.Ephesians425.equivalence_does_not_supply_provenance' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.equivalence_does_not_supply_provenance

/-- info: 'TheoLib.Tests.Ephesians425.meanings_are_exact' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.meanings_are_exact

/-- info: 'TheoLib.Tests.Ephesians425.vacuity_identified' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians425.vacuity_identified

end TheoLib.Tests.Ephesians425
