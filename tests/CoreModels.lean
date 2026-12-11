import TheoLib.Core

/-!
# Ontology controls

These artificial models test the expressive limits of the vocabulary. They do
not represent confessional positions or establish theological doctrines.
Only the new core is imported, without the previous theological axioms.
-/

namespace TheoLib.Tests.CoreModels

universe u

/-- A model with an arbitrary person domain and no attributed natures. -/
def unrelated (People : Type u) : Ontology.{u} where
  Person := People
  Nature := People
  hasNature _ _ := False
  isDivineNature _ := False
  isHumanNature _ := False

theorem empty_domain : ¬ Nonempty (unrelated Empty).Person := by
  intro h
  exact h.elim (fun p => nomatch p)

theorem singleton_domain : ∀ p q : (unrelated Unit).Person, p = q := by
  intro p q
  cases p
  cases q
  rfl

theorem unbounded_domain :
    ∀ p : (unrelated Nat).Person, ∃ q : (unrelated Nat).Person, p ≠ q := by
  intro p
  exact ⟨Nat.succ p, Nat.ne_of_lt (Nat.lt_succ_self p)⟩

/-- Having individuals does not by itself attribute a divine nature to them. -/
theorem no_divine_person_without_relation (p : (unrelated Unit).Person) :
    ¬ (unrelated Unit).IsDivinePerson p := by
  intro h
  exact h.elim (fun _ hn => hn.1)

inductive SamplePerson where
  | first
  | second

inductive SampleNature where
  | divine
  | human

/-- One person has both natures; the other has only the human nature. -/
def twoPersons : Ontology where
  Person := SamplePerson
  Nature := SampleNature
  hasNature
    | .first, _ => True
    | .second, .divine => False
    | .second, .human => True
  isDivineNature
    | .divine => True
    | .human => False
  isHumanNature
    | .divine => False
    | .human => True

theorem distinct_persons :
    (SamplePerson.first : twoPersons.Person) ≠ SamplePerson.second := by
  intro h
  cases h

/-- The old collapse of every pair of people is refuted in this model. -/
theorem not_all_persons_equal : ¬ ∀ p q : twoPersons.Person, p = q := by
  intro h
  exact distinct_persons (h .first .second)

theorem one_person_two_distinct_natures :
    ∃ p : twoPersons.Person, ∃ d h : twoPersons.Nature,
      d ≠ h ∧ twoPersons.hasNature p d ∧ twoPersons.hasNature p h := by
  refine ⟨.first, .divine, .human, ?_, True.intro, True.intro⟩
  intro h
  cases h

theorem first_is_divine : twoPersons.IsDivinePerson .first :=
  ⟨.divine, True.intro, True.intro⟩

theorem first_has_human_nature : twoPersons.HasHumanNature .first :=
  ⟨.human, True.intro, True.intro⟩

theorem second_has_human_nature : twoPersons.HasHumanNature .second :=
  ⟨.human, True.intro, True.intro⟩

theorem second_is_not_divine : ¬ twoPersons.IsDivinePerson .second := by
  intro h
  cases h with
  | intro n hn =>
    cases n with
    | divine => exact hn.1
    | human => exact hn.2

/-- Classification as human does not suffice without the corresponding relation. -/
def divineOnly : Ontology :=
  { twoPersons with hasNature := fun _ n => n = .divine }

theorem no_human_nature_without_human_relation :
    ¬ divineOnly.HasHumanNature .first := by
  intro h
  cases h with
  | intro n hn =>
    cases n with
    | divine => exact hn.2
    | human => cases hn.1

/-- The vocabulary does not force divine and human attribution to be disjoint. -/
theorem divine_and_human_not_forced_disjoint :
    ¬ ∀ p : twoPersons.Person,
      twoPersons.IsDivinePerson p → ¬ twoPersons.HasHumanNature p := by
  intro h
  exact h .first first_is_divine first_has_human_nature

