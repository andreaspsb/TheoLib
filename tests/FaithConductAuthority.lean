import TheoLib.Prolegomena.Authority

/-!
Synthetic controls for the approved faith/conduct contract. No fixture classifies
real Christian duties or attributes a false claim to the real biblical text.
-/

open TheoLib.Prolegomena

set_option autoImplicit false

namespace TheoLib.Tests.FaithConductAuthority

structure Situation where
  faithMeaning : Prop
  oughtAct : Prop
  acts : Prop

def good : Situation := ⟨True, True, False⟩
def mistaken : Situation := ⟨False, False, False⟩

inductive Claim where
  | faith | duty

inductive Teaching where
  | affirmFaith | denyFaith | affirmDuty | denyDuty | unlinked | outside | overlap

def faithClass : Teaching → Prop
  | .affirmFaith | .denyFaith | .overlap => True
  | .affirmDuty | .denyDuty | .unlinked | .outside => False

def conductClass : Teaching → Prop
  | .affirmDuty | .denyDuty | .overlap => True
  | .affirmFaith | .denyFaith | .unlinked | .outside => False

def scriptureFor (X : Situation) (attributed : Prop) : ScriptureModel where
  Claim := Claim
  meaning
    | .faith => X.faithMeaning
    | .duty => X.oughtAct
  affirmed _ := attributed

def teachingFor (X : Situation) (attributed scopeEnabled linked : Prop) :
    TeachingContext (scriptureFor X attributed) where
  Teaching := Teaching
  meaning
    | .affirmFaith | .unlinked | .outside | .overlap => X.faithMeaning
    | .denyFaith => ¬ X.faithMeaning
    | .affirmDuty => X.oughtAct
    | .denyDuty => ¬ X.oughtAct
  inScope
    | .outside => False
    | .affirmFaith | .denyFaith | .affirmDuty | .denyDuty | .unlinked | .overlap => scopeEnabled
  expresses t c :=
    match c with
    | .faith => match t with
      | .affirmFaith | .outside => linked
      | .denyFaith | .affirmDuty | .denyDuty | .unlinked | .overlap => False
    | .duty => match t with
      | .affirmDuty => linked
      | .affirmFaith | .denyFaith | .denyDuty | .unlinked | .outside | .overlap => False
  denies t c :=
    match c with
    | .faith => match t with
      | .denyFaith => linked
      | .affirmFaith | .affirmDuty | .denyDuty | .unlinked | .outside | .overlap => False
    | .duty => match t with
      | .denyDuty => linked
      | .affirmFaith | .denyFaith | .affirmDuty | .unlinked | .outside | .overlap => False

def scripture (X : Situation) := scriptureFor X True
def teaching (X : Situation) := teachingFor X True True True

def norm (X : Situation) : TeachingNorm (teaching X) where
  requiresEndorsement
    | .affirmFaith | .affirmDuty => True
    | .denyFaith | .denyDuty | .unlinked | .outside | .overlap => False
  forbidsEndorsement
    | .denyFaith | .denyDuty => True
    | .affirmFaith | .affirmDuty | .unlinked | .outside | .overlap => False

def position : Teaching → Prop
  | .affirmFaith | .affirmDuty => True
  | .denyFaith | .denyDuty | .unlinked | .outside | .overlap => False

theorem authority (X : Situation) :
    ScriptureNormativeAuthority (scripture X) (teaching X) (norm X) where
  requiresExpression c t _ hs he := by
    cases c <;> cases t <;>
      first | exact True.intro | exact False.elim hs | exact False.elim he
  forbidsDenial c t _ _ hd := by
    cases c <;> cases t <;> first | exact True.intro | exact False.elim hd

theorem conforms (X : Situation) : ConformsToTeachingNorm (teaching X) (norm X) position := by
  intro t hs
  cases t with
  | affirmFaith | affirmDuty => exact ⟨(fun _ => True.intro), fun hf => False.elim hf⟩
  | denyFaith | denyDuty => exact ⟨(fun hf => False.elim hf), fun _ hp => hp⟩
  | unlinked | overlap => exact ⟨(fun hf => False.elim hf), fun hf => False.elim hf⟩
  | outside => exact False.elim hs

