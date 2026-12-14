import TheoLib.Prolegomena.BiblicalAuthorship
import TheoLib.Prolegomena.BiblicalDivineTruthfulness
import TheoLib.Core.Knowledge

/-! Synthetic models test logical dependencies, not errors of real writers or Scripture. -/
set_option autoImplicit false
open TheoLib.Scripture.Inspiration
open TheoLib.Prolegomena
namespace TheoLib.Tests.BiblicalAuthorship

inductive Writer where
  | alice | bob | silent
inductive Nature where
  | human | extra
inductive Text where
  | first | second | outside
inductive Content where
  | first | second | unspoken | falsehood

def ontology : Ontology where
  Person := Writer
  Nature := Nature
  hasNature _ n := n = .human
  isHumanNature n := n = .human
  isDivineNature _ := False

theorem human (p : Writer) : ontology.HasHumanNature p := ⟨.human, rfl, rfl⟩

def meaning : Content → Prop
  | .first => True
  | .second => True
  | .unspoken => True
  | .falsehood => False

def spoken : Content → Prop
  | .first => True
  | .second => True
  | .unspoken => False
  | .falsehood => False

def says (t : Text) (c : Content) : Prop :=
  (t = .first ∧ c = .first) ∨ (t = .second ∧ c = .second)
def contributes (p : Writer) (t : Text) : Prop :=
  (p = .alice ∧ t = .first) ∨ (p = .bob ∧ t = .second)

def source : ScripturalAuthorshipContext ontology where
  Text := Text
  Content := Content
  isScripture t := t ≠ .outside
  inspired t := t ≠ .outside
  asserts := says
  meaning := meaning
  contributed := contributes
  communicatesThrough p t c := contributes p t ∧ says t c

def target : ScriptureModel := ⟨Content, meaning, spoken⟩
def attribution : DivineAffirmationModel target := ⟨spoken⟩
def representation : ScripturalAuthorshipRepresentation source target :=
  ⟨fun c t f => f = c ∧ says t f⟩

theorem inspiration : BiblicalScriptureInspiration source := ⟨fun _ h => h⟩
theorem attributed : (scripture source).affirmed .scriptureInspiredSecondTim316 := True.intro

theorem exposed : (scripture source).meaning .scriptureInspiredSecondTim316 :=
  biblical_scripture_inspiration_holds source inspiration

theorem mediation : InspiredHumanMediation source := by
  constructor
  intro t _ _ f hf
  rcases hf with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact ⟨.alice, human .alice, Or.inl ⟨rfl, rfl⟩,
      Or.inl ⟨rfl, rfl⟩, Or.inl ⟨rfl, rfl⟩⟩
  · exact ⟨.bob, human .bob, Or.inr ⟨rfl, rfl⟩,
      Or.inr ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩⟩

theorem represented : ∀ c, target.affirmed c →
    ∃ t f, source.isScripture t ∧ source.asserts t f ∧ representation.represents c t f := by
  intro c hc
  cases c with
  | first => exact ⟨.first, .first, (by intro h; cases h), Or.inl ⟨rfl, rfl⟩,
      rfl, Or.inl ⟨rfl, rfl⟩⟩
  | second => exact ⟨.second, .second, (by intro h; cases h), Or.inr ⟨rfl, rfl⟩,
      rfl, Or.inr ⟨rfl, rfl⟩⟩
  | unspoken => exact False.elim hc
  | falsehood => exact False.elim hc

theorem semantic : ∀ c t f, representation.represents c t f →
    (source.meaning f ↔ target.meaning c) := by
  intro _ _ _ ⟨rfl, _⟩
  exact ⟨fun h => h, fun h => h⟩

theorem transport : ∀ c t f p, representation.represents c t f →
    (source.meaning f ↔ target.meaning c) → ontology.HasHumanNature p →
    source.contributed p t → source.communicatesThrough p t f → attribution.affirms c := by
  intro _ _ _ _ ⟨rfl, hs⟩ _ _ _ _
  rcases hs with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> exact True.intro

theorem witness : ∃ t f p, source.isScripture t ∧ source.asserts t f ∧
    representation.represents .first t f ∧ ontology.HasHumanNature p ∧
    source.contributed p t ∧ source.communicatesThrough p t f :=
  human_mediation_of_scriptural_claim source target representation inspiration mediation
    represented .first True.intro

theorem human_nature_exposed : ∃ p n, ontology.hasNature p n ∧ ontology.isHumanNature n ∧
    source.contributed p .first ∧ source.communicatesThrough p .first .first :=
  ⟨.alice, .human, rfl, rfl, Or.inl ⟨rfl, rfl⟩,
    Or.inl ⟨rfl, rfl⟩, Or.inl ⟨rfl, rfl⟩⟩

theorem selected : attribution.affirms .second :=
  scriptural_claim_is_divine_of_biblical_inspiration source target attribution representation
    inspiration mediation represented semantic transport .second True.intro

theorem integrated_A : ScripturalAffirmationsAreDivine target attribution :=
  scriptural_affirmations_are_divine_of_biblical_inspiration source target attribution representation
    inspiration mediation represented semantic transport

theorem substantive : Writer.alice ≠ .bob ∧ Text.first ≠ .second ∧ Content.first ≠ .second ∧
    target.meaning .first ∧ target.meaning .second ∧ ¬ target.meaning .falsehood ∧
    source.contributed .alice .first ∧ source.contributed .bob .second :=
  ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h),
    True.intro, True.intro, (fun h => h), Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩⟩

