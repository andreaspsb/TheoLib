import TheoLib.Scripture.DivineKnowledge
import TheoLib.TheologyProper.Knowledge

/-! Synthetic models test the premises and bridges, not the truth of the real Bible. -/

set_option autoImplicit false

open TheoLib.Scripture.DivineKnowledge
open TheoLib.TheologyProper

namespace TheoLib.Tests.BiblicalDivineKnowledge

inductive Person where
  | first | second
inductive Nature where
  | divine | human
inductive Fact where
  | first | second | hidden | falsehood
inductive Content where
  | first | second | falsehood

def holds : Fact → Prop
  | .first => True
  | .second => True
  | .hidden => True
  | .falsehood => False

def firstCase : Fact → Prop
  | .first => True
  | .second => False
  | .hidden => False
  | .falsehood => False

def secondCase : Fact → Prop
  | .first => False
  | .second => True
  | .hidden => False
  | .falsehood => False

def source : BiblicalKnowledgeContext where
  Fact := Fact
  holds := holds
  knownByGod := holds
  psalmistCase := firstCase
  starCase := secondCase
  creatureCase := firstCase
  understandingUnmeasurable := True

theorem premises : BiblicalKnowledgePremises source where
  firstJohn320 := fun _ h => h
  psalm139 := fun _ _ h => h
  psalm147 := ⟨fun _ _ h => h, True.intro⟩
  hebrews413 := fun _ _ h => h

theorem distinct_claims : Claim.firstJohn320 ≠ .psalm139 ∧
    Claim.firstJohn320 ≠ .psalm147 ∧ Claim.firstJohn320 ≠ .hebrews413 ∧
    Claim.psalm139 ≠ .psalm147 ∧ Claim.psalm139 ≠ .hebrews413 ∧
    Claim.psalm147 ≠ .hebrews413 :=
  ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h),
    (by intro h; cases h), (by intro h; cases h), (by intro h; cases h)⟩

theorem all_attributed : ∀ c, (scripture source).affirmed c := fun _ => True.intro

theorem first_john_meaning : (scripture source).meaning .firstJohn320 :=
  biblical_knowledge_claim_holds source premises .firstJohn320

theorem psalm139_meaning : (scripture source).meaning .psalm139 :=
  biblical_knowledge_claim_holds source premises .psalm139

theorem psalm147_meaning : (scripture source).meaning .psalm147 :=
  biblical_knowledge_claim_holds source premises .psalm147

theorem hebrews_meaning : (scripture source).meaning .hebrews413 :=
  biblical_knowledge_claim_holds source premises .hebrews413

def ontology : Ontology where
  Person := Person
  Nature := Nature
  hasNature _ _ := True
  isDivineNature n := match n with
    | .divine => True
    | .human => False
  isHumanNature n := match n with
    | .divine => False
    | .human => True

def meaning : Content → Prop
  | .first => True
  | .second => True
  | .falsehood => False

def target : KnowledgeModel ontology where
  Content := Content
  meaning := meaning
  knows p n c := match p with
    | .first => match n with
      | .divine => meaning c
      | .human => False
    | .second => False

def link (c : Content) (f : Fact) : Prop :=
  match c with
  | .first => match f with
    | .first => True
    | .second => False
    | .hidden => False
    | .falsehood => False
  | .second => match f with
    | .first => False
    | .second => True
    | .hidden => False
    | .falsehood => False
  | .falsehood => match f with
    | .first => False
    | .second => False
    | .hidden => False
    | .falsehood => True

def representation : KnowledgeRepresentation source target := ⟨link⟩

theorem represented : ∀ c, target.meaning c →
    ∃ f, source.holds f ∧ representation.represents c f := by
  intro c ht
  cases c with
  | first => exact ⟨.first, True.intro, True.intro⟩
  | second => exact ⟨.second, True.intro, True.intro⟩
  | falsehood => exact False.elim ht

theorem transport : ∀ c f, representation.represents c f → source.knownByGod f →
    target.knows .first .divine c := by
  intro c f hl hk
  cases c with
  | first => exact True.intro
  | second => exact True.intro
  | falsehood => cases f with
    | first => exact False.elim hl
    | second => exact False.elim hl
    | hidden => exact False.elim hl
    | falsehood => exact False.elim hk