theorem faith_in_scope : ∀ t, faithClass t → (teaching good).inScope t := by
  intro t ht
  cases t <;> first | exact True.intro | exact False.elim ht

theorem conduct_in_scope : ∀ t, conductClass t → (teaching good).inScope t := by
  intro t ht
  cases t <;> first | exact True.intro | exact False.elim ht

theorem substantive_domain :
    (Teaching.affirmFaith ≠ .affirmDuty) ∧
    faithClass .affirmFaith ∧ conductClass .affirmDuty :=
  ⟨(by intro h; cases h), True.intro, True.intro⟩

theorem faith_required : (norm good).requiresEndorsement .affirmFaith :=
  endorsement_required_of_scriptural_expression (scripture good) (teaching good) (norm good)
    (authority good) .faith .affirmFaith True.intro True.intro True.intro

theorem faith_denial_forbidden : (norm good).forbidsEndorsement .denyFaith :=
  endorsement_forbidden_of_scriptural_denial (scripture good) (teaching good) (norm good)
    (authority good) .faith .denyFaith True.intro True.intro True.intro

theorem duty_required : (norm good).requiresEndorsement .affirmDuty :=
  endorsement_required_of_scriptural_expression (scripture good) (teaching good) (norm good)
    (authority good) .duty .affirmDuty True.intro True.intro True.intro

theorem duty_denial_forbidden : (norm good).forbidsEndorsement .denyDuty :=
  endorsement_forbidden_of_scriptural_denial (scripture good) (teaching good) (norm good)
    (authority good) .duty .denyDuty True.intro True.intro True.intro

theorem faith_endorsed : position .affirmFaith :=
  endorsed_of_scriptural_expression_of_conformity (scripture good) (teaching good) (norm good)
    (authority good) position (conforms good) .faith .affirmFaith True.intro True.intro True.intro

theorem faith_denial_not_endorsed : ¬ position .denyFaith :=
  not_endorsed_of_scriptural_denial_of_conformity (scripture good) (teaching good) (norm good)
    (authority good) position (conforms good) .faith .denyFaith True.intro True.intro True.intro

theorem duty_endorsed : position .affirmDuty :=
  endorsed_of_scriptural_expression_of_conformity (scripture good) (teaching good) (norm good)
    (authority good) position (conforms good) .duty .affirmDuty True.intro True.intro True.intro

theorem duty_denial_not_endorsed : ¬ position .denyDuty :=
  not_endorsed_of_scriptural_denial_of_conformity (scripture good) (teaching good) (norm good)
    (authority good) position (conforms good) .duty .denyDuty True.intro True.intro True.intro

def noNorm (X : Situation) (a s l : Prop) : TeachingNorm (teachingFor X a s l) :=
  ⟨(fun _ => False), fun _ => False⟩

theorem classification_not_authority :
    faithClass .affirmFaith ∧ conductClass .affirmDuty ∧
    ¬ ScriptureNormativeAuthority (scripture good) (teaching good) (noNorm good True True True) :=
  ⟨True.intro, True.intro,
    fun h => h.requiresExpression .duty .affirmDuty True.intro True.intro True.intro⟩

def endorsesAll (_ : Teaching) : Prop := True
def endorsesNone (_ : Teaching) : Prop := False

theorem denial_may_be_endorsed :
    ScriptureNormativeAuthority (scripture good) (teaching good) (norm good) ∧
    endorsesAll .denyDuty ∧
    ¬ ConformsToTeachingNorm (teaching good) (norm good) endorsesAll :=
  ⟨authority good, True.intro, fun h => (h .denyDuty True.intro).2 True.intro True.intro⟩

theorem expression_may_be_ignored :
    ScriptureNormativeAuthority (scripture good) (teaching good) (norm good) ∧
    ¬ endorsesNone .affirmFaith ∧
    ¬ ConformsToTeachingNorm (teaching good) (norm good) endorsesNone :=
  ⟨authority good, (fun h => h), fun h => (h .affirmFaith True.intro).1 True.intro⟩

