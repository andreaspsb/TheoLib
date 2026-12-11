import TheoLib.Profiles

/-! Synthetic controls for WCF I.7 read in the context of I.6.
They do not evaluate the understanding or illumination of real people. -/

open TheoLib.Profiles TheoLib.Profiles.Salvation TheoLib.Profiles.Clarity
open TheoLib.Profiles.Westminster

namespace TheoLib.Tests.ScriptureClarity

inductive Teaching where
  | alpha | beta | extra
inductive Reader where
  | learned | unlearned | withoutMeans | unclassified
inductive Passage where
  | alpha | beta | obscure
inductive Situation where
  | alpha | beta

def content : SalvationTeachingContext where
  Teaching := Teaching
  meaning _ := False
  necessaryForSalvation
    | .alpha => True
    | .beta => True
    | .extra => False

def enabled : Reader → Prop
  | .learned => True
  | .unlearned => True
  | .withoutMeans => False
  | .unclassified => False

def model : ClarityContext content where
  Reader := Reader
  Passage := Passage
  Situation := Situation
  learned
    | .learned => True
    | .unlearned => False
    | .withoutMeans => True
    | .unclassified => False
  unlearned
    | .learned => False
    | .unlearned => True
    | .withoutMeans => False
    | .unclassified => False
  dueUseOrdinaryMeans
    | .learned => True
    | .unlearned => True
    | .withoutMeans => False
    | .unclassified => True
  clearlyPresents p t :=
    match p with
    | .alpha => t = .alpha
    | .beta => t = .beta
    | .obscure => False
  passageAt
    | .alpha => .alpha
    | .beta => .beta
  attainable r _ := enabled r
  illuminatedAt _ _ := True
  sufficientlyUnderstandsAt _ t s :=
    match s with
    | .alpha => t = .alpha
    | .beta => t = .beta
  actuallyUnderstands _ _ := False

theorem reader_enabled (r : model.Reader)
    (hr : model.learned r ∨ model.unlearned r) (hm : model.dueUseOrdinaryMeans r) :
    enabled r := by
  cases r with
  | learned => exact True.intro
  | unlearned => exact True.intro
  | withoutMeans => exact False.elim hm
  | unclassified => exact hr.elim (fun h => h) (fun h => h)

theorem profile : ScriptureClarity content model where
  clearExposition t hn := by
    cases t with
    | alpha => exact ⟨.alpha, rfl⟩
    | beta => exact ⟨.beta, rfl⟩
    | extra => exact False.elim hn
  understandingPossible r t hr hm hn := by
    have he := reader_enabled r hr hm
    cases t with
    | alpha => exact ⟨.alpha, he, True.intro, rfl, rfl⟩
    | beta => exact ⟨.beta, he, True.intro, rfl, rfl⟩
    | extra => exact False.elim hn

theorem inhabited :
    (Reader.learned ≠ .unlearned) ∧ model.learned .learned ∧
    model.unlearned .unlearned ∧ content.necessaryForSalvation .alpha :=
  ⟨(by intro h; cases h), True.intro, True.intro, True.intro⟩

theorem clear_alpha : ∃ p, model.clearlyPresents p .alpha :=
  clear_exposition_of_necessary content model profile .alpha True.intro

theorem learned_possible : CanAttainSufficientUnderstanding model .learned .alpha :=
  can_attain_understanding_of_due_means content model profile .learned .alpha
    (Or.inl True.intro) True.intro True.intro

theorem unlearned_possible : CanAttainSufficientUnderstanding model .unlearned .beta :=
  can_attain_understanding_of_due_means content model profile .unlearned .beta
    (Or.inr True.intro) True.intro True.intro

theorem unclassified_not_covered :
    ¬ model.learned .unclassified ∧ ¬ model.unlearned .unclassified ∧
    model.dueUseOrdinaryMeans .unclassified ∧
    ¬ CanAttainSufficientUnderstanding model .unclassified .alpha := by
  refine ⟨(fun h => h), (fun h => h), True.intro, ?_⟩
  intro ⟨_, ha, _, _, _⟩
  exact ha

