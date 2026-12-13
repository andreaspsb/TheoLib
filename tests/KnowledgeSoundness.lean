import TheoLib.TheologyProper.BiblicalKnowledgeSoundness

/-! Synthetic countermodels test dependencies, not errors in God or Scripture. -/
set_option autoImplicit false
open TheoLib.Scripture.KnowledgeSoundness
open TheoLib.TheologyProper
namespace TheoLib.Tests.KnowledgeSoundness

inductive Person where
  | father | son | spirit | outsider
inductive Nature where
  | divine | human | extra | unowned
inductive Fact where
  | first | second | falsehood
inductive Content where
  | first | second | falsehood

def ontology : Ontology where
  Person := Person
  Nature := Nature
  hasNature p n := match n with
    | .divine => p ≠ .outsider
    | .human => p = .son
    | .extra => False
    | .unowned => False
  isDivineNature n := match n with
    | .divine => True
    | .human => False
    | .extra => True
    | .unowned => True
  isHumanNature n := match n with
    | .divine => False
    | .human => True
    | .extra => False
    | .unowned => False

def trinity : TrinityContext ontology := ⟨.father, .son, .spirit, .divine⟩

theorem distinct : trinity.Distinct :=
  ⟨(by intro h; cases h), (by intro h; cases h), by intro h; cases h⟩

theorem shared : trinity.ShareDivineNature :=
  ⟨True.intro, (by intro h; cases h), (by intro h; cases h), by intro h; cases h⟩

theorem exhaustive : trinity.Exhaustive := by
  intro p ⟨n, hn, hd⟩
  cases n with
  | divine => cases p with
    | father => exact Or.inl rfl
    | son => exact Or.inr (Or.inl rfl)
    | spirit => exact Or.inr (Or.inr rfl)
    | outsider => exact False.elim (hn rfl)
  | human => exact False.elim hd
  | extra => exact False.elim hn
  | unowned => exact False.elim hn

theorem canonical : CanonicalPossessedDivineNature trinity := by
  intro _ n hn hd
  cases n with
  | divine => rfl
  | human => exact False.elim hd
  | extra => exact False.elim hn
  | unowned => exact False.elim hn

def holds : Fact → Prop
  | .first => True
  | .second => True
  | .falsehood => False

def meaning : Content → Prop
  | .first => True
  | .second => True
  | .falsehood => False

def encode : Content → Fact
  | .first => .first
  | .second => .second
  | .falsehood => .falsehood


def source : KnowledgeSoundnessContext := ⟨Fact, holds, holds⟩
theorem premise : BiblicalKnowledgeSoundness source := ⟨fun _ h => h⟩
def target : KnowledgeModel ontology where
  Content := Content
  meaning := meaning
  knows _ _ c := meaning c

def representation : KnowledgeSoundnessRepresentation source target := ⟨fun c f => f = encode c⟩

theorem reflection : ∀ p n c, target.knows p n c →
    ∃ f, source.knownByGod f ∧ representation.represents c f := by
  intro _ _ c hc
  refine ⟨encode c, ?_, rfl⟩
  cases c <;> exact hc

theorem semantic : ∀ c f, representation.represents c f → source.holds f → target.meaning c := by
  intro c f hl hf
  cases hl
  cases c <;> exact hf

theorem attributed : (scripture source).affirmed .perfectKnowledgeJob3716 := True.intro

theorem exposed : (scripture source).meaning .perfectKnowledgeJob3716 :=
  biblical_knowledge_soundness_holds source premise

theorem selected : target.meaning .second :=
  content_true_of_biblical_knowledge source target representation .son .divine
    exposed (reflection .son .divine) semantic .second True.intro

theorem structural : DivineKnowledgeSoundness target :=
  divine_knowledge_soundness_of_named_soundness target trinity
    (fun _ h => h) (fun _ h => h) (fun _ h => h) exhaustive canonical