-- Produce B through its existing biblical route for exactly the same S and D.
def truthSource : TheoLib.Scripture.DivineTruthfulness.DivineTruthfulnessContext :=
  ⟨Content, meaning, spoken⟩
def truthRepresentation : DivineAffirmationRepresentation truthSource target := ⟨fun c f => f = c⟩

theorem truthPremise : TheoLib.Scripture.DivineTruthfulness.BiblicalDivineTruthfulness
    truthSource .truthfulnessTitus12 := by
  constructor
  intro f hf
  cases f <;> first | exact True.intro | exact hf

theorem biblical_B : DivineTruthfulness target attribution := by
  apply divine_truthfulness_of_biblical_premise truthSource .truthfulnessTitus12
    target attribution truthRepresentation truthPremise
  · exact fun c hc => ⟨c, hc, rfl⟩
  · intro _ _ h
    cases h
    exact fun h => h

theorem scriptural_truth : ScriptureTruthfulness target :=
  scripture_truthfulness_of_divine_affirmations target attribution integrated_A biblical_B

theorem pilot_applied : target.meaning .first :=
  scriptural_claim_holds target attribution integrated_A biblical_B .first True.intro

theorem pilot_incompatibility : ¬ (target.affirmed .first ∧ target.affirmed .falsehood) :=
  incompatible_scriptural_claims_not_both_affirmed target attribution integrated_A biblical_B
    .first .falsehood (fun _ h => h)

-- Qualified source and correct semantics do not cover extra target assertions.
def enlarged : ScriptureModel := ⟨Content, meaning, fun _ => True⟩
def enlargedD : DivineAffirmationModel enlarged := ⟨spoken⟩
def enlargedR : ScripturalAuthorshipRepresentation source enlarged :=
  ⟨fun c t f => f = c ∧ says t f⟩

theorem enlarged_semantic : ∀ c t f, enlargedR.represents c t f →
    (source.meaning f ↔ enlarged.meaning c) := semantic

theorem enlarged_transport : ∀ c t f p, enlargedR.represents c t f →
    (source.meaning f ↔ enlarged.meaning c) → ontology.HasHumanNature p →
    source.contributed p t → source.communicatesThrough p t f → enlargedD.affirms c := transport

theorem representation_missing : ¬ (∀ c, enlarged.affirmed c →
    ∃ t f, source.isScripture t ∧ source.asserts t f ∧ enlargedR.represents c t f) := by
  intro h
  obtain ⟨_, _, _, _, ⟨rfl, hs⟩⟩ := h .falsehood True.intro
  rcases hs with ⟨_, he⟩ | ⟨_, he⟩ <;> cases he

theorem enlarged_not_A : ¬ ScripturalAffirmationsAreDivine enlarged enlargedD :=
  fun h => h.toDivine .falsehood True.intro

theorem enlarged_B : DivineTruthfulness enlarged enlargedD := by
  apply divine_truthfulness_of_biblical_premise truthSource .truthfulnessTitus12
    enlarged enlargedD ⟨fun c f => f = c⟩ truthPremise
  · exact fun c hc => ⟨c, hc, rfl⟩
  · intro _ _ h
    cases h
    exact fun h => h

theorem B_not_A : DivineTruthfulness enlarged enlargedD ∧
    ¬ ScripturalAffirmationsAreDivine enlarged enlargedD ∧ ¬ ScriptureTruthfulness enlarged :=
  ⟨enlarged_B, enlarged_not_A, fun h => h.sound .falsehood True.intro⟩

-- Small models isolate each required source condition.
inductive Flag where
  | on | off

def enabled : Flag → Prop
  | .on => True
  | .off => False

def smallOntology (h : Flag) : Ontology where
  Person := Unit
  Nature := Unit
  hasNature _ _ := True
  isHumanNature _ := enabled h
  isDivineNature _ := False

def smallSource (h i a d : Flag) : ScripturalAuthorshipContext (smallOntology h) where
  Text := Unit
  Content := Unit
  isScripture _ := True
  inspired _ := enabled i
  asserts _ _ := True
  meaning _ := True
  contributed _ _ := enabled a
  communicatesThrough _ _ _ := enabled d

def smallTarget : ScriptureModel := ⟨Unit, fun _ => True, fun _ => True⟩
def denied : DivineAffirmationModel smallTarget := ⟨fun _ => False⟩
def smallR (h i a d : Flag) : ScripturalAuthorshipRepresentation (smallSource h i a d) smallTarget :=
  ⟨fun _ _ _ => True⟩

theorem small_human : (smallOntology .on).HasHumanNature () := ⟨(), True.intro, True.intro⟩

theorem small_inspiration (h a d : Flag) : BiblicalScriptureInspiration (smallSource h .on a d) :=
  ⟨fun _ _ => True.intro⟩

theorem small_represented (h i a d : Flag) : ∀ c, smallTarget.affirmed c →
    ∃ t f, (smallSource h i a d).isScripture t ∧ (smallSource h i a d).asserts t f ∧
      (smallR h i a d).represents c t f :=
  fun _ _ => ⟨(), (), True.intro, True.intro, True.intro⟩

theorem small_semantic (h i a d : Flag) : ∀ c t f, (smallR h i a d).represents c t f →
    ((smallSource h i a d).meaning f ↔ smallTarget.meaning c) :=
  fun _ _ _ _ => ⟨fun h => h, fun h => h⟩

theorem denied_not_A : ¬ ScripturalAffirmationsAreDivine smallTarget denied :=
  fun h => h.toDivine () True.intro

theorem small_mediation : InspiredHumanMediation (smallSource .on .on .on .on) :=
  ⟨fun _ _ _ _ _ => ⟨(), small_human, True.intro, True.intro⟩⟩

