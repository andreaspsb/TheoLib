import TheoLib.Prolegomena.FaithLifeSufficiency

/-! Synthetic candidates and grounding routes; no real teaching is classified here. -/

open TheoLib.Prolegomena

set_option autoImplicit false

namespace TheoLib.Tests.FaithLifeSufficiency

inductive Teaching where
  | faith | duty | extra | absent

def necessary : Teaching → Prop
  | .faith | .duty => True
  | .extra | .absent => False

def specific : Teaching → Prop := necessary

def shared : Teaching → Prop
  | .faith | .duty | .extra => True
  | .absent => False

def none (_ : Teaching) : Prop := False
def all (_ : Teaching) : Prop := True

def context : SalvationTeachingContext where
  Teaching := Teaching
  meaning _ := False
  necessaryForSalvation
    | .faith => True
    | .duty | .extra | .absent => False

theorem sufficiency : FaithLifeContentSufficiency Teaching necessary specific :=
  ⟨fun _ h => h⟩

theorem substantive_domain :
    Teaching.faith ≠ .duty ∧ necessary .faith ∧ necessary .duty :=
  ⟨(by intro h; cases h), True.intro, True.intro⟩

theorem faith_supported : specific .faith :=
  supported_of_necessary_for_faith_life Teaching necessary specific sufficiency .faith True.intro

theorem duty_supported : specific .duty :=
  supported_of_necessary_for_faith_life Teaching necessary specific sufficiency .duty True.intro

theorem absent_not_necessary : ¬ necessary .absent :=
  not_necessary_for_faith_life_of_unsupported Teaching necessary specific sufficiency
    .absent (fun h => h)

theorem grounding_inclusion : ∀ t, specific t → shared t := by
  intro t h
  cases t with
  | faith | duty => exact True.intro
  | extra | absent => exact False.elim h

theorem transported : FaithLifeContentSufficiency Teaching necessary shared :=
  faith_life_sufficiency_of_grounding_inclusion Teaching necessary specific shared
    sufficiency grounding_inclusion

theorem supported_not_necessary : shared .extra ∧ ¬ necessary .extra :=
  ⟨True.intro, fun h => h⟩

theorem law_not_automatic : ¬ FaithLifeContentSufficiency Teaching all specific :=
  fun h => h.supportsNecessary .absent True.intro

theorem sufficiency_not_truth :
    FaithLifeContentSufficiency Teaching necessary specific ∧ necessary .faith ∧
    specific .faith ∧ ¬ context.meaning .faith :=
  ⟨sufficiency, True.intro, faith_supported, fun h => h⟩

theorem sufficiency_not_behavior_or_endorsement :
    FaithLifeContentSufficiency Teaching necessary specific ∧
    necessary .duty ∧ ¬ none .duty :=
  ⟨sufficiency, True.intro, fun h => h⟩

def salvationOnly : Teaching → Prop := context.necessaryForSalvation

theorem salvation_only_sufficiency : SalvationContentSufficiency context salvationOnly :=
  ⟨fun _ h => h⟩

theorem s1_not_larger_law :
    SalvationContentSufficiency context salvationOnly ∧ necessary .duty ∧
    ¬ context.necessaryForSalvation .duty ∧
    ¬ FaithLifeContentSufficiency Teaching necessary salvationOnly :=
  ⟨salvation_only_sufficiency, True.intro, (fun h => h),
    fun h => h.supportsNecessary .duty True.intro⟩

theorem domain_inclusion : ∀ t, context.necessaryForSalvation t → necessary t := by
  intro t h
  cases t with
  | faith => exact True.intro
  | duty | extra | absent => exact False.elim h

theorem bridge : SalvationContentSufficiency context shared :=
  salvation_sufficiency_of_faith_life_sufficiency context necessary specific shared
    sufficiency domain_inclusion grounding_inclusion

theorem old_application : shared .faith :=
  supported_of_necessary_for_salvation context shared bridge .faith True.intro

theorem old_refutation : ¬ context.necessaryForSalvation .absent :=
  not_necessary_for_salvation_of_unsupported context shared bridge .absent (fun h => h)