theorem integrated : DivineKnowledgeSoundness target :=
  divine_knowledge_soundness_of_scripture source target representation trinity premise
    (reflection .father .divine) (reflection .son .divine) (reflection .spirit .divine)
    semantic exhaustive canonical

theorem coverage : DivineKnowledgeCoverage target := ⟨fun _ _ _ _ _ h => h⟩

theorem substantive : trinity.Distinct ∧ trinity.ShareDivineNature ∧
    Fact.first ≠ .second ∧ Content.first ≠ .second ∧
    target.knows .father .divine .first ∧ target.knows .son .divine .second ∧
    ¬ target.knows .spirit .divine .falsehood :=
  ⟨distinct, shared, (by intro h; cases h), (by intro h; cases h),
    True.intro, True.intro, fun h => h⟩

theorem applied : target.meaning .first :=
  known_content_holds_of_divine_nature target integrated .father .divine
    (by intro h; cases h) True.intro .first True.intro

theorem equivalence : target.knows .son .divine .second ↔ target.meaning .second :=
  known_iff_true_of_divine_nature target integrated coverage .son .divine
    (by intro h; cases h) True.intro .second

theorem old_coverage_api : target.knows .spirit .divine .second :=
  known_of_true_of_divine_nature target coverage .spirit .divine
    (by intro h; cases h) True.intro .second True.intro

-- Removing source correction preserves reflection and semantic preservation.
def corruptSource : KnowledgeSoundnessContext := ⟨Fact, holds, fun _ => True⟩
def excessive : KnowledgeModel ontology := ⟨Content, meaning, fun _ _ _ => True⟩
def corruptRepresentation : KnowledgeSoundnessRepresentation corruptSource excessive :=
  ⟨fun c f => f = encode c⟩

theorem corrupt_reflection : ∀ p n c, excessive.knows p n c →
    ∃ f, corruptSource.knownByGod f ∧ corruptRepresentation.represents c f :=
  fun _ _ c _ => ⟨encode c, True.intro, rfl⟩

theorem corrupt_semantic : ∀ c f, corruptRepresentation.represents c f →
    corruptSource.holds f → excessive.meaning c := by
  intro c f hl hf
  cases hl
  cases c <;> exact hf

theorem attributed_without_truth : (scripture corruptSource).affirmed .perfectKnowledgeJob3716 ∧
    ¬ BiblicalKnowledgeSoundness corruptSource :=
  ⟨True.intro, fun h => h.job3716 .falsehood True.intro⟩

theorem excessive_not_sound : ¬ DivineKnowledgeSoundness excessive := fun h =>
  h.sound .father .divine (by intro h; cases h) True.intro .falsehood True.intro

theorem coverage_without_soundness : DivineKnowledgeCoverage excessive ∧
    ¬ DivineKnowledgeSoundness excessive :=
  ⟨⟨fun _ _ _ _ _ _ => True.intro⟩, excessive_not_sound⟩

-- Each personal reflection is independently necessary. Other names retain soundness.
def added (role : Person) : KnowledgeModel ontology where
  Content := Content
  meaning := meaning
  knows p n c := meaning c ∨ (p = role ∧ n = .divine ∧ c = .falsehood)
def addedRepresentation (role : Person) : KnowledgeSoundnessRepresentation source (added role) :=
  ⟨fun c f => f = encode c⟩

theorem added_semantic (role : Person) : ∀ c f, (addedRepresentation role).represents c f →
    source.holds f → (added role).meaning c := semantic

theorem other_reflection (role p : Person) (hp : p ≠ role) : ∀ c,
    (added role).knows p .divine c →
    ∃ f, source.knownByGod f ∧ (addedRepresentation role).represents c f := by
  intro c hc
  rcases hc with hc | ⟨he, _, _⟩
  · exact reflection p .divine c hc
  · exact False.elim (hp he)

