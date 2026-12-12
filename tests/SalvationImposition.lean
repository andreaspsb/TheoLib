import TheoLib.Profiles
import TheoLib.Prolegomena.FaithLifeSufficiency

/-! Synthetic controls for the approved salvation-imposition contract.
No candidate here is identified with an actual disputed religious teaching. -/

open TheoLib.Profiles
open TheoLib.Profiles.Salvation

namespace TheoLib.Tests.SalvationImposition

inductive Teaching where
  | read | proved | unsupported

def context : SalvationTeachingContext where
  Teaching := Teaching
  meaning _ := False
  necessaryForSalvation
    | .read => False
    | .proved => False
    | .unsupported => True

def articles : ArticlesGrounding context where
  readInScripture
    | .read => True
    | .proved => False
    | .unsupported => False
  provableFromScripture
    | .read => False
    | .proved => True
    | .unsupported => False

def eubGrounding : EubGrounding context where
  revealedInScripture
    | .read => True
    | .proved => False
    | .unsupported => False
  establishedByScripture
    | .read => False
    | .proved => True
    | .unsupported => False

def norm : SalvationImpositionNorm context where
  forbidsAsNecessary
    | .read => False
    | .proved => False
    | .unsupported => True

theorem unsupported_absent : ¬ articles.supported .unsupported :=
  fun h => h.elim (fun h => h) (fun h => h)

theorem eub_unsupported_absent : ¬ eubGrounding.supported .unsupported :=
  fun h => h.elim (fun h => h) (fun h => h)

theorem articles_limit : SalvationImpositionLimit context articles.supported norm where
  forbidsUnsupported t hn := by
    cases t with
    | read => exact False.elim (hn (Or.inl True.intro))
    | proved => exact False.elim (hn (Or.inr True.intro))
    | unsupported => exact True.intro

theorem eub_limit : SalvationImpositionLimit context eubGrounding.supported norm where
  forbidsUnsupported t hn := by
    cases t with
    | read => exact False.elim (hn (Or.inl True.intro))
    | proved => exact False.elim (hn (Or.inr True.intro))
    | unsupported => exact True.intro

theorem anglican : Anglican.SalvationImposition context articles norm := ⟨articles_limit⟩
theorem methodist : MethodistArticles.SalvationImposition context articles norm := ⟨articles_limit⟩
theorem eub : Eub.SalvationImposition context eubGrounding norm := ⟨eub_limit⟩

def practice (_ : context.Teaching) : Prop := False

theorem conforms : ConformsToSalvationImpositionNorm context norm practice :=
  fun _ _ h => h

theorem inhabited :
    (Teaching.read ≠ .unsupported) ∧ articles.supported .read ∧
    ¬ articles.supported .unsupported :=
  ⟨(by intro h; cases h), Or.inl True.intro, unsupported_absent⟩

theorem anglican_forbids : norm.forbidsAsNecessary .unsupported :=
  forbidden_as_necessary_of_no_grounding context articles.supported norm
    anglican.limit .unsupported unsupported_absent

theorem anglican_not_imposed : ¬ practice .unsupported :=
  not_imposed_as_necessary_of_conformity context articles.supported norm
    anglican.limit practice conforms .unsupported unsupported_absent

theorem methodist_forbids : norm.forbidsAsNecessary .unsupported :=
  forbidden_as_necessary_of_no_grounding context articles.supported norm
    methodist.limit .unsupported unsupported_absent

theorem methodist_not_imposed : ¬ practice .unsupported :=
  not_imposed_as_necessary_of_conformity context articles.supported norm
    methodist.limit practice conforms .unsupported unsupported_absent

theorem eub_forbids : norm.forbidsAsNecessary .unsupported :=
  forbidden_as_necessary_of_no_grounding context eubGrounding.supported norm
    eub.limit .unsupported eub_unsupported_absent

