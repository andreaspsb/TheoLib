import TheoLib.Profiles

/-! Synthetic models for the approved S1 contract; no real doctrine is classified
as necessary, unfounded or false by these examples. -/

open TheoLib.Profiles TheoLib.Profiles.Salvation

namespace TheoLib.Tests.SalvationSufficiency

inductive Teaching where
  | read | proved | additional | unsupported

def context : SalvationTeachingContext where
  Teaching := Teaching
  meaning _ := False
  necessaryForSalvation
    | .read => True
    | .proved => True
    | .additional => False
    | .unsupported => False

def grounding : ArticlesGrounding context where
  readInScripture
    | .read => True
    | .proved => False
    | .additional => True
    | .unsupported => False
  provableFromScripture
    | .read => False
    | .proved => True
    | .additional => False
    | .unsupported => False

theorem sufficiency : SalvationContentSufficiency context grounding.supported where
  supportsNecessary t hn := by
    cases t with
    | read => exact Or.inl True.intro
    | proved => exact Or.inr True.intro
    | additional => exact False.elim hn
    | unsupported => exact False.elim hn

theorem anglican : Anglican.SalvationSufficiency context grounding := ⟨sufficiency⟩
theorem methodist : MethodistArticles.SalvationSufficiency context grounding := ⟨sufficiency⟩

theorem inhabited_necessity :
    (Teaching.read ≠ .proved) ∧ context.necessaryForSalvation .read ∧
    context.necessaryForSalvation .proved :=
  ⟨(by intro h; cases h), True.intro, True.intro⟩

theorem unsupported_absent : ¬ grounding.supported .unsupported :=
  fun h => h.elim (fun h => h) (fun h => h)

theorem anglican_supports : grounding.supported .read :=
  supported_of_necessary_for_salvation context grounding.supported
    anglican.sufficiency .read True.intro

theorem anglican_not_necessary : ¬ context.necessaryForSalvation .unsupported :=
  not_necessary_for_salvation_of_unsupported context grounding.supported
    anglican.sufficiency .unsupported unsupported_absent

theorem methodist_supports : grounding.supported .proved :=
  supported_of_necessary_for_salvation context grounding.supported
    methodist.sufficiency .proved True.intro

theorem methodist_not_necessary : ¬ context.necessaryForSalvation .unsupported :=
  not_necessary_for_salvation_of_unsupported context grounding.supported
    methodist.sufficiency .unsupported unsupported_absent

theorem two_routes :
    (context.necessaryForSalvation .read ∧ grounding.supported .read ∧
      ¬ grounding.provableFromScripture .read) ∧
    (context.necessaryForSalvation .proved ∧ grounding.supported .proved ∧
      ¬ grounding.readInScripture .proved) :=
  ⟨⟨True.intro, anglican_supports, fun h => h⟩,
    True.intro, methodist_supports, fun h => h⟩

theorem supported_not_always_necessary :
    grounding.supported .additional ∧ ¬ context.necessaryForSalvation .additional :=
  ⟨Or.inl True.intro, fun h => h⟩

def recorded (_ : context.Teaching) : Prop := False

theorem missing_record_not_missing_support :
    context.necessaryForSalvation .proved ∧ ¬ recorded .proved ∧ grounding.supported .proved :=
  ⟨True.intro, (fun h => h), methodist_supports⟩

def norm : SalvationImpositionNorm context where
  forbidsAsNecessary
    | .read => False
    | .proved => False
    | .additional => False
    | .unsupported => True

theorem limit : SalvationImpositionLimit context grounding.supported norm where
  forbidsUnsupported t hn := by
    cases t with
    | read => exact False.elim (hn (Or.inl True.intro))
    | proved => exact False.elim (hn (Or.inr True.intro))
    | additional => exact False.elim (hn (Or.inl True.intro))
    | unsupported => exact True.intro

def practice (_ : context.Teaching) : Prop := False

theorem conformity : ConformsToSalvationImpositionNorm context norm practice :=
  fun _ _ h => h

theorem joint_conclusions :
    ¬ context.necessaryForSalvation .unsupported ∧ norm.forbidsAsNecessary .unsupported ∧
    ¬ practice .unsupported :=
  ⟨anglican_not_necessary,
    forbidden_as_necessary_of_no_grounding context grounding.supported norm
      limit .unsupported unsupported_absent,
    not_imposed_as_necessary_of_conformity context grounding.supported norm
      limit practice conformity .unsupported unsupported_absent⟩

def broken : SalvationTeachingContext :=
  { context with necessaryForSalvation := fun _ => True }

def brokenGrounding : ArticlesGrounding broken :=
  ⟨grounding.readInScripture, grounding.provableFromScripture⟩

