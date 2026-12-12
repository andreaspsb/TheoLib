import TheoLib.Prolegomena.Authority
import TheoLib.Prolegomena.FaithLifeSufficiency

/-!
# C1 normative authority controls

Synthetic assertions, teaching links and norms delimit the contract. These
models do not assert that a false assertion belongs to the real biblical text.
-/

open TheoLib.Prolegomena

namespace TheoLib.Tests.ScriptureAuthority

def scripture : ScriptureModel where
  Claim := Unit
  meaning _ := True
  affirmed _ := True

inductive Teaching where
  | affirmation
  | denial
  | unlinked
  | outside

def teaching : TeachingContext scripture where
  Teaching := Teaching
  meaning
    | .affirmation => True
    | .denial => False
    | .unlinked => True
    | .outside => True
  inScope
    | .affirmation => True
    | .denial => True
    | .unlinked => True
    | .outside => False
  expresses t _ :=
    match t with
    | .affirmation => True
    | .denial => False
    | .unlinked => False
    | .outside => True
  denies t _ :=
    match t with
    | .affirmation => False
    | .denial => True
    | .unlinked => False
    | .outside => False

def norm : TeachingNorm teaching where
  requiresEndorsement
    | .affirmation => True
    | .denial => False
    | .unlinked => False
    | .outside => False
  forbidsEndorsement
    | .affirmation => False
    | .denial => True
    | .unlinked => False
    | .outside => False

theorem authority : ScriptureNormativeAuthority scripture teaching norm where
  requiresExpression _ t _ hs he := by
    cases t with
    | affirmation => exact True.intro
    | denial => exact False.elim he
    | unlinked => exact False.elim he
    | outside => exact False.elim hs
  forbidsDenial _ t _ _ hd := by
    cases t with
    | affirmation => exact False.elim hd
    | denial => exact True.intro
    | unlinked => exact False.elim hd
    | outside => exact False.elim hd

def position : teaching.Teaching → Prop
  | .affirmation => True
  | .denial => False
  | .unlinked => False
  | .outside => False

theorem conformity : ConformsToTeachingNorm teaching norm position := by
  intro t hs
  cases t with
  | affirmation => exact ⟨fun _ => True.intro, fun h => False.elim h⟩
  | denial => exact ⟨fun h => h, fun _ h => h⟩
  | unlinked => exact ⟨fun h => h, fun _ h => h⟩
  | outside => exact False.elim hs

theorem endorsement_required : norm.requiresEndorsement .affirmation :=
  endorsement_required_of_scriptural_expression
    scripture teaching norm authority () .affirmation True.intro True.intro True.intro

theorem denial_forbidden : norm.forbidsEndorsement .denial :=
  endorsement_forbidden_of_scriptural_denial
    scripture teaching norm authority () .denial True.intro True.intro True.intro

theorem compliant_endorsement : position .affirmation :=
  endorsed_of_scriptural_expression_of_conformity
    scripture teaching norm authority position conformity
    () .affirmation True.intro True.intro True.intro

theorem compliant_denial_not_endorsed : ¬ position .denial :=
  not_endorsed_of_scriptural_denial_of_conformity
    scripture teaching norm authority position conformity
    () .denial True.intro True.intro True.intro

def disobedient (_ : teaching.Teaching) : Prop := True

theorem disobedience_refutes_conformity :
    ScriptureNormativeAuthority scripture teaching norm ∧
      ¬ ConformsToTeachingNorm teaching norm disobedient := by
  refine ⟨authority, ?_⟩
  intro h
  exact (h .denial True.intro).2 denial_forbidden True.intro

theorem equivalence_does_not_supply_links :
    (teaching.meaning .affirmation ↔ teaching.meaning .unlinked) ∧
      ¬ teaching.expresses .unlinked () ∧ ¬ teaching.denies .unlinked () :=
  ⟨⟨fun h => h, fun h => h⟩, (fun h => h), (fun h => h)⟩

theorem silence_not_regulated :
    teaching.inScope .unlinked ∧ ¬ norm.requiresEndorsement .unlinked ∧
      ¬ norm.forbidsEndorsement .unlinked :=
  ⟨True.intro, (fun h => h), (fun h => h)⟩

theorem outside_not_regulated :
    teaching.expresses .outside () ∧ ¬ teaching.inScope .outside ∧
      ¬ norm.requiresEndorsement .outside ∧ ¬ norm.forbidsEndorsement .outside :=
  ⟨True.intro, (fun h => h), (fun h => h), (fun h => h)⟩

def falseScripture : ScriptureModel where
  Claim := Unit
  meaning _ := False
  affirmed _ := True

def falseTeaching : TeachingContext falseScripture where
  Teaching := Unit
  meaning _ := False
  inScope _ := True
  expresses _ _ := True
  denies _ _ := False