theorem inspiration_missing : (scripture (smallSource .on .off .on .off)).affirmed
    .scriptureInspiredSecondTim316 ∧
    ¬ BiblicalScriptureInspiration (smallSource .on .off .on .off) :=
  ⟨True.intro, fun h => h.secondTim316 () True.intro⟩

theorem mediation_without_inspiration : InspiredHumanMediation (smallSource .on .off .on .off) :=
  ⟨fun _ _ hi => False.elim hi⟩

theorem no_communication_transport (i : Flag) : ∀ c t f p,
    (smallR .on i .on .off).represents c t f →
    ((smallSource .on i .on .off).meaning f ↔ smallTarget.meaning c) →
    (smallOntology .on).HasHumanNature p → (smallSource .on i .on .off).contributed p t →
    (smallSource .on i .on .off).communicatesThrough p t f → denied.affirms c :=
  fun _ _ _ _ _ _ _ _ hd => hd

theorem no_human_transport : ∀ c t f p, (smallR .off .on .on .on).represents c t f →
    ((smallSource .off .on .on .on).meaning f ↔ smallTarget.meaning c) →
    (smallOntology .off).HasHumanNature p → (smallSource .off .on .on .on).contributed p t →
    (smallSource .off .on .on .on).communicatesThrough p t f → denied.affirms c :=
  fun _ _ _ _ _ _ ⟨_, _, hh⟩ => False.elim hh

theorem no_contribution_transport : ∀ c t f p, (smallR .on .on .off .on).represents c t f →
    ((smallSource .on .on .off .on).meaning f ↔ smallTarget.meaning c) →
    (smallOntology .on).HasHumanNature p → (smallSource .on .on .off .on).contributed p t →
    (smallSource .on .on .off .on).communicatesThrough p t f → denied.affirms c :=
  fun _ _ _ _ _ _ _ ha => False.elim ha

theorem missing_component (h a d : Flag)
    (hm : ¬ (enabled h ∧ enabled a ∧ enabled d)) :
    ¬ InspiredHumanMediation (smallSource h .on a d) := by
  intro m
  obtain ⟨_, ⟨_, _, hh⟩, ha, hd⟩ := m.mediates () True.intro True.intro () True.intro
  exact hm ⟨hh, ha, hd⟩

theorem human_indispensable :
    (∃ p, (smallSource .off .on .on .on).contributed p () ∧
      (smallSource .off .on .on .on).communicatesThrough p () ()) ∧
    ¬ InspiredHumanMediation (smallSource .off .on .on .on) ∧
    ¬ ScripturalAffirmationsAreDivine smallTarget denied :=
  ⟨⟨(), True.intro, True.intro⟩,
    missing_component .off .on .on (fun ⟨h, _, _⟩ => h), denied_not_A⟩

theorem contribution_indispensable :
    (∃ p, (smallOntology .on).HasHumanNature p ∧
      (smallSource .on .on .off .on).communicatesThrough p () ()) ∧
    ¬ InspiredHumanMediation (smallSource .on .on .off .on) ∧
    ¬ ScripturalAffirmationsAreDivine smallTarget denied :=
  ⟨⟨(), small_human, True.intro⟩,
    missing_component .on .off .on (fun ⟨_, h, _⟩ => h), denied_not_A⟩

theorem communication_indispensable :
    (∃ p, (smallOntology .on).HasHumanNature p ∧
      (smallSource .on .on .on .off).contributed p ()) ∧
    ¬ InspiredHumanMediation (smallSource .on .on .on .off) ∧
    ¬ ScripturalAffirmationsAreDivine smallTarget denied :=
  ⟨⟨(), small_human, True.intro⟩,
    missing_component .on .on .off (fun ⟨_, _, h⟩ => h), denied_not_A⟩

theorem transport_missing : ¬ (∀ c t f p, (smallR .on .on .on .on).represents c t f →
    ((smallSource .on .on .on .on).meaning f ↔ smallTarget.meaning c) →
    (smallOntology .on).HasHumanNature p → (smallSource .on .on .on .on).contributed p t →
    (smallSource .on .on .on .on).communicatesThrough p t f → denied.affirms c) :=
  fun h => h () () () () True.intro ⟨fun h => h, fun h => h⟩
    small_human True.intro True.intro

-- Equivalent interpretations do not supply their truth.
def falseSource : ScripturalAuthorshipContext (smallOntology .on) :=
  { smallSource .on .on .on .on with meaning := fun _ => False }
def falseTarget : ScriptureModel := ⟨Unit, fun _ => False, fun _ => True⟩
def falseD : DivineAffirmationModel falseTarget := ⟨fun _ => True⟩
def falseR : ScripturalAuthorshipRepresentation falseSource falseTarget := ⟨fun _ _ _ => True⟩

theorem A_without_B : ScripturalAffirmationsAreDivine falseTarget falseD :=
  scriptural_affirmations_are_divine_of_biblical_inspiration falseSource falseTarget falseD falseR
    ⟨(small_inspiration .on .on .on).secondTim316⟩ ⟨small_mediation.mediates⟩
    (small_represented .on .on .on .on)
    (fun _ _ _ _ => ⟨fun h => h, fun h => h⟩) (fun _ _ _ _ _ _ _ _ _ => True.intro)

theorem false_B_missing : ¬ DivineTruthfulness falseTarget falseD ∧ ¬ ScriptureTruthfulness falseTarget :=
  ⟨(fun h => h.sound () True.intro), fun h => h.sound () True.intro⟩