theorem eub_not_imposed : ¬ practice .unsupported :=
  not_imposed_as_necessary_of_conformity context eubGrounding.supported norm
    eub.limit practice conforms .unsupported eub_unsupported_absent

theorem articles_two_routes :
    (articles.supported .read ∧ ¬ articles.provableFromScripture .read) ∧
    (articles.supported .proved ∧ ¬ articles.readInScripture .proved ∧
      ¬ norm.forbidsAsNecessary .proved) :=
  ⟨⟨Or.inl True.intro, fun h => h⟩,
    Or.inr True.intro, (fun h => h), (fun h => h)⟩

theorem eub_two_routes :
    (eubGrounding.supported .read ∧ ¬ eubGrounding.establishedByScripture .read) ∧
    (eubGrounding.supported .proved ∧ ¬ eubGrounding.revealedInScripture .proved ∧
      ¬ norm.forbidsAsNecessary .proved) :=
  ⟨⟨Or.inl True.intro, fun h => h⟩,
    Or.inr True.intro, (fun h => h), (fun h => h)⟩

def recorded (_ : context.Teaching) : Prop := False

theorem missing_record_is_not_missing_grounding :
    ¬ recorded .proved ∧ articles.supported .proved ∧
    ¬ norm.forbidsAsNecessary .proved :=
  ⟨(fun h => h), Or.inr True.intro, (fun h => h)⟩

def strictNorm : SalvationImpositionNorm context where
  forbidsAsNecessary _ := True

theorem strict_limit : SalvationImpositionLimit context articles.supported strictNorm :=
  ⟨fun _ _ => True.intro⟩

theorem grounding_not_sufficient_for_requirement :
    articles.supported .proved ∧ ¬ context.necessaryForSalvation .proved ∧
    ¬ practice .proved ∧
    SalvationImpositionLimit context articles.supported norm ∧
    SalvationImpositionLimit context articles.supported strictNorm ∧
    ¬ norm.forbidsAsNecessary .proved ∧ strictNorm.forbidsAsNecessary .proved :=
  ⟨Or.inr True.intro, (fun h => h), (fun h => h),
    articles_limit, strict_limit, (fun h => h), True.intro⟩

def disobedient (_ : context.Teaching) : Prop := True

theorem norm_not_practice :
    SalvationImpositionLimit context articles.supported norm ∧
    ¬ ConformsToSalvationImpositionNorm context norm disobedient := by
  refine ⟨articles_limit, ?_⟩
  intro h
  exact h .unsupported anglican_forbids True.intro

theorem norm_not_material_sufficiency :
    SalvationImpositionLimit context articles.supported norm ∧
    ConformsToSalvationImpositionNorm context norm practice ∧
    context.necessaryForSalvation .unsupported ∧ ¬ articles.supported .unsupported :=
  ⟨articles_limit, conforms, True.intro, unsupported_absent⟩

theorem norm_not_truthfulness :
    articles.supported .read ∧ ¬ context.meaning .read ∧
    SalvationImpositionLimit context articles.supported norm ∧
    ConformsToSalvationImpositionNorm context norm practice :=
  ⟨Or.inl True.intro, (fun h => h), articles_limit, conforms⟩

def ordinaryObligation (_ : context.Teaching) : Prop := True

theorem ordinary_rule_not_excluded :
    norm.forbidsAsNecessary .unsupported ∧ ordinaryObligation .unsupported ∧
    ConformsToSalvationImpositionNorm context norm practice :=
  ⟨anglican_forbids, True.intro, conforms⟩

def differentEub : EubGrounding context where
  revealedInScripture
    | .read => True
    | .proved => False
    | .unsupported => False
  establishedByScripture _ := False

def differentNorm : SalvationImpositionNorm context where
  forbidsAsNecessary
    | .read => False
    | .proved => True
    | .unsupported => True

theorem different_eub_profile : Eub.SalvationImposition context differentEub differentNorm where
  limit.forbidsUnsupported t hn := by
    cases t with
    | read => exact False.elim (hn (Or.inl True.intro))
    | proved => exact True.intro
    | unsupported => exact True.intro