theorem endorsement_not_behavior :
    ScriptureNormativeAuthority (scripture good) (teaching good) (norm good) ∧
    ConformsToTeachingNorm (teaching good) (norm good) position ∧
    good.oughtAct ∧ position .affirmDuty ∧ ¬ good.acts :=
  ⟨authority good, conforms good, True.intro, duty_endorsed, fun h => h⟩

theorem norm_not_semantic_truth :
    ScriptureNormativeAuthority (scripture mistaken) (teaching mistaken) (norm mistaken) ∧
    ConformsToTeachingNorm (teaching mistaken) (norm mistaken) position ∧
    ¬ (scripture mistaken).meaning .faith ∧ ¬ (teaching mistaken).meaning .affirmDuty :=
  ⟨authority mistaken, conforms mistaken, (fun h => h), fun h => h⟩

theorem same_meaning_not_provenance :
    ((teaching good).meaning .unlinked ↔ (teaching good).meaning .affirmFaith) ∧
    (teaching good).inScope .unlinked ∧
    ¬ (teaching good).expresses .unlinked .faith ∧
    ¬ (norm good).requiresEndorsement .unlinked :=
  ⟨⟨(fun h => h), fun h => h⟩, True.intro, (fun h => h), fun h => h⟩

theorem no_attribution_authority : ScriptureNormativeAuthority (scriptureFor good False)
    (teachingFor good False True True) (noNorm good False True True) where
  requiresExpression _ _ hc _ _ := False.elim hc
  forbidsDenial _ _ hc _ _ := False.elim hc

theorem attribution_indispensable :
    ScriptureNormativeAuthority (scriptureFor good False) (teachingFor good False True True)
      (noNorm good False True True) ∧
    (teachingFor good False True True).inScope .affirmDuty ∧
    (teachingFor good False True True).expresses .affirmDuty .duty ∧
    ¬ (scriptureFor good False).affirmed .duty ∧
    ¬ (noNorm good False True True).requiresEndorsement .affirmDuty :=
  ⟨no_attribution_authority, True.intro, True.intro, (fun h => h), fun h => h⟩

theorem no_scope_authority : ScriptureNormativeAuthority (scripture good)
    (teachingFor good True False True) (noNorm good True False True) where
  requiresExpression _ t _ hs _ := by cases t <;> exact False.elim hs
  forbidsDenial _ t _ hs _ := by cases t <;> exact False.elim hs

theorem scope_indispensable :
    ScriptureNormativeAuthority (scripture good) (teachingFor good True False True)
      (noNorm good True False True) ∧
    (scripture good).affirmed .duty ∧
    (teachingFor good True False True).expresses .affirmDuty .duty ∧
    ¬ (teachingFor good True False True).inScope .affirmDuty ∧
    ¬ (noNorm good True False True).requiresEndorsement .affirmDuty :=
  ⟨no_scope_authority, True.intro, True.intro, (fun h => h), fun h => h⟩

theorem no_link_authority : ScriptureNormativeAuthority (scripture good)
    (teachingFor good True True False) (noNorm good True True False) where
  requiresExpression c t _ _ he := by cases c <;> cases t <;> exact False.elim he
  forbidsDenial c t _ _ hd := by cases c <;> cases t <;> exact False.elim hd

theorem provenance_indispensable :
    ScriptureNormativeAuthority (scripture good) (teachingFor good True True False)
      (noNorm good True True False) ∧
    (scripture good).affirmed .duty ∧
    (teachingFor good True True False).inScope .affirmDuty ∧
    ¬ (teachingFor good True True False).expresses .affirmDuty .duty ∧
    ¬ (noNorm good True True False).requiresEndorsement .affirmDuty :=
  ⟨no_link_authority, True.intro, True.intro, (fun h => h), fun h => h⟩

theorem outside_not_decided :
    (scripture good).affirmed .faith ∧ (teaching good).expresses .outside .faith ∧
    ¬ (teaching good).inScope .outside ∧
    ¬ (norm good).requiresEndorsement .outside ∧ ¬ (norm good).forbidsEndorsement .outside :=
  ⟨True.intro, True.intro, (fun h => h), (fun h => h), fun h => h⟩

