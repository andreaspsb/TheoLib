import TheoLib.Core

/-!
# Temporal model controls

The moment and state names below are labels in artificial examples, not an
ordering of time or a theological account of change. Optional laws are proved
or refuted explicitly, without importing the previous theological modules.
-/

namespace TheoLib.Tests.TemporalModels

def people : Ontology where
  Person := Unit
  Nature := Empty
  hasNature _ _ := False
  isDivineNature _ := False
  isHumanNature _ := False

inductive SampleMoment where
  | earlier
  | later

inductive SampleState where
  | initial
  | changed

def time : TemporalModel people where
  Moment := SampleMoment
  existsAt _ _ := True

def changing : StateModel time where
  State := SampleState
  stateAt _ t s :=
    match t with
    | .earlier =>
      match s with
      | .initial => True
      | .changed => False
    | .later =>
      match s with
      | .initial => False
      | .changed => True

theorem changing_respects_existence : changing.RespectsExistence := by
  intro _ _ _ _
  exact True.intro

theorem changing_is_exclusive : changing.Exclusive := by
  intro _ t s r hs hr
  cases t <;> cases s <;> cases r <;>
    first
    | rfl
    | exact False.elim hs
    | exact False.elim hr

/-- Both states belong to the same person, existing at both distinct moments. -/
theorem change_at_distinct_moments :
    ∃ p : people.Person, ∃ t₁ t₂ : time.Moment, ∃ s₁ s₂ : changing.State,
      t₁ ≠ t₂ ∧ s₁ ≠ s₂ ∧ time.existsAt p t₁ ∧ time.existsAt p t₂ ∧
        changing.stateAt p t₁ s₁ ∧ changing.stateAt p t₂ s₂ := by
  refine ⟨(), .earlier, .later, .initial, .changed, ?_, ?_,
    True.intro, True.intro, True.intro, True.intro⟩
  · intro h
    cases h
  · intro h
    cases h

/-- A state at one moment need not hold at every other moment. -/
theorem persistence_not_forced :
    ¬ ∀ p t₁ t₂ s, changing.stateAt p t₁ s → changing.stateAt p t₂ s := by
  intro h
  exact h () .earlier .later .initial True.intro

/-- Apply the general conditional result to the exclusive changing model. -/
theorem distinct_moments_from_exclusivity :
    (SampleMoment.earlier : time.Moment) ≠ SampleMoment.later := by
  apply changing.moments_ne_of_distinct_states changing_is_exclusive
    () .earlier .later .initial .changed True.intro True.intro
  intro h
  cases h

def neverExists : TemporalModel people where
  Moment := SampleMoment
  existsAt _ _ := False

theorem logical_person_without_temporal_existence :
    ∃ p : people.Person, ∀ t, ¬ neverExists.existsAt p t := by
  exact ⟨(), fun _ h => h⟩

/-- This model is allowed by the vocabulary but violates RespectsExistence. -/
def unsupported : StateModel neverExists where
  State := Unit
  stateAt _ _ _ := True

theorem existence_link_not_forced : ¬ unsupported.RespectsExistence := by
  intro h
  exact h () .earlier () True.intro

def absentStates : StateModel time where
  State := Unit
  stateAt _ _ _ := False

theorem existence_without_state :
    time.existsAt () .earlier ∧ ¬ ∃ s, absentStates.stateAt () .earlier s := by
  refine ⟨True.intro, ?_⟩
  intro h
  exact h.elim (fun _ hs => hs)

def simultaneous : StateModel time where
  State := SampleState
  stateAt _ _ _ := True

theorem exclusivity_not_forced : ¬ simultaneous.Exclusive := by
  intro h
  have heq := h () .earlier .initial .changed True.intro True.intro
  cases heq

def emptyTime : TemporalModel people where
  Moment := Empty
  existsAt _ _ := False

theorem empty_moment_domain : ¬ Nonempty emptyTime.Moment := by
  intro h
  exact h.elim (fun t => nomatch t)

/-! A dependency change must fail the controls rather than merely print a notice. -/

/-- info: 'TheoLib.StateModel.moments_ne_of_distinct_states' does not depend on any axioms -/
#guard_msgs in
#print axioms StateModel.moments_ne_of_distinct_states

/-- info: 'TheoLib.Tests.TemporalModels.changing_respects_existence' does not depend on any axioms -/
#guard_msgs in
#print axioms changing_respects_existence

/-- info: 'TheoLib.Tests.TemporalModels.changing_is_exclusive' does not depend on any axioms -/
#guard_msgs in
#print axioms changing_is_exclusive

/-- info: 'TheoLib.Tests.TemporalModels.change_at_distinct_moments' does not depend on any axioms -/
#guard_msgs in
#print axioms change_at_distinct_moments

/-- info: 'TheoLib.Tests.TemporalModels.persistence_not_forced' does not depend on any axioms -/
#guard_msgs in
#print axioms persistence_not_forced

/-- info: 'TheoLib.Tests.TemporalModels.distinct_moments_from_exclusivity' does not depend on any axioms -/
#guard_msgs in
#print axioms distinct_moments_from_exclusivity

/-- info: 'TheoLib.Tests.TemporalModels.logical_person_without_temporal_existence' does not depend on any axioms -/
#guard_msgs in
#print axioms logical_person_without_temporal_existence

/-- info: 'TheoLib.Tests.TemporalModels.existence_link_not_forced' does not depend on any axioms -/
#guard_msgs in
#print axioms existence_link_not_forced

/-- info: 'TheoLib.Tests.TemporalModels.existence_without_state' does not depend on any axioms -/
#guard_msgs in
#print axioms existence_without_state

/-- info: 'TheoLib.Tests.TemporalModels.exclusivity_not_forced' does not depend on any axioms -/
#guard_msgs in
#print axioms exclusivity_not_forced

/-- info: 'TheoLib.Tests.TemporalModels.empty_moment_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms empty_moment_domain

end TheoLib.Tests.TemporalModels