/-! Keep the dependency audit executable: any newly introduced axiom fails CI. -/

/-- info: 'TheoLib.Tests.CoreModels.empty_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms empty_domain

/-- info: 'TheoLib.Tests.CoreModels.singleton_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms singleton_domain

/-- info: 'TheoLib.Tests.CoreModels.unbounded_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms unbounded_domain

/-- info: 'TheoLib.Tests.CoreModels.no_divine_person_without_relation' does not depend on any axioms -/
#guard_msgs in
#print axioms no_divine_person_without_relation

/-- info: 'TheoLib.Tests.CoreModels.distinct_persons' does not depend on any axioms -/
#guard_msgs in
#print axioms distinct_persons

/-- info: 'TheoLib.Tests.CoreModels.not_all_persons_equal' does not depend on any axioms -/
#guard_msgs in
#print axioms not_all_persons_equal

/-- info: 'TheoLib.Tests.CoreModels.one_person_two_distinct_natures' does not depend on any axioms -/
#guard_msgs in
#print axioms one_person_two_distinct_natures

/-- info: 'TheoLib.Tests.CoreModels.first_is_divine' does not depend on any axioms -/
#guard_msgs in
#print axioms first_is_divine

/-- info: 'TheoLib.Tests.CoreModels.first_has_human_nature' does not depend on any axioms -/
#guard_msgs in
#print axioms first_has_human_nature

/-- info: 'TheoLib.Tests.CoreModels.second_has_human_nature' does not depend on any axioms -/
#guard_msgs in
#print axioms second_has_human_nature

/-- info: 'TheoLib.Tests.CoreModels.second_is_not_divine' does not depend on any axioms -/
#guard_msgs in
#print axioms second_is_not_divine

/-- info: 'TheoLib.Tests.CoreModels.no_human_nature_without_human_relation' does not depend on any axioms -/
#guard_msgs in
#print axioms no_human_nature_without_human_relation

/-- info: 'TheoLib.Tests.CoreModels.divine_and_human_not_forced_disjoint' does not depend on any axioms -/
#guard_msgs in
#print axioms divine_and_human_not_forced_disjoint

end TheoLib.Tests.CoreModels

/-- error: Unknown identifier `TheoLib.Prolegomena.DivineAffirmationModel` -/
#guard_msgs in
#check TheoLib.Prolegomena.DivineAffirmationModel

/-- error: Unknown identifier `TheoLib.Prolegomena.TeachingContext` -/
#guard_msgs in
#check TheoLib.Prolegomena.TeachingContext

/-- error: Unknown identifier `TheoLib.Profiles.BaptismContext` -/
#guard_msgs in
#check TheoLib.Profiles.BaptismContext

/-- error: Unknown identifier `TheoLib.Profiles.Salvation.SalvationTeachingContext` -/
#guard_msgs in
#check TheoLib.Profiles.Salvation.SalvationTeachingContext

/-- error: Unknown identifier `TheoLib.Profiles.Clarity.ClarityContext` -/
#guard_msgs in
#check TheoLib.Profiles.Clarity.ClarityContext

/-- error: Unknown identifier `TheoLib.Examples.Ephesians425.CommunitySpeechContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians425.CommunitySpeechContext

/-- error: Unknown identifier `TheoLib.Profiles.Canon.TextualStatus` -/
#guard_msgs in
#check TheoLib.Profiles.Canon.TextualStatus

/-- error: Unknown identifier `TheoLib.Profiles.Westminster.TextualUse` -/
#guard_msgs in
#check TheoLib.Profiles.Westminster.TextualUse

/-- error: Unknown identifier `TheoLib.Profiles.Anglican.TextualUse` -/
#guard_msgs in
#check TheoLib.Profiles.Anglican.TextualUse

/-- error: Unknown identifier `TheoLib.Profiles.Comparison.exclusions_and_anglican_reading` -/
#guard_msgs in
#check TheoLib.Profiles.Comparison.exclusions_and_anglican_reading