theorem old_constructor : SalvationContentSufficiency context shared :=
  SalvationContentSufficiency.mk bridge.supportsNecessary

def badDomain : SalvationTeachingContext :=
  { context with necessaryForSalvation := all }

theorem domain_inclusion_indispensable :
    FaithLifeContentSufficiency Teaching necessary specific ∧
    (∀ t, specific t → specific t) ∧
    ¬ SalvationContentSufficiency badDomain specific :=
  ⟨sufficiency, (fun _ h => h), fun h => h.supportsNecessary .absent True.intro⟩

theorem grounding_inclusion_indispensable :
    FaithLifeContentSufficiency Teaching necessary specific ∧
    (∀ t, context.necessaryForSalvation t → necessary t) ∧
    ¬ SalvationContentSufficiency context none :=
  ⟨sufficiency, domain_inclusion, fun h => h.supportsNecessary .faith True.intro⟩

theorem transport_not_reversible :
    FaithLifeContentSufficiency Teaching shared shared ∧
    ¬ FaithLifeContentSufficiency Teaching shared specific :=
  ⟨⟨fun _ h => h⟩, fun h => h.supportsNecessary .extra True.intro⟩

theorem inclusion_not_equivalence : ¬ (∀ t, shared t → specific t) :=
  fun h => h .extra True.intro

theorem restricted_class : FaithLifeContentSufficiency Teaching salvationOnly specific :=
  ⟨fun t h => sufficiency.supportsNecessary t (domain_inclusion t h)⟩

theorem class_extension_not_automatic :
    FaithLifeContentSufficiency Teaching salvationOnly specific ∧
    ¬ FaithLifeContentSufficiency Teaching all specific :=
  ⟨restricted_class, law_not_automatic⟩

theorem outside_not_catalogued :
    FaithLifeContentSufficiency Teaching necessary specific ∧
    ¬ necessary .absent ∧ ¬ specific .absent :=
  ⟨sufficiency, (fun h => h), fun h => h⟩

def expressed : Teaching → Prop
  | .faith => True
  | .duty | .extra | .absent => False

def goodNecessaryConsequence : Teaching → Prop
  | .duty => True
  | .faith | .extra | .absent => False

def necessarilyContained : Teaching → Prop
  | .extra => True
  | .faith | .duty | .absent => False

def westminsterGrounding (t : Teaching) := expressed t ∨ goodNecessaryConsequence t
def baptistGrounding (t : Teaching) := expressed t ∨ necessarilyContained t

theorem westminster_routes :
    (westminsterGrounding .faith ∧ ¬ goodNecessaryConsequence .faith) ∧
    (westminsterGrounding .duty ∧ ¬ expressed .duty) :=
  ⟨⟨Or.inl True.intro, fun h => h⟩, Or.inr True.intro, fun h => h⟩

theorem baptist_routes :
    (baptistGrounding .faith ∧ ¬ necessarilyContained .faith) ∧
    (baptistGrounding .extra ∧ ¬ expressed .extra) :=
  ⟨⟨Or.inl True.intro, fun h => h⟩, Or.inr True.intro, fun h => h⟩

theorem routes_not_identified :
    (westminsterGrounding .duty ∧ ¬ baptistGrounding .duty) ∧
    (baptistGrounding .extra ∧ ¬ westminsterGrounding .extra) :=
  ⟨⟨Or.inr True.intro, fun h => h.elim (fun hf => hf) (fun hf => hf)⟩,
    Or.inr True.intro, fun h => h.elim (fun hf => hf) (fun hf => hf)⟩

theorem route_adapter : FaithLifeContentSufficiency Teaching necessary westminsterGrounding :=
  faith_life_sufficiency_of_grounding_inclusion Teaching necessary specific westminsterGrounding
    sufficiency (by
      intro t h
      cases t with
      | faith => exact Or.inl True.intro
      | duty => exact Or.inr True.intro
      | extra | absent => exact False.elim h)

theorem no_record_not_no_grounding : ¬ none .duty ∧ westminsterGrounding .duty :=
  ⟨(fun h => h), Or.inr True.intro⟩

