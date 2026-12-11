import TheoLib.Prolegomena

/-! Synthetic controls for minimal clarity, not judgments about real readers or teachings. -/

open TheoLib.Prolegomena

namespace TheoLib.Tests.SharedScriptureClarity

inductive Teaching where
  | alpha | beta | extra
inductive Reader where
  | alpha | beta | unavailable
inductive Situation where
  | alpha | beta

def content : SalvationTeachingContext where
  Teaching := Teaching
  meaning _ := False
  necessaryForSalvation
    | .alpha | .beta => True
    | .extra => False

def paired (r : Reader) (s : Situation) : Prop :=
  match r with
  | .alpha => match s with
    | .alpha => True
    | .beta => False
  | .beta => match s with
    | .alpha => False
    | .beta => True
  | .unavailable => False

def model : ScriptureReceptionContext content where
  Reader := Reader
  Situation := Situation
  attainable := paired
  appropriateMeansAt _ _ _ := True
  illuminatedAt _ _ := True
  sufficientlyUnderstandsAt _ t s :=
    match t with
    | .alpha => match s with
      | .alpha => True
      | .beta => False
    | .beta => match s with
      | .alpha => False
      | .beta => True
    | .extra => False
  actuallyUnderstands _ _ := False

theorem clarity : ScriptureClarity content model where
  understandingPossible t hn := by
    cases t with
    | alpha => exact ⟨.alpha, .alpha, True.intro, True.intro, True.intro, True.intro⟩
    | beta => exact ⟨.beta, .beta, True.intro, True.intro, True.intro, True.intro⟩
    | extra => exact False.elim hn

theorem substantive_contents :
    Teaching.alpha ≠ .beta ∧ content.necessaryForSalvation .alpha ∧
    content.necessaryForSalvation .beta :=
  ⟨(by intro h; cases h), True.intro, True.intro⟩

theorem alpha_possible : ∃ r, CanReceiveSufficientUnderstanding model r .alpha :=
  possible_understanding_of_necessary content model clarity .alpha True.intro

theorem beta_witness : ∃ r s, model.attainable r s ∧
    model.appropriateMeansAt r .beta s ∧ model.illuminatedAt r s ∧
    model.sufficientlyUnderstandsAt r .beta s :=
  reception_witness_of_necessary content model clarity .beta True.intro

theorem alpha_reader_cannot_beta : ¬ CanReceiveSufficientUnderstanding model .alpha .beta := by
  intro ⟨s, ha, _, _, hu⟩
  cases s with
  | alpha => exact hu
  | beta => exact ha

theorem beta_reader_cannot_alpha : ¬ CanReceiveSufficientUnderstanding model .beta .alpha := by
  intro ⟨s, ha, _, _, hu⟩
  cases s with
  | alpha => exact ha
  | beta => exact hu

theorem unavailable_cannot_alpha :
    ¬ CanReceiveSufficientUnderstanding model .unavailable .alpha := by
  intro ⟨s, ha, _, _, _⟩
  cases s <;> exact ha

theorem no_single_reader_for_all :
    ¬ (∃ r, ∀ t, content.necessaryForSalvation t →
      CanReceiveSufficientUnderstanding model r t) := by
  intro ⟨r, h⟩
  cases r with
  | alpha => exact alpha_reader_cannot_beta (h .beta True.intro)
  | beta => exact beta_reader_cannot_alpha (h .alpha True.intro)
  | unavailable => exact unavailable_cannot_alpha (h .alpha True.intro)

theorem not_every_reader :
    ScriptureClarity content model ∧
    ¬ (∀ r t, content.necessaryForSalvation t →
      CanReceiveSufficientUnderstanding model r t) :=
  ⟨clarity, fun h => unavailable_cannot_alpha (h .unavailable .alpha True.intro)⟩

def uniform (C : SalvationTeachingContext) (reach means illumination understanding : Prop) :
    ScriptureReceptionContext C where
  Reader := Unit
  Situation := Unit
  attainable _ _ := reach
  appropriateMeansAt _ _ _ := means
  illuminatedAt _ _ := illumination
  sufficientlyUnderstandsAt _ _ _ := understanding
  actuallyUnderstands _ _ := False