theorem grounding_not_automatically_equivalent :
    Anglican.SalvationImposition context articles norm ∧
    Eub.SalvationImposition context differentEub differentNorm ∧
    articles.supported .proved ∧ ¬ differentEub.supported .proved :=
  ⟨anglican, different_eub_profile, Or.inr True.intro,
    fun h => h.elim (fun h => h) (fun h => h)⟩

def emptyNorm : SalvationImpositionNorm context where
  forbidsAsNecessary _ := False

theorem profiles_not_automatic :
    ¬ Anglican.SalvationImposition context articles emptyNorm ∧
    ¬ MethodistArticles.SalvationImposition context articles emptyNorm ∧
    ¬ Eub.SalvationImposition context eubGrounding emptyNorm :=
  ⟨(fun h => h.limit.forbidsUnsupported .unsupported unsupported_absent),
    (fun h => h.limit.forbidsUnsupported .unsupported unsupported_absent),
    (fun h => h.limit.forbidsUnsupported .unsupported eub_unsupported_absent)⟩

/-- info: 'TheoLib.Profiles.Salvation.forbidden_as_necessary_of_no_grounding' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Salvation.forbidden_as_necessary_of_no_grounding

/-- info: 'TheoLib.Profiles.Salvation.not_imposed_as_necessary_of_conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Salvation.not_imposed_as_necessary_of_conformity

/-- info: 'TheoLib.Tests.SalvationImposition.unsupported_absent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.unsupported_absent

/-- info: 'TheoLib.Tests.SalvationImposition.eub_unsupported_absent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.eub_unsupported_absent

/-- info: 'TheoLib.Tests.SalvationImposition.articles_limit' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.articles_limit

/-- info: 'TheoLib.Tests.SalvationImposition.eub_limit' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.eub_limit

/-- info: 'TheoLib.Tests.SalvationImposition.anglican' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.anglican

/-- info: 'TheoLib.Tests.SalvationImposition.methodist' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.methodist

/-- info: 'TheoLib.Tests.SalvationImposition.eub' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.eub

/-- info: 'TheoLib.Tests.SalvationImposition.conforms' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.conforms

/-- info: 'TheoLib.Tests.SalvationImposition.inhabited' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.inhabited

/-- info: 'TheoLib.Tests.SalvationImposition.anglican_forbids' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.anglican_forbids

/-- info: 'TheoLib.Tests.SalvationImposition.anglican_not_imposed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.anglican_not_imposed

/-- info: 'TheoLib.Tests.SalvationImposition.methodist_forbids' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.methodist_forbids

/-- info: 'TheoLib.Tests.SalvationImposition.methodist_not_imposed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.methodist_not_imposed

/-- info: 'TheoLib.Tests.SalvationImposition.eub_forbids' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.eub_forbids

/-- info: 'TheoLib.Tests.SalvationImposition.eub_not_imposed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.eub_not_imposed

/-- info: 'TheoLib.Tests.SalvationImposition.articles_two_routes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.articles_two_routes

/-- info: 'TheoLib.Tests.SalvationImposition.eub_two_routes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.eub_two_routes

/-- info: 'TheoLib.Tests.SalvationImposition.missing_record_is_not_missing_grounding' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.missing_record_is_not_missing_grounding

/-- info: 'TheoLib.Tests.SalvationImposition.strict_limit' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.strict_limit

/-- info: 'TheoLib.Tests.SalvationImposition.grounding_not_sufficient_for_requirement' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.grounding_not_sufficient_for_requirement

/-- info: 'TheoLib.Tests.SalvationImposition.norm_not_practice' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.norm_not_practice

/-- info: 'TheoLib.Tests.SalvationImposition.norm_not_material_sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.norm_not_material_sufficiency