theorem means_not_automatic :
    model.learned .withoutMeans ∧ ¬ model.dueUseOrdinaryMeans .withoutMeans ∧
    ¬ CanAttainSufficientUnderstanding model .withoutMeans .alpha := by
  refine ⟨True.intro, (fun h => h), ?_⟩
  intro ⟨_, ha, _, _, _⟩
  exact ha

theorem nonnecessary_not_covered :
    ¬ content.necessaryForSalvation .extra ∧
    ¬ (∃ p, model.clearlyPresents p .extra) ∧
    ¬ CanAttainSufficientUnderstanding model .learned .extra := by
  refine ⟨(fun h => h), ?_, ?_⟩
  · intro ⟨p, hp⟩
    cases p with
    | alpha => cases hp
    | beta => cases hp
    | obscure => exact hp
  · intro ⟨s, _, _, hp, _⟩
    cases s with
    | alpha => cases hp
    | beta => cases hp

theorem possibility_not_acquisition :
    CanAttainSufficientUnderstanding model .learned .alpha ∧
    ¬ model.actuallyUnderstands .learned .alpha ∧
    (∀ r t, model.actuallyUnderstands r t → CanAttainSufficientUnderstanding model r t) :=
  ⟨learned_possible, (fun h => h), fun _ _ h => False.elim h⟩

def withoutReach : ClarityContext content :=
  { model with dueUseOrdinaryMeans := fun _ => False, attainable := fun _ _ => False }

def withoutIllumination : ClarityContext content :=
  { model with dueUseOrdinaryMeans := fun _ => False, illuminatedAt := fun _ _ => False }

def withoutUnderstanding : ClarityContext content :=
  { model with
    dueUseOrdinaryMeans := fun _ => False
    sufficientlyUnderstandsAt := fun _ _ _ => False }

theorem profile_without_reach : ScriptureClarity content withoutReach where
  clearExposition := profile.clearExposition
  understandingPossible _ _ _ hm _ := False.elim hm

theorem profile_without_illumination : ScriptureClarity content withoutIllumination where
  clearExposition := profile.clearExposition
  understandingPossible _ _ _ hm _ := False.elim hm

theorem profile_without_understanding : ScriptureClarity content withoutUnderstanding where
  clearExposition := profile.clearExposition
  understandingPossible _ _ _ hm _ := False.elim hm

theorem arbitrary_situation_not_enough :
    withoutReach.illuminatedAt .learned .alpha ∧
    withoutReach.clearlyPresents (withoutReach.passageAt .alpha) .alpha ∧
    withoutReach.sufficientlyUnderstandsAt .learned .alpha .alpha ∧
    ¬ CanAttainSufficientUnderstanding withoutReach .learned .alpha := by
  refine ⟨True.intro, rfl, rfl, ?_⟩
  intro ⟨_, ha, _, _, _⟩
  exact ha

theorem illumination_not_optional :
    withoutIllumination.attainable .learned .alpha ∧
    withoutIllumination.clearlyPresents (withoutIllumination.passageAt .alpha) .alpha ∧
    withoutIllumination.sufficientlyUnderstandsAt .learned .alpha .alpha ∧
    ¬ CanAttainSufficientUnderstanding withoutIllumination .learned .alpha := by
  refine ⟨True.intro, rfl, rfl, ?_⟩
  intro ⟨_, _, hi, _, _⟩
  exact hi

theorem exposure_not_understanding :
    withoutUnderstanding.attainable .learned .alpha ∧
    withoutUnderstanding.illuminatedAt .learned .alpha ∧
    withoutUnderstanding.clearlyPresents (withoutUnderstanding.passageAt .alpha) .alpha ∧
    ¬ CanAttainSufficientUnderstanding withoutUnderstanding .learned .alpha := by
  refine ⟨True.intro, True.intro, rfl, ?_⟩
  intro ⟨_, _, _, _, hu⟩
  exact hu

theorem no_single_exposition :
    ¬ (∃ p, model.clearlyPresents p .alpha ∧ model.clearlyPresents p .beta) := by
  intro ⟨p, ha, hb⟩
  cases p with
  | alpha => cases hb
  | beta => cases ha
  | obscure => exact ha

