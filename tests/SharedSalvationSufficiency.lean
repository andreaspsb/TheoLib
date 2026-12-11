import TheoLib.Prolegomena

/-! Synthetic controls for shared S1. No real teaching is classified by these fixtures. -/

open TheoLib.Prolegomena

namespace TheoLib.Tests.SharedSalvationSufficiency

inductive Teaching where
  | first | second | extra | absent

def context : SalvationTeachingContext where
  Teaching := Teaching
  meaning _ := False
  necessaryForSalvation
    | .first | .second => True
    | .extra | .absent => False

def specific : context.Teaching → Prop
  | .first | .second => True
  | .extra | .absent => False

def shared : context.Teaching → Prop
  | .first | .second | .extra => True
  | .absent => False

theorem sufficiency : SalvationContentSufficiency context specific where
  supportsNecessary t hn := by
    cases t with
    | first | second => exact True.intro
    | extra | absent => exact False.elim hn

theorem substantive_domain :
    Teaching.first ≠ .second ∧ context.necessaryForSalvation .first ∧
    context.necessaryForSalvation .second :=
  ⟨(by intro h; cases h), True.intro, True.intro⟩

theorem first_supported : specific .first :=
  supported_of_necessary_for_salvation context specific sufficiency .first True.intro

theorem second_supported : specific .second :=
  supported_of_necessary_for_salvation context specific sufficiency .second True.intro

theorem absent_not_necessary : ¬ context.necessaryForSalvation .absent :=
  not_necessary_for_salvation_of_unsupported context specific sufficiency .absent (fun h => h)

theorem inclusion : ∀ t, specific t → shared t := by
  intro t ht
  cases t with
  | first | second => exact True.intro
  | extra | absent => exact False.elim ht

theorem transported : SalvationContentSufficiency context shared :=
  salvation_sufficiency_of_grounding_inclusion context specific shared sufficiency inclusion

theorem extra_supported_not_necessary :
    SalvationContentSufficiency context shared ∧ shared .extra ∧
    ¬ context.necessaryForSalvation .extra :=
  ⟨transported, True.intro, fun h => h⟩

theorem inclusion_not_equivalence : ¬ (∀ t, shared t → specific t) :=
  fun h => h .extra True.intro

theorem meaning_not_supplied :
    SalvationContentSufficiency context specific ∧ context.necessaryForSalvation .first ∧
    specific .first ∧ ¬ context.meaning .first :=
  ⟨sufficiency, True.intro, first_supported, fun h => h⟩

def broken : SalvationTeachingContext :=
  { context with necessaryForSalvation := fun _ => True }

theorem sufficiency_not_automatic : ¬ SalvationContentSufficiency broken specific :=
  fun h => h.supportsNecessary .absent True.intro

def broader : SalvationTeachingContext where
  Teaching := Teaching
  meaning := context.meaning
  necessaryForSalvation := shared

theorem broader_sufficiency : SalvationContentSufficiency broader shared where
  supportsNecessary _ hn := hn

theorem transport_not_reversible :
    SalvationContentSufficiency broader shared ∧
    ¬ SalvationContentSufficiency broader specific :=
  ⟨broader_sufficiency, fun h => h.supportsNecessary .extra True.intro⟩

def noNecessary : SalvationTeachingContext :=
  { context with necessaryForSalvation := fun _ => False }

theorem necessity_not_inhabited_by_law :
    SalvationContentSufficiency noNecessary (fun _ => False) ∧
    ¬ (∃ t, noNecessary.necessaryForSalvation t) :=
  ⟨⟨fun _ h => False.elim h⟩, fun ⟨_, h⟩ => h⟩

def understands (_ : context.Teaching) : Prop := False

theorem understanding_not_supplied :
    SalvationContentSufficiency context specific ∧ ¬ (∃ t, understands t) :=
  ⟨sufficiency, fun ⟨_, h⟩ => h⟩

end TheoLib.Tests.SharedSalvationSufficiency

/-- error: Unknown identifier `TheoLib.Profiles.Anglican.SalvationSufficiency` -/
#guard_msgs in
#check TheoLib.Profiles.Anglican.SalvationSufficiency

/-- error: Unknown identifier `TheoLib.Profiles.Salvation.SalvationTeachingContext` -/
#guard_msgs in
#check TheoLib.Profiles.Salvation.SalvationTeachingContext

/-- error: Unknown identifier `TheoLib.Profiles.Eub.SalvationSufficiency` -/
#guard_msgs in
#check TheoLib.Profiles.Eub.SalvationSufficiency

/-- info: 'TheoLib.Prolegomena.supported_of_necessary_for_salvation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.supported_of_necessary_for_salvation

/-- info: 'TheoLib.Prolegomena.not_necessary_for_salvation_of_unsupported' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.not_necessary_for_salvation_of_unsupported

/-- info: 'TheoLib.Prolegomena.salvation_sufficiency_of_grounding_inclusion' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.salvation_sufficiency_of_grounding_inclusion

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.sufficiency

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.substantive_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.substantive_domain

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.first_supported' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.first_supported

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.second_supported' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.second_supported

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.absent_not_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.absent_not_necessary

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.inclusion' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.inclusion

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.transported' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.transported

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.extra_supported_not_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.extra_supported_not_necessary

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.inclusion_not_equivalence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.inclusion_not_equivalence

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.meaning_not_supplied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.meaning_not_supplied

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.sufficiency_not_automatic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.sufficiency_not_automatic

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.broader_sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.broader_sufficiency

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.transport_not_reversible' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.transport_not_reversible

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.necessity_not_inhabited_by_law' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.necessity_not_inhabited_by_law

/-- info: 'TheoLib.Tests.SharedSalvationSufficiency.understanding_not_supplied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationSufficiency.understanding_not_supplied
