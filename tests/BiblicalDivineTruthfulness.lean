import TheoLib.Prolegomena.BiblicalDivineTruthfulness
import TheoLib.TheologyProper.KnowledgeSoundness

/-! Synthetic models audit dependencies, not errors in God or the Scriptures. -/
set_option autoImplicit false
open TheoLib.Scripture.DivineTruthfulness
open TheoLib.Prolegomena
open TheoLib.TheologyProper
namespace TheoLib.Tests.BiblicalDivineTruthfulness

inductive Fact where
  | first | second | unspoken | falsehood
inductive Target where
  | first | second | unspoken | falsehood

def holds : Fact → Prop
  | .first => True
  | .second => True
  | .unspoken => True
  | .falsehood => False

def meaning : Target → Prop
  | .first => True
  | .second => True
  | .unspoken => True
  | .falsehood => False

def spoken : Target → Prop
  | .first => True
  | .second => True
  | .unspoken => False
  | .falsehood => False

def encode : Target → Fact
  | .first => .first
  | .second => .second
  | .unspoken => .unspoken
  | .falsehood => .falsehood

def source : DivineTruthfulnessContext := ⟨Fact, holds, holds⟩
def target : ScriptureModel := ⟨Target, meaning, spoken⟩
def attribution : DivineAffirmationModel target := ⟨spoken⟩
def representation : DivineAffirmationRepresentation source target := ⟨fun c f => f = encode c⟩

theorem premise (q : Claim) : BiblicalDivineTruthfulness source q := ⟨fun _ h => h⟩

theorem identifiers_distinct : Claim.truthfulnessNumbers2319 ≠ .truthfulnessTitus12 ∧
    Claim.truthfulnessNumbers2319 ≠ .truthfulnessHebrews618 ∧
    Claim.truthfulnessTitus12 ≠ .truthfulnessHebrews618 :=
  ⟨(by intro h; cases h), (by intro h; cases h), by intro h; cases h⟩

theorem attributed (q : Claim) : (scripture source).affirmed q := True.intro

theorem exposed (q : Claim) : (scripture source).meaning q :=
  biblical_divine_truthfulness_holds source q (premise q)

theorem minimal_meanings (q r : Claim) :
    (scripture source).meaning q ↔ (scripture source).meaning r :=
  ⟨fun h => h, fun h => h⟩

theorem reflection : ∀ c, attribution.affirms c →
    ∃ f, source.affirmedByGod f ∧ representation.represents c f := by
  intro c hc
  refine ⟨encode c, ?_, rfl⟩
  cases c <;> first | exact True.intro | exact hc

theorem semantic : ∀ c f, representation.represents c f → source.meaning f → target.meaning c := by
  intro c f hl hf
  cases hl
  cases c <;> exact hf

theorem selected : target.meaning .second :=
  divinely_affirmed_content_holds_of_biblical_premise source .truthfulnessNumbers2319
    target attribution representation (exposed .truthfulnessNumbers2319)
    reflection semantic .second True.intro

theorem integrated (q : Claim) : DivineTruthfulness target attribution :=
  divine_truthfulness_of_biblical_premise source q target attribution representation
    (premise q) reflection semantic

theorem from_numbers : DivineTruthfulness target attribution := integrated .truthfulnessNumbers2319
theorem from_titus : DivineTruthfulness target attribution := integrated .truthfulnessTitus12
theorem from_hebrews : DivineTruthfulness target attribution := integrated .truthfulnessHebrews618

theorem substantive : Target.first ≠ .second ∧ Fact.first ≠ .second ∧
    attribution.affirms .first ∧ attribution.affirms .second ∧
    target.meaning .first ∧ target.meaning .second ∧ ¬ target.meaning .falsehood ∧
    target.meaning .unspoken ∧ ¬ attribution.affirms .unspoken :=
  ⟨(by intro h; cases h), (by intro h; cases h), True.intro, True.intro,
    True.intro, True.intro, (fun h => h), True.intro, fun h => h⟩

theorem authorship : ScripturalAffirmationsAreDivine target attribution := ⟨fun _ h => h⟩