def brokenNorm : SalvationImpositionNorm broken := ⟨norm.forbidsAsNecessary⟩

theorem broken_limit : SalvationImpositionLimit broken brokenGrounding.supported brokenNorm where
  forbidsUnsupported t hn := by
    cases t with
    | read => exact False.elim (hn (Or.inl True.intro))
    | proved => exact False.elim (hn (Or.inr True.intro))
    | additional => exact False.elim (hn (Or.inl True.intro))
    | unsupported => exact True.intro

theorem limit_without_sufficiency :
    SalvationImpositionLimit broken brokenGrounding.supported brokenNorm ∧
    broken.necessaryForSalvation .unsupported ∧
    ¬ SalvationContentSufficiency broken brokenGrounding.supported := by
  refine ⟨broken_limit, True.intro, ?_⟩
  intro h
  exact unsupported_absent (h.supportsNecessary .unsupported True.intro)

def emptyNorm : SalvationImpositionNorm context where
  forbidsAsNecessary _ := False

theorem sufficiency_without_limit :
    SalvationContentSufficiency context grounding.supported ∧
    context.necessaryForSalvation .read ∧
    ¬ SalvationImpositionLimit context grounding.supported emptyNorm :=
  ⟨sufficiency, True.intro, fun h => h.forbidsUnsupported .unsupported unsupported_absent⟩

theorem truth_not_supplied :
    SalvationContentSufficiency context grounding.supported ∧
    context.necessaryForSalvation .read ∧ grounding.supported .read ∧
    ¬ context.meaning .read :=
  ⟨sufficiency, True.intro, anglican_supports, fun h => h⟩

def disobedient (_ : context.Teaching) : Prop := True

theorem practice_not_supplied :
    SalvationContentSufficiency context grounding.supported ∧
    disobedient .unsupported ∧ ¬ context.necessaryForSalvation .unsupported ∧
    ¬ ConformsToSalvationImpositionNorm context norm disobedient := by
  refine ⟨sufficiency, True.intro, anglican_not_necessary, ?_⟩
  intro h
  exact h .unsupported joint_conclusions.2.1 True.intro

def noNecessary : SalvationTeachingContext :=
  { context with necessaryForSalvation := fun _ => False }

def noNecessaryGrounding : ArticlesGrounding noNecessary where
  readInScripture _ := False
  provableFromScripture _ := False

theorem vacuity_identified :
    SalvationContentSufficiency noNecessary noNecessaryGrounding.supported ∧
    ¬ (∃ t, noNecessary.necessaryForSalvation t) :=
  ⟨⟨fun _ h => False.elim h⟩, fun ⟨_, h⟩ => h⟩

theorem profiles_not_automatic :
    ¬ Anglican.SalvationSufficiency broken brokenGrounding ∧
    ¬ MethodistArticles.SalvationSufficiency broken brokenGrounding :=
  ⟨(fun h => limit_without_sufficiency.2.2 h.sufficiency),
    (fun h => limit_without_sufficiency.2.2 h.sufficiency)⟩

/-- The existing imposition profiles still take only their original limit field. -/
theorem old_profiles_unchanged :
    Anglican.SalvationImposition context grounding norm ∧
    MethodistArticles.SalvationImposition context grounding norm :=
  ⟨⟨limit⟩, ⟨limit⟩⟩

/-- error: Unknown identifier `TheoLib.Profiles.Eub.SalvationSufficiency` -/
#guard_msgs in
#check TheoLib.Profiles.Eub.SalvationSufficiency

/-- info: 'TheoLib.Profiles.Salvation.supported_of_necessary_for_salvation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Salvation.supported_of_necessary_for_salvation

/-- info: 'TheoLib.Profiles.Salvation.not_necessary_for_salvation_of_unsupported' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Salvation.not_necessary_for_salvation_of_unsupported

/-- info: 'TheoLib.Tests.SalvationSufficiency.sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.sufficiency

/-- info: 'TheoLib.Tests.SalvationSufficiency.anglican' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.anglican

/-- info: 'TheoLib.Tests.SalvationSufficiency.methodist' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.methodist

/-- info: 'TheoLib.Tests.SalvationSufficiency.inhabited_necessity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.inhabited_necessity

/-- info: 'TheoLib.Tests.SalvationSufficiency.unsupported_absent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.unsupported_absent

/-- info: 'TheoLib.Tests.SalvationSufficiency.anglican_supports' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.anglican_supports

/-- info: 'TheoLib.Tests.SalvationSufficiency.anglican_not_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.anglican_not_necessary

/-- info: 'TheoLib.Tests.SalvationSufficiency.methodist_supports' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.methodist_supports