theorem no_necessity_vacuity :
    FaithLifeContentSufficiency Teaching none none ∧ ¬ (∃ t, none t) :=
  ⟨⟨fun _ h => h⟩, fun ⟨_, h⟩ => h⟩

theorem empty_domain_vacuity :
    FaithLifeContentSufficiency Empty (fun _ => True) (fun _ => False) ∧
    ¬ (∃ _ : Empty, True) :=
  ⟨⟨fun t => nomatch t⟩, fun ⟨t, _⟩ => nomatch t⟩

universe u

theorem generic_context (C : SalvationTeachingContext.{u})
    (necessaryForFaithLife broad narrow : C.Teaching → Prop)
    (h : FaithLifeContentSufficiency C.Teaching necessaryForFaithLife broad)
    (hDomain : ∀ t, C.necessaryForSalvation t → necessaryForFaithLife t)
    (hGrounding : ∀ t, broad t → narrow t) : SalvationContentSufficiency C narrow :=
  salvation_sufficiency_of_faith_life_sufficiency C necessaryForFaithLife broad narrow
    h hDomain hGrounding

/-- error: Unknown identifier `TheoLib.Prolegomena.TeachingNorm` -/
#guard_msgs in
#check TheoLib.Prolegomena.TeachingNorm
/-- error: Unknown identifier `TheoLib.Profiles.Salvation.ArticlesGrounding` -/
#guard_msgs in
#check TheoLib.Profiles.Salvation.ArticlesGrounding
/-- error: Unknown identifier `TheoLib.Examples.Ephesians289.SalvationContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians289.SalvationContext
/-- error: Unknown identifier `TheoLib.Legacy.God` -/
#guard_msgs in
#check TheoLib.Legacy.God

end TheoLib.Tests.FaithLifeSufficiency

/-- info: 'TheoLib.Prolegomena.supported_of_necessary_for_faith_life' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.supported_of_necessary_for_faith_life

/-- info: 'TheoLib.Prolegomena.not_necessary_for_faith_life_of_unsupported' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.not_necessary_for_faith_life_of_unsupported

/-- info: 'TheoLib.Prolegomena.faith_life_sufficiency_of_grounding_inclusion' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.faith_life_sufficiency_of_grounding_inclusion

/-- info: 'TheoLib.Prolegomena.salvation_sufficiency_of_faith_life_sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.salvation_sufficiency_of_faith_life_sufficiency

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.sufficiency

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.substantive_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.substantive_domain

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.faith_supported' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.faith_supported

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.duty_supported' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.duty_supported

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.absent_not_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.absent_not_necessary

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.grounding_inclusion' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.grounding_inclusion

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.transported' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.transported

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.supported_not_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.supported_not_necessary

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.law_not_automatic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.law_not_automatic

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.sufficiency_not_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.sufficiency_not_truth

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.sufficiency_not_behavior_or_endorsement' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.sufficiency_not_behavior_or_endorsement

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.salvation_only_sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.salvation_only_sufficiency

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.s1_not_larger_law' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.s1_not_larger_law

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.domain_inclusion' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.domain_inclusion

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.bridge

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.old_application' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.old_application

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.old_refutation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.old_refutation

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.old_constructor' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.old_constructor

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.domain_inclusion_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.domain_inclusion_indispensable

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.grounding_inclusion_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.grounding_inclusion_indispensable

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.transport_not_reversible' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.transport_not_reversible

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.inclusion_not_equivalence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.inclusion_not_equivalence

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.restricted_class' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.restricted_class

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.class_extension_not_automatic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.class_extension_not_automatic

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.outside_not_catalogued' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.outside_not_catalogued

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.westminster_routes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.westminster_routes

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.baptist_routes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.baptist_routes

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.routes_not_identified' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.routes_not_identified

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.route_adapter' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.route_adapter

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.no_record_not_no_grounding' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.no_record_not_no_grounding

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.no_necessity_vacuity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.no_necessity_vacuity

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.empty_domain_vacuity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.empty_domain_vacuity

/-- info: 'TheoLib.Tests.FaithLifeSufficiency.generic_context' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithLifeSufficiency.generic_context
