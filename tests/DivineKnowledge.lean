import TheoLib.TheologyProper.Knowledge

/-! Synthetic models test the strength of coverage, not errors in divine knowledge. -/

set_option autoImplicit false

open TheoLib.TheologyProper

namespace TheoLib.Tests.DivineKnowledge

inductive Person where
  | first | second

inductive Nature where
  | divine | human | unrelated

inductive Content where
  | first | second | falsehood

def ontology : Ontology where
  Person := Person
  Nature := Nature
  hasNature p n := match n with
    | .divine => True
    | .human => match p with
      | .first => True
      | .second => False
    | .unrelated => False
  isDivineNature n := match n with
    | .divine => True
    | .human => False
    | .unrelated => True
  isHumanNature n := match n with
    | .divine => False
    | .human => True
    | .unrelated => False

def meaning : Content → Prop
  | .first => True
  | .second => True
  | .falsehood => False

def model : KnowledgeModel ontology where
  Content := Content
  meaning := meaning
  knows _ n c := match n with
    | .divine => meaning c
    | .human => False
    | .unrelated => False

theorem coverage : DivineKnowledgeCoverage model := by
  constructor
  intro _ n hRel hDiv _ ht
  cases n with
  | divine => exact ht
  | human => exact False.elim hDiv
  | unrelated => exact False.elim hRel

theorem positive : model.knows .first .divine .first :=
  known_of_true_of_divine_nature model coverage .first .divine
    True.intro True.intro .first True.intro

theorem distinct_contents : Content.first ≠ .second ∧
    model.knows .first .divine .first ∧ model.knows .first .divine .second :=
  ⟨(by intro h; cases h), positive,
    known_of_true_of_divine_nature model coverage .first .divine
      True.intro True.intro .second True.intro⟩

theorem distinct_people : Person.first ≠ .second ∧
    model.knows .first .divine .first ∧ model.knows .second .divine .first :=
  ⟨(by intro h; cases h), positive,
    known_of_true_of_divine_nature model coverage .second .divine
      True.intro True.intro .first True.intro⟩

theorem divine_witness_not_arbitrary_index : ontology.IsDivinePerson .first ∧
    ¬ model.knows .first .unrelated .first :=
  ⟨⟨.divine, True.intro, True.intro⟩, fun h => h⟩

def unknown : KnowledgeModel ontology := { model with knows := fun _ _ _ => False }

theorem coverage_indispensable : unknown.meaning .first ∧
    ontology.hasNature .first .divine ∧ ontology.isDivineNature .divine ∧
    ¬ unknown.knows .first .divine .first ∧ ¬ DivineKnowledgeCoverage unknown :=
  ⟨True.intro, True.intro, True.intro, (fun h => h),
    fun h => h.covers .first .divine True.intro True.intro .first True.intro⟩

theorem relation_indispensable : DivineKnowledgeCoverage model ∧
    ontology.isDivineNature .unrelated ∧ ¬ ontology.hasNature .first .unrelated ∧
    model.meaning .first ∧ ¬ model.knows .first .unrelated .first :=
  ⟨coverage, True.intro, (fun h => h), True.intro, fun h => h⟩

theorem classification_indispensable : DivineKnowledgeCoverage model ∧
    ontology.hasNature .first .human ∧ ¬ ontology.isDivineNature .human ∧
    model.meaning .first ∧ ¬ model.knows .first .human .first :=
  ⟨coverage, True.intro, (fun h => h), True.intro, fun h => h⟩

theorem two_natures_no_transfer : Nature.divine ≠ .human ∧
    ontology.hasNature .first .divine ∧ ontology.hasNature .first .human ∧
    ontology.isHumanNature .human ∧ model.knows .first .divine .first ∧
    ¬ model.knows .first .human .first :=
  ⟨(by intro h; cases h), True.intro, True.intro, True.intro, positive, fun h => h⟩

def overlapping : Ontology := { ontology with isHumanNature := fun _ => True }

def overlapModel : KnowledgeModel overlapping where
  Content := Content
  meaning := meaning
  knows := model.knows

theorem overlap_coverage : DivineKnowledgeCoverage overlapModel := by
  constructor
  intro p n hRel hDiv c ht
  exact coverage.covers p n hRel hDiv c ht

theorem overlap_not_disjoint : overlapping.isDivineNature .divine ∧
    overlapping.isHumanNature .divine ∧ overlapModel.knows .first .divine .first :=
  ⟨True.intro, True.intro,
    known_of_true_of_divine_nature overlapModel overlap_coverage
      .first .divine True.intro True.intro .first True.intro⟩

theorem negative_consequence : ¬ model.meaning .falsehood ∧
    model.knows .first .divine .first :=
  ⟨not_true_of_not_known_of_divine_nature model coverage .first .divine
    True.intro True.intro .falsehood (fun h => h), positive⟩

-- A raw relation with coverage need not represent correct knowledge.
def extra : KnowledgeModel ontology := { model with
  knows := fun _ n _ => match n with
    | .divine => True
    | .human => False
    | .unrelated => False }

theorem extra_coverage : DivineKnowledgeCoverage extra := by
  constructor
  intro _ n hRel hDiv _ _
  cases n with
  | divine => exact True.intro
  | human => exact False.elim hDiv
  | unrelated => exact False.elim hRel

theorem coverage_not_factivity : DivineKnowledgeCoverage extra ∧
    extra.meaning .first ∧ extra.knows .first .divine .first ∧
    extra.knows .first .divine .falsehood ∧
    ¬ (∀ p n c, extra.knows p n c → extra.meaning c) :=
  ⟨extra_coverage, True.intro, True.intro, True.intro,
    fun h => h .first .divine .falsehood True.intro⟩