theorem pointwise : target.knows .first .divine .first :=
  selected_content_known_of_first_john source target representation .first .divine
    first_john_meaning represented transport .first True.intro

theorem selected_coverage : ∀ c, target.meaning c → target.knows .first .divine c :=
  selected_knowledge_coverage_of_first_john source target representation .first .divine
    first_john_meaning represented transport

theorem distinct_positive_contents : Fact.first ≠ .second ∧ Content.first ≠ .second ∧
    target.knows .first .divine .first ∧ target.knows .first .divine .second :=
  ⟨(by intro h; cases h), (by intro h; cases h), pointwise,
    selected_coverage .second True.intro⟩

def unknownSource : BiblicalKnowledgeContext := { source with knownByGod := fun _ => False }
def unknownTarget : KnowledgeModel ontology := { target with knows := fun _ _ _ => False }
def unknownRepresentation : KnowledgeRepresentation unknownSource unknownTarget := ⟨link⟩

theorem attribution_not_truth : (∀ c, (scripture unknownSource).affirmed c) ∧
    ¬ BiblicalKnowledgePremises unknownSource :=
  ⟨fun _ => True.intro, fun h => h.firstJohn320 .first True.intro⟩

theorem unknown_represented : ∀ c, unknownTarget.meaning c →
    ∃ f, unknownSource.holds f ∧ unknownRepresentation.represents c f := represented

theorem unknown_transport : ∀ c f, unknownRepresentation.represents c f →
    unknownSource.knownByGod f → unknownTarget.knows .first .divine c :=
  fun _ _ _ hk => False.elim hk

theorem first_john_indispensable :
    ¬ (scripture unknownSource).meaning .firstJohn320 ∧
    ¬ (∀ c, unknownTarget.meaning c → unknownTarget.knows .first .divine c) :=
  ⟨(fun h => h .first True.intro), fun h => h .first True.intro⟩

def missingRepresentation : KnowledgeRepresentation source unknownTarget := ⟨fun _ _ => False⟩

theorem missing_transport : ∀ c f, missingRepresentation.represents c f →
    source.knownByGod f → unknownTarget.knows .first .divine c :=
  fun _ _ hl _ => False.elim hl

theorem representation_indispensable :
    ¬ (∀ c, unknownTarget.meaning c → ∃ f, source.holds f ∧ missingRepresentation.represents c f) ∧
    unknownTarget.meaning .first ∧ ¬ unknownTarget.knows .first .divine .first := by
  refine ⟨?_, True.intro, fun h => h⟩
  intro h
  obtain ⟨_, _, hl⟩ := h .first True.intro
  exact hl

def untransportedRepresentation : KnowledgeRepresentation source unknownTarget := ⟨link⟩

theorem untransported_represented : ∀ c, unknownTarget.meaning c →
    ∃ f, source.holds f ∧ untransportedRepresentation.represents c f := represented

theorem transport_indispensable :
    ¬ (∀ c f, untransportedRepresentation.represents c f → source.knownByGod f →
      unknownTarget.knows .first .divine c) :=
  fun h => h .first .first True.intro True.intro

def wrongLink : KnowledgeRepresentation source unknownTarget where
  represents c _ := match c with
    | .first => False
    | .second => True
    | .falsehood => False

theorem same_witness_required : source.knownByGod .first ∧
    wrongLink.represents .second .first ∧ ¬ wrongLink.represents .first .first ∧
    ¬ unknownTarget.knows .first .divine .first ∧
    ¬ (∃ f, source.holds f ∧ wrongLink.represents .first f) :=
  ⟨True.intro, True.intro, (fun h => h), (fun h => h), fun ⟨_, _, hl⟩ => hl⟩

def partialSource : BiblicalKnowledgeContext := { source with knownByGod := fun f => match f with
  | .first => True
  | .second => True
  | .hidden => False
  | .falsehood => False }

theorem restricted_psalmist : (scripture partialSource).meaning .psalm139 := by
  intro f hs _
  cases f with
  | first => exact True.intro
  | second => exact False.elim hs
  | hidden => exact False.elim hs
  | falsehood => exact False.elim hs

theorem restricted_stars : (scripture partialSource).meaning .psalm147 := by
  constructor
  · intro f hs _
    cases f with
    | first => exact False.elim hs
    | second => exact True.intro
    | hidden => exact False.elim hs
    | falsehood => exact False.elim hs
  · exact True.intro