theorem scriptural_truth : ScriptureTruthfulness target :=
  scripture_truthfulness_of_divine_affirmations target attribution authorship from_titus

theorem pilot_applied : target.meaning .first :=
  scriptural_claim_holds target attribution authorship from_titus .first True.intro

theorem pilot_incompatibility : ¬ (target.affirmed .first ∧ target.affirmed .falsehood) :=
  incompatible_scriptural_claims_not_both_affirmed target attribution authorship from_titus
    .first .falsehood (fun _ h => h)

-- Without source truth, both attribution reflection and semantics can hold.
def corruptSource : DivineTruthfulnessContext := ⟨Fact, holds, fun _ => True⟩
def excessive : DivineAffirmationModel target := ⟨fun _ => True⟩
def corruptRepresentation : DivineAffirmationRepresentation corruptSource target :=
  ⟨fun c f => f = encode c⟩

theorem corrupt_reflection : ∀ c, excessive.affirms c →
    ∃ f, corruptSource.affirmedByGod f ∧ corruptRepresentation.represents c f :=
  fun c _ => ⟨encode c, True.intro, rfl⟩

theorem corrupt_semantic : ∀ c f, corruptRepresentation.represents c f →
    corruptSource.meaning f → target.meaning c := semantic

theorem attributed_without_truth (q : Claim) : (scripture corruptSource).affirmed q ∧
    ¬ BiblicalDivineTruthfulness corruptSource q :=
  ⟨True.intro, fun h => h.holds .falsehood True.intro⟩

theorem excessive_not_B : ¬ DivineTruthfulness target excessive :=
  fun h => h.sound .falsehood True.intro

-- A correct source does not authenticate an additional false target attribution.
theorem reflection_missing : ¬ (∀ c, excessive.affirms c →
    ∃ f, source.affirmedByGod f ∧ representation.represents c f) := by
  intro h
  obtain ⟨f, hf, hl⟩ := h .falsehood True.intro
  cases hl
  exact hf

-- Reflection alone does not preserve the interpretation.
def misleading : DivineAffirmationRepresentation source target := ⟨fun _ f => f = .first⟩

theorem misleading_reflection : ∀ c, excessive.affirms c →
    ∃ f, source.affirmedByGod f ∧ misleading.represents c f :=
  fun _ _ => ⟨.first, True.intro, rfl⟩

theorem misleading_not_semantic : ¬ (∀ c f, misleading.represents c f →
    source.meaning f → target.meaning c) :=
  fun h => h .falsehood .first rfl True.intro

theorem split_witnesses : excessive.affirms .falsehood ∧
    (∃ f, source.affirmedByGod f) ∧ (∃ f, representation.represents .falsehood f) ∧
    ¬ (∃ f, source.affirmedByGod f ∧ representation.represents .falsehood f) := by
  refine ⟨True.intro, ⟨.first, True.intro⟩, ⟨.falsehood, rfl⟩, ?_⟩
  intro ⟨f, hf, hl⟩
  cases hl
  exact hf

theorem forward_transport : ∀ c f, representation.represents c f →
    source.affirmedByGod f → excessive.affirms c := fun _ _ _ _ => True.intro

theorem reflection_only_true : ∀ c, target.meaning c → excessive.affirms c →
    ∃ f, source.affirmedByGod f ∧ representation.represents c f := by
  intro c ht _
  refine ⟨encode c, ?_, rfl⟩
  cases c <;> exact ht

theorem reflection_only_scriptural : ∀ c, target.affirmed c → excessive.affirms c →
    ∃ f, source.affirmedByGod f ∧ representation.represents c f :=
  fun c hs _ => reflection c hs

theorem weaker_links_insufficient :
    (∀ c f, representation.represents c f → source.affirmedByGod f → excessive.affirms c) ∧
    (∀ c, target.meaning c → excessive.affirms c →
      ∃ f, source.affirmedByGod f ∧ representation.represents c f) ∧
    (∀ c, target.affirmed c → excessive.affirms c →
      ∃ f, source.affirmedByGod f ∧ representation.represents c f) ∧
    ¬ DivineTruthfulness target excessive :=
  ⟨forward_transport, reflection_only_true, reflection_only_scriptural, excessive_not_B⟩