theorem overlapping_classes : faithClass .overlap ∧ conductClass .overlap :=
  ⟨True.intro, True.intro⟩

theorem classes_not_exhaustive : ¬ faithClass .unlinked ∧ ¬ conductClass .unlinked :=
  ⟨(fun h => h), fun h => h⟩

def incoherentTeaching : TeachingContext (scripture good) :=
  { teaching good with denies := (teaching good).expresses }

def incoherentNorm : TeachingNorm incoherentTeaching :=
  ⟨(norm good).requiresEndorsement, (norm good).requiresEndorsement⟩

theorem incoherent_authority :
    ScriptureNormativeAuthority (scripture good) incoherentTeaching incoherentNorm where
  requiresExpression := (authority good).requiresExpression
  forbidsDenial := (authority good).requiresExpression

theorem coherence_not_implicit :
    ScriptureNormativeAuthority (scripture good) incoherentTeaching incoherentNorm ∧
    incoherentNorm.requiresEndorsement .affirmFaith ∧
    incoherentNorm.forbidsEndorsement .affirmFaith ∧
    ¬ (∃ e, ConformsToTeachingNorm incoherentTeaching incoherentNorm e) := by
  refine ⟨incoherent_authority, True.intro, True.intro, ?_⟩
  intro ⟨e, h⟩
  exact (h .affirmFaith True.intro).2 True.intro ((h .affirmFaith True.intro).1 True.intro)

def emptyTeaching : TeachingContext (scripture good) where
  Teaching := Empty
  meaning t := nomatch t
  inScope t := nomatch t
  expresses t _ := nomatch t
  denies t _ := nomatch t

def emptyNorm : TeachingNorm emptyTeaching :=
  ⟨(fun t => nomatch t), fun t => nomatch t⟩

theorem empty_domain_authority :
    ScriptureNormativeAuthority (scripture good) emptyTeaching emptyNorm where
  requiresExpression _ t := nomatch t
  forbidsDenial _ t := nomatch t

theorem empty_domain_no_candidates :
    ScriptureNormativeAuthority (scripture good) emptyTeaching emptyNorm ∧
    ¬ (∃ _ : emptyTeaching.Teaching, True) :=
  ⟨empty_domain_authority, fun ⟨t, _⟩ => nomatch t⟩

universe u v

theorem independent_universes (S : ScriptureModel.{u}) (T : TeachingContext.{u, v} S)
    (N : TeachingNorm T) (hA : ScriptureNormativeAuthority S T N)
    (e : T.Teaching → Prop) (hC : ConformsToTeachingNorm T N e)
    (c : S.Claim) (positive negative : T.Teaching) (hc : S.affirmed c)
    (hp : T.inScope positive) (hn : T.inScope negative)
    (he : T.expresses positive c) (hd : T.denies negative c) :
    N.requiresEndorsement positive ∧ N.forbidsEndorsement negative ∧
    e positive ∧ ¬ e negative :=
  ⟨endorsement_required_of_scriptural_expression S T N hA c positive hc hp he,
    endorsement_forbidden_of_scriptural_denial S T N hA c negative hc hn hd,
    endorsed_of_scriptural_expression_of_conformity S T N hA e hC c positive hc hp he,
    not_endorsed_of_scriptural_denial_of_conformity S T N hA e hC c negative hc hn hd⟩