/-- info: 'TheoLib.Tests.SalvationSufficiency.methodist_not_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.methodist_not_necessary

/-- info: 'TheoLib.Tests.SalvationSufficiency.two_routes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.two_routes

/-- info: 'TheoLib.Tests.SalvationSufficiency.supported_not_always_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.supported_not_always_necessary

/-- info: 'TheoLib.Tests.SalvationSufficiency.missing_record_not_missing_support' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.missing_record_not_missing_support

/-- info: 'TheoLib.Tests.SalvationSufficiency.limit' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.limit

/-- info: 'TheoLib.Tests.SalvationSufficiency.conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.conformity

/-- info: 'TheoLib.Tests.SalvationSufficiency.joint_conclusions' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.joint_conclusions

/-- info: 'TheoLib.Tests.SalvationSufficiency.broken_limit' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.broken_limit

/-- info: 'TheoLib.Tests.SalvationSufficiency.limit_without_sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.limit_without_sufficiency

/-- info: 'TheoLib.Tests.SalvationSufficiency.sufficiency_without_limit' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.sufficiency_without_limit

/-- info: 'TheoLib.Tests.SalvationSufficiency.truth_not_supplied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.truth_not_supplied

/-- info: 'TheoLib.Tests.SalvationSufficiency.practice_not_supplied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.practice_not_supplied

/-- info: 'TheoLib.Tests.SalvationSufficiency.vacuity_identified' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.vacuity_identified

/-- info: 'TheoLib.Tests.SalvationSufficiency.profiles_not_automatic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.profiles_not_automatic

/-- info: 'TheoLib.Tests.SalvationSufficiency.old_profiles_unchanged' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationSufficiency.old_profiles_unchanged

/-- The existing context and its fully qualified constructor remain compatible. -/
theorem context_constructor_compatible :
    SalvationTeachingContext.mk context.Teaching context.meaning
      context.necessaryForSalvation =
    TheoLib.Prolegomena.SalvationTeachingContext.mk context.Teaching context.meaning
      context.necessaryForSalvation := rfl

theorem context_projections_compatible :
    SalvationTeachingContext.Teaching context =
      TheoLib.Prolegomena.SalvationTeachingContext.Teaching context ∧
    SalvationTeachingContext.meaning context =
      TheoLib.Prolegomena.SalvationTeachingContext.meaning context ∧
    SalvationTeachingContext.necessaryForSalvation context =
      TheoLib.Prolegomena.SalvationTeachingContext.necessaryForSalvation context :=
  ⟨rfl, rfl, rfl⟩

theorem sufficiency_constructor_compatible :
    SalvationContentSufficiency.mk (C := context) (supported := grounding.supported)
      sufficiency.supportsNecessary =
    TheoLib.Prolegomena.SalvationContentSufficiency.mk
      (C := context) (supported := grounding.supported) sufficiency.supportsNecessary := rfl

theorem sufficiency_projection_compatible : grounding.supported .read :=
  SalvationContentSufficiency.supportsNecessary sufficiency .read True.intro

theorem profile_uses_canonical_law :
    TheoLib.Prolegomena.SalvationContentSufficiency context grounding.supported :=
  anglican.sufficiency

theorem canonical_transport_from_profile :
    TheoLib.Prolegomena.SalvationContentSufficiency context (fun _ => True) :=
  TheoLib.Prolegomena.salvation_sufficiency_of_grounding_inclusion
    context grounding.supported (fun _ => True) methodist.sufficiency (fun _ _ => True.intro)

/-- info: 'TheoLib.Tests.SalvationSufficiency.context_constructor_compatible' does not depend on any axioms -/
#guard_msgs in
#print axioms context_constructor_compatible

/-- info: 'TheoLib.Tests.SalvationSufficiency.context_projections_compatible' does not depend on any axioms -/
#guard_msgs in
#print axioms context_projections_compatible

/-- info: 'TheoLib.Tests.SalvationSufficiency.sufficiency_constructor_compatible' does not depend on any axioms -/
#guard_msgs in
#print axioms sufficiency_constructor_compatible

/-- info: 'TheoLib.Tests.SalvationSufficiency.sufficiency_projection_compatible' does not depend on any axioms -/
#guard_msgs in
#print axioms sufficiency_projection_compatible

/-- info: 'TheoLib.Tests.SalvationSufficiency.profile_uses_canonical_law' does not depend on any axioms -/
#guard_msgs in
#print axioms profile_uses_canonical_law

/-- info: 'TheoLib.Tests.SalvationSufficiency.canonical_transport_from_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms canonical_transport_from_profile

end TheoLib.Tests.SalvationSufficiency
