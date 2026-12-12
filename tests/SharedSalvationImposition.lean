import TheoLib.Prolegomena.SalvationImposition

/-! Synthetic controls: classifications here do not classify real religious practices. -/

open TheoLib.Prolegomena

namespace TheoLib.Tests.SharedSalvationImposition

inductive Teaching where
  | human | other

def context : SalvationTeachingContext where
  Teaching := Teaching
  meaning _ := True
  necessaryForSalvation _ := True

def human : context.Teaching → Prop
  | .human => True
  | .other => False

def forbidden : context.Teaching → Prop := human

def none (_ : context.Teaching) : Prop := False

def all (_ : context.Teaching) : Prop := True

theorem limit : HumanSalvationImpositionLimit context human forbidden :=
  ⟨fun _ h => h⟩

theorem substantive_case : ∃ t, human t ∧ forbidden t :=
  ⟨.human, True.intro,
    forbidden_as_necessary_of_human_requirement context human forbidden limit .human True.intro⟩

theorem obedient_case : ¬ none .human :=
  not_imposed_as_necessary_of_human_requirement context human forbidden limit none
    (fun _ _ h => h) .human True.intro

theorem classification_not_law :
    human .human ∧ ¬ HumanSalvationImpositionLimit context human none :=
  ⟨True.intro, fun h => h.forbidsHuman .human True.intro⟩

theorem law_not_compliance :
    HumanSalvationImpositionLimit context human forbidden ∧ all .human ∧
    ¬ (∀ t, forbidden t → ¬ all t) :=
  ⟨limit, True.intro, fun h => h .human True.intro True.intro⟩

theorem outside_class_not_forbidden :
    HumanSalvationImpositionLimit context human forbidden ∧
    ¬ human .other ∧ ¬ forbidden .other :=
  ⟨limit, (fun h => h), fun h => h⟩

theorem prohibition_not_classification :
    HumanSalvationImpositionLimit context human all ∧ all .other ∧ ¬ human .other :=
  ⟨⟨fun _ _ => True.intro⟩, True.intro, fun h => h⟩

theorem classification_not_grounding_certificate :
    HumanSalvationImpositionLimit context human forbidden ∧ human .human ∧ all .human :=
  ⟨limit, True.intro, True.intro⟩

theorem sufficiency_truth_necessity_not_norm :
    SalvationContentSufficiency context all ∧ context.meaning .human ∧
    context.necessaryForSalvation .human ∧
    ¬ HumanSalvationImpositionLimit context human none :=
  ⟨⟨fun _ _ => True.intro⟩, True.intro, True.intro, classification_not_law.2⟩

def noNecessity : SalvationTeachingContext :=
  { context with necessaryForSalvation := none }

theorem grounding_not_necessity_or_practice :
    all .other ∧ ¬ noNecessity.necessaryForSalvation .other ∧ ¬ none .other :=
  ⟨True.intro, (fun h => h), fun h => h⟩

theorem unprohibited_not_necessary_or_practised :
    HumanSalvationImpositionLimit noNecessity human forbidden ∧
    ¬ forbidden .other ∧ ¬ noNecessity.necessaryForSalvation .other ∧ ¬ none .other :=
  ⟨⟨fun _ h => h⟩, (fun h => h), (fun h => h), fun h => h⟩

theorem restriction : HumanSalvationImpositionLimit context none forbidden :=
  human_imposition_limit_of_class_inclusion context human none forbidden limit
    (fun _ h => False.elim h)

theorem restriction_not_extension :
    HumanSalvationImpositionLimit context none forbidden ∧
    ¬ HumanSalvationImpositionLimit context all forbidden :=
  ⟨restriction, fun h => h.forbidsHuman .other True.intro⟩

theorem inclusion_direction :
    (∀ t, human t → all t) ∧ ¬ (∀ t, all t → human t) :=
  ⟨(fun _ _ => True.intro), fun h => h .other True.intro⟩

theorem missing_record_not_classification :
    ¬ none .other ∧ ¬ human .other :=
  ⟨(fun h => h), fun h => h⟩

theorem empty_class_vacuity :
    HumanSalvationImpositionLimit context none none ∧ ¬ (∃ t, none t) :=
  ⟨⟨fun _ h => h⟩, fun ⟨_, h⟩ => h⟩