def falseNorm : TeachingNorm falseTeaching where
  requiresEndorsement _ := True
  forbidsEndorsement _ := False

theorem falseAuthority : ScriptureNormativeAuthority falseScripture falseTeaching falseNorm where
  requiresExpression _ _ _ _ _ := True.intro
  forbidsDenial _ _ _ _ hd := False.elim hd

theorem authority_does_not_supply_truth :
    ScriptureNormativeAuthority falseScripture falseTeaching falseNorm ∧
      falseNorm.requiresEndorsement () ∧ ¬ ScriptureTruthfulness falseScripture ∧
      ¬ falseTeaching.meaning () := by
  refine ⟨falseAuthority, True.intro, ?_, fun h => h⟩
  intro h
  exact h.sound () True.intro

def falsePosition (_ : falseTeaching.Teaching) : Prop := True

theorem compliance_does_not_supply_truth :
    ScriptureNormativeAuthority falseScripture falseTeaching falseNorm ∧
      ConformsToTeachingNorm falseTeaching falseNorm falsePosition ∧
      ¬ falseTeaching.meaning () := by
  refine ⟨falseAuthority, ?_, fun h => h⟩
  intro _ _
  exact ⟨fun _ => True.intro, fun h => False.elim h⟩

def emptyNorm : TeachingNorm teaching where
  requiresEndorsement _ := False
  forbidsEndorsement _ := False

theorem truth_does_not_supply_authority :
    ScriptureTruthfulness scripture ∧
      ¬ ScriptureNormativeAuthority scripture teaching emptyNorm := by
  refine ⟨⟨fun _ _ => True.intro⟩, ?_⟩
  intro h
  exact h.requiresExpression () .affirmation True.intro True.intro True.intro

inductive SpeechClaim where
  | report
  | content

def quotation : ScriptureModel where
  Claim := SpeechClaim
  meaning
    | .report => True
    | .content => False
  affirmed
    | .report => True
    | .content => False

def quotedTeaching : TeachingContext quotation where
  Teaching := Unit
  meaning _ := False
  inScope _ := True
  expresses _ c :=
    match c with
    | .report => False
    | .content => True
  denies _ _ := False

def quotedNorm : TeachingNorm quotedTeaching where
  requiresEndorsement _ := False
  forbidsEndorsement _ := False

theorem quoted_content_not_required :
    ScriptureNormativeAuthority quotation quotedTeaching quotedNorm ∧
      quotedTeaching.expresses () .content ∧ ¬ quotation.affirmed .content ∧
      ¬ quotedNorm.requiresEndorsement () := by
  have hA : ScriptureNormativeAuthority quotation quotedTeaching quotedNorm := by
    constructor
    · intro c _ hc _ he
      cases c with
      | report => exact he
      | content => exact hc
    · intro _ _ _ _ hd
      exact hd
  exact ⟨hA, True.intro, (fun h => h), (fun h => h)⟩

/-- The proof uses truthfulness and alignment, independently of the normative law. -/
theorem aligned_truth_with_extra_premises : teaching.meaning .affirmation := by
  have hTruth : ScriptureTruthfulness scripture := ⟨fun _ _ => True.intro⟩
  have hAlignment : teaching.meaning .affirmation ↔ scripture.meaning () :=
    ⟨fun h => h, fun h => h⟩
  exact hAlignment.mpr (affirmed_claim_holds scripture hTruth () True.intro)

/-- info: 'TheoLib.Prolegomena.endorsement_required_of_scriptural_expression' does not depend on any axioms -/
#guard_msgs in
#print axioms endorsement_required_of_scriptural_expression

/-- info: 'TheoLib.Prolegomena.endorsement_forbidden_of_scriptural_denial' does not depend on any axioms -/
#guard_msgs in
#print axioms endorsement_forbidden_of_scriptural_denial

/-- info: 'TheoLib.Prolegomena.endorsed_of_scriptural_expression_of_conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms endorsed_of_scriptural_expression_of_conformity

/-- info: 'TheoLib.Prolegomena.not_endorsed_of_scriptural_denial_of_conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms not_endorsed_of_scriptural_denial_of_conformity

/-- info: 'TheoLib.Tests.ScriptureAuthority.authority' does not depend on any axioms -/
#guard_msgs in
#print axioms authority

/-- info: 'TheoLib.Tests.ScriptureAuthority.conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms conformity

/-- info: 'TheoLib.Tests.ScriptureAuthority.endorsement_required' does not depend on any axioms -/
#guard_msgs in
#print axioms endorsement_required

/-- info: 'TheoLib.Tests.ScriptureAuthority.denial_forbidden' does not depend on any axioms -/
#guard_msgs in
#print axioms denial_forbidden