-- All other conditions can hold when the supplied interpretations disagree.
def mismatchD : DivineAffirmationModel falseTarget := ⟨fun _ => False⟩
def mismatchR : ScripturalAuthorshipRepresentation (smallSource .on .on .on .on) falseTarget :=
  ⟨fun _ _ _ => True⟩

theorem mismatch_representation : ∀ c, falseTarget.affirmed c →
    ∃ t f, (smallSource .on .on .on .on).isScripture t ∧
      (smallSource .on .on .on .on).asserts t f ∧ mismatchR.represents c t f :=
  small_represented .on .on .on .on

theorem mismatch_transport : ∀ c t f p, mismatchR.represents c t f →
    ((smallSource .on .on .on .on).meaning f ↔ falseTarget.meaning c) →
    (smallOntology .on).HasHumanNature p → (smallSource .on .on .on .on).contributed p t →
    (smallSource .on .on .on .on).communicatesThrough p t f → mismatchD.affirms c :=
  fun _ _ _ _ _ he => False.elim (he.mp True.intro)

theorem meaning_missing : ¬ (∀ c t f, mismatchR.represents c t f →
    ((smallSource .on .on .on .on).meaning f ↔ falseTarget.meaning c)) :=
  fun h => (h () () () True.intro).mp True.intro

theorem mismatch_not_A : ¬ ScripturalAffirmationsAreDivine falseTarget mismatchD :=
  fun h => h.toDivine () True.intro

-- Human, contributor and communicator cannot be different witnesses.
inductive SplitPerson where
  | humanOnly | contributorOnly | communicatorOnly

def splitOntology : Ontology where
  Person := SplitPerson
  Nature := Unit
  hasNature p _ := p = .humanOnly
  isHumanNature _ := True
  isDivineNature _ := False

def splitSource : ScripturalAuthorshipContext splitOntology where
  Text := Unit
  Content := Unit
  isScripture _ := True
  inspired _ := True
  asserts _ _ := True
  meaning _ := True
  contributed p _ := p = .contributorOnly
  communicatesThrough p _ _ := p = .communicatorOnly

def splitR : ScripturalAuthorshipRepresentation splitSource smallTarget := ⟨fun _ _ _ => True⟩

theorem split_inspiration : BiblicalScriptureInspiration splitSource := ⟨fun _ _ => True.intro⟩

theorem split_representation : ∀ c, smallTarget.affirmed c →
    ∃ t f, splitSource.isScripture t ∧ splitSource.asserts t f ∧ splitR.represents c t f :=
  fun _ _ => ⟨(), (), True.intro, True.intro, True.intro⟩

theorem split_semantic : ∀ c t f, splitR.represents c t f →
    (splitSource.meaning f ↔ smallTarget.meaning c) :=
  fun _ _ _ _ => ⟨fun h => h, fun h => h⟩

theorem split_transport : ∀ c t f p, splitR.represents c t f →
    (splitSource.meaning f ↔ smallTarget.meaning c) → splitOntology.HasHumanNature p →
    splitSource.contributed p t → splitSource.communicatesThrough p t f → denied.affirms c := by
  intro _ _ _ _ _ _ ⟨_, hh, _⟩ ha
  cases hh
  cases ha

theorem split_people : (∃ p, splitOntology.HasHumanNature p) ∧
    (∃ p, splitSource.contributed p ()) ∧ (∃ p, splitSource.communicatesThrough p () ()) ∧
    ¬ (∃ p, splitOntology.HasHumanNature p ∧ splitSource.contributed p () ∧
      splitSource.communicatesThrough p () ()) := by
  refine ⟨⟨.humanOnly, (), rfl, True.intro⟩, ⟨.contributorOnly, rfl⟩,
    ⟨.communicatorOnly, rfl⟩, ?_⟩
  intro ⟨_, ⟨_, hh, _⟩, ha, _⟩
  cases hh
  cases ha

theorem split_mediation_missing : ¬ InspiredHumanMediation splitSource := by
  intro h
  exact split_people.2.2.2 (h.mediates () True.intro True.intro () True.intro)

-- An inspired canonical text cannot lend its qualification to another text.
inductive SplitText where
  | canonical | outside

def separatedTexts : ScripturalAuthorshipContext (smallOntology .on) where
  Text := SplitText
  Content := Unit
  isScripture t := t = .canonical
  inspired t := t = .canonical
  asserts t _ := t = .outside
  meaning _ := True
  contributed _ _ := True
  communicatesThrough _ _ _ := False

def separatedR : ScripturalAuthorshipRepresentation separatedTexts smallTarget :=
  ⟨fun _ t _ => t = .outside⟩

theorem separated_inspiration : BiblicalScriptureInspiration separatedTexts := ⟨fun _ h => h⟩

theorem separated_mediation : InspiredHumanMediation separatedTexts := by
  constructor
  intro _ hs _ _ ha
  cases hs
  cases ha

theorem separated_semantic : ∀ c t f, separatedR.represents c t f →
    (separatedTexts.meaning f ↔ smallTarget.meaning c) :=
  fun _ _ _ _ => ⟨fun h => h, fun h => h⟩

theorem separated_transport : ∀ c t f p, separatedR.represents c t f →
    (separatedTexts.meaning f ↔ smallTarget.meaning c) → (smallOntology .on).HasHumanNature p →
    separatedTexts.contributed p t → separatedTexts.communicatesThrough p t f → denied.affirms c :=
  fun _ _ _ _ _ _ _ _ h => h