theorem passages_not_uniform : ¬ (∀ p, model.clearlyPresents p .alpha) :=
  fun h => h .obscure

def endorses : model.Reader → content.Teaching → Prop
  | .learned, _ => True
  | .unlearned, _ => False
  | .withoutMeans, _ => False
  | .unclassified, _ => False

theorem capacity_not_agreement :
    CanAttainSufficientUnderstanding model .learned .alpha ∧
    CanAttainSufficientUnderstanding model .unlearned .alpha ∧
    endorses .learned .alpha ∧ ¬ endorses .unlearned .alpha :=
  ⟨learned_possible,
    can_attain_understanding_of_due_means content model profile .unlearned .alpha
      (Or.inr True.intro) True.intro True.intro,
    True.intro, fun h => h⟩

def grounded : ArticlesGrounding content where
  readInScripture _ := True
  provableFromScripture _ := False

def ungrounded : ArticlesGrounding content where
  readInScripture _ := False
  provableFromScripture _ := False

def impossible : ClarityContext content :=
  { model with attainable := fun _ _ => False }

theorem sufficiency_without_clarity :
    SalvationContentSufficiency content grounded.supported ∧
    ¬ ScriptureClarity content impossible := by
  refine ⟨⟨fun _ _ => Or.inl True.intro⟩, ?_⟩
  intro h
  obtain ⟨_, ha, _, _, _⟩ := h.understandingPossible .learned .alpha
    (Or.inl True.intro) True.intro True.intro
  exact ha

theorem clarity_without_sufficiency :
    ScriptureClarity content model ∧
    ¬ SalvationContentSufficiency content ungrounded.supported := by
  refine ⟨profile, ?_⟩
  intro h
  exact (h.supportsNecessary .alpha True.intro).elim (fun h => h) (fun h => h)

def emptyNorm : SalvationImpositionNorm content where
  forbidsAsNecessary _ := False
def strictNorm : SalvationImpositionNorm content where
  forbidsAsNecessary _ := True
def badPractice (_ : content.Teaching) : Prop := True

theorem clarity_not_norm_or_practice :
    ScriptureClarity content model ∧
    ¬ SalvationImpositionLimit content ungrounded.supported emptyNorm ∧
    ¬ ConformsToSalvationImpositionNorm content strictNorm badPractice := by
  refine ⟨profile, ?_, ?_⟩
  · intro h
    exact h.forbidsUnsupported .alpha (fun h => h.elim (fun h => h) (fun h => h))
  · intro h
    exact h .alpha True.intro True.intro

def noEligible : ClarityContext content :=
  { model with learned := fun _ => False, unlearned := fun _ => False }

theorem no_eligible_profile : ScriptureClarity content noEligible where
  clearExposition := profile.clearExposition
  understandingPossible _ _ hr _ _ := hr.elim False.elim False.elim

def noExposition : ClarityContext content :=
  { noEligible with clearlyPresents := fun _ _ => False }

theorem exposition_not_vacuous :
    (∀ r, ¬ (noExposition.learned r ∨ noExposition.unlearned r)) ∧
    ¬ ScriptureClarity content noExposition := by
  refine ⟨(fun _ h => h.elim (fun h => h) (fun h => h)), ?_⟩
  intro h
  obtain ⟨_, hp⟩ := h.clearExposition .alpha True.intro
  exact hp

theorem profile_not_automatic : ¬ ScriptureClarity content impossible :=
  sufficiency_without_clarity.2

/-- info: 'TheoLib.Profiles.Westminster.clear_exposition_of_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Westminster.clear_exposition_of_necessary

/-- info: 'TheoLib.Profiles.Westminster.can_attain_understanding_of_due_means' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Westminster.can_attain_understanding_of_due_means

/-- info: 'TheoLib.Tests.ScriptureClarity.reader_enabled' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.reader_enabled

/-- info: 'TheoLib.Tests.ScriptureClarity.profile' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.profile

/-- info: 'TheoLib.Tests.ScriptureClarity.inhabited' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.inhabited

/-- info: 'TheoLib.Tests.ScriptureClarity.clear_alpha' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.clear_alpha

/-- info: 'TheoLib.Tests.ScriptureClarity.learned_possible' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.learned_possible