theorem missing_reflection (role : Person) : ¬ (∀ c,
    (added role).knows role .divine c →
    ∃ f, source.knownByGod f ∧ (addedRepresentation role).represents c f) := by
  intro h
  obtain ⟨f, hf, he⟩ := h .falsehood (Or.inr ⟨rfl, rfl, rfl⟩)
  cases he
  exact hf

theorem added_not_sound (role : Person) (hRole : role ≠ .outsider) :
    ¬ DivineKnowledgeSoundness (added role) := fun h =>
  h.sound role .divine hRole True.intro .falsehood (Or.inr ⟨rfl, rfl, rfl⟩)

theorem father_missing : ¬ DivineKnowledgeSoundness (added .father) ∧
    ¬ (∀ c, (added .father).knows .father .divine c →
      ∃ f, source.knownByGod f ∧ (addedRepresentation .father).represents c f) ∧
    (∀ c, (added .father).knows .son .divine c →
      ∃ f, source.knownByGod f ∧ (addedRepresentation .father).represents c f) ∧
    (∀ c, (added .father).knows .spirit .divine c →
      ∃ f, source.knownByGod f ∧ (addedRepresentation .father).represents c f) :=
  ⟨added_not_sound .father (by intro h; cases h), missing_reflection .father,
    other_reflection .father .son (by intro h; cases h),
    other_reflection .father .spirit (by intro h; cases h)⟩

theorem son_missing : ¬ DivineKnowledgeSoundness (added .son) ∧
    ¬ (∀ c, (added .son).knows .son .divine c →
      ∃ f, source.knownByGod f ∧ (addedRepresentation .son).represents c f) ∧
    (∀ c, (added .son).knows .father .divine c →
      ∃ f, source.knownByGod f ∧ (addedRepresentation .son).represents c f) ∧
    (∀ c, (added .son).knows .spirit .divine c →
      ∃ f, source.knownByGod f ∧ (addedRepresentation .son).represents c f) :=
  ⟨added_not_sound .son (by intro h; cases h), missing_reflection .son,
    other_reflection .son .father (by intro h; cases h),
    other_reflection .son .spirit (by intro h; cases h)⟩

theorem spirit_missing : ¬ DivineKnowledgeSoundness (added .spirit) ∧
    ¬ (∀ c, (added .spirit).knows .spirit .divine c →
      ∃ f, source.knownByGod f ∧ (addedRepresentation .spirit).represents c f) ∧
    (∀ c, (added .spirit).knows .father .divine c →
      ∃ f, source.knownByGod f ∧ (addedRepresentation .spirit).represents c f) ∧
    (∀ c, (added .spirit).knows .son .divine c →
      ∃ f, source.knownByGod f ∧ (addedRepresentation .spirit).represents c f) :=
  ⟨added_not_sound .spirit (by intro h; cases h), missing_reflection .spirit,
    other_reflection .spirit .father (by intro h; cases h),
    other_reflection .spirit .son (by intro h; cases h)⟩

-- Correct source + reflection do not imply semantic preservation.
def misleading : KnowledgeSoundnessRepresentation source excessive := ⟨fun _ f => f = .first⟩

theorem misleading_reflection : ∀ p n c, excessive.knows p n c →
    ∃ f, source.knownByGod f ∧ misleading.represents c f :=
  fun _ _ _ _ => ⟨.first, True.intro, rfl⟩

theorem misleading_not_semantic : ¬ (∀ c f, misleading.represents c f →
    source.holds f → excessive.meaning c) :=
  fun h => h .falsehood .first rfl True.intro

-- Separate existential witnesses cannot replace the joint witness.
def excessiveRepresentation : KnowledgeSoundnessRepresentation source excessive :=
  ⟨fun c f => f = encode c⟩

theorem split_witnesses : (∃ f, source.knownByGod f) ∧
    (∃ f, excessiveRepresentation.represents .falsehood f) ∧
    ¬ (∃ f, source.knownByGod f ∧ excessiveRepresentation.represents .falsehood f) := by
  refine ⟨⟨.first, True.intro⟩, ⟨.falsehood, rfl⟩, ?_⟩
  intro ⟨f, hf, he⟩
  cases he
  exact hf