theorem split_texts : (∃ t, separatedTexts.isScripture t) ∧
    (∃ t f, separatedTexts.asserts t f) ∧ (∃ t f, separatedR.represents () t f) ∧
    ¬ (∃ t f, separatedTexts.isScripture t ∧ separatedTexts.asserts t f ∧
      separatedR.represents () t f) := by
  refine ⟨⟨.canonical, rfl⟩, ⟨.outside, (), rfl⟩, ⟨.outside, (), rfl⟩, ?_⟩
  intro ⟨_, _, hs, ha, _⟩
  cases hs
  cases ha

theorem outside_not_inspired : ¬ separatedTexts.inspired .outside := by intro h; cases h

-- Likewise, an asserted content cannot be replaced by a different represented content.
inductive SplitContent where
  | asserted | represented

def separatedContents : ScripturalAuthorshipContext (smallOntology .on) where
  Text := Unit
  Content := SplitContent
  isScripture _ := True
  inspired _ := True
  asserts _ f := f = .asserted
  meaning _ := True
  contributed _ _ := True
  communicatesThrough _ _ f := f = .asserted

def separatedContentR : ScripturalAuthorshipRepresentation separatedContents smallTarget :=
  ⟨fun _ _ f => f = .represented⟩

theorem content_inspiration : BiblicalScriptureInspiration separatedContents := ⟨fun _ _ => True.intro⟩

theorem content_mediation : InspiredHumanMediation separatedContents :=
  ⟨fun _ _ _ _ ha => ⟨(), small_human, True.intro, ha⟩⟩

theorem content_semantic : ∀ c t f, separatedContentR.represents c t f →
    (separatedContents.meaning f ↔ smallTarget.meaning c) :=
  fun _ _ _ _ => ⟨fun h => h, fun h => h⟩

theorem content_transport : ∀ c t f p, separatedContentR.represents c t f →
    (separatedContents.meaning f ↔ smallTarget.meaning c) → (smallOntology .on).HasHumanNature p →
    separatedContents.contributed p t → separatedContents.communicatesThrough p t f → denied.affirms c := by
  intro _ _ _ _ hr _ _ _ hd
  cases hr
  cases hd

theorem split_contents : (∃ f, separatedContents.asserts () f) ∧
    (∃ f, separatedContentR.represents () () f) ∧
    ¬ (∃ f, separatedContents.asserts () f ∧ separatedContentR.represents () () f) := by
  refine ⟨⟨.asserted, rfl⟩, ⟨.represented, rfl⟩, ?_⟩
  intro ⟨_, ha, hr⟩
  cases ha
  cases hr

-- Multiple human contributors remain allowed.
def multipleSource : ScripturalAuthorshipContext ontology := { source with
  contributed := fun _ _ => True
  communicatesThrough := fun _ t f => says t f }
def multipleR : ScripturalAuthorshipRepresentation multipleSource target :=
  ⟨fun c t f => f = c ∧ says t f⟩

theorem multiple_mediation : InspiredHumanMediation multipleSource :=
  ⟨fun _ _ _ _ ha => ⟨.alice, human .alice, True.intro, ha⟩⟩

theorem multiple_transport : ∀ c t f p, multipleR.represents c t f →
    (multipleSource.meaning f ↔ target.meaning c) → ontology.HasHumanNature p →
    multipleSource.contributed p t → multipleSource.communicatesThrough p t f → attribution.affirms c := by
  intro _ _ _ _ ⟨rfl, hs⟩ _ _ _ _
  rcases hs with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> exact True.intro

theorem multiple_A : ScripturalAffirmationsAreDivine target attribution :=
  scriptural_affirmations_are_divine_of_biblical_inspiration multipleSource target attribution multipleR
    ⟨inspiration.secondTim316⟩ multiple_mediation represented semantic multiple_transport

theorem multiple_not_unique : multipleSource.contributed .alice .first ∧
    multipleSource.contributed .bob .first ∧
    multipleSource.communicatesThrough .alice .first .first ∧
    multipleSource.communicatesThrough .bob .first .first ∧
    ¬ (∀ p q, multipleSource.contributed p .first → multipleSource.contributed q .first → p = q) := by
  refine ⟨True.intro, True.intro, Or.inl ⟨rfl, rfl⟩, Or.inl ⟨rfl, rfl⟩, ?_⟩
  intro h
  have he := h .alice .bob True.intro True.intro
  cases he

def occurs (_ : Text) (_ : Content) : Prop := True

theorem report_not_endorsement : occurs .first .falsehood ∧ source.asserts .first .first ∧
    ¬ source.asserts .first .falsehood ∧ ¬ attribution.affirms .falsehood := by
  refine ⟨True.intro, Or.inl ⟨rfl, rfl⟩, ?_, fun h => h⟩
  intro h
  rcases h with ⟨_, he⟩ | ⟨_, he⟩ <;> cases he

theorem false_quote_misclassification : enlarged.affirmed .falsehood ∧
    ¬ (∃ t f, source.isScripture t ∧ source.asserts t f ∧ enlargedR.represents .falsehood t f) := by
  refine ⟨True.intro, ?_⟩
  intro ⟨_, _, _, _, rfl, ha⟩
  rcases ha with ⟨_, he⟩ | ⟨_, he⟩ <;> cases he

-- Human participation gives neither divine classification nor knowledge.
def unknown : KnowledgeModel ontology := ⟨Content, meaning, fun _ _ _ => False⟩

theorem human_not_divine_or_knowing : ontology.HasHumanNature .alice ∧
    ¬ ontology.IsDivinePerson .alice ∧ target.meaning .first ∧
    ¬ unknown.knows .alice .human .first :=
  ⟨human .alice, (fun ⟨_, _, h⟩ => h), True.intro, fun h => h⟩