-- A is genuinely separate, even when B was produced by the biblical bridge.
def badScripture : ScriptureModel := ⟨Target, meaning, fun _ => True⟩
def badScriptureD : DivineAffirmationModel badScripture := ⟨spoken⟩
def badScriptureR : DivineAffirmationRepresentation source badScripture := ⟨fun c f => f = encode c⟩

theorem B_without_A : DivineTruthfulness badScripture badScriptureD :=
  divine_truthfulness_of_biblical_premise source .truthfulnessTitus12
    badScripture badScriptureD badScriptureR (premise .truthfulnessTitus12) reflection semantic

theorem A_missing : ¬ ScripturalAffirmationsAreDivine badScripture badScriptureD :=
  fun h => h.toDivine .falsehood True.intro

theorem scripture_truth_missing : ¬ ScriptureTruthfulness badScripture :=
  fun h => h.sound .falsehood True.intro

theorem scripture_truth_not_B : ScriptureTruthfulness target ∧
    ¬ DivineTruthfulness target excessive := ⟨scriptural_truth, excessive_not_B⟩

-- Cognitive laws do not constrain a separate affirmation predicate.
def ontology : Ontology where
  Person := Unit
  Nature := Unit
  hasNature _ _ := True
  isDivineNature _ := True
  isHumanNature _ := False

def knowledge : KnowledgeModel ontology := ⟨Target, meaning, fun _ _ c => meaning c⟩

theorem knowledge_coverage : DivineKnowledgeCoverage knowledge := ⟨fun _ _ _ _ _ h => h⟩
theorem knowledge_soundness : DivineKnowledgeSoundness knowledge := ⟨fun _ _ _ _ _ h => h⟩

theorem knowledge_not_speech : DivineKnowledgeCoverage knowledge ∧
    DivineKnowledgeSoundness knowledge ∧ ¬ DivineTruthfulness target excessive :=
  ⟨knowledge_coverage, knowledge_soundness, excessive_not_B⟩

def believes (_ : Target) : Prop := True

theorem sincerity_not_truth : (∀ c, excessive.affirms c → believes c) ∧
    believes .falsehood ∧ ¬ DivineTruthfulness target excessive :=
  ⟨(fun _ _ => True.intro), True.intro, excessive_not_B⟩

def intendsToMislead (_ : Target) : Prop := True

theorem intention_independent : DivineTruthfulness target attribution ∧
    attribution.affirms .first ∧ intendsToMislead .first :=
  ⟨from_titus, True.intro, True.intro⟩

-- The inadequate member is not certified as a theologically possible situation.
inductive Situation where
  | selected | inadequate

def familySource (w : Situation) : DivineTruthfulnessContext where
  Content := Fact
  meaning := holds
  affirmedByGod f := match w with
    | .selected => holds f
    | .inadequate => True

def familyAttribution : Situation → DivineAffirmationModel target
  | .selected => attribution
  | .inadequate => excessive

def familyRepresentation (w : Situation) : DivineAffirmationRepresentation (familySource w) target :=
  ⟨fun c f => f = encode c⟩

theorem selected_hypotheses :
    BiblicalDivineTruthfulness (familySource .selected) .truthfulnessTitus12 ∧
    (∀ c, (familyAttribution .selected).affirms c →
      ∃ f, (familySource .selected).affirmedByGod f ∧
        (familyRepresentation .selected).represents c f) ∧
    (∀ c f, (familyRepresentation .selected).represents c f →
      (familySource .selected).meaning f → target.meaning c) :=
  ⟨premise .truthfulnessTitus12, reflection, semantic⟩

theorem selected_not_all : DivineTruthfulness target (familyAttribution .selected) ∧
    ¬ (∀ w, DivineTruthfulness target (familyAttribution w)) :=
  ⟨from_titus, fun h => excessive_not_B (h .inadequate)⟩

def reports (frame quoted : Target) : Prop := frame = .first ∧ quoted = .falsehood

theorem report_without_endorsement : target.affirmed .first ∧ target.meaning .first ∧
    reports .first .falsehood ∧ ¬ target.meaning .falsehood ∧
    ¬ attribution.affirms .falsehood :=
  ⟨True.intro, pilot_applied, ⟨rfl, rfl⟩, (fun h => h), fun h => h⟩