theorem old_transport_insufficient :
    (∀ p n c f, excessiveRepresentation.represents c f → source.knownByGod f →
      excessive.knows p n c) ∧
    (∀ c, excessive.meaning c → ∃ f, source.holds f ∧ excessiveRepresentation.represents c f) ∧
    ¬ (∀ c, excessive.knows .father .divine c →
      ∃ f, source.knownByGod f ∧ excessiveRepresentation.represents c f) ∧
    ¬ DivineKnowledgeSoundness excessive := by
  refine ⟨(fun _ _ _ _ _ _ => True.intro), ?_, ?_, excessive_not_sound⟩
  · intro c hc
    refine ⟨encode c, ?_, rfl⟩
    cases c <;> exact hc
  · intro h
    obtain ⟨f, hf, he⟩ := h .falsehood True.intro
    cases he
    exact hf

-- A nonvacuous sound model can leave a true content unknown.
def partialTarget : KnowledgeModel ontology := ⟨Content, meaning, fun _ _ c => c = .first⟩

theorem partial_sound : DivineKnowledgeSoundness partialTarget := by
  constructor
  intro _ _ _ _ c hc
  cases hc
  exact True.intro

theorem sound_without_coverage : DivineKnowledgeSoundness partialTarget ∧
    partialTarget.knows .father .divine .first ∧ partialTarget.meaning .second ∧
    ¬ DivineKnowledgeCoverage partialTarget := by
  refine ⟨partial_sound, rfl, True.intro, ?_⟩
  intro h
  have he := h.covers .father .divine (by intro h; cases h) True.intro .second True.intro
  cases he

-- A fourth qualified person breaks exhaustivity but not canonical indexing.
def fourthOntology : Ontology := { ontology with hasNature := fun _ n => n = .divine }
def fourthTrinity : TrinityContext fourthOntology := ⟨.father, .son, .spirit, .divine⟩
def fourthTarget : KnowledgeModel fourthOntology := ⟨Content, meaning,
  fun p _ c => meaning c ∨ p = .outsider⟩

theorem fourth_canonical : CanonicalPossessedDivineNature fourthTrinity :=
  fun _ _ hn _ => hn

theorem fourth_named :
    (∀ c, fourthTarget.knows .father .divine c → fourthTarget.meaning c) ∧
    (∀ c, fourthTarget.knows .son .divine c → fourthTarget.meaning c) ∧
    (∀ c, fourthTarget.knows .spirit .divine c → fourthTarget.meaning c) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro _ h <;> rcases h with h | h
  all_goals first | exact h | cases h

theorem fourth_not_exhaustive : ¬ fourthTrinity.Exhaustive := by
  intro h
  rcases h .outsider ⟨.divine, rfl, True.intro⟩ with h | h | h <;> cases h

theorem fourth_not_sound : ¬ DivineKnowledgeSoundness fourthTarget :=
  fun h => h.sound .outsider .divine rfl True.intro .falsehood (Or.inr rfl)

-- Another possessed divine index breaks canonicity while names remain exhaustive.
def extraOntology : Ontology := { ontology with
  hasNature := fun p n => p ≠ .outsider ∧ (n = .divine ∨ n = .extra) }
def extraTrinity : TrinityContext extraOntology := ⟨.father, .son, .spirit, .divine⟩
def extraTarget : KnowledgeModel extraOntology := ⟨Content, meaning,
  fun _ n c => meaning c ∨ n = .extra⟩

theorem extra_exhaustive : extraTrinity.Exhaustive := by
  intro p ⟨_, ⟨hp, _⟩, _⟩
  cases p with
  | father => exact Or.inl rfl
  | son => exact Or.inr (Or.inl rfl)
  | spirit => exact Or.inr (Or.inr rfl)
  | outsider => exact False.elim (hp rfl)