theorem truth_not_universal_knowledge : DivineKnowledgeCoverage model ∧
    ¬ (∀ p n c, model.meaning c → model.knows p n c) :=
  ⟨coverage, fun h => h .first .human .first True.intro⟩

def wills (_ : Person) (_ : Nature) (_ : Content) : Prop := False

def causes (_ : Person) (_ : Nature) (_ : Content) : Prop := False

def decrees (_ : Person) (_ : Nature) (_ : Content) : Prop := False

theorem knowledge_not_willing :
    ¬ (∀ p n c, model.knows p n c → wills p n c) :=
  fun h => h .first .divine .first positive

theorem knowledge_not_causing :
    ¬ (∀ p n c, model.knows p n c → causes p n c) :=
  fun h => h .first .divine .first positive

theorem knowledge_not_decreeing :
    ¬ (∀ p n c, model.knows p n c → decrees p n c) :=
  fun h => h .first .divine .first positive

def emptyContents : KnowledgeModel ontology where
  Content := Empty
  meaning c := nomatch c
  knows _ _ c := nomatch c

theorem empty_coverage : DivineKnowledgeCoverage emptyContents := by
  constructor
  intro _ _ _ _ c
  exact nomatch c

theorem empty_not_inhabited : ¬ Nonempty emptyContents.Content := by
  intro ⟨c⟩
  exact nomatch c

def noDivine : Ontology := { ontology with isDivineNature := fun _ => False }

def noDivineModel : KnowledgeModel noDivine where
  Content := Content
  meaning := meaning
  knows _ _ _ := False

theorem no_divine_coverage : DivineKnowledgeCoverage noDivineModel :=
  ⟨fun _ _ _ hDiv _ _ => False.elim hDiv⟩

theorem no_divine_existence : ¬ ∃ p, noDivine.IsDivinePerson p := by
  intro ⟨_, _, _, hDiv⟩
  exact hDiv

theorem no_divine_no_knowledge : noDivineModel.meaning .first ∧
    ¬ noDivineModel.knows .first .divine .first :=
  ⟨True.intro, fun h => h⟩

def largeModel : KnowledgeModel.{0, 1} ontology where
  Content := Type
  meaning _ := True
  knows _ _ _ := True

theorem independent_universes : DivineKnowledgeCoverage largeModel :=
  ⟨fun _ _ _ _ _ _ => True.intro⟩

end TheoLib.Tests.DivineKnowledge

/-- info: 'TheoLib.TheologyProper.known_of_true_of_divine_nature' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.known_of_true_of_divine_nature

/-- info: 'TheoLib.TheologyProper.not_true_of_not_known_of_divine_nature' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.not_true_of_not_known_of_divine_nature

/-- info: 'TheoLib.Tests.DivineKnowledge.coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.coverage

/-- info: 'TheoLib.Tests.DivineKnowledge.positive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.positive

/-- info: 'TheoLib.Tests.DivineKnowledge.distinct_contents' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.distinct_contents

/-- info: 'TheoLib.Tests.DivineKnowledge.distinct_people' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.distinct_people

/-- info: 'TheoLib.Tests.DivineKnowledge.divine_witness_not_arbitrary_index' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.divine_witness_not_arbitrary_index

/-- info: 'TheoLib.Tests.DivineKnowledge.coverage_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.coverage_indispensable

/-- info: 'TheoLib.Tests.DivineKnowledge.relation_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.relation_indispensable

/-- info: 'TheoLib.Tests.DivineKnowledge.classification_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.classification_indispensable

/-- info: 'TheoLib.Tests.DivineKnowledge.two_natures_no_transfer' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.two_natures_no_transfer

/-- info: 'TheoLib.Tests.DivineKnowledge.overlap_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.overlap_coverage

/-- info: 'TheoLib.Tests.DivineKnowledge.overlap_not_disjoint' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.overlap_not_disjoint

/-- info: 'TheoLib.Tests.DivineKnowledge.negative_consequence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.negative_consequence

/-- info: 'TheoLib.Tests.DivineKnowledge.extra_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.extra_coverage

/-- info: 'TheoLib.Tests.DivineKnowledge.coverage_not_factivity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.coverage_not_factivity

/-- info: 'TheoLib.Tests.DivineKnowledge.truth_not_universal_knowledge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.truth_not_universal_knowledge

/-- info: 'TheoLib.Tests.DivineKnowledge.knowledge_not_willing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.knowledge_not_willing

/-- info: 'TheoLib.Tests.DivineKnowledge.knowledge_not_causing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.knowledge_not_causing

/-- info: 'TheoLib.Tests.DivineKnowledge.knowledge_not_decreeing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.knowledge_not_decreeing

/-- info: 'TheoLib.Tests.DivineKnowledge.empty_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.empty_coverage

/-- info: 'TheoLib.Tests.DivineKnowledge.empty_not_inhabited' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.empty_not_inhabited

/-- info: 'TheoLib.Tests.DivineKnowledge.no_divine_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.no_divine_coverage

/-- info: 'TheoLib.Tests.DivineKnowledge.no_divine_existence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.no_divine_existence

/-- info: 'TheoLib.Tests.DivineKnowledge.no_divine_no_knowledge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.no_divine_no_knowledge

/-- info: 'TheoLib.Tests.DivineKnowledge.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.DivineKnowledge.independent_universes