/-- info: 'TheoLib.Tests.SalvationImposition.norm_not_truthfulness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.norm_not_truthfulness

/-- info: 'TheoLib.Tests.SalvationImposition.ordinary_rule_not_excluded' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.ordinary_rule_not_excluded

/-- info: 'TheoLib.Tests.SalvationImposition.different_eub_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.different_eub_profile

/-- info: 'TheoLib.Tests.SalvationImposition.grounding_not_automatically_equivalent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.grounding_not_automatically_equivalent

/-- info: 'TheoLib.Tests.SalvationImposition.profiles_not_automatic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.profiles_not_automatic

end TheoLib.Tests.SalvationImposition


namespace TheoLib.Tests.SalvationImposition.SharedBridge

open TheoLib.Prolegomena (HumanSalvationImpositionLimit)
open TheoLib.Profiles.Comparison (human_imposition_limit_of_unsupported)

def human : context.Teaching → Prop
  | .unsupported => True
  | .read | .proved => False

theorem articles_no_grounding : ∀ t, human t → ¬ articles.supported t := by
  intro t ht
  cases t with
  | read | proved => exact False.elim ht
  | unsupported => exact unsupported_absent

theorem eub_no_grounding : ∀ t, human t → ¬ eubGrounding.supported t := by
  intro t ht
  cases t with
  | read | proved => exact False.elim ht
  | unsupported => exact eub_unsupported_absent

theorem articles_bridge : HumanSalvationImpositionLimit context human norm.forbidsAsNecessary :=
  human_imposition_limit_of_unsupported context articles.supported norm human
    articles_limit articles_no_grounding

theorem eub_bridge : HumanSalvationImpositionLimit context human norm.forbidsAsNecessary :=
  human_imposition_limit_of_unsupported context eubGrounding.supported norm human
    eub_limit eub_no_grounding

theorem existing_conformity_reused : ¬ practice .unsupported :=
  TheoLib.Prolegomena.not_imposed_as_necessary_of_human_requirement context human
    norm.forbidsAsNecessary articles_bridge practice conforms .unsupported True.intro

def all (_ : context.Teaching) : Prop := True

theorem bridge_premise_indispensable :
    SalvationImpositionLimit context articles.supported norm ∧
    ¬ HumanSalvationImpositionLimit context all norm.forbidsAsNecessary ∧
    ¬ (∀ t, all t → ¬ articles.supported t) :=
  ⟨articles_limit, (fun h => h.forbidsHuman .read True.intro),
    fun h => h .read True.intro (Or.inl True.intro)⟩

def partialHuman : context.Teaching → Prop
  | .read => True
  | .proved | .unsupported => False

theorem single_route_exclusion_not_bridge :
    partialHuman .read ∧ ¬ articles.provableFromScripture .read ∧
    articles.supported .read ∧
    ¬ HumanSalvationImpositionLimit context partialHuman norm.forbidsAsNecessary :=
  ⟨True.intro, (fun h => h), Or.inl True.intro,
    fun h => h.forbidsHuman .read True.intro⟩

theorem single_eub_route_exclusion_not_bridge :
    partialHuman .read ∧ ¬ eubGrounding.establishedByScripture .read ∧
    eubGrounding.supported .read ∧
    ¬ HumanSalvationImpositionLimit context partialHuman norm.forbidsAsNecessary :=
  ⟨True.intro, (fun h => h), Or.inl True.intro,
    fun h => h.forbidsHuman .read True.intro⟩

def nothing (_ : context.Teaching) : Prop := False

theorem minimal_not_broad :
    HumanSalvationImpositionLimit context nothing norm.forbidsAsNecessary ∧
    ¬ SalvationImpositionLimit context nothing norm :=
  ⟨⟨fun _ h => False.elim h⟩,
    fun h => h.forbidsUnsupported .read (fun hf => hf)⟩

def nonemptyNarrow : context.Teaching → Prop
  | .read => True
  | .proved | .unsupported => False