def overlap : Ontology := { ontology with isDivineNature := fun _ => True }

theorem classifications_can_overlap : overlap.HasHumanNature .alice ∧
    overlap.IsDivinePerson .alice := ⟨human .alice, .human, rfl, True.intro⟩

theorem no_complete_domain : target.meaning .unspoken ∧ ¬ target.affirmed .unspoken ∧
    ¬ source.isScripture .outside ∧
    ¬ (∃ c t, representation.represents c t .unspoken) := by
  refine ⟨True.intro, (fun h => h), (fun h => h rfl), ?_⟩
  intro ⟨_, _, _, ha⟩
  rcases ha with ⟨_, he⟩ | ⟨_, he⟩ <;> cases he

-- Vacuity cannot create real writers.
def nobody : Ontology where
  Person := Empty
  Nature := Unit
  hasNature p := nomatch p
  isHumanNature _ := True
  isDivineNature _ := False

def silentSource : ScripturalAuthorshipContext nobody where
  Text := Unit
  Content := Unit
  isScripture _ := True
  inspired _ := True
  asserts _ _ := False
  meaning _ := False
  contributed p := nomatch p
  communicatesThrough p := nomatch p

def silentTarget : ScriptureModel := ⟨Unit, fun _ => False, fun _ => False⟩
def silentD : DivineAffirmationModel silentTarget := ⟨fun _ => False⟩
def silentR : ScripturalAuthorshipRepresentation silentSource silentTarget := ⟨fun _ _ _ => False⟩

theorem silent_mediation : InspiredHumanMediation silentSource := ⟨fun _ _ _ _ ha => False.elim ha⟩

theorem silent_A : ScripturalAffirmationsAreDivine silentTarget silentD :=
  scriptural_affirmations_are_divine_of_biblical_inspiration silentSource silentTarget silentD silentR
    ⟨fun _ _ => True.intro⟩ silent_mediation (fun _ hc => False.elim hc)
    (fun _ _ _ hr => False.elim hr) (fun _ _ _ p => nomatch p)

theorem silent_no_writers : ScripturalAffirmationsAreDivine silentTarget silentD ∧
    ¬ Nonempty nobody.Person ∧ ¬ (∃ c, silentTarget.affirmed c) :=
  ⟨silent_A, (fun ⟨p⟩ => nomatch p), fun ⟨_, h⟩ => h⟩

def emptySource : ScripturalAuthorshipContext nobody where
  Text := Empty
  Content := Empty
  isScripture t := nomatch t
  inspired t := nomatch t
  asserts t := nomatch t
  meaning c := nomatch c
  contributed p := nomatch p
  communicatesThrough p := nomatch p

def emptyTarget : ScriptureModel where
  Claim := Empty
  meaning c := nomatch c
  affirmed c := nomatch c

def emptyD : DivineAffirmationModel emptyTarget where
  affirms c := nomatch c

def emptyR : ScripturalAuthorshipRepresentation emptySource emptyTarget where
  represents c := nomatch c

theorem empty_A : ScripturalAffirmationsAreDivine emptyTarget emptyD :=
  scriptural_affirmations_are_divine_of_biblical_inspiration emptySource emptyTarget emptyD emptyR
    ⟨fun t => nomatch t⟩ ⟨fun t => nomatch t⟩ (fun c => nomatch c)
    (fun c => nomatch c) (fun c => nomatch c)

theorem empty_no_existence : ScripturalAffirmationsAreDivine emptyTarget emptyD ∧
    ¬ Nonempty nobody.Person ∧ ¬ Nonempty emptySource.Text ∧ ¬ Nonempty emptyTarget.Claim :=
  ⟨empty_A, (fun ⟨p⟩ => nomatch p), (fun ⟨t⟩ => nomatch t), fun ⟨c⟩ => nomatch c⟩

theorem conditional_writer_exists : Nonempty ontology.Person := by
  obtain ⟨_, _, p, _, _, _, _, _, _⟩ := witness
  exact ⟨p⟩

-- Ontology : Type 0; text : Type 1; content : Type 2; target claim : Type 3.
def largeSource : ScripturalAuthorshipContext.{0, 1, 2} (smallOntology .on) where
  Text := Type
  Content := Type 1
  isScripture _ := True
  inspired _ := True
  asserts _ _ := True
  meaning _ := True
  contributed _ _ := True
  communicatesThrough _ _ _ := True

def largeTarget : ScriptureModel.{3} := ⟨Type 2, fun _ => True, fun _ => True⟩
def largeD : DivineAffirmationModel largeTarget := ⟨fun _ => True⟩
def largeR : ScripturalAuthorshipRepresentation largeSource largeTarget := ⟨fun _ _ _ => True⟩

theorem independent_universes : ScripturalAffirmationsAreDivine largeTarget largeD :=
  scriptural_affirmations_are_divine_of_biblical_inspiration largeSource largeTarget largeD largeR
    ⟨fun _ _ => True.intro⟩
    ⟨fun _ _ _ _ _ => ⟨(), small_human, True.intro, True.intro⟩⟩
    (fun _ _ => ⟨Unit, Type, True.intro, True.intro, True.intro⟩)
    (fun _ _ _ _ => ⟨fun h => h, fun h => h⟩)
    (fun _ _ _ _ _ _ _ _ _ => True.intro)

-- A does not require all divine communication to lie in the target domain.
def widerSource : ScripturalAuthorshipContext ontology := { source with
  contributed := fun p t => source.contributed p t ∨ (p = .alice ∧ t = .outside)
  communicatesThrough := fun p t f => source.communicatesThrough p t f ∨
    (p = .alice ∧ t = .outside ∧ f = .unspoken) }