theorem extra_named : ∀ p c, extraTarget.knows p .divine c → extraTarget.meaning c := by
  intro _ _ h
  rcases h with h | h
  · exact h
  · cases h

theorem extra_not_canonical : ¬ CanonicalPossessedDivineNature extraTrinity := by
  intro h
  have he := h .father .extra ⟨(by intro h; cases h), Or.inr rfl⟩ True.intro
  cases he

theorem extra_not_sound : ¬ DivineKnowledgeSoundness extraTarget := fun h =>
  h.sound .father .extra ⟨(by intro h; cases h), Or.inr rfl⟩ True.intro
    .falsehood (Or.inr rfl)

theorem unowned_allowed : CanonicalPossessedDivineNature trinity ∧
    ontology.isDivineNature .unowned ∧ (∀ p, ¬ ontology.hasNature p .unowned) ∧
    Nature.unowned ≠ .divine ∧ DivineKnowledgeSoundness target :=
  ⟨canonical, True.intro, (fun _ h => h), (by intro h; cases h), integrated⟩

-- Synthetic human-index errors are not doctrinal claims about Christ.
def humanTarget : KnowledgeModel ontology := ⟨Content, meaning,
  fun _ n c => meaning c ∨ n = .human⟩

theorem human_sound : DivineKnowledgeSoundness humanTarget := by
  constructor
  intro p n hn hd c hc
  have he := canonical p n hn hd
  cases he
  rcases hc with hc | he
  · exact hc
  · cases he

theorem human_not_automatically_correct : ontology.isHumanNature .human ∧
    ontology.hasNature .son .human ∧ humanTarget.knows .son .human .falsehood ∧
    ¬ humanTarget.meaning .falsehood ∧ DivineKnowledgeSoundness humanTarget :=
  ⟨True.intro, rfl, Or.inr rfl, (fun h => h), human_sound⟩

def overlapOntology : Ontology := { ontology with isHumanNature := fun _ => True }
def overlapTrinity : TrinityContext overlapOntology := ⟨.father, .son, .spirit, .divine⟩
def overlapTarget : KnowledgeModel overlapOntology := ⟨Content, meaning, fun _ _ c => meaning c⟩

theorem overlap_allowed : overlapOntology.isHumanNature .divine ∧
    overlapTrinity.Distinct ∧ overlapTrinity.ShareDivineNature ∧
    CanonicalPossessedDivineNature overlapTrinity ∧ DivineKnowledgeSoundness overlapTarget :=
  ⟨True.intro, distinct, shared, canonical, ⟨fun _ _ _ _ _ h => h⟩⟩

def believes (_ : Person) (_ : Content) : Prop := True
def affirms (_ : Person) (_ : Content) : Prop := True

theorem belief_and_speech_separate : DivineKnowledgeSoundness target ∧
    believes .father .falsehood ∧ affirms .father .falsehood ∧ ¬ meaning .falsehood :=
  ⟨integrated, True.intro, True.intro, fun h => h⟩

-- No qualified pairs: soundness does not authenticate the named referents.
def noDivine : Ontology := { ontology with isDivineNature := fun _ => False }
def noDivineTarget : KnowledgeModel noDivine := ⟨Content, meaning, fun _ _ _ => True⟩

theorem no_qualified_pairs : DivineKnowledgeSoundness noDivineTarget ∧
    ¬ (∃ p n, noDivine.hasNature p n ∧ noDivine.isDivineNature n) :=
  ⟨⟨fun _ _ _ hd => False.elim hd⟩, fun ⟨_, _, _, hd⟩ => hd⟩

def emptyOntology : Ontology where
  Person := Empty
  Nature := Empty
  hasNature p := nomatch p
  isDivineNature n := nomatch n
  isHumanNature n := nomatch n
def emptyTarget : KnowledgeModel emptyOntology where
  Content := Empty
  meaning c := nomatch c
  knows p := nomatch p