def narrowNorm : SalvationImpositionNorm context := ⟨nonemptyNarrow⟩

theorem nonempty_minimal_not_broad :
    HumanSalvationImpositionLimit context nonemptyNarrow narrowNorm.forbidsAsNecessary ∧
    (∃ t, nonemptyNarrow t) ∧
    ¬ SalvationImpositionLimit context nothing narrowNorm :=
  ⟨⟨fun _ h => h⟩, ⟨.read, True.intro⟩,
    fun h => h.forbidsUnsupported .proved (fun hf => hf)⟩

theorem old_constructors_and_projections :
    SalvationImpositionLimit context articles.supported
      (SalvationImpositionNorm.mk norm.forbidsAsNecessary) ∧
    (SalvationImpositionNorm.mk norm.forbidsAsNecessary).forbidsAsNecessary .unsupported :=
  ⟨SalvationImpositionLimit.mk articles_limit.forbidsUnsupported, True.intro⟩

end TheoLib.Tests.SalvationImposition.SharedBridge

/-- info: 'TheoLib.Profiles.Comparison.human_imposition_limit_of_unsupported' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Comparison.human_imposition_limit_of_unsupported

/-- info: 'TheoLib.Tests.SalvationImposition.SharedBridge.articles_no_grounding' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.SharedBridge.articles_no_grounding

/-- info: 'TheoLib.Tests.SalvationImposition.SharedBridge.eub_no_grounding' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.SharedBridge.eub_no_grounding

/-- info: 'TheoLib.Tests.SalvationImposition.SharedBridge.articles_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.SharedBridge.articles_bridge

/-- info: 'TheoLib.Tests.SalvationImposition.SharedBridge.eub_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.SharedBridge.eub_bridge

/-- info: 'TheoLib.Tests.SalvationImposition.SharedBridge.existing_conformity_reused' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.SharedBridge.existing_conformity_reused

/-- info: 'TheoLib.Tests.SalvationImposition.SharedBridge.bridge_premise_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.SharedBridge.bridge_premise_indispensable

/-- info: 'TheoLib.Tests.SalvationImposition.SharedBridge.single_route_exclusion_not_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.SharedBridge.single_route_exclusion_not_bridge

/-- info: 'TheoLib.Tests.SalvationImposition.SharedBridge.single_eub_route_exclusion_not_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.SharedBridge.single_eub_route_exclusion_not_bridge

/-- info: 'TheoLib.Tests.SalvationImposition.SharedBridge.minimal_not_broad' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.SharedBridge.minimal_not_broad

/-- info: 'TheoLib.Tests.SalvationImposition.SharedBridge.nonempty_minimal_not_broad' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.SharedBridge.nonempty_minimal_not_broad

/-- info: 'TheoLib.Tests.SalvationImposition.SharedBridge.old_constructors_and_projections' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.SharedBridge.old_constructors_and_projections


namespace TheoLib.Tests.SalvationImposition.FaithLife

def emptyNorm : SalvationImpositionNorm context := ⟨fun _ => False⟩

theorem material_not_imposition_norm :
    TheoLib.Prolegomena.FaithLifeContentSufficiency context.Teaching
      articles.supported articles.supported ∧
    articles.supported .read ∧
    ¬ TheoLib.Prolegomena.HumanSalvationImpositionLimit context SharedBridge.human
      emptyNorm.forbidsAsNecessary ∧
    ¬ SalvationImpositionLimit context articles.supported emptyNorm :=
  ⟨⟨fun _ h => h⟩, Or.inl True.intro,
    (fun h => h.forbidsHuman .unsupported True.intro),
    fun h => h.forbidsUnsupported .unsupported unsupported_absent⟩

end TheoLib.Tests.SalvationImposition.FaithLife

/-- info: 'TheoLib.Tests.SalvationImposition.FaithLife.material_not_imposition_norm' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SalvationImposition.FaithLife.material_not_imposition_norm