def emptyContext : SalvationTeachingContext where
  Teaching := Empty
  meaning t := nomatch t
  necessaryForSalvation t := nomatch t

theorem empty_domain_vacuity :
    HumanSalvationImpositionLimit emptyContext (fun _ => True) (fun _ => False) ∧
    ¬ (∃ _ : emptyContext.Teaching, True) :=
  ⟨⟨fun t => nomatch t⟩, fun ⟨t, _⟩ => nomatch t⟩

universe u

theorem generic_context (C : SalvationTeachingContext.{u})
    (H F I : C.Teaching → Prop) (hL : HumanSalvationImpositionLimit C H F)
    (hC : ∀ t, F t → ¬ I t) (t : C.Teaching) (hH : H t) : F t ∧ ¬ I t :=
  ⟨forbidden_as_necessary_of_human_requirement C H F hL t hH,
    not_imposed_as_necessary_of_human_requirement C H F hL I hC t hH⟩

-- A direct common import must not import profiles, examples or legacy axioms.
/-- error: Unknown identifier `TheoLib.Profiles.Salvation.SalvationImpositionNorm` -/
#guard_msgs in
#check TheoLib.Profiles.Salvation.SalvationImpositionNorm
/-- error: Unknown identifier `TheoLib.Examples.Ephesians289.SalvationContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians289.SalvationContext
/-- error: Unknown identifier `TheoLib.Legacy.God` -/
#guard_msgs in
#check TheoLib.Legacy.God

end TheoLib.Tests.SharedSalvationImposition

/-- info: 'TheoLib.Prolegomena.forbidden_as_necessary_of_human_requirement' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.forbidden_as_necessary_of_human_requirement

/-- info: 'TheoLib.Prolegomena.not_imposed_as_necessary_of_human_requirement' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.not_imposed_as_necessary_of_human_requirement

/-- info: 'TheoLib.Prolegomena.human_imposition_limit_of_class_inclusion' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.human_imposition_limit_of_class_inclusion

/-- info: 'TheoLib.Tests.SharedSalvationImposition.limit' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.limit

/-- info: 'TheoLib.Tests.SharedSalvationImposition.substantive_case' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.substantive_case

/-- info: 'TheoLib.Tests.SharedSalvationImposition.obedient_case' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.obedient_case

/-- info: 'TheoLib.Tests.SharedSalvationImposition.classification_not_law' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.classification_not_law

/-- info: 'TheoLib.Tests.SharedSalvationImposition.law_not_compliance' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.law_not_compliance

/-- info: 'TheoLib.Tests.SharedSalvationImposition.outside_class_not_forbidden' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.outside_class_not_forbidden

/-- info: 'TheoLib.Tests.SharedSalvationImposition.prohibition_not_classification' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.prohibition_not_classification

/-- info: 'TheoLib.Tests.SharedSalvationImposition.classification_not_grounding_certificate' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.classification_not_grounding_certificate

/-- info: 'TheoLib.Tests.SharedSalvationImposition.sufficiency_truth_necessity_not_norm' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.sufficiency_truth_necessity_not_norm

/-- info: 'TheoLib.Tests.SharedSalvationImposition.grounding_not_necessity_or_practice' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.grounding_not_necessity_or_practice

/-- info: 'TheoLib.Tests.SharedSalvationImposition.unprohibited_not_necessary_or_practised' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.unprohibited_not_necessary_or_practised

/-- info: 'TheoLib.Tests.SharedSalvationImposition.restriction' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.restriction

/-- info: 'TheoLib.Tests.SharedSalvationImposition.restriction_not_extension' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.restriction_not_extension

/-- info: 'TheoLib.Tests.SharedSalvationImposition.inclusion_direction' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.inclusion_direction

/-- info: 'TheoLib.Tests.SharedSalvationImposition.missing_record_not_classification' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.missing_record_not_classification

/-- info: 'TheoLib.Tests.SharedSalvationImposition.empty_class_vacuity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.empty_class_vacuity

/-- info: 'TheoLib.Tests.SharedSalvationImposition.empty_domain_vacuity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.empty_domain_vacuity

/-- info: 'TheoLib.Tests.SharedSalvationImposition.generic_context' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationImposition.generic_context