/-- error: Unknown identifier `TheoLib.Profiles.Salvation.SalvationImpositionNorm` -/
#guard_msgs in
#check TheoLib.Profiles.Salvation.SalvationImpositionNorm
/-- error: Unknown identifier `TheoLib.Examples.Ephesians425.CommunitySpeechContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians425.CommunitySpeechContext
/-- error: Unknown identifier `TheoLib.Legacy.God` -/
#guard_msgs in
#check TheoLib.Legacy.God

end TheoLib.Tests.FaithConductAuthority

/-- info: 'TheoLib.Prolegomena.endorsement_required_of_scriptural_expression' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.endorsement_required_of_scriptural_expression

/-- info: 'TheoLib.Prolegomena.endorsement_forbidden_of_scriptural_denial' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.endorsement_forbidden_of_scriptural_denial

/-- info: 'TheoLib.Prolegomena.endorsed_of_scriptural_expression_of_conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.endorsed_of_scriptural_expression_of_conformity

/-- info: 'TheoLib.Prolegomena.not_endorsed_of_scriptural_denial_of_conformity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.not_endorsed_of_scriptural_denial_of_conformity

/-- info: 'TheoLib.Tests.FaithConductAuthority.authority' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.authority

/-- info: 'TheoLib.Tests.FaithConductAuthority.conforms' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.conforms

/-- info: 'TheoLib.Tests.FaithConductAuthority.faith_in_scope' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.faith_in_scope

/-- info: 'TheoLib.Tests.FaithConductAuthority.conduct_in_scope' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.conduct_in_scope

/-- info: 'TheoLib.Tests.FaithConductAuthority.substantive_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.substantive_domain

/-- info: 'TheoLib.Tests.FaithConductAuthority.faith_required' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.faith_required

/-- info: 'TheoLib.Tests.FaithConductAuthority.faith_denial_forbidden' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.faith_denial_forbidden

/-- info: 'TheoLib.Tests.FaithConductAuthority.duty_required' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.duty_required

/-- info: 'TheoLib.Tests.FaithConductAuthority.duty_denial_forbidden' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.duty_denial_forbidden

/-- info: 'TheoLib.Tests.FaithConductAuthority.faith_endorsed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.faith_endorsed

/-- info: 'TheoLib.Tests.FaithConductAuthority.faith_denial_not_endorsed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.faith_denial_not_endorsed

/-- info: 'TheoLib.Tests.FaithConductAuthority.duty_endorsed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.duty_endorsed

/-- info: 'TheoLib.Tests.FaithConductAuthority.duty_denial_not_endorsed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.duty_denial_not_endorsed

/-- info: 'TheoLib.Tests.FaithConductAuthority.classification_not_authority' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.classification_not_authority

/-- info: 'TheoLib.Tests.FaithConductAuthority.denial_may_be_endorsed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.denial_may_be_endorsed

/-- info: 'TheoLib.Tests.FaithConductAuthority.expression_may_be_ignored' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.expression_may_be_ignored

/-- info: 'TheoLib.Tests.FaithConductAuthority.endorsement_not_behavior' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.endorsement_not_behavior

/-- info: 'TheoLib.Tests.FaithConductAuthority.norm_not_semantic_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.norm_not_semantic_truth

/-- info: 'TheoLib.Tests.FaithConductAuthority.same_meaning_not_provenance' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.same_meaning_not_provenance

/-- info: 'TheoLib.Tests.FaithConductAuthority.no_attribution_authority' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.no_attribution_authority

/-- info: 'TheoLib.Tests.FaithConductAuthority.attribution_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.attribution_indispensable

/-- info: 'TheoLib.Tests.FaithConductAuthority.no_scope_authority' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.no_scope_authority

/-- info: 'TheoLib.Tests.FaithConductAuthority.scope_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.scope_indispensable

/-- info: 'TheoLib.Tests.FaithConductAuthority.no_link_authority' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.no_link_authority

/-- info: 'TheoLib.Tests.FaithConductAuthority.provenance_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.provenance_indispensable

/-- info: 'TheoLib.Tests.FaithConductAuthority.outside_not_decided' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.outside_not_decided

/-- info: 'TheoLib.Tests.FaithConductAuthority.overlapping_classes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.overlapping_classes

/-- info: 'TheoLib.Tests.FaithConductAuthority.classes_not_exhaustive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.classes_not_exhaustive

/-- info: 'TheoLib.Tests.FaithConductAuthority.incoherent_authority' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.incoherent_authority

/-- info: 'TheoLib.Tests.FaithConductAuthority.coherence_not_implicit' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.coherence_not_implicit

/-- info: 'TheoLib.Tests.FaithConductAuthority.empty_domain_authority' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.empty_domain_authority

/-- info: 'TheoLib.Tests.FaithConductAuthority.empty_domain_no_candidates' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.empty_domain_no_candidates

/-- info: 'TheoLib.Tests.FaithConductAuthority.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.FaithConductAuthority.independent_universes