theorem empty_no_existence : DivineKnowledgeSoundness emptyTarget ∧
    ¬ Nonempty emptyOntology.Person ∧ ¬ Nonempty emptyTarget.Content :=
  ⟨⟨fun p => nomatch p⟩, (fun ⟨p⟩ => nomatch p), fun ⟨c⟩ => nomatch c⟩

-- Fact : Type 1; ontology : Type 0; Content : Type 2.
def largeSource : KnowledgeSoundnessContext.{1} := ⟨Type, fun _ => True, fun _ => True⟩
def largeTarget : KnowledgeModel.{0, 2} ontology := ⟨Type 1, fun _ => True, fun _ _ _ => True⟩
def largeRepresentation : KnowledgeSoundnessRepresentation largeSource largeTarget :=
  ⟨fun _ _ => True⟩

theorem independent_universes : DivineKnowledgeSoundness largeTarget :=
  divine_knowledge_soundness_of_scripture largeSource largeTarget largeRepresentation trinity
    ⟨fun _ _ => True.intro⟩
    (fun _ _ => ⟨Unit, True.intro, True.intro⟩)
    (fun _ _ => ⟨Unit, True.intro, True.intro⟩)
    (fun _ _ => ⟨Unit, True.intro, True.intro⟩)
    (fun _ _ _ _ => True.intro) exhaustive canonical

-- Every control and public result must remain constructive.
/-- info: 'TheoLib.Tests.KnowledgeSoundness.premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.premise

/-- info: 'TheoLib.Tests.KnowledgeSoundness.distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.distinct

/-- info: 'TheoLib.Tests.KnowledgeSoundness.shared' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.shared

/-- info: 'TheoLib.Tests.KnowledgeSoundness.exhaustive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.exhaustive

/-- info: 'TheoLib.Tests.KnowledgeSoundness.canonical' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.canonical

/-- info: 'TheoLib.Tests.KnowledgeSoundness.reflection' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.reflection

/-- info: 'TheoLib.Tests.KnowledgeSoundness.semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.semantic

/-- info: 'TheoLib.Tests.KnowledgeSoundness.attributed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.attributed

/-- info: 'TheoLib.Tests.KnowledgeSoundness.exposed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.exposed

/-- info: 'TheoLib.Tests.KnowledgeSoundness.selected' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.selected

/-- info: 'TheoLib.Tests.KnowledgeSoundness.structural' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.structural

/-- info: 'TheoLib.Tests.KnowledgeSoundness.integrated' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.integrated

/-- info: 'TheoLib.Tests.KnowledgeSoundness.coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.coverage

/-- info: 'TheoLib.Tests.KnowledgeSoundness.substantive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.substantive

/-- info: 'TheoLib.Tests.KnowledgeSoundness.applied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.applied

/-- info: 'TheoLib.Tests.KnowledgeSoundness.equivalence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.equivalence

/-- info: 'TheoLib.Tests.KnowledgeSoundness.old_coverage_api' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.old_coverage_api

/-- info: 'TheoLib.Tests.KnowledgeSoundness.corrupt_reflection' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.corrupt_reflection

/-- info: 'TheoLib.Tests.KnowledgeSoundness.corrupt_semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.corrupt_semantic

/-- info: 'TheoLib.Tests.KnowledgeSoundness.attributed_without_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.attributed_without_truth

/-- info: 'TheoLib.Tests.KnowledgeSoundness.excessive_not_sound' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.excessive_not_sound

/-- info: 'TheoLib.Tests.KnowledgeSoundness.coverage_without_soundness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.coverage_without_soundness

/-- info: 'TheoLib.Tests.KnowledgeSoundness.added_semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.added_semantic

/-- info: 'TheoLib.Tests.KnowledgeSoundness.other_reflection' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.other_reflection

/-- info: 'TheoLib.Tests.KnowledgeSoundness.missing_reflection' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.missing_reflection