theorem reach_not_optional :
    ¬ CanReceiveSufficientUnderstanding (uniform content False True True True) () .alpha :=
  fun ⟨_, ha, _, _, _⟩ => ha

theorem means_not_optional :
    ¬ CanReceiveSufficientUnderstanding (uniform content True False True True) () .alpha :=
  fun ⟨_, _, hm, _, _⟩ => hm

theorem illumination_not_optional :
    ¬ CanReceiveSufficientUnderstanding (uniform content True True False True) () .alpha :=
  fun ⟨_, _, _, hi, _⟩ => hi

theorem understanding_not_optional :
    ¬ CanReceiveSufficientUnderstanding (uniform content True True True False) () .alpha :=
  fun ⟨_, _, _, _, hu⟩ => hu

theorem means_do_not_supply_other_conditions :
    (uniform content True True False False).appropriateMeansAt () .alpha () ∧
    ¬ (uniform content True True False False).illuminatedAt () () ∧
    ¬ (uniform content True True False False).sufficientlyUnderstandsAt () .alpha () ∧
    ¬ CanReceiveSufficientUnderstanding (uniform content True True False False) () .alpha :=
  ⟨True.intro, (fun h => h), (fun h => h), fun ⟨_, _, _, hi, _⟩ => hi⟩

theorem possibility_not_actual_understanding :
    ScriptureClarity content model ∧ ¬ (∃ r t, model.actuallyUnderstands r t) :=
  ⟨clarity, fun ⟨_, _, h⟩ => h⟩

def endorses (_ : model.Reader) (_ : content.Teaching) : Prop := False

theorem understanding_not_truth_or_endorsement :
    CanReceiveSufficientUnderstanding model .alpha .alpha ∧
    ¬ content.meaning .alpha ∧ ¬ endorses .alpha .alpha :=
  ⟨⟨.alpha, True.intro, True.intro, True.intro, True.intro⟩, (fun h => h), fun h => h⟩

theorem sufficiency_without_clarity :
    SalvationContentSufficiency content (fun _ => True) ∧
    ¬ ScriptureClarity content (uniform content False True True True) := by
  refine ⟨⟨fun _ _ => True.intro⟩, ?_⟩
  intro h
  obtain ⟨_, _, ha, _, _, _⟩ := h.understandingPossible .alpha True.intro
  exact ha

theorem clarity_without_sufficiency :
    ScriptureClarity content model ∧
    ¬ SalvationContentSufficiency content (fun _ => False) :=
  ⟨clarity, fun h => h.supportsNecessary .alpha True.intro⟩

def noNecessary : SalvationTeachingContext :=
  { content with necessaryForSalvation := fun _ => False }

theorem vacuity_identified :
    ScriptureClarity noNecessary (uniform noNecessary False False False False) ∧
    ¬ (∃ t, noNecessary.necessaryForSalvation t) :=
  ⟨⟨fun _ h => False.elim h⟩, fun ⟨_, h⟩ => h⟩

def noReaders : ScriptureReceptionContext content where
  Reader := Empty
  Situation := Unit
  attainable _ _ := False
  appropriateMeansAt _ _ _ := False
  illuminatedAt _ _ := False
  sufficientlyUnderstandsAt _ _ _ := False
  actuallyUnderstands _ _ := False

theorem readers_cannot_be_missing : ¬ ScriptureClarity content noReaders := by
  intro h
  obtain ⟨r, _⟩ := h.understandingPossible .alpha True.intro
  exact Empty.elim r

def noSituations : ScriptureReceptionContext content where
  Reader := Unit
  Situation := Empty
  attainable _ _ := False
  appropriateMeansAt _ _ _ := False
  illuminatedAt _ _ := False
  sufficientlyUnderstandsAt _ _ _ := False
  actuallyUnderstands _ _ := False