/-- info: 'TheoLib.Tests.ScriptureClarity.unlearned_possible' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.unlearned_possible

/-- info: 'TheoLib.Tests.ScriptureClarity.unclassified_not_covered' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.unclassified_not_covered

/-- info: 'TheoLib.Tests.ScriptureClarity.means_not_automatic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.means_not_automatic

/-- info: 'TheoLib.Tests.ScriptureClarity.nonnecessary_not_covered' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.nonnecessary_not_covered

/-- info: 'TheoLib.Tests.ScriptureClarity.possibility_not_acquisition' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.possibility_not_acquisition

/-- info: 'TheoLib.Tests.ScriptureClarity.profile_without_reach' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.profile_without_reach

/-- info: 'TheoLib.Tests.ScriptureClarity.profile_without_illumination' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.profile_without_illumination

/-- info: 'TheoLib.Tests.ScriptureClarity.profile_without_understanding' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.profile_without_understanding

/-- info: 'TheoLib.Tests.ScriptureClarity.arbitrary_situation_not_enough' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.arbitrary_situation_not_enough

/-- info: 'TheoLib.Tests.ScriptureClarity.illumination_not_optional' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.illumination_not_optional

/-- info: 'TheoLib.Tests.ScriptureClarity.exposure_not_understanding' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.exposure_not_understanding

/-- info: 'TheoLib.Tests.ScriptureClarity.no_single_exposition' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.no_single_exposition

/-- info: 'TheoLib.Tests.ScriptureClarity.passages_not_uniform' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.passages_not_uniform

/-- info: 'TheoLib.Tests.ScriptureClarity.capacity_not_agreement' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.capacity_not_agreement

/-- info: 'TheoLib.Tests.ScriptureClarity.sufficiency_without_clarity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.sufficiency_without_clarity

/-- info: 'TheoLib.Tests.ScriptureClarity.clarity_without_sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.clarity_without_sufficiency

/-- info: 'TheoLib.Tests.ScriptureClarity.clarity_not_norm_or_practice' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.clarity_not_norm_or_practice

/-- info: 'TheoLib.Tests.ScriptureClarity.no_eligible_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.no_eligible_profile

/-- info: 'TheoLib.Tests.ScriptureClarity.exposition_not_vacuous' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.exposition_not_vacuous

/-- info: 'TheoLib.Tests.ScriptureClarity.profile_not_automatic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.profile_not_automatic

theorem bridge_reader_available :
    ∃ r, (model.learned r ∨ model.unlearned r) ∧ model.dueUseOrdinaryMeans r :=
  ⟨.learned, Or.inl True.intro, True.intro⟩

theorem shared_via_bridge : TheoLib.Prolegomena.ScriptureClarity content
    (Comparison.westminsterReceptionContext content model) :=
  Comparison.shared_clarity_of_westminster content model profile bridge_reader_available

theorem bridge_preserves_fields :
    (Comparison.westminsterReceptionContext content model).Reader = model.Reader ∧
    (Comparison.westminsterReceptionContext content model).Situation = model.Situation ∧
    (Comparison.westminsterReceptionContext content model).attainable = model.attainable ∧
    (Comparison.westminsterReceptionContext content model).illuminatedAt = model.illuminatedAt ∧
    (Comparison.westminsterReceptionContext content model).sufficientlyUnderstandsAt =
      model.sufficientlyUnderstandsAt ∧
    (Comparison.westminsterReceptionContext content model).actuallyUnderstands =
      model.actuallyUnderstands :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem bridge_witness : ∃ r s,
    (Comparison.westminsterReceptionContext content model).attainable r s ∧
    (Comparison.westminsterReceptionContext content model).appropriateMeansAt r .beta s ∧
    (Comparison.westminsterReceptionContext content model).illuminatedAt r s ∧
    (Comparison.westminsterReceptionContext content model).sufficientlyUnderstandsAt r .beta s :=
  TheoLib.Prolegomena.reception_witness_of_necessary content
    (Comparison.westminsterReceptionContext content model) shared_via_bridge .beta True.intro