/-- info: 'TheoLib.Tests.KnowledgeSoundness.added_not_sound' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.added_not_sound

/-- info: 'TheoLib.Tests.KnowledgeSoundness.father_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.father_missing

/-- info: 'TheoLib.Tests.KnowledgeSoundness.son_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.son_missing

/-- info: 'TheoLib.Tests.KnowledgeSoundness.spirit_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.spirit_missing

/-- info: 'TheoLib.Tests.KnowledgeSoundness.misleading_reflection' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.misleading_reflection

/-- info: 'TheoLib.Tests.KnowledgeSoundness.misleading_not_semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.misleading_not_semantic

/-- info: 'TheoLib.Tests.KnowledgeSoundness.split_witnesses' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.split_witnesses

/-- info: 'TheoLib.Tests.KnowledgeSoundness.old_transport_insufficient' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.old_transport_insufficient

/-- info: 'TheoLib.Tests.KnowledgeSoundness.partial_sound' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.partial_sound

/-- info: 'TheoLib.Tests.KnowledgeSoundness.sound_without_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.sound_without_coverage

/-- info: 'TheoLib.Tests.KnowledgeSoundness.fourth_canonical' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.fourth_canonical

/-- info: 'TheoLib.Tests.KnowledgeSoundness.fourth_named' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.fourth_named

/-- info: 'TheoLib.Tests.KnowledgeSoundness.fourth_not_exhaustive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.fourth_not_exhaustive

/-- info: 'TheoLib.Tests.KnowledgeSoundness.fourth_not_sound' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.fourth_not_sound

/-- info: 'TheoLib.Tests.KnowledgeSoundness.extra_exhaustive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.extra_exhaustive

/-- info: 'TheoLib.Tests.KnowledgeSoundness.extra_named' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.extra_named

/-- info: 'TheoLib.Tests.KnowledgeSoundness.extra_not_canonical' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.extra_not_canonical

/-- info: 'TheoLib.Tests.KnowledgeSoundness.extra_not_sound' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.extra_not_sound

/-- info: 'TheoLib.Tests.KnowledgeSoundness.unowned_allowed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.unowned_allowed

/-- info: 'TheoLib.Tests.KnowledgeSoundness.human_sound' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.human_sound

/-- info: 'TheoLib.Tests.KnowledgeSoundness.human_not_automatically_correct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.human_not_automatically_correct

/-- info: 'TheoLib.Tests.KnowledgeSoundness.overlap_allowed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.overlap_allowed

/-- info: 'TheoLib.Tests.KnowledgeSoundness.belief_and_speech_separate' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.belief_and_speech_separate

/-- info: 'TheoLib.Tests.KnowledgeSoundness.no_qualified_pairs' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.no_qualified_pairs

/-- info: 'TheoLib.Tests.KnowledgeSoundness.empty_no_existence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.empty_no_existence

/-- info: 'TheoLib.Tests.KnowledgeSoundness.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.KnowledgeSoundness.independent_universes

/-- info: 'TheoLib.Scripture.KnowledgeSoundness.biblical_knowledge_soundness_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.KnowledgeSoundness.biblical_knowledge_soundness_holds

/-- info: 'TheoLib.TheologyProper.known_content_holds_of_divine_nature' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.known_content_holds_of_divine_nature

/-- info: 'TheoLib.TheologyProper.known_iff_true_of_divine_nature' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.known_iff_true_of_divine_nature

/-- info: 'TheoLib.TheologyProper.content_true_of_biblical_knowledge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.content_true_of_biblical_knowledge

/-- info: 'TheoLib.TheologyProper.divine_knowledge_soundness_of_named_soundness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.divine_knowledge_soundness_of_named_soundness

/-- info: 'TheoLib.TheologyProper.divine_knowledge_soundness_of_scripture' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.divine_knowledge_soundness_of_scripture

end TheoLib.Tests.KnowledgeSoundness