theorem situations_cannot_be_missing : ¬ ScriptureClarity content noSituations := by
  intro h
  obtain ⟨_, s, _⟩ := h.understandingPossible .alpha True.intro
  exact Empty.elim s

universe u v w

theorem independent_universes (C : SalvationTeachingContext.{u})
    (K : ScriptureReceptionContext.{u, v, w} C) (h : ScriptureClarity C K)
    (t : C.Teaching) (hn : C.necessaryForSalvation t) :
    ∃ r, CanReceiveSufficientUnderstanding K r t :=
  possible_understanding_of_necessary C K h t hn

end TheoLib.Tests.SharedScriptureClarity

/-- error: Unknown identifier `TheoLib.Profiles.Westminster.ScriptureClarity` -/
#guard_msgs in
#check TheoLib.Profiles.Westminster.ScriptureClarity

/-- error: Unknown identifier `TheoLib.Profiles.Comparison.shared_clarity_of_westminster` -/
#guard_msgs in
#check TheoLib.Profiles.Comparison.shared_clarity_of_westminster

/-- info: 'TheoLib.Prolegomena.possible_understanding_of_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.possible_understanding_of_necessary

/-- info: 'TheoLib.Prolegomena.reception_witness_of_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.reception_witness_of_necessary

/-- info: 'TheoLib.Tests.SharedScriptureClarity.clarity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.clarity

/-- info: 'TheoLib.Tests.SharedScriptureClarity.substantive_contents' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.substantive_contents

/-- info: 'TheoLib.Tests.SharedScriptureClarity.alpha_possible' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.alpha_possible

/-- info: 'TheoLib.Tests.SharedScriptureClarity.beta_witness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.beta_witness

/-- info: 'TheoLib.Tests.SharedScriptureClarity.alpha_reader_cannot_beta' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.alpha_reader_cannot_beta

/-- info: 'TheoLib.Tests.SharedScriptureClarity.beta_reader_cannot_alpha' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.beta_reader_cannot_alpha

/-- info: 'TheoLib.Tests.SharedScriptureClarity.unavailable_cannot_alpha' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.unavailable_cannot_alpha

/-- info: 'TheoLib.Tests.SharedScriptureClarity.no_single_reader_for_all' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.no_single_reader_for_all

/-- info: 'TheoLib.Tests.SharedScriptureClarity.not_every_reader' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.not_every_reader

/-- info: 'TheoLib.Tests.SharedScriptureClarity.reach_not_optional' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.reach_not_optional

/-- info: 'TheoLib.Tests.SharedScriptureClarity.means_not_optional' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.means_not_optional

/-- info: 'TheoLib.Tests.SharedScriptureClarity.illumination_not_optional' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.illumination_not_optional

/-- info: 'TheoLib.Tests.SharedScriptureClarity.understanding_not_optional' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.understanding_not_optional

/-- info: 'TheoLib.Tests.SharedScriptureClarity.means_do_not_supply_other_conditions' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.means_do_not_supply_other_conditions

/-- info: 'TheoLib.Tests.SharedScriptureClarity.possibility_not_actual_understanding' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.possibility_not_actual_understanding

/-- info: 'TheoLib.Tests.SharedScriptureClarity.understanding_not_truth_or_endorsement' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.understanding_not_truth_or_endorsement

/-- info: 'TheoLib.Tests.SharedScriptureClarity.sufficiency_without_clarity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.sufficiency_without_clarity

/-- info: 'TheoLib.Tests.SharedScriptureClarity.clarity_without_sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.clarity_without_sufficiency

/-- info: 'TheoLib.Tests.SharedScriptureClarity.vacuity_identified' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.vacuity_identified

/-- info: 'TheoLib.Tests.SharedScriptureClarity.readers_cannot_be_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.readers_cannot_be_missing

/-- info: 'TheoLib.Tests.SharedScriptureClarity.situations_cannot_be_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.situations_cannot_be_missing

/-- info: 'TheoLib.Tests.SharedScriptureClarity.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedScriptureClarity.independent_universes