-- More than one witness is allowed, and unasserted contents need no witness.
def multiple : DivineAffirmationRepresentation source target where
  represents c f := match c with
    | .first => f = .first ∨ f = .second
    | .second => f = .second
    | .unspoken => False
    | .falsehood => False

theorem multiple_reflection : ∀ c, attribution.affirms c →
    ∃ f, source.affirmedByGod f ∧ multiple.represents c f := by
  intro c hc
  cases c with
  | first => exact ⟨.first, True.intro, Or.inl rfl⟩
  | second => exact ⟨.second, True.intro, rfl⟩
  | unspoken => exact False.elim hc
  | falsehood => exact False.elim hc

theorem multiple_semantic : ∀ c f, multiple.represents c f → source.meaning f → target.meaning c := by
  intro c _ hl _
  cases c with
  | first => exact True.intro
  | second => exact True.intro
  | unspoken => exact False.elim hl
  | falsehood => exact False.elim hl

theorem multiple_B : DivineTruthfulness target attribution :=
  divine_truthfulness_of_biblical_premise source .truthfulnessHebrews618 target attribution multiple
    (premise .truthfulnessHebrews618) multiple_reflection multiple_semantic

theorem not_functional : ¬ (∀ c f g, multiple.represents c f → multiple.represents c g → f = g) := by
  intro h
  have he := h .first .first .second (Or.inl rfl) (Or.inr rfl)
  cases he

theorem not_injective : ¬ (∀ c d f, multiple.represents c f → multiple.represents d f → c = d) := by
  intro h
  have he := h .first .second .second (Or.inr rfl) rfl
  cases he

theorem unrepresented_unspoken : target.meaning .unspoken ∧
    ¬ attribution.affirms .unspoken ∧ (∀ f, ¬ multiple.represents .unspoken f) :=
  ⟨True.intro, (fun h => h), fun _ h => h⟩

def silentSource : DivineTruthfulnessContext := ⟨Fact, holds, fun _ => False⟩
def silent : DivineAffirmationModel target := ⟨fun _ => False⟩
def silentRepresentation : DivineAffirmationRepresentation silentSource target := ⟨fun _ _ => False⟩

theorem silent_B : DivineTruthfulness target silent :=
  divine_truthfulness_of_biblical_premise silentSource .truthfulnessTitus12 target silent
    silentRepresentation ⟨fun _ h => False.elim h⟩
    (fun _ h => False.elim h) (fun _ _ h => False.elim h)

theorem silent_no_existence : DivineTruthfulness target silent ∧
    ¬ (∃ c, silent.affirms c) ∧ ¬ (∃ f, silentSource.affirmedByGod f) :=
  ⟨silent_B, (fun ⟨_, h⟩ => h), fun ⟨_, h⟩ => h⟩

def emptySource : DivineTruthfulnessContext where
  Content := Empty
  meaning c := nomatch c
  affirmedByGod c := nomatch c

def emptyScripture : ScriptureModel where
  Claim := Empty
  meaning c := nomatch c
  affirmed c := nomatch c

def emptyAttribution : DivineAffirmationModel emptyScripture where
  affirms c := nomatch c

def emptyRepresentation : DivineAffirmationRepresentation emptySource emptyScripture where
  represents c := nomatch c

theorem empty_B : DivineTruthfulness emptyScripture emptyAttribution :=
  divine_truthfulness_of_biblical_premise emptySource .truthfulnessTitus12 emptyScripture
    emptyAttribution emptyRepresentation ⟨fun c => nomatch c⟩
    (fun c => nomatch c) (fun c => nomatch c)

theorem empty_no_existence : DivineTruthfulness emptyScripture emptyAttribution ∧
    ¬ Nonempty emptySource.Content ∧ ¬ Nonempty emptyScripture.Claim :=
  ⟨empty_B, (fun ⟨c⟩ => nomatch c), fun ⟨c⟩ => nomatch c⟩