/-- info: 'TheoLib.Tests.ScriptureAuthority.compliant_endorsement' does not depend on any axioms -/
#guard_msgs in
#print axioms compliant_endorsement

/-- info: 'TheoLib.Tests.ScriptureAuthority.compliant_denial_not_endorsed' does not depend on any axioms -/
#guard_msgs in
#print axioms compliant_denial_not_endorsed

/-- info: 'TheoLib.Tests.ScriptureAuthority.disobedience_refutes_conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms disobedience_refutes_conformity

/-- info: 'TheoLib.Tests.ScriptureAuthority.equivalence_does_not_supply_links' does not depend on any axioms -/
#guard_msgs in
#print axioms equivalence_does_not_supply_links

/-- info: 'TheoLib.Tests.ScriptureAuthority.silence_not_regulated' does not depend on any axioms -/
#guard_msgs in
#print axioms silence_not_regulated

/-- info: 'TheoLib.Tests.ScriptureAuthority.outside_not_regulated' does not depend on any axioms -/
#guard_msgs in
#print axioms outside_not_regulated

/-- info: 'TheoLib.Tests.ScriptureAuthority.authority_does_not_supply_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms authority_does_not_supply_truth

/-- info: 'TheoLib.Tests.ScriptureAuthority.compliance_does_not_supply_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms compliance_does_not_supply_truth

/-- info: 'TheoLib.Tests.ScriptureAuthority.truth_does_not_supply_authority' does not depend on any axioms -/
#guard_msgs in
#print axioms truth_does_not_supply_authority

/-- info: 'TheoLib.Tests.ScriptureAuthority.quoted_content_not_required' does not depend on any axioms -/
#guard_msgs in
#print axioms quoted_content_not_required

/-- info: 'TheoLib.Tests.ScriptureAuthority.aligned_truth_with_extra_premises' does not depend on any axioms -/
#guard_msgs in
#print axioms aligned_truth_with_extra_premises

end TheoLib.Tests.ScriptureAuthority


namespace TheoLib.Tests.ScriptureAuthority.FaithLife

def necessary : teaching.Teaching → Prop
  | .affirmation => True
  | .denial | .unlinked | .outside => False

def absentGrounding (_ : teaching.Teaching) : Prop := False
def presentGrounding (_ : teaching.Teaching) : Prop := True
def activePractice (_ : teaching.Teaching) : Prop := True
def noPosition (_ : teaching.Teaching) : Prop := False
def noPractice (_ : teaching.Teaching) : Prop := False

theorem authority_truth_practice_not_grounding :
    ScriptureNormativeAuthority scripture teaching norm ∧
    ConformsToTeachingNorm teaching norm position ∧ ScriptureTruthfulness scripture ∧
    scripture.affirmed () ∧ teaching.expresses .affirmation () ∧
    teaching.meaning .affirmation ∧ activePractice .affirmation ∧
    ¬ FaithLifeContentSufficiency teaching.Teaching necessary absentGrounding :=
  ⟨authority, conformity, ⟨fun _ _ => True.intro⟩, True.intro, True.intro,
    True.intro, True.intro, fun h => h.supportsNecessary .affirmation True.intro⟩

def emptyNorm : TeachingNorm teaching := ⟨(fun _ => False), fun _ => False⟩

theorem material_not_authority :
    FaithLifeContentSufficiency teaching.Teaching necessary presentGrounding ∧
    ¬ emptyNorm.requiresEndorsement .affirmation ∧
    ¬ emptyNorm.forbidsEndorsement .denial ∧
    ¬ ScriptureNormativeAuthority scripture teaching emptyNorm :=
  ⟨⟨fun _ _ => True.intro⟩, (fun h => h), (fun h => h),
    fun h => h.requiresExpression () .affirmation True.intro True.intro True.intro⟩

theorem material_not_endorsement_or_behavior :
    FaithLifeContentSufficiency teaching.Teaching necessary presentGrounding ∧
    necessary .affirmation ∧ ¬ noPosition .affirmation ∧ ¬ noPractice .affirmation :=
  ⟨⟨fun _ _ => True.intro⟩, True.intro, (fun h => h), fun h => h⟩

end TheoLib.Tests.ScriptureAuthority.FaithLife

/-- info: 'TheoLib.Tests.ScriptureAuthority.FaithLife.authority_truth_practice_not_grounding' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureAuthority.FaithLife.authority_truth_practice_not_grounding

/-- info: 'TheoLib.Tests.ScriptureAuthority.FaithLife.material_not_authority' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureAuthority.FaithLife.material_not_authority

/-- info: 'TheoLib.Tests.ScriptureAuthority.FaithLife.material_not_endorsement_or_behavior' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureAuthority.FaithLife.material_not_endorsement_or_behavior