def widerR : ScripturalAuthorshipRepresentation widerSource target :=
  ⟨fun c t f => f = c ∧ says t f⟩

theorem wider_A : ScripturalAffirmationsAreDivine target attribution :=
  scriptural_affirmations_are_divine_of_biblical_inspiration widerSource target attribution
    widerR ⟨inspiration.secondTim316⟩
    (by
      constructor
      intro t hs hi f ha
      obtain ⟨p, hh, hp, hd⟩ := mediation.mediates t hs hi f ha
      exact ⟨p, hh, Or.inl hp, Or.inl hd⟩)
    represented semantic
    (by
      intro _ _ _ _ ⟨rfl, hs⟩ _ _ _ _
      rcases hs with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> exact True.intro)

theorem unrepresented_communication :
    widerSource.communicatesThrough .alice .outside .unspoken ∧
    widerSource.contributed .alice .outside ∧ ontology.HasHumanNature .alice ∧
    ¬ target.affirmed .unspoken ∧ ¬ (∃ c t, widerR.represents c t .unspoken) :=
  ⟨Or.inr ⟨rfl, rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, human .alice,
    (fun h => h), no_complete_domain.2.2.2⟩

theorem no_single_writer : ¬ (∃ p, source.contributed p .first ∧ source.contributed p .second) := by
  intro ⟨p, hFirst, hSecond⟩
  have hp : p = .alice := by
    rcases hFirst with ⟨hp, _⟩ | ⟨_, ht⟩
    · exact hp
    · cases ht
  cases hp
  rcases hSecond with ⟨_, ht⟩ | ⟨hp, _⟩
  · cases ht
  · cases hp

/-- info: 'TheoLib.Tests.BiblicalAuthorship.human' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.human

/-- info: 'TheoLib.Tests.BiblicalAuthorship.inspiration' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.inspiration

/-- info: 'TheoLib.Tests.BiblicalAuthorship.attributed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.attributed

/-- info: 'TheoLib.Tests.BiblicalAuthorship.exposed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.exposed

/-- info: 'TheoLib.Tests.BiblicalAuthorship.mediation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.mediation

/-- info: 'TheoLib.Tests.BiblicalAuthorship.represented' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.represented

/-- info: 'TheoLib.Tests.BiblicalAuthorship.semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.semantic

/-- info: 'TheoLib.Tests.BiblicalAuthorship.transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.transport

/-- info: 'TheoLib.Tests.BiblicalAuthorship.witness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.witness

/-- info: 'TheoLib.Tests.BiblicalAuthorship.human_nature_exposed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.human_nature_exposed

/-- info: 'TheoLib.Tests.BiblicalAuthorship.selected' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.selected

/-- info: 'TheoLib.Tests.BiblicalAuthorship.integrated_A' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.integrated_A

/-- info: 'TheoLib.Tests.BiblicalAuthorship.substantive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.substantive

/-- info: 'TheoLib.Tests.BiblicalAuthorship.truthPremise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.truthPremise

/-- info: 'TheoLib.Tests.BiblicalAuthorship.biblical_B' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.biblical_B

/-- info: 'TheoLib.Tests.BiblicalAuthorship.scriptural_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.scriptural_truth

/-- info: 'TheoLib.Tests.BiblicalAuthorship.pilot_applied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.pilot_applied

/-- info: 'TheoLib.Tests.BiblicalAuthorship.pilot_incompatibility' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.pilot_incompatibility

/-- info: 'TheoLib.Tests.BiblicalAuthorship.enlarged_semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.enlarged_semantic

/-- info: 'TheoLib.Tests.BiblicalAuthorship.enlarged_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.enlarged_transport

/-- info: 'TheoLib.Tests.BiblicalAuthorship.representation_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.representation_missing

/-- info: 'TheoLib.Tests.BiblicalAuthorship.enlarged_not_A' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.enlarged_not_A

/-- info: 'TheoLib.Tests.BiblicalAuthorship.enlarged_B' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.enlarged_B

/-- info: 'TheoLib.Tests.BiblicalAuthorship.B_not_A' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.B_not_A

/-- info: 'TheoLib.Tests.BiblicalAuthorship.small_human' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.small_human

/-- info: 'TheoLib.Tests.BiblicalAuthorship.small_inspiration' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.small_inspiration

/-- info: 'TheoLib.Tests.BiblicalAuthorship.small_represented' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.small_represented

/-- info: 'TheoLib.Tests.BiblicalAuthorship.small_semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.small_semantic

/-- info: 'TheoLib.Tests.BiblicalAuthorship.denied_not_A' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.denied_not_A

/-- info: 'TheoLib.Tests.BiblicalAuthorship.small_mediation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.small_mediation

/-- info: 'TheoLib.Tests.BiblicalAuthorship.inspiration_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.inspiration_missing

/-- info: 'TheoLib.Tests.BiblicalAuthorship.mediation_without_inspiration' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.mediation_without_inspiration

/-- info: 'TheoLib.Tests.BiblicalAuthorship.no_communication_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.no_communication_transport

/-- info: 'TheoLib.Tests.BiblicalAuthorship.no_human_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.no_human_transport

/-- info: 'TheoLib.Tests.BiblicalAuthorship.no_contribution_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.no_contribution_transport

/-- info: 'TheoLib.Tests.BiblicalAuthorship.missing_component' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.missing_component

/-- info: 'TheoLib.Tests.BiblicalAuthorship.human_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.human_indispensable