-- Source content : Type 1, target claims : Type 2, ontology : Type 0.
def largeSource : DivineTruthfulnessContext.{1} := ⟨Type, fun _ => True, fun _ => True⟩
def largeScripture : ScriptureModel.{2} := ⟨Type 1, fun _ => True, fun _ => True⟩
def largeAttribution : DivineAffirmationModel largeScripture := ⟨fun _ => True⟩
def largeRepresentation : DivineAffirmationRepresentation largeSource largeScripture :=
  ⟨fun _ _ => True⟩
def largeKnowledge : KnowledgeModel.{0, 2} ontology :=
  ⟨largeScripture.Claim, largeScripture.meaning, fun _ _ _ => True⟩

theorem independent_universes : DivineTruthfulness largeScripture largeAttribution ∧
    DivineKnowledgeCoverage largeKnowledge ∧ DivineKnowledgeSoundness largeKnowledge := by
  refine ⟨?_, ⟨fun _ _ _ _ _ _ => True.intro⟩, ⟨fun _ _ _ _ _ _ => True.intro⟩⟩
  exact divine_truthfulness_of_biblical_premise largeSource .truthfulnessTitus12
    largeScripture largeAttribution largeRepresentation ⟨fun _ _ => True.intro⟩
    (fun _ _ => ⟨Unit, True.intro, True.intro⟩) (fun _ _ _ _ => True.intro)

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.premise

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.identifiers_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.identifiers_distinct

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.attributed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.attributed

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.exposed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.exposed

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.minimal_meanings' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.minimal_meanings

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.reflection' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.reflection

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.semantic

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.selected' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.selected

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.integrated' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.integrated

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.from_numbers' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.from_numbers

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.from_titus' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.from_titus

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.from_hebrews' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.from_hebrews

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.substantive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.substantive

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.authorship' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.authorship

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.scriptural_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.scriptural_truth

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.pilot_applied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.pilot_applied

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.pilot_incompatibility' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.pilot_incompatibility

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.corrupt_reflection' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.corrupt_reflection

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.corrupt_semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.corrupt_semantic

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.attributed_without_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.attributed_without_truth

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.excessive_not_B' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.excessive_not_B

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.reflection_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.reflection_missing

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.misleading_reflection' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.misleading_reflection

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.misleading_not_semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.misleading_not_semantic

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.split_witnesses' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.split_witnesses

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.forward_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.forward_transport

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.reflection_only_true' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.reflection_only_true

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.reflection_only_scriptural' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.reflection_only_scriptural

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.weaker_links_insufficient' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.weaker_links_insufficient

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.B_without_A' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.B_without_A

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.A_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.A_missing

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.scripture_truth_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.scripture_truth_missing

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.scripture_truth_not_B' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.scripture_truth_not_B

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.knowledge_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.knowledge_coverage

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.knowledge_soundness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.knowledge_soundness

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.knowledge_not_speech' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.knowledge_not_speech

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.sincerity_not_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.sincerity_not_truth

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.intention_independent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.intention_independent

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.selected_hypotheses' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.selected_hypotheses

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.selected_not_all' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.selected_not_all

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.report_without_endorsement' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.report_without_endorsement

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.multiple_reflection' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.multiple_reflection

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.multiple_semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.multiple_semantic

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.multiple_B' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.multiple_B

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.not_functional' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.not_functional

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.not_injective' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.not_injective

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.unrepresented_unspoken' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.unrepresented_unspoken

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.silent_B' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.silent_B

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.silent_no_existence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.silent_no_existence

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.empty_B' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.empty_B

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.empty_no_existence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.empty_no_existence

/-- info: 'TheoLib.Tests.BiblicalDivineTruthfulness.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineTruthfulness.independent_universes

/-- info: 'TheoLib.Scripture.DivineTruthfulness.biblical_divine_truthfulness_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.DivineTruthfulness.biblical_divine_truthfulness_holds

/-- info: 'TheoLib.Prolegomena.divinely_affirmed_content_holds_of_biblical_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.divinely_affirmed_content_holds_of_biblical_premise

/-- info: 'TheoLib.Prolegomena.divine_truthfulness_of_biblical_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.divine_truthfulness_of_biblical_premise

end TheoLib.Tests.BiblicalDivineTruthfulness