theorem restricted_creatures : (scripture partialSource).meaning .hebrews413 :=
  restricted_psalmist

theorem restricted_not_comprehensive :
    (scripture partialSource).meaning .psalm139 ∧
    (scripture partialSource).meaning .psalm147 ∧
    (scripture partialSource).meaning .hebrews413 ∧
    partialSource.psalmistCase .first ∧ partialSource.starCase .second ∧
    partialSource.creatureCase .first ∧ partialSource.holds .first ∧
    partialSource.holds .second ∧ ¬ (scripture partialSource).meaning .firstJohn320 :=
  ⟨restricted_psalmist, restricted_stars, restricted_creatures, True.intro, True.intro,
    True.intro, True.intro, True.intro, fun h => h .hidden True.intro⟩

theorem creatures_do_not_cover_every_fact : partialSource.holds .hidden ∧
    ¬ partialSource.creatureCase .hidden ∧ ¬ partialSource.knownByGod .hidden :=
  ⟨True.intro, (fun h => h), fun h => h⟩

def measuredSource : BiblicalKnowledgeContext := { source with understandingUnmeasurable := False }

theorem comprehensive_not_unmeasurable :
    (scripture measuredSource).meaning .firstJohn320 ∧
    ¬ (scripture measuredSource).meaning .psalm147 :=
  ⟨fun _ h => h, fun h => h.2⟩

theorem selected_not_all_divine :
    (∀ c, target.meaning c → target.knows .first .divine c) ∧
    ontology.hasNature .second .divine ∧ ontology.isDivineNature .divine ∧
    ¬ DivineKnowledgeCoverage target :=
  ⟨selected_coverage, True.intro, True.intro,
    fun h => h.covers .second .divine True.intro True.intro .first True.intro⟩

theorem no_human_transfer : ontology.hasNature .first .human ∧
    ontology.isHumanNature .human ∧ target.knows .first .divine .first ∧
    ¬ target.knows .first .human .first :=
  ⟨True.intro, True.intro, pointwise, fun h => h⟩

def extraTarget : KnowledgeModel ontology := { target with knows := fun _ _ _ => True }
def extraRepresentation : KnowledgeRepresentation source extraTarget := ⟨link⟩

theorem extra_represented : ∀ c, extraTarget.meaning c →
    ∃ f, source.holds f ∧ extraRepresentation.represents c f := represented

theorem extra_transport : ∀ c f, extraRepresentation.represents c f →
    source.knownByGod f → extraTarget.knows .first .divine c :=
  fun _ _ _ _ => True.intro

theorem extra_selected_coverage : ∀ c, extraTarget.meaning c →
    extraTarget.knows .first .divine c :=
  selected_knowledge_coverage_of_first_john source extraTarget extraRepresentation
    .first .divine first_john_meaning extra_represented extra_transport

theorem bridge_not_factivity :
    (∀ c, extraTarget.meaning c → extraTarget.knows .first .divine c) ∧
    extraTarget.knows .first .divine .falsehood ∧
    ¬ extraTarget.meaning .falsehood ∧
    ¬ (∀ c, extraTarget.knows .first .divine c → extraTarget.meaning c) :=
  ⟨extra_selected_coverage, True.intro, (fun h => h),
    fun h => h .falsehood True.intro⟩

def emptySource : BiblicalKnowledgeContext where
  Fact := Empty
  holds f := nomatch f
  knownByGod f := nomatch f
  psalmistCase f := nomatch f
  starCase f := nomatch f
  creatureCase f := nomatch f
  understandingUnmeasurable := True

theorem empty_premises : BiblicalKnowledgePremises emptySource where
  firstJohn320 := fun f => nomatch f
  psalm139 := fun f => nomatch f
  psalm147 := ⟨(fun f => nomatch f), True.intro⟩
  hebrews413 := fun f => nomatch f

def emptyOntology : Ontology where
  Person := Empty
  Nature := Empty
  hasNature p _ := nomatch p
  isDivineNature n := nomatch n
  isHumanNature n := nomatch n

def emptyTarget : KnowledgeModel emptyOntology where
  Content := Empty
  meaning c := nomatch c
  knows p _ _ := nomatch p

def emptyRepresentation : KnowledgeRepresentation emptySource emptyTarget where
  represents c _ := nomatch c