/-- info: 'TheoLib.Tests.BiblicalAuthorship.contribution_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.contribution_indispensable

/-- info: 'TheoLib.Tests.BiblicalAuthorship.communication_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.communication_indispensable

/-- info: 'TheoLib.Tests.BiblicalAuthorship.transport_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.transport_missing

/-- info: 'TheoLib.Tests.BiblicalAuthorship.A_without_B' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.A_without_B

/-- info: 'TheoLib.Tests.BiblicalAuthorship.false_B_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.false_B_missing

/-- info: 'TheoLib.Tests.BiblicalAuthorship.mismatch_representation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.mismatch_representation

/-- info: 'TheoLib.Tests.BiblicalAuthorship.mismatch_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.mismatch_transport

/-- info: 'TheoLib.Tests.BiblicalAuthorship.meaning_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.meaning_missing

/-- info: 'TheoLib.Tests.BiblicalAuthorship.mismatch_not_A' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.mismatch_not_A

/-- info: 'TheoLib.Tests.BiblicalAuthorship.split_inspiration' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.split_inspiration

/-- info: 'TheoLib.Tests.BiblicalAuthorship.split_representation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.split_representation

/-- info: 'TheoLib.Tests.BiblicalAuthorship.split_semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.split_semantic

/-- info: 'TheoLib.Tests.BiblicalAuthorship.split_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.split_transport

/-- info: 'TheoLib.Tests.BiblicalAuthorship.split_people' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.split_people

/-- info: 'TheoLib.Tests.BiblicalAuthorship.split_mediation_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.split_mediation_missing

/-- info: 'TheoLib.Tests.BiblicalAuthorship.separated_inspiration' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.separated_inspiration

/-- info: 'TheoLib.Tests.BiblicalAuthorship.separated_mediation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.separated_mediation

/-- info: 'TheoLib.Tests.BiblicalAuthorship.separated_semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.separated_semantic

/-- info: 'TheoLib.Tests.BiblicalAuthorship.separated_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.separated_transport

/-- info: 'TheoLib.Tests.BiblicalAuthorship.split_texts' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.split_texts

/-- info: 'TheoLib.Tests.BiblicalAuthorship.outside_not_inspired' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.outside_not_inspired

/-- info: 'TheoLib.Tests.BiblicalAuthorship.content_inspiration' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.content_inspiration

/-- info: 'TheoLib.Tests.BiblicalAuthorship.content_mediation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.content_mediation

/-- info: 'TheoLib.Tests.BiblicalAuthorship.content_semantic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.content_semantic

/-- info: 'TheoLib.Tests.BiblicalAuthorship.content_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.content_transport

/-- info: 'TheoLib.Tests.BiblicalAuthorship.split_contents' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.split_contents

/-- info: 'TheoLib.Tests.BiblicalAuthorship.multiple_mediation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.multiple_mediation

/-- info: 'TheoLib.Tests.BiblicalAuthorship.multiple_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.multiple_transport

/-- info: 'TheoLib.Tests.BiblicalAuthorship.multiple_A' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.multiple_A

/-- info: 'TheoLib.Tests.BiblicalAuthorship.multiple_not_unique' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.multiple_not_unique

/-- info: 'TheoLib.Tests.BiblicalAuthorship.report_not_endorsement' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.report_not_endorsement

/-- info: 'TheoLib.Tests.BiblicalAuthorship.false_quote_misclassification' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.false_quote_misclassification

/-- info: 'TheoLib.Tests.BiblicalAuthorship.human_not_divine_or_knowing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.human_not_divine_or_knowing

/-- info: 'TheoLib.Tests.BiblicalAuthorship.classifications_can_overlap' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.classifications_can_overlap

/-- info: 'TheoLib.Tests.BiblicalAuthorship.no_complete_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.no_complete_domain

/-- info: 'TheoLib.Tests.BiblicalAuthorship.silent_mediation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.silent_mediation

/-- info: 'TheoLib.Tests.BiblicalAuthorship.silent_A' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.silent_A

/-- info: 'TheoLib.Tests.BiblicalAuthorship.silent_no_writers' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.silent_no_writers

/-- info: 'TheoLib.Tests.BiblicalAuthorship.empty_A' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.empty_A

/-- info: 'TheoLib.Tests.BiblicalAuthorship.empty_no_existence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.empty_no_existence

/-- info: 'TheoLib.Tests.BiblicalAuthorship.conditional_writer_exists' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.conditional_writer_exists

/-- info: 'TheoLib.Tests.BiblicalAuthorship.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.independent_universes

/-- info: 'TheoLib.Tests.BiblicalAuthorship.wider_A' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.wider_A

/-- info: 'TheoLib.Tests.BiblicalAuthorship.unrepresented_communication' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.unrepresented_communication

/-- info: 'TheoLib.Tests.BiblicalAuthorship.no_single_writer' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalAuthorship.no_single_writer

/-- info: 'TheoLib.Scripture.Inspiration.biblical_scripture_inspiration_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.Inspiration.biblical_scripture_inspiration_holds

/-- info: 'TheoLib.Prolegomena.human_mediation_of_scriptural_claim' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.human_mediation_of_scriptural_claim

/-- info: 'TheoLib.Prolegomena.scriptural_claim_is_divine_of_biblical_inspiration' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.scriptural_claim_is_divine_of_biblical_inspiration

/-- info: 'TheoLib.Prolegomena.scriptural_affirmations_are_divine_of_biblical_inspiration' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.scriptural_affirmations_are_divine_of_biblical_inspiration

end TheoLib.Tests.BiblicalAuthorship