theorem eligible_existence_not_optional :
    ScriptureClarity content noEligible ∧
    ¬ (∃ r, (noEligible.learned r ∨ noEligible.unlearned r) ∧
      noEligible.dueUseOrdinaryMeans r) ∧
    ¬ TheoLib.Prolegomena.ScriptureClarity content
      (Comparison.westminsterReceptionContext content noEligible) := by
  refine ⟨no_eligible_profile, ?_, ?_⟩
  · intro ⟨_, hr, _⟩
    exact hr.elim (fun h => h) (fun h => h)
  · intro h
    obtain ⟨_, _, _, hm, _, _⟩ := h.understandingPossible .alpha True.intro
    exact hm.1.elim (fun h => h) (fun h => h)

def withoutMeans : ClarityContext content :=
  { model with dueUseOrdinaryMeans := fun _ => False }

theorem means_existence_not_optional :
    ScriptureClarity content withoutMeans ∧
    ¬ TheoLib.Prolegomena.ScriptureClarity content
      (Comparison.westminsterReceptionContext content withoutMeans) := by
  refine ⟨⟨profile.clearExposition, fun _ _ _ hm _ => False.elim hm⟩, ?_⟩
  intro h
  obtain ⟨_, _, _, hm, _, _⟩ := h.understandingPossible .alpha True.intro
  exact hm.2

def absentExposition : ClarityContext content :=
  { model with clearlyPresents := fun _ _ => False }

theorem minimum_with_no_exposition : TheoLib.Prolegomena.ScriptureClarity content
    (Comparison.westminsterReceptionContext content absentExposition) where
  understandingPossible t hn := by
    cases t with
    | alpha => exact ⟨.learned, .alpha, True.intro,
        ⟨Or.inl True.intro, True.intro⟩, True.intro, rfl⟩
    | beta => exact ⟨.learned, .beta, True.intro,
        ⟨Or.inl True.intro, True.intro⟩, True.intro, rfl⟩
    | extra => exact False.elim hn

theorem minimum_does_not_supply_westminster :
    TheoLib.Prolegomena.ScriptureClarity content
      (Comparison.westminsterReceptionContext content absentExposition) ∧
    ¬ ScriptureClarity content absentExposition := by
  refine ⟨minimum_with_no_exposition, ?_⟩
  intro h
  obtain ⟨_, hp⟩ := h.clearExposition .alpha True.intro
  exact hp

universe u v w x

theorem bridge_independent_universes
    (C : TheoLib.Prolegomena.SalvationTeachingContext.{u})
    (K : ClarityContext.{u, v, w, x} C) (h : ScriptureClarity C K)
    (hr : ∃ r, (K.learned r ∨ K.unlearned r) ∧ K.dueUseOrdinaryMeans r) :
    TheoLib.Prolegomena.ScriptureClarity C (Comparison.westminsterReceptionContext C K) :=
  Comparison.shared_clarity_of_westminster C K h hr

/-- info: 'TheoLib.Profiles.Comparison.shared_clarity_of_westminster' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Comparison.shared_clarity_of_westminster

/-- info: 'TheoLib.Tests.ScriptureClarity.bridge_reader_available' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.bridge_reader_available

/-- info: 'TheoLib.Tests.ScriptureClarity.shared_via_bridge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.shared_via_bridge

/-- info: 'TheoLib.Tests.ScriptureClarity.bridge_preserves_fields' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.bridge_preserves_fields

/-- info: 'TheoLib.Tests.ScriptureClarity.bridge_witness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.bridge_witness

/-- info: 'TheoLib.Tests.ScriptureClarity.eligible_existence_not_optional' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.eligible_existence_not_optional

/-- info: 'TheoLib.Tests.ScriptureClarity.means_existence_not_optional' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.means_existence_not_optional

/-- info: 'TheoLib.Tests.ScriptureClarity.minimum_with_no_exposition' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.minimum_with_no_exposition

/-- info: 'TheoLib.Tests.ScriptureClarity.minimum_does_not_supply_westminster' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.minimum_does_not_supply_westminster

/-- info: 'TheoLib.Tests.ScriptureClarity.bridge_independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureClarity.bridge_independent_universes

end TheoLib.Tests.ScriptureClarity