theorem empty_represented : ∀ c, emptyTarget.meaning c →
    ∃ f, emptySource.holds f ∧ emptyRepresentation.represents c f :=
  fun c => nomatch c

theorem empty_domains_not_existence : ¬ Nonempty emptySource.Fact ∧
    ¬ Nonempty emptyTarget.Content ∧ ¬ Nonempty emptyOntology.Person :=
  ⟨(fun ⟨f⟩ => nomatch f), (fun ⟨c⟩ => nomatch c), fun ⟨p⟩ => nomatch p⟩

def emptyFactRepresentation : KnowledgeRepresentation emptySource target where
  represents _ f := nomatch f

theorem empty_facts_not_cover_true_content :
    ¬ (∀ c, target.meaning c → ∃ f, emptySource.holds f ∧ emptyFactRepresentation.represents c f) := by
  intro h
  obtain ⟨f, _, _⟩ := h .first True.intro
  exact nomatch f

def largeSource : BiblicalKnowledgeContext.{1} where
  Fact := Type
  holds _ := True
  knownByGod _ := True
  psalmistCase _ := True
  starCase _ := True
  creatureCase _ := True
  understandingUnmeasurable := True

def largeTarget : KnowledgeModel.{0, 2} ontology where
  Content := Type 1
  meaning _ := True
  knows _ _ _ := True

def largeRepresentation : KnowledgeRepresentation largeSource largeTarget := ⟨fun _ _ => True⟩

theorem independent_universes : ∀ c, largeTarget.meaning c →
    largeTarget.knows .first .divine c :=
  selected_knowledge_coverage_of_first_john largeSource largeTarget largeRepresentation
    .first .divine (fun _ _ => True.intro)
    (fun _ _ => ⟨Unit, True.intro, True.intro⟩) (fun _ _ _ _ => True.intro)

end TheoLib.Tests.BiblicalDivineKnowledge

/-- info: 'TheoLib.Scripture.DivineKnowledge.biblical_knowledge_claim_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.DivineKnowledge.biblical_knowledge_claim_holds

/-- info: 'TheoLib.Scripture.DivineKnowledge.selected_content_known_of_first_john' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.DivineKnowledge.selected_content_known_of_first_john

/-- info: 'TheoLib.Scripture.DivineKnowledge.selected_knowledge_coverage_of_first_john' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.DivineKnowledge.selected_knowledge_coverage_of_first_john

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.premises' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.premises

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.distinct_claims' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.distinct_claims

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.all_attributed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.all_attributed

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.first_john_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.first_john_meaning

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.psalm139_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.psalm139_meaning

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.psalm147_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.psalm147_meaning

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.hebrews_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.hebrews_meaning

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.represented' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.represented

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.transport

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.pointwise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.pointwise

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.selected_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.selected_coverage

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.distinct_positive_contents' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.distinct_positive_contents

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.attribution_not_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.attribution_not_truth

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.unknown_represented' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.unknown_represented

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.unknown_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.unknown_transport

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.first_john_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.first_john_indispensable

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.missing_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.missing_transport

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.representation_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.representation_indispensable

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.untransported_represented' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.untransported_represented

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.transport_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.transport_indispensable

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.same_witness_required' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.same_witness_required

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.restricted_psalmist' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.restricted_psalmist

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.restricted_stars' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.restricted_stars

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.restricted_creatures' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.restricted_creatures

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.restricted_not_comprehensive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.restricted_not_comprehensive

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.creatures_do_not_cover_every_fact' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.creatures_do_not_cover_every_fact

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.comprehensive_not_unmeasurable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.comprehensive_not_unmeasurable

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.selected_not_all_divine' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.selected_not_all_divine

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.no_human_transfer' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.no_human_transfer

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.extra_represented' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.extra_represented

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.extra_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.extra_transport

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.extra_selected_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.extra_selected_coverage

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.bridge_not_factivity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.bridge_not_factivity

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.empty_premises' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.empty_premises

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.empty_represented' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.empty_represented

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.empty_domains_not_existence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.empty_domains_not_existence

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.empty_facts_not_cover_true_content' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.empty_facts_not_cover_true_content

/-- info: 'TheoLib.Tests.BiblicalDivineKnowledge.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.BiblicalDivineKnowledge.independent_universes
